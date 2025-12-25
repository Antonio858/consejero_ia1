# 🤖💙 Consejero IA Empático

Un asistente de inteligencia artificial diseñado para brindar apoyo emocional empático, con detección de crisis y manejo sensible de emociones delicadas como la depresión.

---

## 🎯 Características Principales

### 💙 Apoyo Emocional Empático
- **Validación emocional** automática según el estado del usuario
- **Contexto conversacional** que recuerda interacciones previas
- **Preguntas de seguimiento** para fomentar el diálogo
- **Respuestas personalizadas** basadas en patrones emocionales

### 🚨 Detección de Crisis
- **Sistema de alertas** para pensamientos suicidas y autolesión
- **Detección de riesgo en 3 niveles** (Alto, Medio, Bajo)
- **40+ palabras clave** de riesgo identificadas
- **Recursos de ayuda profesional** inmediatos

### 🧠 IA Dual Híbrida
- **Clasificador de emociones** (Bidirectional LSTM + GloVe)
  - Detecta: tristeza, depresión, miedo
- **Generador Seq2Seq** para respuestas contextuales
- **Base de datos** con 1,400+ respuestas empáticas curadas

### 📊 Monitoreo y Logging
- **Logs separados** para conversaciones, crisis y errores
- **Reportes diarios** automáticos con estadísticas
- **Rotación automática** de archivos de log
- **Registro de todas las alertas** de riesgo

### 🔒 Seguridad
- **Variables de entorno** para credenciales
- **Sesiones seguras** con Flask
- **Logging de errores** para auditoría

---

## 🆘 Líneas de Crisis Incluidas

El sistema proporciona automáticamente líneas de ayuda profesional:

- 🇲🇽 **México:** SAPTEL (55 5259 8121), Línea de la Vida (800 911 2000)
- 🇦🇷 **Argentina:** 135 o (011) 5275-1135 (24/7)
- 🇨🇴 **Colombia:** Línea 106 (24/7)
- 🇨🇱 **Chile:** Salud Responde (600 360 7777)
- 🇪🇸 **España:** Teléfono de la Esperanza (717 003 717)
- 🌎 **Internacional:** https://www.iasp.info/resources/Crisis_Centres/

---

## 🚀 Instalación Rápida

### 1. Requisitos Previos
- Python 3.8 o superior
- PostgreSQL 12+
- 4GB RAM mínimo

### 2. Clonar el repositorio
```bash
git clone <tu-repositorio>
cd consejero_ia1
```

### 3. Instalar dependencias
```bash
pip install -r requirements.txt
```

### 4. Configurar variables de entorno
```bash
# Copiar plantilla
cp .env.example .env

# Editar .env con tus credenciales
nano .env  # o usa tu editor favorito
```

Configuración mínima en `.env`:
```ini
DB_HOST=localhost
DB_NAME=consejero_ia
DB_USER=postgres
DB_PASSWORD=tu_contraseña_aqui
```

### 5. Configurar base de datos
```bash
# Opción 1: Importar el dump completo
psql -U postgres -d consejero_ia -f consejero_ia.sql

# Opción 2: Agregar columnas de riesgo (opcional)
psql -U postgres -d consejero_ia -c "
ALTER TABLE historial_conversaciones
ADD COLUMN nivel_riesgo VARCHAR(20) DEFAULT 'ninguno',
ADD COLUMN score_riesgo INTEGER DEFAULT 0;
"
```

### 6. Descargar embeddings GloVe
```bash
# Descargar glove.6B.100d.txt
wget http://nlp.stanford.edu/data/glove.6B.zip
unzip glove.6B.zip
mkdir glove
mv glove.6B.100d.txt glove/
```

### 7. Ejecutar la aplicación
```bash
python main.py
```

La aplicación estará disponible en: `http://localhost:5000`

---

## 📁 Estructura del Proyecto

```
consejero_ia1/
├── main.py                      # API Flask principal
├── Consejero.py                 # Lógica del consejero IA
├── detector_crisis.py           # ⚠️ Sistema de detección de crisis (NUEVO)
├── contexto_empatico.py         # 💙 Sistema de contexto y empatía (NUEVO)
├── logging_config.py            # 📊 Configuración de logs (NUEVO)
├── database.py                  # Conexión a PostgreSQL
├── config.py                    # Configuración general
├── Entrenamiento_ia.py          # Entrenamiento del clasificador
├── seq2seq.py                   # Entrenamiento Seq2Seq
├── Tokenizacion.py              # Preprocesamiento de datos
├── embeddings.py                # Carga de embeddings
├── bd_nueva.py                  # Setup de base de datos
├── poblar bd.py                 # Población de respuestas
├── .env                         # Variables de entorno (NO versionar)
├── .env.example                 # Plantilla de configuración
├── .gitignore                   # Archivos ignorados
├── requirements.txt             # Dependencias Python
├── MEJORAS_IMPLEMENTADAS.md     # Documentación detallada de mejoras
├── README.md                    # Este archivo
├── modelo_clasificador_emociones.h5
├── modelo_generador_seq2seq.weights.h5
├── tokenizer.pkl
├── tokenizer_experiencias.pkl
└── logs/                        # Directorio de logs (auto-creado)
    ├── consejero_app.log
    ├── conversaciones.log
    ├── crisis_alerts.log
    └── errores.log
```

---

## 🎮 Uso de la API

### Endpoint Principal: `/respuesta`

**Request:**
```bash
curl -X POST http://localhost:5000/respuesta \
  -H "Content-Type: application/json" \
  -d '{"texto": "Me siento muy triste y sin esperanza"}'
```

**Response:**
```json
{
  "respuesta": "Es completamente válido sentirse triste...\n\nEntiendo que estés pasando por esto...\n\n¿Quieres contarme más sobre lo que te está haciendo sentir así?",
  "emocion": "depresión",
  "alerta_crisis": true,
  "nivel_riesgo": "medio"
}
```

### Otros Endpoints:

**Obtener poema motivacional:**
```bash
curl http://localhost:5000/poema
```

**Ver historial:**
```bash
curl http://localhost:5000/historial
```

---

## 🔧 Configuración Avanzada

### Ajustar Parámetros del Modelo

Editar `.env`:
```ini
MAX_SEQ_LEN=100        # Longitud máxima de secuencia
NUM_WORDS=5000         # Tamaño del vocabulario
EMBED_DIM=100          # Dimensión de embeddings
LSTM_UNITS=128         # Unidades LSTM
```

### Configurar Contexto Empático

Editar `contexto_empatico.py`:
```python
MAX_MENSAJES_CONTEXTO = 5      # Mensajes a recordar
TIEMPO_EXPIRACION_SESION = 3600  # Segundos (1 hora)
```

### Personalizar Detección de Crisis

Editar `detector_crisis.py`:
```python
# Agregar nuevas palabras clave
PALABRAS_RIESGO_ALTO.append('nueva_palabra')

# Ajustar umbrales de scoring
# score >= 40 → Alto
# score >= 20 → Medio
# score >= 10 → Bajo
```

---

## 📊 Monitoreo y Reportes

### Ver Logs en Tiempo Real
```bash
# Conversaciones generales
tail -f logs/conversaciones.log

# Alertas de crisis (IMPORTANTE)
tail -f logs/crisis_alerts.log

# Errores del sistema
tail -f logs/errores.log
```

### Generar Reporte Diario
```bash
python -c "from logging_config import generar_reporte_diario; generar_reporte_diario()"
```

Esto genera un reporte en `logs/reporte_YYYY-MM-DD.txt` con:
- Total de conversaciones
- Distribución de emociones
- Número de alertas por nivel
- Tasa de alertas

---

## 🧪 Testing

### Probar Detector de Crisis
```bash
python detector_crisis.py
```

### Probar Contexto Empático
```bash
python contexto_empatico.py
```

### Probar Sistema de Logging
```bash
python logging_config.py
```

---

## ⚠️ Advertencias Importantes

### Limitaciones del Sistema

❌ **Este sistema NO:**
- Reemplaza atención profesional de salud mental
- Diagnostica condiciones médicas
- Es supervisado por psicólogos en tiempo real
- Garantiza precisión 100% en detección de crisis

✅ **Este sistema SÍ:**
- Proporciona apoyo emocional empático
- Detecta señales de riesgo y deriva a profesionales
- Registra conversaciones para supervisión posterior
- Ofrece recursos de ayuda inmediata

### Responsabilidades del Operador

Si implementas este sistema:

1. **Monitorea regularmente** `crisis_alerts.log`
2. **Establece protocolo** de escalación a profesionales
3. **Revisa reportes diarios** para identificar patrones
4. **Mantén actualizadas** las líneas de crisis locales
5. **Incluye disclaimers** visibles para usuarios
6. **Cumple con regulaciones** de privacidad (GDPR, HIPAA)
7. **NO uses en producción** sin supervisión profesional

---

## 🔐 Seguridad y Privacidad

### Mejores Prácticas

1. **Nunca versionar** el archivo `.env`:
   ```bash
   # Ya incluido en .gitignore
   .env
   ```

2. **Usar HTTPS** en producción:
   ```python
   # Usar gunicorn con certificados SSL
   gunicorn --certfile cert.pem --keyfile key.pem main:app
   ```

3. **Sanitizar logs** antes de compartir:
   - No incluir información personal identificable
   - Anonimizar IPs y sesiones

4. **Rotar contraseñas** periódicamente

5. **Limitar acceso** a logs de crisis

---

## 📈 Mejoras Futuras Sugeridas

1. **Ampliar emociones detectadas:**
   - Ansiedad, ira, soledad, desesperanza
   - Reentrenar clasificador con más categorías

2. **Persistencia de sesiones:**
   - Redis para sesiones distribuidas
   - Base de datos para contexto a largo plazo

3. **Integración con mensajería:**
   - WhatsApp Business API
   - Telegram Bot
   - SMS para crisis

4. **Dashboard administrativo:**
   - Panel web para supervisores
   - Visualización de estadísticas
   - Alertas en tiempo real

5. **Escalación automática:**
   - Notificar a humanos en crisis nivel alto
   - Integración con servicios de emergencia

6. **Modelos más avanzados:**
   - BERT/RoBERTa multilingüe
   - GPT para generación más natural
   - Fine-tuning en conversaciones terapéuticas

7. **Multilingüe:**
   - Soporte para inglés, portugués
   - Adaptación cultural por región

---

## 📞 Soporte y Contribuciones

### Reportar Bugs
Abre un issue en el repositorio con:
- Descripción del problema
- Pasos para reproducir
- Logs relevantes (sin información sensible)

### Contribuir
Pull requests son bienvenidos. Por favor:
1. Fork el proyecto
2. Crea una rama (`git checkout -b feature/nueva-caracteristica`)
3. Commit cambios (`git commit -m 'Agregar nueva característica'`)
4. Push a la rama (`git push origin feature/nueva-caracteristica`)
5. Abre un Pull Request

---

## 📄 Licencia

[Especificar tu licencia aquí - MIT, GPL, etc.]

---

## 🙏 Agradecimientos

- **GloVe** por embeddings preentrenados
- **TensorFlow/Keras** por el framework de deep learning
- **Flask** por el framework web
- **Hugging Face** por datasets de entrenamiento
- **Líneas de crisis** por su invaluable labor

---

## ⚕️ Disclaimer Médico

> **IMPORTANTE:** Este sistema es una herramienta de apoyo emocional y NO sustituye la atención profesional de salud mental. Si estás experimentando una crisis, pensamientos suicidas, o cualquier emergencia médica, contacta inmediatamente a servicios de emergencia (911) o líneas de crisis especializadas.
>
> Los creadores y operadores de este sistema no son responsables por el uso inadecuado o las consecuencias derivadas de su implementación sin supervisión profesional adecuada.

---

**Desarrollado con ❤️ para ayudar a personas en momentos difíciles.**

Para información detallada sobre las mejoras implementadas, consulta: [MEJORAS_IMPLEMENTADAS.md](MEJORAS_IMPLEMENTADAS.md)
