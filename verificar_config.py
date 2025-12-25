#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Script de verificación de configuración
Prueba que el archivo .env está configurado correctamente
"""

import os
from dotenv import load_dotenv

# Cargar variables de entorno
load_dotenv()

print("=" * 80)
print("🔍 VERIFICACIÓN DE CONFIGURACIÓN DEL CONSEJERO IA")
print("=" * 80)

# 1. Verificar variables de entorno
print("\n✅ VARIABLES DE ENTORNO:")
print(f"  DB_HOST: {os.getenv('DB_HOST', '❌ NO CONFIGURADO')}")
print(f"  DB_NAME: {os.getenv('DB_NAME', '❌ NO CONFIGURADO')}")
print(f"  DB_USER: {os.getenv('DB_USER', '❌ NO CONFIGURADO')}")
print(f"  DB_PASSWORD: {'***' + os.getenv('DB_PASSWORD', '')[-4:] if os.getenv('DB_PASSWORD') else '❌ NO CONFIGURADO'}")
print(f"  GLOVE_PATH: {os.getenv('GLOVE_PATH', '❌ NO CONFIGURADO')}")

# 2. Verificar archivos necesarios
print("\n📁 ARCHIVOS REQUERIDOS:")
archivos_necesarios = [
    ('modelo_clasificador_emociones.h5', 'Modelo clasificador'),
    ('modelo_generador_seq2seq.weights.h5', 'Modelo generador Seq2Seq'),
    ('tokenizer.pkl', 'Tokenizer clasificador'),
    ('tokenizer_experiencias.pkl', 'Tokenizer experiencias'),
]

for archivo, descripcion in archivos_necesarios:
    existe = os.path.exists(archivo)
    estado = "✅" if existe else "❌"
    print(f"  {estado} {descripcion}: {archivo}")

# 3. Verificar GloVe embeddings
glove_path = os.getenv('GLOVE_PATH', './glove/glove.6B.100d.txt')
if os.path.exists(glove_path):
    print(f"  ✅ GloVe embeddings: {glove_path}")
else:
    print(f"  ⚠️  GloVe embeddings no encontrado: {glove_path}")
    print(f"      Descarga desde: http://nlp.stanford.edu/data/glove.6B.zip")

# 4. Verificar módulos nuevos
print("\n🆕 MÓDULOS NUEVOS:")
modulos_nuevos = [
    'detector_crisis.py',
    'contexto_empatico.py',
    'logging_config.py'
]

for modulo in modulos_nuevos:
    existe = os.path.exists(modulo)
    estado = "✅" if existe else "❌"
    print(f"  {estado} {modulo}")

# 5. Probar conexión a base de datos
print("\n🗄️  CONEXIÓN A BASE DE DATOS:")
try:
    import psycopg2
    conn = psycopg2.connect(
        host=os.getenv('DB_HOST'),
        database=os.getenv('DB_NAME'),
        user=os.getenv('DB_USER'),
        password=os.getenv('DB_PASSWORD')
    )
    cursor = conn.cursor()
    cursor.execute("SELECT version();")
    version = cursor.fetchone()
    print(f"  ✅ Conexión exitosa")
    print(f"  📊 PostgreSQL: {version[0].split(',')[0]}")

    # Verificar tablas
    cursor.execute("""
        SELECT table_name FROM information_schema.tables
        WHERE table_schema = 'public'
    """)
    tablas = cursor.fetchall()
    print(f"  📋 Tablas encontradas: {len(tablas)}")
    for tabla in tablas:
        print(f"      - {tabla[0]}")

    # Verificar si existen columnas de riesgo
    cursor.execute("""
        SELECT column_name FROM information_schema.columns
        WHERE table_name = 'historial_conversaciones'
        AND column_name IN ('nivel_riesgo', 'score_riesgo')
    """)
    columnas_riesgo = cursor.fetchall()
    if len(columnas_riesgo) == 2:
        print(f"  ✅ Columnas de riesgo configuradas")
    else:
        print(f"  ⚠️  Columnas de riesgo no encontradas (opcional)")
        print(f"      Para agregarlas ejecuta:")
        print(f"      ALTER TABLE historial_conversaciones")
        print(f"      ADD COLUMN nivel_riesgo VARCHAR(20) DEFAULT 'ninguno',")
        print(f"      ADD COLUMN score_riesgo INTEGER DEFAULT 0;")

    conn.close()

except Exception as e:
    print(f"  ❌ Error de conexión: {e}")
    print(f"  💡 Verifica que PostgreSQL esté corriendo y las credenciales en .env")

# 6. Probar importación de módulos
print("\n📦 IMPORTACIÓN DE MÓDULOS:")
try:
    from detector_crisis import verificar_y_responder_crisis
    print("  ✅ detector_crisis.py")
except Exception as e:
    print(f"  ❌ detector_crisis.py: {e}")

try:
    from contexto_empatico import generar_respuesta_contextual
    print("  ✅ contexto_empatico.py")
except Exception as e:
    print(f"  ❌ contexto_empatico.py: {e}")

try:
    from logging_config import log_inicio_app
    print("  ✅ logging_config.py")
except Exception as e:
    print(f"  ❌ logging_config.py: {e}")

# 7. Verificar directorio de logs
print("\n📊 DIRECTORIO DE LOGS:")
if os.path.exists('logs'):
    print("  ✅ Directorio 'logs/' creado")
    archivos_log = [f for f in os.listdir('logs') if f.endswith('.log')]
    if archivos_log:
        print(f"  📄 Archivos de log existentes: {len(archivos_log)}")
        for archivo in archivos_log:
            print(f"      - {archivo}")
else:
    print("  ℹ️  Directorio 'logs/' se creará al iniciar la app")

# Resumen final
print("\n" + "=" * 80)
print("🎯 RESUMEN:")
print("=" * 80)

if os.getenv('DB_PASSWORD'):
    print("✅ Configuración del .env completa")
else:
    print("❌ Falta configurar .env")

print("\n💡 PARA EJECUTAR LA APLICACIÓN:")
print("   python main.py")
print("\n💡 PARA PROBAR EL DETECTOR DE CRISIS:")
print("   python detector_crisis.py")
print("\n💡 PARA VER LOGS EN TIEMPO REAL:")
print("   tail -f logs/crisis_alerts.log")
print("\n" + "=" * 80)
