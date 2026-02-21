FROM nginx:alpine

# Supprimer config par défaut
RUN rm -rf /usr/share/nginx/html/*

# Copier site
COPY . /usr/share/nginx/html

# Exposer port
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]