from flask import Flask, request, jsonify, render_template
from flask_cors import CORS
from database import obtener_poema, guardar_historial, obtener_historial
from Consejero import responder_a_usuario
from Consejero import modelo_clasificador, tokenizer_clasificador, etiquetas
import numpy as np

app = Flask(__name__)
CORS(app)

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

        # Clasificar emoción desde aquí
        secuencia = tokenizer_clasificador.texts_to_sequences([texto_usuario.lower()])
        secuencia_padded = np.array(secuencia)
        prediccion = modelo_clasificador.predict(secuencia_padded)
        emocion = etiquetas[np.argmax(prediccion)]

        # Obtener respuesta
        respuesta = responder_a_usuario(texto_usuario)

        # Guardar en historial
        guardar_historial(texto_usuario, emocion, respuesta)

        return jsonify({"respuesta": respuesta, "emocion": emocion})
    
    except Exception as e:
        import traceback
        traceback.print_exc()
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
