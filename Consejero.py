# -*- coding: utf-8 -*-
"""
Created on Sat Apr 12 18:42:45 2025

@author: anton
"""

import pickle
import numpy as np
import psycopg2
import os
from dotenv import load_dotenv
from tensorflow.keras.models import load_model, Model
from tensorflow.keras.layers import Input, LSTM, Dense, Embedding
from tensorflow.keras.preprocessing.sequence import pad_sequences

# Cargar variables de entorno
load_dotenv()

# Cargar el modelo y el tokenizer previamente guardados
with open('tokenizer.pkl', 'rb') as f:
    tokenizer_clasificador = pickle.load(f)

modelo_clasificador = load_model('modelo_clasificador_emociones.h5')

# Definir parámetros
num_words = 5000  # Reducido para que coincida con el entrenamiento anterior
embedding_dim = 100  # Reducido para que coincida con el entrenamiento anterior
lstm_units = 128  # Reducido para coincidir con el entrenamiento anterior

# Cargar la matriz de embeddings preentrenados GloVe
embedding_matrix = np.zeros((num_words, embedding_dim))
with open('glove.6B.100d.txt', 'r', encoding='utf-8') as f:
    for line in f:
        values = line.split()
        word = values[0]
        vector = np.asarray(values[1:], dtype='float32')
        if word in tokenizer_clasificador.word_index and tokenizer_clasificador.word_index[word] < num_words:
            index = tokenizer_clasificador.word_index[word]
            embedding_matrix[index] = vector

# Definir y cargar el modelo Seq2Seq para generación
encoder_inputs = Input(shape=(None,), name="encoder_inputs")
encoder_embedding = Embedding(input_dim=num_words, output_dim=embedding_dim, weights=[embedding_matrix], trainable=False, name="encoder_embedding")(encoder_inputs)
encoder_lstm = LSTM(lstm_units, return_state=True, name="encoder_lstm")
encoder_outputs, state_h, state_c = encoder_lstm(encoder_embedding)
encoder_states = [state_h, state_c]

decoder_inputs = Input(shape=(None,), name="decoder_inputs")
decoder_embedding_layer = Embedding(input_dim=num_words, output_dim=embedding_dim, weights=[embedding_matrix], trainable=False, name="decoder_embedding")
decoder_embedding = decoder_embedding_layer(decoder_inputs)

decoder_lstm = LSTM(lstm_units, return_sequences=True, return_state=True, name="decoder_lstm")
decoder_outputs, _, _ = decoder_lstm(decoder_embedding, initial_state=encoder_states)
decoder_dense = Dense(num_words, activation='softmax', name="decoder_dense")
decoder_outputs = decoder_dense(decoder_outputs)

# Modelo Seq2Seq completo
modelo_generador = Model([encoder_inputs, decoder_inputs], decoder_outputs)
modelo_generador.load_weights('modelo_generador_seq2seq.weights.h5')

# Definir los modelos de inferencia
# Modelo de inferencia para el encoder
encoder_model = Model(encoder_inputs, encoder_states)

# Modelo de inferencia para el decoder
decoder_state_input_h = Input(shape=(lstm_units,), name="decoder_state_input_h")
decoder_state_input_c = Input(shape=(lstm_units,), name="decoder_state_input_c")
decoder_states_inputs = [decoder_state_input_h, decoder_state_input_c]

# Utilizar la capa de embeddings del decoder para la inferencia
decoder_inputs_inf = Input(shape=(None,), name="decoder_inputs_inf")
decoder_embedding_inf = decoder_embedding_layer(decoder_inputs_inf)

decoder_outputs_inf, state_h_inf, state_c_inf = decoder_lstm(
    decoder_embedding_inf, initial_state=decoder_states_inputs
)

decoder_states_inf = [state_h_inf, state_c_inf]
decoder_outputs_inf = decoder_dense(decoder_outputs_inf)

decoder_model = Model(
    [decoder_inputs_inf] + decoder_states_inputs,
    [decoder_outputs_inf] + decoder_states_inf
)

etiquetas = ["tristeza", "depresión", "miedo"]

# Funciones para el chat
def clasificar_emocion(texto, model, tokenizer, etiquetas):
    secuencia = tokenizer.texts_to_sequences([texto.lower()])
    secuencia_padded = pad_sequences(secuencia, maxlen=100)

    prediccion = model.predict(secuencia_padded)
    indice_emocion = np.argmax(prediccion)

    return etiquetas[indice_emocion] if indice_emocion < len(etiquetas) else "Emoción no reconocida."

def obtener_respuesta(emocion):
    try:
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'consejero_ia'),
            user=os.getenv('DB_USER', 'postgres'),
            password=os.getenv('DB_PASSWORD')
        )
        cursor = conn.cursor()
        cursor.execute("SELECT respuesta FROM respuestas_emocionales WHERE emocion = %s", (emocion,))
        resultado = cursor.fetchall()
        conn.close()

        if resultado:
            import random
            return random.choice([fila[0] for fila in resultado])
        else:
            return "Lo siento, no tengo una respuesta adecuada en este momento."
    except psycopg2.Error as e:
        print(f"Error al conectar con la base de datos: {e}")
        return "Hubo un problema al recuperar la respuesta."


def generar_respuesta_seq2seq(input_seq, encoder_model, decoder_model, tokenizer):
    states_value = encoder_model.predict(input_seq)
    target_seq = np.array([[tokenizer.word_index.get('<inicio>', 0)]])

    stop_condition = False
    respuesta = []
    max_decoder_steps = 50  # Máximo número de pasos para evitar bucles infinitos
    step = 0
    prev_word = None

    while not stop_condition:
        output_tokens, h, c = decoder_model.predict([target_seq] + states_value)
        sampled_token_index = np.argmax(output_tokens[0, -1, :])
        sampled_word = tokenizer.index_word.get(sampled_token_index, None)

        if sampled_word == '<fin>' or step >= max_decoder_steps:
            stop_condition = True
        else:
            # Evitar agregar la misma palabra repetidamente
            if sampled_word is not None and sampled_word != prev_word:
                respuesta.append(sampled_word)
                prev_word = sampled_word

        target_seq = np.array([[sampled_token_index]])
        states_value = [h, c]
        step += 1

    return ' '.join(respuesta)

def responder_a_usuario(texto_usuario):
    emocion = clasificar_emocion(texto_usuario, modelo_clasificador, tokenizer_clasificador, etiquetas)
    respuesta_predefinida = obtener_respuesta(emocion)

    input_seq = tokenizer_clasificador.texts_to_sequences([texto_usuario])
    input_seq = pad_sequences(input_seq, maxlen=100, padding='post')
    respuesta_generada = generar_respuesta_seq2seq(input_seq, encoder_model, decoder_model, tokenizer_clasificador) if input_seq is not None else ''

    respuesta_final = f"{respuesta_predefinida}\n\n{respuesta_generada}" if respuesta_generada else respuesta_predefinida
    return respuesta_final


def mostrar_poema_inicial():
    try:
        conn = psycopg2.connect(
            host=os.getenv('DB_HOST', 'localhost'),
            database=os.getenv('DB_NAME', 'consejero_ia'),
            user=os.getenv('DB_USER', 'postgres'),
            password=os.getenv('DB_PASSWORD')
        )
        cursor = conn.cursor()
        cursor.execute("SELECT texto FROM poemas_motivadores ORDER BY RANDOM() LIMIT 1")
        resultado = cursor.fetchone()
        conn.close()
        return resultado[0] if resultado else "Bienvenido. Espero poder ayudarte hoy."
    except psycopg2.Error as e:
        print(f"Error al conectar con la base de datos: {e}")
        return "Bienvenido. Espero poder ayudarte hoy."


def chat_en_consola():
    print("Bienvenido al chat emocional. Puedes escribir 'salir' para terminar la conversación.")
    print("")
    print(mostrar_poema_inicial())
    while True:
        texto_usuario = input("Tú: ")
        if texto_usuario.lower() == "salir":
            print("Chat terminado. Espero haberte ayudado.")
            break

        respuesta = responder_a_usuario(texto_usuario)
        print(f"Consejero IA: {respuesta}")

# Ejecutar el chat
if __name__ == "__main__":
    chat_en_consola()