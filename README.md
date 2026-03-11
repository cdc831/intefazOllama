# Ollama Voice Interface

## 📝 Descripción del Proyecto

Ollama Voice Interface es una aplicación web interactiva que permite a los usuarios conversar con modelos de inteligencia artificial alojados localmente a través de **Ollama**. Como característica principal, la interfaz se conecta de manera **directa** al endpoint de Ollama sin requerir un backend intermedio (como Node.js). 
Los usuarios pueden comunicarse utilizando texto o voz (mediante reconocimiento de voz del navegador), y la IA responde con texto y audio sintetizado (Text-to-Speech) seleccionando entre diferentes voces disponibles en el sistema.

## ✨ Puntos Fuertes

* **Completamente Local (Frontend-only):** No hay necesidad de instalar servidores adicionales (como Node.js o Express). Toda la magia ocurre en el navegador, conectándose directamente a tu instancia local de Ollama.
* **Soporte de Voz Bidireccional:** Puedes usar tu micrófono para dictar tus mensajes y la interfaz leerá las respuestas generadas usando las voces de tu sistema operativo, con prioridad en español (México y España).
* **Diseño Moderno y Responsivo:** Cuenta con una interfaz muy cuidada, similar a las apps nativas modernas de chat, incluyendo soporte para modo claro y oscuro, y un indicador visual de grabación.
* **Privacidad Total:** Al usar Ollama local y la API de Web Speech (dependiendo del navegador), tus datos y conversaciones se mantienen privados.
* **Gestión de Chat:** Permite mantener el contexto, borrar el historial local o iniciar nuevas conversaciones de una manera muy sencilla.

## 🚀 Cómo Ejecutar en Local

Sigue estos sencillos pasos para probar la aplicación en tu entorno:

### 1. Iniciar Ollama (Importante)
Dado que el frontend (HTML/JS) se conectará directamente a Ollama alojado en un puerto diferente, necesitas arrancar Ollama permitiendo **CORS** (Cross-Origin Resource Sharing).

Abre una ventana de terminal y ejecuta el siguiente comando:

**En Windows (CMD/PowerShell):**
```bash
set OLLAMA_ORIGINS="*" && ollama serve
```

**En Linux/Mac:**
```bash
OLLAMA_ORIGINS="*" ollama serve
```

*Nota: Asegúrate de tener al menos un modelo descargado en Ollama (por ejemplo, ejecutando `ollama pull llama3` o el modelo que prefieras).*

### 2. Iniciar el Frontend
En otra ventana de terminal, dirígete a la carpeta de este proyecto y ejecuta el archivo por lotes (`.bat`) incluido que levantará un pequeño servidor HTTP de Python:

```bash
start.bat
```
*(Si estás en otro SO y no usas el `.bat`, simplemente ejecuta `python -m http.server 8080` en la carpeta).*

### 3. Abre la Interfaz
Abre tu navegador web favorito y dirígete a la siguiente dirección:

```
http://localhost:8080
```

¡Listo! Ya puedes empezar a chatear.

Para detener el servidor web local, puedes ejecutar `stop.bat` o cerrar la ventana de la terminal de Python.

## ⚠️ Detalles a Tener en Cuenta

* **Requisitos Previos:** Necesitas tener instalado [Ollama](https://ollama.com/) de forma local, además de tener instalado **Python** para levantar el pequeño servidor estático (si usas `start.bat`).
* **Soporte de Navegadores:** La entrada por micrófono (Speech-to-Text) y salida por voz (Text-to-Speech) utiliza la [Web Speech API](https://developer.mozilla.org/es/docs/Web/API/Web_Speech_API). Se recomienda usar navegadores basados en Chromium (Google Chrome, Edge) ya que ofrecen la mayor compatibilidad y voces para estas funciones.
* **CORS en Ollama:** Es crucial que siempre inicies el servicio de Ollama con la variable de entorno `OLLAMA_ORIGINS="*"` (u otra regla que permita `http://localhost:8080`). Si no lo inicias así, el frontend mostrará un error de CORS porque el navegador bloqueará la petición.
* **Voces del Sistema:** Las voces disponibles en el menú desplegable dependen exclusivamente del sistema operativo y navegador que estés utilizando. La aplicación intenta auto-seleccionar voces en español (México o España) si las encuentra.
* **Configuración del Modelo de IA:** Como este frontend omite la pantalla de "Ajustes", por defecto se comunica con el modelo preconfigurado en el código `app.js`. Asegúrate de que dicho modelo esté descargado (`ollama list`) en tu sistema local.
