# -*- coding: utf-8 -*-
"""
Created on Sat Apr 12 18:40:21 2025

@author: anton
"""
import tensorflow as tf
from tensorflow.keras.models import Sequential
from tensorflow.keras.layers import LSTM, Dense, Dropout, LeakyReLU, Bidirectional
from tensorflow.keras.callbacks import EarlyStopping, ReduceLROnPlateau
from tensorflow.keras.optimizers import Adam
from sklearn.utils import class_weight
from tensorflow.keras.regularizers import l2
from embeddings import embedding_matrix, num_words, embedding_layer
from Tokenizacion import train_dataset, val_dataset, etiqueta_unica, y_train, y_test, X_test, X_train, tokenizer
import numpy as np
import pickle
import matplotlib.pyplot as plt

# Modelo clasificador mejorado usando GloVe
model = Sequential([
    embedding_layer,  # Usar la capa embedding con los embeddings GloVe preentrenados
    Bidirectional(LSTM(128, return_sequences=True, kernel_regularizer=l2(0.001), recurrent_dropout=0.2)),
    Dropout(0.1),
    Bidirectional(LSTM(128, kernel_regularizer=l2(0.001), recurrent_dropout=0.2)),
    Dense(64),
    LeakyReLU(alpha=0.01),
    Dropout(0.1),
    Dense(len(etiqueta_unica), activation='softmax')
])

# Compilación del modelo clasificador
model.compile(optimizer=Adam(learning_rate=0.0001), loss='sparse_categorical_crossentropy', metrics=['accuracy'])


# Definir la capa de embeddings preentrenada (de la parte anterior)
# embedding_layer ya fue definida con embeddings GloVe previamente cargados.

# Crear el modelo clasificador utilizando la capa de embeddings preentrenada
model = Sequential([
    embedding_layer,  # Utilizar la capa de embeddings preentrenada
    Bidirectional(LSTM(128, return_sequences=True, kernel_regularizer=tf.keras.regularizers.l2(0.001), recurrent_dropout=0.2)),
    Dropout(0.05),
    Bidirectional(LSTM(128, kernel_regularizer=tf.keras.regularizers.l2(0.0001), recurrent_dropout=0.1)),
    Dense(64),
    LeakyReLU(alpha=0.01),
    Dropout(0.1),
    Dense(len(etiqueta_unica), activation='softmax')
])

# Compilación del modelo clasificador con tasa de aprendizaje ajustada
model.compile(optimizer=Adam(learning_rate=0.0001), loss='sparse_categorical_crossentropy', metrics=['accuracy'])

# Calcular pesos de clase si hay desbalance de clases
y_train_indices = np.argmax(y_train, axis=1) if len(y_train.shape) > 1 else y_train
class_weights = class_weight.compute_class_weight('balanced', classes=np.unique(y_train_indices), y=y_train_indices)
class_weights_dict = dict(enumerate(class_weights))

# Callbacks para EarlyStopping y reducción de tasa de aprendizaje
early_stopping = EarlyStopping(monitor='val_loss', patience=7, restore_best_weights=True)
reduce_lr = ReduceLROnPlateau(monitor='val_loss', factor=0.5, patience=2, min_lr=1e-6)

# Entrenamiento con EarlyStopping, reducción de LR, y pesos de clase
history = model.fit(X_train, y_train, epochs=20, batch_size=16, validation_data=(X_test, y_test),
                    callbacks=[early_stopping, reduce_lr], class_weight=class_weights_dict)

# Graficar historia del entrenamiento
def plot_training_history(history):
    plt.figure(figsize=(12, 4))
    # Pérdida
    plt.subplot(1, 2, 1)
    plt.plot(history.history['loss'], label='Entrenamiento')
    plt.plot(history.history['val_loss'], label='Validación')
    plt.xlabel('Épocas')
    plt.ylabel('Pérdida')
    plt.legend()
    plt.title('Pérdida durante el Entrenamiento y Validación')
    # Precisión
    plt.subplot(1, 2, 2)
    plt.plot(history.history['accuracy'], label='Entrenamiento')
    plt.plot(history.history['val_accuracy'], label='Validación')
    plt.xlabel('Épocas')
    plt.ylabel('Precisión')
    plt.legend()
    plt.title('Precisión durante el Entrenamiento y Validación')
    plt.show()

plot_training_history(history)

# Guardar el modelo clasificador
model.save('modelo_clasificador_emociones.h5')

# Guardar el tokenizador para uso posterior
with open('tokenizer.pkl', 'wb') as f:
    pickle.dump(tokenizer, f)

print("Preprocesamiento completado.")
