# Extend kasmweb/obsidian with taskbar (xfce4-panel)
FROM kasmweb/obsidian:1.18.0

USER root

# Reinstall taskbar (removed in base image for "single app" mode)
RUN apt-get update && \
    apt-get install -y xfce4-panel && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/*

# Add panel and window manager to autostart (both profile locations for compatibility)
COPY autostart/xfce4-panel.desktop autostart/xfwm4.desktop /tmp/
RUN mkdir -p /home/kasm-default-profile/.config/autostart \
             /home/kasm-user/.config/autostart && \
    cp /tmp/xfce4-panel.desktop /tmp/xfwm4.desktop /home/kasm-default-profile/.config/autostart/ && \
    cp /tmp/xfce4-panel.desktop /tmp/xfwm4.desktop /home/kasm-user/.config/autostart/ && \
    chown -R 1000:0 /home/kasm-default-profile/.config /home/kasm-user/.config && \
    rm /tmp/xfce4-panel.desktop /tmp/xfwm4.desktop

USER 1000
