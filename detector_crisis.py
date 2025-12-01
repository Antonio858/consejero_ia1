# -*- coding: utf-8 -*-
"""
Detector de Crisis y Manejo de Situaciones de Riesgo
Identifica conversaciones que requieren atención profesional inmediata
"""

import re
from typing import Dict, Tuple

# Palabras clave de alto riesgo - Pensamientos suicidas
PALABRAS_RIESGO_ALTO = [
    'suicidio', 'suicidarme', 'matarme', 'quitarme la vida',
    'terminar con todo', 'acabar con mi vida', 'no quiero vivir',
    'quiero morir', 'mejor muerto', 'mejor muerta',
    'desaparecer para siempre', 'no vale la pena vivir',
    'plan para terminar', 'ya no aguanto más'
]

# Palabras de riesgo medio - Autolesión y desesperanza
PALABRAS_RIESGO_MEDIO = [
    'cortarme', 'lastimarme', 'hacerme daño', 'autolesión',
    'no hay salida', 'sin esperanza', 'todo está perdido',
    'nadie me extrañaría', 'soy una carga', 'estoy solo',
    'completamente solo', 'totalmente sola',
    'desesperado', 'desesperada', 'sin sentido'
]

# Palabras de seguimiento - Depresión severa
PALABRAS_SEGUIMIENTO = [
    'deprimido', 'deprimida', 'vacío', 'vacía',
    'sin energía', 'no puedo más', 'agotado', 'agotada',
    'inútil', 'fracaso', 'fracasado', 'fracasada',
    'culpable', 'vergüenza', 'insoportable'
]

# Líneas de ayuda por país (América Latina y España)
LINEAS_AYUDA = {
    'mexico': {
        'nombre': 'SAPTEL (Sistema Nacional de Apoyo Psicológico)',
        'telefono': '55 5259 8121',
        'horario': '24 horas, 7 días',
        'whatsapp': '55 4171 1087'
    },
    'mexico_2': {
        'nombre': 'Línea de la Vida',
        'telefono': '800 911 2000',
        'horario': '24 horas, 7 días'
    },
    'argentina': {
        'nombre': 'Centro de Asistencia al Suicida',
        'telefono': '135 (desde Buenos Aires)',
        'telefono_alt': '(011) 5275-1135',
        'horario': '24 horas, 7 días'
    },
    'colombia': {
        'nombre': 'Línea 106 - Línea de la Vida',
        'telefono': '106',
        'horario': '24 horas, 7 días'
    },
    'chile': {
        'nombre': 'Salud Responde',
        'telefono': '600 360 7777',
        'horario': '24 horas, 7 días'
    },
    'españa': {
        'nombre': 'Teléfono de la Esperanza',
        'telefono': '717 003 717',
        'horario': '24 horas, 7 días'
    },
    'internacional': {
        'nombre': 'International Association for Suicide Prevention',
        'website': 'https://www.iasp.info/resources/Crisis_Centres/'
    }
}


def detectar_nivel_riesgo(texto: str) -> Tuple[str, int]:
    """
    Detecta el nivel de riesgo en el texto del usuario

    Args:
        texto: Mensaje del usuario

    Returns:
        Tuple con (nivel_riesgo, score)
        nivel_riesgo: 'alto', 'medio', 'bajo', 'ninguno'
        score: puntuación de riesgo (0-100)
    """
    texto_lower = texto.lower()
    score = 0
    nivel = 'ninguno'

    # Detectar riesgo alto
    for palabra in PALABRAS_RIESGO_ALTO:
        if re.search(r'\b' + re.escape(palabra) + r'\b', texto_lower):
            score += 40

    # Detectar riesgo medio
    for palabra in PALABRAS_RIESGO_MEDIO:
        if re.search(r'\b' + re.escape(palabra) + r'\b', texto_lower):
            score += 20

    # Detectar palabras de seguimiento
    for palabra in PALABRAS_SEGUIMIENTO:
        if re.search(r'\b' + re.escape(palabra) + r'\b', texto_lower):
            score += 10

    # Determinar nivel según score
    if score >= 40:
        nivel = 'alto'
    elif score >= 20:
        nivel = 'medio'
    elif score >= 10:
        nivel = 'bajo'

    return nivel, min(score, 100)


def generar_mensaje_crisis(nivel: str) -> str:
    """
    Genera un mensaje apropiado según el nivel de crisis

    Args:
        nivel: 'alto', 'medio', 'bajo'

    Returns:
        Mensaje de crisis con recursos de ayuda
    """
    if nivel == 'alto':
        mensaje = """
⚠️ **IMPORTANTE - NECESITAS AYUDA PROFESIONAL INMEDIATA** ⚠️

Noto que estás pasando por un momento muy difícil y puede que estés considerando hacerte daño.
Por favor, recuerda que NO ESTÁS SOLO/A y hay personas capacitadas listas para ayudarte AHORA MISMO.

🆘 **LÍNEAS DE CRISIS - LLAMA AHORA** 🆘

🇲🇽 **México:**
   • SAPTEL: 55 5259 8121 (24/7)
   • WhatsApp SAPTEL: 55 4171 1087
   • Línea de la Vida: 800 911 2000 (24/7)

🇦🇷 **Argentina:**
   • Centro de Asistencia al Suicida: 135 o (011) 5275-1135 (24/7)

🇨🇴 **Colombia:**
   • Línea 106: 106 (24/7)

🇨🇱 **Chile:**
   • Salud Responde: 600 360 7777 (24/7)

🇪🇸 **España:**
   • Teléfono de la Esperanza: 717 003 717 (24/7)

🌎 **Otros países:**
   • Lista internacional: https://www.iasp.info/resources/Crisis_Centres/

💙 No tienes que enfrentar esto solo/a. Estas líneas están atendidas por profesionales que QUIEREN ayudarte.
Por favor, llama ahora. Tu vida tiene valor.
"""

    elif nivel == 'medio':
        mensaje = """
⚠️ **Necesitas apoyo profesional**

Percibo que estás atravesando momentos muy difíciles. Es importante que hables con alguien capacitado:

📞 **Recursos de Apoyo Inmediato:**

🇲🇽 México:
   • SAPTEL: 55 5259 8121 o WhatsApp: 55 4171 1087
   • Línea de la Vida: 800 911 2000

🇦🇷 Argentina: 135 o (011) 5275-1135
🇨🇴 Colombia: 106
🇨🇱 Chile: 600 360 7777
🇪🇸 España: 717 003 717

Estas líneas son gratuitas, confidenciales y están disponibles 24/7.
No estás solo/a. Hay personas que quieren y pueden ayudarte.
"""

    elif nivel == 'bajo':
        mensaje = """
💙 **Recuerda que no estás solo/a**

Si en algún momento sientes que necesitas hablar con alguien:

📞 **Líneas de Apoyo Emocional:**
🇲🇽 México: SAPTEL 55 5259 8121 (24/7)
🇦🇷 Argentina: 135 | 🇨🇴 Colombia: 106
🇨🇱 Chile: 600 360 7777 | 🇪🇸 España: 717 003 717

También considera buscar apoyo de un profesional de salud mental.
"""

    else:
        mensaje = ""

    return mensaje


def registrar_alerta_crisis(texto_usuario: str, nivel: str, score: int):
    """
    Registra alertas de crisis en un log para seguimiento
    (En producción, esto debería notificar a supervisores o sistemas de alerta)
    """
    import logging
    from datetime import datetime

    # Configurar logging específico para crisis
    crisis_logger = logging.getLogger('crisis')
    crisis_logger.setLevel(logging.WARNING)

    # Crear handler si no existe
    if not crisis_logger.handlers:
        handler = logging.FileHandler('crisis_alerts.log', encoding='utf-8')
        formatter = logging.Formatter(
            '%(asctime)s - NIVEL: %(levelname)s - SCORE: %(message)s'
        )
        handler.setFormatter(formatter)
        crisis_logger.addHandler(handler)

    # Registrar según nivel
    if nivel == 'alto':
        crisis_logger.critical(f"{score} - ALTO RIESGO - Texto: {texto_usuario[:100]}...")
    elif nivel == 'medio':
        crisis_logger.error(f"{score} - RIESGO MEDIO - Texto: {texto_usuario[:100]}...")
    elif nivel == 'bajo':
        crisis_logger.warning(f"{score} - Seguimiento - Texto: {texto_usuario[:100]}...")


def verificar_y_responder_crisis(texto_usuario: str) -> Dict:
    """
    Función principal que verifica crisis y retorna información completa

    Args:
        texto_usuario: Mensaje del usuario

    Returns:
        Dict con: {
            'hay_crisis': bool,
            'nivel': str,
            'score': int,
            'mensaje': str
        }
    """
    nivel, score = detectar_nivel_riesgo(texto_usuario)
    hay_crisis = nivel in ['alto', 'medio', 'bajo']

    mensaje = ""
    if hay_crisis:
        mensaje = generar_mensaje_crisis(nivel)
        registrar_alerta_crisis(texto_usuario, nivel, score)

    return {
        'hay_crisis': hay_crisis,
        'nivel': nivel,
        'score': score,
        'mensaje': mensaje
    }


# Función para testing
if __name__ == "__main__":
    # Pruebas del detector
    textos_prueba = [
        "Hola, me siento un poco triste hoy",
        "Estoy muy deprimido y sin energía",
        "No veo salida, quiero terminar con todo esto",
        "Tengo un plan para matarme, ya no aguanto más"
    ]

    print("=== PRUEBAS DEL DETECTOR DE CRISIS ===\n")
    for texto in textos_prueba:
        resultado = verificar_y_responder_crisis(texto)
        print(f"Texto: {texto}")
        print(f"Nivel: {resultado['nivel']} (Score: {resultado['score']})")
        print(f"Crisis: {'SÍ' if resultado['hay_crisis'] else 'NO'}")
        if resultado['mensaje']:
            print(f"Mensaje:\n{resultado['mensaje'][:200]}...")
        print("-" * 80)
