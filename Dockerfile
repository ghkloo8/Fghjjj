# Utiliser l'image de base
FROM fredblgr/ubuntu-novnc:22.04

# Exposer le port sur lequel NoVNC fonctionne (80 à l'intérieur du conteneur)
EXPOSE 80

# Définir la variable d'environnement pour la résolution d'écran
ENV RESOLUTION=1920x1080

# Mettre à jour les dépôts et installer les paquets nécessaires
RUN apt-get update && \
    apt-get install -y \
    tigervnc-standalone-server \
    qemu-kvm \
    qemu-system-x86 \
    firefox \
    openbox \
    neofetch \
    kitty && \
    apt-get clean

# Démarrer NoVNC via supervisord
CMD ["supervisord", "-c", "/etc/supervisor/supervisord.conf"]
