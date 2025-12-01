import pickle
import numpy as np
from tensorflow.keras.layers import Embedding

# Definir la ruta del archivo GloVe
glove_file_path = 'glove.6B.100d.txt'  # Asegúrate de que la ruta sea correcta

# Cargar el tokenizador previamente guardado
with open('tokenizer_experiencias.pkl', 'rb') as f:
    tokenizer = pickle.load(f)

# Definir `num_words` de manera constante
num_words = 5000  # Debe coincidir con el número que se usó en el entrenamiento del modelo
embedding_dim = 100  # Debe coincidir con la dimensión del archivo GloVe descargado

# Cargar embeddings de GloVe
def cargar_embeddings(glove_file_path, tokenizer, embedding_dim, num_words):
    embeddings_index = {}
    with open(glove_file_path, encoding="utf8") as f:
        for line in f:
            values = line.split()
            word = values[0]
            vector = np.asarray(values[1:], dtype='float32')

            # Verificar que la dimensión del vector coincida
            if len(vector) == embedding_dim:
                embeddings_index[word] = vector

    # Crear la matriz de embeddings con `num_words` y `embedding_dim`
    embedding_matrix = np.zeros((num_words, embedding_dim))

    for word, i in tokenizer.word_index.items():
        if i >= num_words:  # Limitar el tamaño de `embedding_matrix` a `num_words`
            continue
        embedding_vector = embeddings_index.get(word)
        if embedding_vector is not None:
            # Las palabras encontradas en los embeddings se añaden a la matriz
            embedding_matrix[i] = embedding_vector

    return embedding_matrix

# Crear la matriz de embeddings
embedding_matrix = cargar_embeddings(glove_file_path, tokenizer, embedding_dim, num_words)

# Imprimir información sobre la matriz de embeddings para asegurarse de que está correcta
print(f"Dimensión de embedding_matrix: {embedding_matrix.shape}")
print(f"Ejemplo de vector: {embedding_matrix[1]}")

num_words = 5000  # Ajusta a tu valor deseado

# Asegúrate de que embedding_matrix tenga 5000 filas
if embedding_matrix.shape[0] < num_words:
    # Añadir filas de ceros si es necesario
    extra_rows = np.zeros((num_words - embedding_matrix.shape[0], embedding_dim))
    embedding_matrix = np.vstack((embedding_matrix, extra_rows))

# Crear la capa de embeddings con la matriz ajustada
embedding_layer = Embedding(
    input_dim=num_words,
    output_dim=embedding_dim,
    weights=[embedding_matrix],  # Cargar la matriz de embeddings preentrenados
    trainable=False  # Mantener los embeddings estáticos para conservar las características de GloVe
)