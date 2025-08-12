# 1. Imagen base según último dígito (aquí NGINX)
FROM nginx:alpine

# 2. Crear carpeta personal en raíz del sistema
RUN mkdir -p /JuanEcheverry-2928490

# 3. Permisos 777 (lectura/escritura/ejecución para todos)
RUN chmod 777 /JuanEcheverry-2928490

# 4. Copiar una imagen existente desde recursos (en tu ZIP son img1.jpg...img8.jpg)
COPY ./recursos/img1.jpg /JuanEcheverry-2928490/

# 5. Copiar script main.sh con permisos de ejecución
COPY ./main.sh /JuanEcheverry-2928490/main.sh
RUN chmod +x /JuanEcheverry-2928490/main.sh

# 6. Copiar portal web (tu portal está en 7/template7/, no en portal-web/)
RUN rm -rf /usr/share/nginx/html/*
COPY ./7/template7/ /usr/share/nginx/html/

# 7. Ejecutar el script al iniciar y mantener NGINX en foreground
CMD ["/bin/sh", "-c", "/JuanEcheverry-2928490/main.sh && nginx -g 'daemon off;'"]
