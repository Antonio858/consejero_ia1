# -*- coding: utf-8 -*-
"""
Sistema de Contexto Empático
Maneja la memoria conversacional para respuestas más personalizadas y empáticas
"""

from datetime import datetime, timedelta
from typing import List, Dict, Optional
import json

# Almacenamiento en memoria de sesiones activas
# En producción, esto debería estar en Redis o base de datos
sesiones_activas = {}

# Configuración
MAX_MENSAJES_CONTEXTO = 5  # Últimos 5 mensajes
TIEMPO_EXPIRACION_SESION = 3600  # 1 hora en segundos


class ContextoConversacional:
    """Maneja el contexto de una conversación individual"""

    def __init__(self, sesion_id: str):
        self.sesion_id = sesion_id
        self.mensajes = []
        self.emociones_detectadas = []
        self.temas_recurrentes = {}
        self.ultima_actualizacion = datetime.now()

    def agregar_interaccion(self, texto_usuario: str, emocion: str, respuesta: str):
        """Agrega una nueva interacción al contexto"""
        interaccion = {
            'timestamp': datetime.now().isoformat(),
            'texto_usuario': texto_usuario,
            'emocion': emocion,
            'respuesta': respuesta
        }

        self.mensajes.append(interaccion)
        self.emociones_detectadas.append(emocion)
        self.ultima_actualizacion = datetime.now()

        # Mantener solo los últimos N mensajes
        if len(self.mensajes) > MAX_MENSAJES_CONTEXTO:
            self.mensajes.pop(0)
            self.emociones_detectadas.pop(0)

        # Analizar temas recurrentes
        self._analizar_temas(texto_usuario)

    def _analizar_temas(self, texto: str):
        """Identifica temas recurrentes en la conversación"""
        temas = {
            'trabajo': ['trabajo', 'jefe', 'empleo', 'laboral', 'oficina', 'compañeros'],
            'familia': ['familia', 'padres', 'hermanos', 'madre', 'padre', 'hijos'],
            'relaciones': ['pareja', 'novio', 'novia', 'esposo', 'esposa', 'relación'],
            'soledad': ['solo', 'sola', 'soledad', 'aislado', 'aislada', 'nadie'],
            'ansiedad': ['ansiedad', 'nervioso', 'nerviosa', 'preocupado', 'preocupada'],
            'autoestima': ['inútil', 'fracaso', 'no valgo', 'insuficiente', 'no sirvo']
        }

        texto_lower = texto.lower()
        for tema, palabras_clave in temas.items():
            if any(palabra in texto_lower for palabra in palabras_clave):
                self.temas_recurrentes[tema] = self.temas_recurrentes.get(tema, 0) + 1

    def obtener_emocion_predominante(self) -> Optional[str]:
        """Retorna la emoción que más se ha detectado"""
        if not self.emociones_detectadas:
            return None

        from collections import Counter
        conteo = Counter(self.emociones_detectadas)
        return conteo.most_common(1)[0][0]

    def obtener_tema_principal(self) -> Optional[str]:
        """Retorna el tema del que más ha hablado el usuario"""
        if not self.temas_recurrentes:
            return None

        return max(self.temas_recurrentes, key=self.temas_recurrentes.get)

    def generar_resumen_contexto(self) -> str:
        """Genera un resumen textual del contexto para usarse en respuestas"""
        if not self.mensajes:
            return ""

        num_interacciones = len(self.mensajes)
        emocion_predominante = self.obtener_emocion_predominante()
        tema_principal = self.obtener_tema_principal()

        resumen = f"Contexto: {num_interacciones} interacciones. "

        if emocion_predominante:
            resumen += f"Emoción predominante: {emocion_predominante}. "

        if tema_principal:
            resumen += f"Tema principal: {tema_principal}."

        return resumen

    def obtener_ultimos_mensajes(self, n: int = 3) -> List[Dict]:
        """Retorna los últimos N mensajes"""
        return self.mensajes[-n:] if len(self.mensajes) >= n else self.mensajes

    def ha_expirado(self) -> bool:
        """Verifica si la sesión ha expirado"""
        tiempo_inactivo = (datetime.now() - self.ultima_actualizacion).total_seconds()
        return tiempo_inactivo > TIEMPO_EXPIRACION_SESION


def obtener_o_crear_sesion(sesion_id: str) -> ContextoConversacional:
    """
    Obtiene una sesión existente o crea una nueva

    Args:
        sesion_id: Identificador único de la sesión (puede ser IP, user_id, etc.)

    Returns:
        ContextoConversacional
    """
    # Limpiar sesiones expiradas
    sesiones_expiradas = [
        sid for sid, ctx in sesiones_activas.items()
        if ctx.ha_expirado()
    ]
    for sid in sesiones_expiradas:
        del sesiones_activas[sid]

    # Obtener o crear sesión
    if sesion_id not in sesiones_activas:
        sesiones_activas[sesion_id] = ContextoConversacional(sesion_id)

    return sesiones_activas[sesion_id]


def generar_respuesta_contextual(
    texto_usuario: str,
    emocion: str,
    respuesta_base: str,
    sesion_id: str
) -> str:
    """
    Mejora la respuesta base con contexto conversacional para mayor empatía

    Args:
        texto_usuario: Mensaje actual del usuario
        emocion: Emoción detectada
        respuesta_base: Respuesta generada por el sistema base
        sesion_id: ID de la sesión

    Returns:
        Respuesta mejorada con contexto
    """
    contexto = obtener_o_crear_sesion(sesion_id)
    ultimos_mensajes = contexto.obtener_ultimos_mensajes(3)

    respuesta_mejorada = respuesta_base

    # Si hay contexto previo, agregar seguimiento empático
    if len(ultimos_mensajes) > 0:
        # Detectar si es la primera vez que menciona algo nuevo
        tema_actual = contexto.obtener_tema_principal()

        if len(ultimos_mensajes) >= 2:
            # Agregar continuidad conversacional
            frases_continuidad = [
                "Veo que sigues pasando por momentos difíciles. ",
                "He notado que esto te ha estado afectando. ",
                "Estoy aquí escuchándote. ",
                "Gracias por seguir compartiendo conmigo. "
            ]

            # Seleccionar frase según emoción predominante
            emocion_predominante = contexto.obtener_emocion_predominante()

            if emocion_predominante == 'depresión' and emocion == 'depresión':
                respuesta_mejorada = "Noto que la tristeza ha estado muy presente. " + respuesta_mejorada
            elif emocion_predominante == 'miedo' and emocion == 'miedo':
                respuesta_mejorada = "Entiendo que la preocupación sigue ahí. " + respuesta_mejorada

    # Agregar la interacción al contexto
    contexto.agregar_interaccion(texto_usuario, emocion, respuesta_mejorada)

    return respuesta_mejorada


def agregar_validacion_emocional(texto_usuario: str, emocion: str) -> str:
    """
    Genera frases de validación emocional específicas

    Args:
        texto_usuario: Mensaje del usuario
        emocion: Emoción detectada

    Returns:
        Frase de validación empática
    """
    validaciones = {
        'tristeza': [
            "Es completamente válido sentirse triste.",
            "Está bien no estar bien todo el tiempo.",
            "Tu tristeza es real y merece ser escuchada.",
            "Permitirte sentir tristeza es un acto de valentía."
        ],
        'depresión': [
            "Lo que estás sintiendo es muy real y muy difícil.",
            "No estás exagerando, la depresión es una lucha real.",
            "Es increíblemente valiente que estés buscando apoyo.",
            "Tus sentimientos son válidos, y no estás solo/a en esto."
        ],
        'miedo': [
            "Es natural sentir miedo ante la incertidumbre.",
            "Tus preocupaciones son válidas y comprensibles.",
            "El miedo es una respuesta humana y válida.",
            "Está bien sentir miedo, es parte de ser humano."
        ]
    }

    import random
    return random.choice(validaciones.get(emocion, ["Te escucho y estoy aquí para apoyarte."]))


def generar_pregunta_seguimiento(emocion: str, tema: Optional[str] = None) -> str:
    """
    Genera preguntas de seguimiento empáticas para fomentar el diálogo

    Args:
        emocion: Emoción detectada
        tema: Tema identificado (opcional)

    Returns:
        Pregunta de seguimiento
    """
    preguntas = {
        'tristeza': [
            "¿Quieres contarme más sobre lo que te está haciendo sentir así?",
            "¿Desde cuándo te has estado sintiendo de esta manera?",
            "¿Hay algo específico que desencadenó estos sentimientos?"
        ],
        'depresión': [
            "¿Has podido hablar con alguien cercano sobre cómo te sientes?",
            "¿Qué cosas te han ayudado en el pasado cuando te has sentido así?",
            "¿Hay algún momento del día en que te sientas un poco mejor?"
        ],
        'miedo': [
            "¿Qué es lo que más te preocupa en este momento?",
            "¿Hay algo que te ayude a sentirte más seguro/a?",
            "¿Has experimentado algo similar antes?"
        ]
    }

    import random
    return random.choice(preguntas.get(emocion, ["¿Cómo puedo apoyarte mejor?"]))


# Para testing y demostración
if __name__ == "__main__":
    print("=== PRUEBA DE CONTEXTO EMPÁTICO ===\n")

    # Simular una conversación
    sesion_id = "usuario_123"

    mensajes_prueba = [
        ("Me siento muy triste hoy", "tristeza"),
        ("No puedo dejar de pensar en mi trabajo", "tristeza"),
        ("Mi jefe es muy exigente y me siento mal", "depresión"),
    ]

    for texto, emocion in mensajes_prueba:
        ctx = obtener_o_crear_sesion(sesion_id)
        respuesta_base = "Entiendo que estés pasando por esto."

        respuesta_mejorada = generar_respuesta_contextual(
            texto, emocion, respuesta_base, sesion_id
        )

        validacion = agregar_validacion_emocional(texto, emocion)
        pregunta = generar_pregunta_seguimiento(emocion)

        print(f"Usuario: {texto}")
        print(f"Emoción: {emocion}")
        print(f"Respuesta: {respuesta_mejorada}")
        print(f"Validación: {validacion}")
        print(f"Pregunta: {pregunta}")
        print(f"Tema principal: {ctx.obtener_tema_principal()}")
        print("-" * 80)
