import psycopg2

DB_PARAMS = {
    'host': 'localhost',
    'database': 'consejero_ia',
    'user': 'postgres',
    'password': '@utomotive$13'
}

def obtener_conexion():
    return psycopg2.connect(**DB_PARAMS)

def obtener_respuesta_por_emocion(emocion):
    try:
        conn = obtener_conexion()
        cursor = conn.cursor()
        cursor.execute("SELECT respuesta FROM respuestas_emocionales WHERE emocion = %s", (emocion,))
        resultado = cursor.fetchall()
        conn.close()
        return resultado
    except psycopg2.Error as e:
        print(f"❌ Error al consultar respuestas: {e}")
        return []

def obtener_poema():
    try:
        conn = obtener_conexion()
        cursor = conn.cursor()
        cursor.execute("SELECT texto FROM poemas_motivadores ORDER BY RANDOM() LIMIT 1")
        resultado = cursor.fetchone()
        conn.close()
        return resultado[0] if resultado else "Bienvenido. Espero poder ayudarte hoy."
    except psycopg2.Error as e:
        print(f"❌ Error al consultar poema: {e}")
        return "Bienvenido. Espero poder ayudarte hoy."

def guardar_historial(texto_usuario, emocion, respuesta):
    try:
        conn = obtener_conexion()
        cursor = conn.cursor()
        cursor.execute("""
            INSERT INTO historial_conversaciones (texto_usuario, emocion_detectada, respuesta)
            VALUES (%s, %s, %s)
        """, (texto_usuario, emocion, respuesta))
        conn.commit()
        conn.close()
    except psycopg2.Error as e:
        print("❌ Error al guardar historial:", e)
        
        
def obtener_historial():
    try:
        conn = obtener_conexion()
        cursor = conn.cursor()
        cursor.execute("""
            SELECT texto_usuario, emocion_detectada, respuesta, fecha
            FROM historial_conversaciones
            ORDER BY fecha DESC
        """)
        resultados = cursor.fetchall()
        conn.close()
        return resultados
    except psycopg2.Error as e:
        print("❌ Error al obtener historial:", e)
        return []
