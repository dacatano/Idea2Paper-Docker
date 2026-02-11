FROM python:3.11-slim

# Instalamos git porque el repo lo necesita para clonar datos/modelos
RUN apt-get update && apt-get install -y git curl && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copiamos el archivo de requerimientos que está dentro de la subcarpeta
COPY Paper-KG-Pipeline/requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiamos todo el contenido del repo
COPY . .

# Por defecto, dejamos el contenedor listo para ejecutar el pipeline por terminal
# El usuario pasará su idea como argumento al correr el contenedor
CMD ["python", "Paper-KG-Pipeline/scripts/idea2story_pipeline.py"]