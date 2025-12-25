# -*- coding: utf-8 -*-
"""
Configuración de Logging para el Consejero IA
Monitorea conversaciones, errores y alertas de crisis
"""

import logging
import os
from datetime import datetime
from logging.handlers import RotatingFileHandler, TimedRotatingFileHandler

# Crear directorio de logs si no existe
LOGS_DIR = 'logs'
if not os.path.exists(LOGS_DIR):
    os.makedirs(LOGS_DIR)


def configurar_logger(nombre: str, archivo: str, nivel=logging.INFO,
                     max_bytes=10*1024*1024, backup_count=5):
    """
    Configura un logger con rotación de archivos

    Args:
        nombre: Nombre del logger
        archivo: Nombre del archivo de log
        nivel: Nivel de logging (INFO, WARNING, ERROR, etc.)
        max_bytes: Tamaño máximo del archivo antes de rotar (10MB por defecto)
        backup_count: Número de archivos de backup a mantener

    Returns:
        Logger configurado
    """
    logger = logging.getLogger(nombre)
    logger.setLevel(nivel)

    # Evitar duplicar handlers
    if logger.handlers:
        return logger

    # Formato detallado para logs
    formato = logging.Formatter(
        '%(asctime)s - %(name)s - %(levelname)s - %(message)s',
        datefmt='%Y-%m-%d %H:%M:%S'
    )

    # Handler con rotación por tamaño
    archivo_path = os.path.join(LOGS_DIR, archivo)
    handler = RotatingFileHandler(
        archivo_path,
        maxBytes=max_bytes,
        backupCount=backup_count,
        encoding='utf-8'
    )
    handler.setFormatter(formato)
    logger.addHandler(handler)

    # También log a consola para desarrollo
    console_handler = logging.StreamHandler()
    console_handler.setFormatter(formato)
    logger.addHandler(console_handler)

    return logger


# Configurar loggers específicos
logger_app = configurar_logger('consejero_app', 'consejero_app.log', logging.INFO)
logger_crisis = configurar_logger('crisis', 'crisis_alerts.log', logging.WARNING)
logger_conversaciones = configurar_logger('conversaciones', 'conversaciones.log', logging.INFO)
logger_errores = configurar_logger('errores', 'errores.log', logging.ERROR)


def log_conversacion(sesion_id: str, texto_usuario: str, emocion: str,
                    respuesta: str, nivel_riesgo: str = 'ninguno'):
    """
    Registra una conversación completa

    Args:
        sesion_id: ID de la sesión
        texto_usuario: Texto del usuario
        emocion: Emoción detectada
        respuesta: Respuesta del consejero
        nivel_riesgo: Nivel de riesgo detectado
    """
    # Truncar textos largos para el log
    texto_truncado = texto_usuario[:200] if len(texto_usuario) > 200 else texto_usuario
    respuesta_truncada = respuesta[:200] if len(respuesta) > 200 else respuesta

    mensaje = (
        f"SESION: {sesion_id} | "
        f"EMOCION: {emocion} | "
        f"RIESGO: {nivel_riesgo} | "
        f"USUARIO: {texto_truncado} | "
        f"RESPUESTA: {respuesta_truncada}"
    )

    logger_conversaciones.info(mensaje)

    # Si hay riesgo, también logear en crisis
    if nivel_riesgo in ['alto', 'medio', 'bajo']:
        log_alerta_crisis(sesion_id, texto_usuario, nivel_riesgo, emocion)


def log_alerta_crisis(sesion_id: str, texto_usuario: str, nivel: str, emocion: str):
    """
    Registra una alerta de crisis

    Args:
        sesion_id: ID de la sesión
        texto_usuario: Texto del usuario
        nivel: Nivel de riesgo
        emocion: Emoción detectada
    """
    mensaje = (
        f"⚠️ ALERTA {nivel.upper()} | "
        f"SESION: {sesion_id} | "
        f"EMOCION: {emocion} | "
        f"TEXTO: {texto_usuario[:150]}"
    )

    if nivel == 'alto':
        logger_crisis.critical(mensaje)
    elif nivel == 'medio':
        logger_crisis.error(mensaje)
    else:
        logger_crisis.warning(mensaje)


def log_error(contexto: str, error: Exception, sesion_id: str = None):
    """
    Registra un error del sistema

    Args:
        contexto: Contexto donde ocurrió el error
        error: Excepción capturada
        sesion_id: ID de sesión (opcional)
    """
    import traceback

    mensaje = f"CONTEXTO: {contexto}"
    if sesion_id:
        mensaje += f" | SESION: {sesion_id}"

    mensaje += f" | ERROR: {str(error)}"

    logger_errores.error(mensaje)
    logger_errores.error(f"TRACEBACK:\n{traceback.format_exc()}")


def log_inicio_app():
    """Registra el inicio de la aplicación"""
    logger_app.info("="*80)
    logger_app.info("🚀 CONSEJERO IA INICIADO")
    logger_app.info(f"📅 Fecha: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    logger_app.info("="*80)


def log_prediccion_modelo(texto: str, emocion: str, confianza: float):
    """
    Registra predicciones del modelo para análisis

    Args:
        texto: Texto analizado
        emocion: Emoción predicha
        confianza: Nivel de confianza de la predicción (0-1)
    """
    mensaje = (
        f"PREDICCION: {emocion} | "
        f"CONFIANZA: {confianza:.2%} | "
        f"TEXTO: {texto[:100]}"
    )
    logger_app.debug(mensaje)


def generar_reporte_diario():
    """
    Genera un reporte diario de las conversaciones y alertas
    (Puede ser llamado por un cron job)
    """
    from collections import Counter
    import re

    fecha_hoy = datetime.now().strftime('%Y-%m-%d')
    archivo_reporte = os.path.join(LOGS_DIR, f'reporte_{fecha_hoy}.txt')

    try:
        # Leer logs del día
        archivo_conversaciones = os.path.join(LOGS_DIR, 'conversaciones.log')
        archivo_crisis = os.path.join(LOGS_DIR, 'crisis_alerts.log')

        emociones = []
        niveles_riesgo = []
        total_conversaciones = 0

        # Analizar conversaciones
        if os.path.exists(archivo_conversaciones):
            with open(archivo_conversaciones, 'r', encoding='utf-8') as f:
                for linea in f:
                    if fecha_hoy in linea:
                        total_conversaciones += 1
                        # Extraer emoción
                        match_emocion = re.search(r'EMOCION: (\w+)', linea)
                        if match_emocion:
                            emociones.append(match_emocion.group(1))
                        # Extraer riesgo
                        match_riesgo = re.search(r'RIESGO: (\w+)', linea)
                        if match_riesgo:
                            niveles_riesgo.append(match_riesgo.group(1))

        # Contar alertas de crisis
        alertas_alto = 0
        alertas_medio = 0
        alertas_bajo = 0

        if os.path.exists(archivo_crisis):
            with open(archivo_crisis, 'r', encoding='utf-8') as f:
                for linea in f:
                    if fecha_hoy in linea:
                        if 'ALERTA ALTO' in linea:
                            alertas_alto += 1
                        elif 'ALERTA MEDIO' in linea:
                            alertas_medio += 1
                        elif 'ALERTA BAJO' in linea:
                            alertas_bajo += 1

        # Generar reporte
        with open(archivo_reporte, 'w', encoding='utf-8') as f:
            f.write("="*80 + "\n")
            f.write(f"REPORTE DIARIO DEL CONSEJERO IA - {fecha_hoy}\n")
            f.write("="*80 + "\n\n")

            f.write(f"📊 RESUMEN GENERAL\n")
            f.write(f"  Total de conversaciones: {total_conversaciones}\n\n")

            if emociones:
                f.write(f"😢 EMOCIONES DETECTADAS\n")
                conteo_emociones = Counter(emociones)
                for emocion, cantidad in conteo_emociones.most_common():
                    porcentaje = (cantidad / total_conversaciones) * 100
                    f.write(f"  {emocion}: {cantidad} ({porcentaje:.1f}%)\n")
                f.write("\n")

            f.write(f"⚠️ ALERTAS DE CRISIS\n")
            f.write(f"  🔴 Alto riesgo: {alertas_alto}\n")
            f.write(f"  🟠 Riesgo medio: {alertas_medio}\n")
            f.write(f"  🟡 Seguimiento: {alertas_bajo}\n")
            f.write(f"  📊 Total alertas: {alertas_alto + alertas_medio + alertas_bajo}\n\n")

            if total_conversaciones > 0:
                tasa_alertas = ((alertas_alto + alertas_medio + alertas_bajo) / total_conversaciones) * 100
                f.write(f"  Tasa de alertas: {tasa_alertas:.1f}%\n\n")

            f.write("="*80 + "\n")
            f.write(f"Reporte generado: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}\n")

        logger_app.info(f"📋 Reporte diario generado: {archivo_reporte}")
        return archivo_reporte

    except Exception as e:
        logger_errores.error(f"Error generando reporte diario: {e}")
        return None


# Configuración inicial al importar el módulo
if __name__ == "__main__":
    # Test del sistema de logging
    print("=== PRUEBA DEL SISTEMA DE LOGGING ===\n")

    log_inicio_app()
    log_conversacion("test_123", "Me siento muy triste", "tristeza", "Entiendo tu tristeza.")
    log_alerta_crisis("test_123", "Quiero terminar con todo", "alto", "depresión")
    log_prediccion_modelo("Me siento mal", "tristeza", 0.85)

    try:
        raise ValueError("Error de prueba")
    except Exception as e:
        log_error("Prueba de error", e, "test_123")

    print("\n✅ Logs generados en el directorio 'logs/'")
    print("Archivos creados:")
    for archivo in os.listdir(LOGS_DIR):
        print(f"  - {archivo}")
