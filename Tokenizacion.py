import pickle
import numpy as np
import psycopg2
from tensorflow.keras.models import Sequential, load_model, Model
from tensorflow.keras.layers import Input, LSTM, Dense, Embedding, Dropout
from tensorflow.keras.preprocessing.sequence import pad_sequences
from tensorflow.keras.preprocessing.text import Tokenizer
from tensorflow.keras.utils import to_categorical
import tensorflow as tf
from sklearn.model_selection import train_test_split
from tensorflow.keras.preprocessing.sequence import pad_sequences

# Parte 1: Extracción de datos desde la base de datos
# Conectar a la base de datos
conn = psycopg2.connect(host="localhost", database="consejero_ia", user="postgres", password="@utomotive$13")
cursor = conn.cursor()

# Extraer los datos de la tabla 'datos_emocionales' para obtener las experiencias
cursor.execute('SELECT texto, etiqueta FROM datos_emocionales')
datos_experiencias = cursor.fetchall()

# Extraer los datos de la tabla 'respuestas_emocionales' para obtener las respuestas
cursor.execute('SELECT emocion, respuesta FROM respuestas_emocionales')
datos_respuestas = cursor.fetchall()

# Cerrar la conexión
conn.close()

# Validar datos extraídos
if not datos_experiencias:
    raise ValueError("No se encontraron datos en la tabla 'datos_emocionales'.")

if not datos_respuestas:
    raise ValueError("No se encontraron datos en la tabla 'respuestas_emocionales'.")

# Parte 2: Separar los datos en textos y etiquetas
# Separar los datos en textos y etiquetas
experiencias_texto = [fila[0] for fila in datos_experiencias]
etiquetas = [fila[1] for fila in datos_experiencias]

# Crear diccionario de etiquetas
etiqueta_dict = {e: i for i, e in enumerate(sorted(set(etiquetas)))}
etiqueta_unica = sorted(list(set(etiquetas)))
labels = np.array([etiqueta_dict[e] for e in etiquetas])

# Parte 3: Tokenización y vectorización de datos
num_words = 5000  # Reducido para optimizar el uso de RAM
max_seq_len = 100  # Reducido para optimizar el uso de RAM

tokenizer = Tokenizer(num_words=num_words)
tokenizer.fit_on_texts(experiencias_texto)
sequences = tokenizer.texts_to_sequences(experiencias_texto)
data = pad_sequences(sequences, maxlen=max_seq_len)

# Guardar el tokenizador para uso posterior
with open('tokenizer_experiencias.pkl', 'wb') as f:
    pickle.dump(tokenizer, f)

# Parte 4: Preprocesamiento de las respuestas para el modelo Seq2Seq
import pickle

# Cargar el tokenizador de experiencias previamente guardado
with open('tokenizer_experiencias.pkl', 'rb') as f:
    tokenizer = pickle.load(f)

# Añadir tokens especiales al vocabulario del tokenizador
tokenizer.word_index['<inicio>'] = len(tokenizer.word_index) + 1
tokenizer.word_index['<fin>'] = len(tokenizer.word_index) + 1

# Utilizar las respuestas extraídas directamente desde la base de datos
respuestas_texto = [fila[1] for fila in datos_respuestas]

# Asegurarse de que cada respuesta sea una cadena de texto
respuestas_texto = [resp if isinstance(resp, str) else ' '.join(resp) for resp in respuestas_texto]

# Tokenización de respuestas
decoder_input_sequences = tokenizer.texts_to_sequences(['<inicio> ' + resp for resp in respuestas_texto])
decoder_output_sequences = tokenizer.texts_to_sequences([resp + ' <fin>' for resp in respuestas_texto])

# Padding de secuencias
decoder_input_sequences = pad_sequences(decoder_input_sequences, maxlen=max_seq_len, padding='post')
decoder_output_sequences = pad_sequences(decoder_output_sequences, maxlen=max_seq_len, padding='post')

# Parte 5: División de los datos en entrenamiento y prueba
X_train, X_test, y_train, y_test = train_test_split(data, labels, test_size=0.2, random_state=42)

decoder_input_train = decoder_input_sequences[:len(X_train)]
decoder_input_test = decoder_input_sequences[len(X_train):len(X_train) + len(X_test)]
decoder_output_train = decoder_output_sequences[:len(X_train)]
decoder_output_test = decoder_output_sequences[len(X_train):len(X_train) + len(X_test)]


# Parte 6: Creación del dataset con tf.data para optimizar el uso de RAM
# Convertir los datos a tensores para garantizar compatibilidad en los datasets
X_train_tensor = tf.convert_to_tensor(X_train, dtype=tf.int32)
decoder_input_train_tensor = tf.convert_to_tensor(decoder_input_train, dtype=tf.int32)
decoder_output_train_tensor = tf.convert_to_tensor(decoder_output_train, dtype=tf.int32)

X_test_tensor = tf.convert_to_tensor(X_test, dtype=tf.int32)
decoder_input_test_tensor = tf.convert_to_tensor(decoder_input_test, dtype=tf.int32)
decoder_output_test_tensor = tf.convert_to_tensor(decoder_output_test, dtype=tf.int32)

# Creación de los datasets utilizando tf.data.Dataset.from_tensor_slices()
train_dataset = tf.data.Dataset.from_tensor_slices(((X_train_tensor, decoder_input_train_tensor), decoder_output_train_tensor))
train_dataset = train_dataset.batch(8).prefetch(tf.data.AUTOTUNE)  # Tamaño de lote reducido para menor uso de RAM

val_dataset = tf.data.Dataset.from_tensor_slices(((X_test_tensor, decoder_input_test_tensor), decoder_output_test_tensor))
val_dataset = val_dataset.batch(8)

