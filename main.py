from flask import Flask, request, jsonify, render_template, session
from flask_cors import CORS
from database import obtener_poema, guardar_historial, obtener_historial
from Consejero import responder_a_usuario
from Consejero import modelo_clasificador, tokenizer_clasificador, etiquetas
from detector_crisis import verificar_y_responder_crisis
from contexto_empatico import (
    generar_respuesta_contextual,
    agregar_validacion_emocional,
    generar_pregunta_seguimiento
)
from logging_config import (
    log_inicio_app,
    log_conversacion,
    log_error,
    log_prediccion_modelo
)
from tensorflow.keras.preprocessing.sequence import pad_sequences
import numpy as np
import os

app = Flask(__name__)
app.secret_key = os.urandom(24)  # Para manejo de sesiones
CORS(app, supports_credentials=True)

# Registrar inicio de la aplicación
log_inicio_app()

@app.route("/")
def home():
    return render_template("index.html")

@app.route("/respuesta", methods=["POST"])
def responder():
    try:
        data = request.get_json()
        texto_usuario = data.get("texto")

        if not texto_usuario:
            return jsonify({"error": "Falta el texto"}), 400

        # 🚨 PASO 1: DETECTOR DE CRISIS (Prioridad máxima)
        resultado_crisis = verificar_y_responder_crisis(texto_usuario)

        # Usar IP del cliente como ID de sesión
        sesion_id = request.headers.get('X-Forwarded-For', request.remote_addr)

        # Clasificar emoción desde aquí
        secuencia = tokenizer_clasificador.texts_to_sequences([texto_usuario.lower()])
        secuencia_padded = pad_sequences(secuencia, maxlen=100, padding='post')
        prediccion = modelo_clasificador.predict(secuencia_padded)
        emocion = etiquetas[np.argmax(prediccion)]
        confianza = float(np.max(prediccion))

        # Registrar predicción del modelo
        log_prediccion_modelo(texto_usuario, emocion, confianza)

        # Obtener respuesta del consejero
        respuesta_base = responder_a_usuario(texto_usuario)

        # 💙 PASO 2: Mejorar respuesta con contexto empático

        # Agregar validación emocional
        validacion = agregar_validacion_emocional(texto_usuario, emocion)

        # Mejorar respuesta con contexto
        respuesta = generar_respuesta_contextual(
            texto_usuario,
            emocion,
            respuesta_base,
            sesion_id
        )

        # Agregar pregunta de seguimiento para fomentar diálogo
        pregunta_seguimiento = generar_pregunta_seguimiento(emocion)

        # Combinar todo
        respuesta_completa = f"{validacion}\n\n{respuesta}\n\n{pregunta_seguimiento}"

        # Si hay crisis, anteponer mensaje de ayuda profesional
        if resultado_crisis['hay_crisis']:
            respuesta_completa = resultado_crisis['mensaje'] + "\n\n" + respuesta_completa

        # Guardar en historial con información de crisis
        guardar_historial(
            texto_usuario,
            emocion,
            respuesta_completa,
            nivel_riesgo=resultado_crisis['nivel'],
            score_riesgo=resultado_crisis['score']
        )

        # 📊 Registrar conversación completa en logs
        log_conversacion(
            sesion_id,
            texto_usuario,
            emocion,
            respuesta_completa,
            resultado_crisis['nivel']
        )

        return jsonify({
            "respuesta": respuesta_completa,
            "emocion": emocion,
            "alerta_crisis": resultado_crisis['hay_crisis'],
            "nivel_riesgo": resultado_crisis['nivel']
        })
    
    except Exception as e:
        import traceback
        traceback.print_exc()

        # Registrar error
        sesion_id = request.headers.get('X-Forwarded-For', request.remote_addr)
        log_error("Error en endpoint /respuesta", e, sesion_id)

        return jsonify({"error": "Error interno en la IA"}), 500

@app.route("/poema", methods=["GET"])
def poema():
    texto = obtener_poema()
    return jsonify({"poema": texto})

@app.route("/historial")
def mostrar_historial():
    datos = obtener_historial()
    return render_template("historial.html", conversaciones=datos)

if __name__ == "__main__":
    app.run(debug=True)
