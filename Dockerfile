
# 1) Imagen base: partimos de Ubuntu 22.04
FROM ubuntu:22.04

# 2) Metadata (opcional): mantenedor o autor
LABEL maintainer="anthony-flores_@hotmail.com"

# 3) Evitar diálogos interactivos al instalar paquetes
ENV DEBIAN_FRONTEND=noninteractive

# 4) Actualizar caché de paquetes e instalar utilidades
RUN apt-get update && \
    apt-get install -y --no-install-recommends \
      curl \
      git \
      vim \
      ca-certificates \
    && apt-get clean && rm -rf /var/lib/apt/lists/*

# 5) Crear y establecer el directorio de trabajo
WORKDIR /workspace

# 6) Copiar un script de ejemplo desde el contexto al sistema de archivos de la imagen
COPY welcome.sh /workspace/welcome.sh
RUN chmod +x /workspace/welcome.sh

# 7) Usuario no root 
RUN useradd -m devuser
USER devuser
ENV HOME=/home/devuser

# 8) Comando por defecto: al ejecutar el contenedor, abrimos bash
CMD ["/bin/bash"]
