import psycopg2

# Conexión directa
DB_PARAMS = {
    'host': 'localhost',
    'database': 'consejero_ia',
    'user': 'postgres',
    'password': '@utomotive$13'
}

def contar_respuestas_por_emocion():
    try:
        conn = psycopg2.connect(**DB_PARAMS)
        cursor = conn.cursor()
        cursor.execute("""
            SELECT emocion, COUNT(*) 
            FROM respuestas_emocionales 
            GROUP BY emocion 
            ORDER BY emocion;
        """)
        resultados = cursor.fetchall()
        conn.close()

        print("📋 Respuestas por emoción:")
        for emocion, total in resultados:
            print(f"  - {emocion}: {total} respuestas")

    except psycopg2.Error as e:
        print(f"❌ Error al consultar respuestas por emoción: {e}")

# Ejecutar
if __name__ == "__main__":
    contar_respuestas_por_emocion()
