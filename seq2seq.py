# -*- coding: utf-8 -*-
"""
Created on Sat Apr 12 18:37:32 2025

@author: anton
"""

import tensorflow as tf
from tensorflow.keras.models import Model
from tensorflow.keras.layers import Input, LSTM, Dense, Embedding
from embeddings import embedding_matrix, num_words
from Tokenizacion import train_dataset, val_dataset


# Parte 7: Definición del modelo Seq2Seq
# Definir el modelo Seq2Seq
encoder_inputs = Input(shape=(None,), name="encoder_inputs")

# Reemplazar la capa de Embedding por la que utiliza los embeddings preentrenados
encoder_embedding = Embedding(input_dim=embedding_matrix.shape[0],
                              output_dim=embedding_matrix.shape[1],
                              weights=[embedding_matrix],
                              trainable=False)(encoder_inputs)  # Utilizando los embeddings de GloVe cargados

encoder_lstm = LSTM(128, return_state=True, name="encoder_lstm")
encoder_outputs, state_h, state_c = encoder_lstm(encoder_embedding)
encoder_states = [state_h, state_c]

decoder_inputs = Input(shape=(None,), name="decoder_inputs")

# Reemplazar la capa de Embedding del decoder también
decoder_embedding_layer = Embedding(input_dim=embedding_matrix.shape[0],
                                    output_dim=embedding_matrix.shape[1],
                                    weights=[embedding_matrix],
                                    trainable=False)
decoder_embedding = decoder_embedding_layer(decoder_inputs)

decoder_lstm = LSTM(128, return_sequences=True, return_state=True, name="decoder_lstm")
decoder_outputs, _, _ = decoder_lstm(decoder_embedding, initial_state=encoder_states)
decoder_dense = Dense(num_words, activation='softmax', name="decoder_dense")
decoder_outputs = decoder_dense(decoder_outputs)

# Definir y compilar el modelo Seq2Seq
modelo_generador = Model([encoder_inputs, decoder_inputs], decoder_outputs)
modelo_generador.compile(optimizer='adam', loss=tf.keras.losses.SparseCategoricalCrossentropy(), metrics=['accuracy'])

# Entrenamiento del modelo Seq2Seq
modelo_generador.fit(train_dataset, epochs=10, validation_data=val_dataset)  # Reducido el número de épocas para evitar problemas de RAM

# Guardar los pesos del modelo
modelo_generador.save_weights('modelo_generador_seq2seq.weights.h5')

print("Preprocesamiento completado.")

# Definir los modelos de inferencia para el modelo Seq2Seq
# Modelo de inferencia del encoder
encoder_model = Model(encoder_inputs, encoder_states)

# Modelo de inferencia del decoder
decoder_state_input_h = Input(shape=(128,), name="decoder_state_input_h")
decoder_state_input_c = Input(shape=(128,), name="decoder_state_input_c")
decoder_states_inputs = [decoder_state_input_h, decoder_state_input_c]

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