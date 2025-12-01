"""
SCRIPT 1 (Versión con Hugging Face):
Este script prepara la base de datos desde cero.

1. BORRA las tablas antiguas para empezar de forma limpia.
2. CREA la nueva tabla 'conversaciones_entrenamiento'.
3. DESCARGA el dataset 'pysentimiento/spanish-tweets'.
4. PUEBLA la tabla con un número limitado de tweets negativos para
   entrenar el CLASIFICADOR de emociones.
"""

import psycopg2
from datasets import load_dataset
import random

# --- Configuración ---
DB_PARAMS = {
    'host': 'localhost',
    'database': 'consejero_ia',
    'user': 'postgres',
    'password': '@utomotive$13'
}

# ¡IMPORTANTE! Puedes cambiar este número.
# Usa un valor bajo (ej. 1000) para pruebas rápidas.
# Usa un valor alto (ej. 20000) para un entrenamiento más robusto.
TWEET_LIMIT = 2000

# Tus etiquetas de emoción negativas a las que se mapearán los tweets.
TARGET_EMOTIONS = ["tristeza", "depresión", "miedo"]

# --- Lógica Principal ---

def preparar_y_poblar_con_tweets():
    """
    Ejecuta el proceso completo de limpieza y poblado de la base de datos
    utilizando un dataset de Hugging Face.
    """
    # 1. Preparar la Base de Datos
    conn = None
    try:
        conn = psycopg2.connect(**DB_PARAMS)
        cursor = conn.cursor()

        print("🧹 Limpiando base de datos antigua (si existe)...")
        cursor.execute("DROP TABLE IF EXISTS conversaciones_entrenamiento;")

        print("✨ Creando nueva tabla 'conversaciones_entrenamiento'...")
        cursor.execute("""
            CREATE TABLE conversaciones_entrenamiento (
                id SERIAL PRIMARY KEY,
                entrada_usuario TEXT NOT NULL,
                etiqueta_emocion VARCHAR(50) NOT NULL,
                respuesta_ia TEXT NOT NULL
            );
        """)
        conn.commit()
        print("✅ Estructura de la base de datos lista.")

    except psycopg2.Error as e:
        print(f"❌ Error preparando la base de datos: {e}")
        if conn:
            conn.close()
        return # Salimos si la preparación falla
    finally:
        if conn:
            conn.close()

    # 2. Cargar y Procesar el Dataset de Hugging Face
    print("\n🚀 Cargando dataset 'pysentimiento/spanish-tweets' desde Hugging Face...")
    try:
        # Usamos el split 'test' que sí contiene las etiquetas de sentimiento.
        dataset = load_dataset("pysentimiento/spanish-tweets", split='test')
        print(f"📊 Dataset cargado. {len(dataset)} tweets en el conjunto de prueba.")
        print(f"🔍 Columnas encontradas: {dataset.column_names}")

    except Exception as e:
        print(f"❌ Error al descargar el dataset: {e}")
        return

    # Filtra los tweets negativos (etiqueta 0 = NEG)
    negative_tweets = [item for item in dataset if item.get('label') == 0]
    
    print(f"➖ Encontrados {len(negative_tweets)} tweets negativos.")

    if not negative_tweets:
        print("No se encontraron tweets negativos. Abortando.")
        return

    # 3. Preparar Datos para Insertar
    datos_para_insertar = []
    # Usamos min() para no intentar insertar más tweets de los que tenemos
    num_a_procesar = min(TWEET_LIMIT, len(negative_tweets))
    print(f"⚙️  Procesando un límite de {num_a_procesar} tweets.")

    for tweet in random.sample(negative_tweets, num_a_procesar):
        if 'text' in tweet:
            texto = tweet['text']
            etiqueta = random.choice(TARGET_EMOTIONS)
            
            # NOTA IMPORTANTE:
            # Este dataset solo nos da la "entrada del usuario".
            # No tenemos una "respuesta de IA" real para entrenar el modelo Seq2Seq.
            # Usamos un texto genérico como marcador de posición.
            respuesta_placeholder = "Gracias por compartir esto conmigo. Hablemos más sobre cómo te sientes."
            
            datos_para_insertar.append((texto, etiqueta, respuesta_placeholder))
        
    # 4. Insertar en la Base de Datos
    conn = None
    try:
        conn = psycopg2.connect(**DB_PARAMS)
        cursor = conn.cursor()
        
        print(f"✍️  Insertando {len(datos_para_insertar)} registros en la base de datos...")
        cursor.executemany(
            "INSERT INTO conversaciones_entrenamiento (entrada_usuario, etiqueta_emocion, respuesta_ia) VALUES (%s, %s, %s)",
            datos_para_insertar
        )
        conn.commit()
        print(f"✅ ¡Éxito! La base de datos ha sido poblada con {len(datos_para_insertar)} ejemplos.")

    except psycopg2.Error as e:
        print(f"❌ Error de base de datos durante la inserción: {e}")
    finally:
        if conn:
            conn.close()
            print("\n🔌 Conexión a la base de datos cerrada.")

if __name__ == "__main__":
    preparar_y_poblar_con_tweets()

