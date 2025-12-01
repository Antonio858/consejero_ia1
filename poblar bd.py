
import psycopg2

DB_PARAMS = {
    'host': 'localhost',
    'database': 'consejero_ia',
    'user': 'postgres',
    'password': '@utomotive$13'
}

def poblar_datos():
    conn = psycopg2.connect(**DB_PARAMS)
    cursor = conn.cursor()

    # Poblar datos_emocionales (ejemplos)
    datos_emocionales = [
        ("Siento que no puedo más con esto", "depresión"),
        ("Tengo miedo de lo que va a pasar", "miedo"),
        ("Me siento completamente solo", "tristeza"),
        ("A veces solo necesito que alguien me escuche", "empatia"),
        ("Estoy tratando de pensar en soluciones", "estrategia"),
        ("¿Por qué me siento así sin razón?", "pregunta_abierta"),
        ("Solo quiero que esto se detenga", "apoyo"),
        ("Respiro profundo, pero no se va la ansiedad", "calma"),
        ("Gracias por estar aquí conmigo", "validacion"),
        ("¿Qué debería hacer ahora?", "seguimiento")
    ]

    cursor.executemany(
        "INSERT INTO datos_emocionales (texto, etiqueta) VALUES (%s, %s)",
        datos_emocionales
    )

    # Poblar respuestas_emocionales
    respuestas_emocionales = {
        "apoyo": 156,
        "calma": 143,
        "depresión": 108,
        "empatia": 217,
        "estrategia": 116,
        "miedo": 111,
        "pregunta_abierta": 184,
        "seguimiento": 127,
        "tristeza": 97,
        "validacion": 159
    }

    for emocion, total in respuestas_emocionales.items():
        for i in range(1, total + 1):
            respuesta_texto = f"Respuesta {i} para {emocion}"
            cursor.execute(
                "INSERT INTO respuestas_emocionales (emocion, respuesta) VALUES (%s, %s)",
                (emocion, respuesta_texto)
            )

    # Poblar poemas_motivadores
    poemas = [
        "Incluso en la noche más oscura, hay estrellas esperando a brillar.",
        "Tus emociones son válidas, y este momento no define tu valor.",
        "A veces, respirar es un acto de valentía. Hazlo a tu ritmo.",
        "Eres más fuerte de lo que crees. Sigue adelante.",
        "Cada paso, por pequeño que sea, es un avance. No te detengas.",
        "Hablar es sanar. Escuchar es apoyar.",
        "Lo estás haciendo bien. Incluso si no lo ves ahora.",
        "Recuerda: no estás solo. Estamos en esto contigo.",
        "Darte tiempo no es rendirse. Es cuidarte.",
        "El camino es duro, pero tú también lo eres."
    ]

    for poema in poemas:
        cursor.execute(
            "INSERT INTO poemas_motivadores (texto) VALUES (%s)",
            (poema,)
        )

    conn.commit()
    conn.close()
    print("✅ Base de datos poblada exitosamente con datos emocionales, respuestas y poemas.")

if __name__ == "__main__":
    poblar_datos()