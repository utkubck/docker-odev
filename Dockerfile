# 1. Resmi Ubuntu imajını taban alıyoruz
FROM ubuntu:latest

# 2. Paket listesini güncelliyoruz ve Nginx web sunucusunu kuruyoruz
# -y parametresi onay sorularını otomatik "evet" olarak geçer.
RUN apt-get update && apt-get install -y nginx

# 3. Hazırladığımız index.html dosyasını Nginx'in varsayılan klasörüne kopyalıyoruz
COPY index.html /var/www/html/index.nginx-debian.html

# 4. Container çalıştığında Nginx'i başlatıyoruz
# "daemon off;" Nginx'in arka planda değil ön planda çalışmasını sağlar, böylece container kapanmaz.
CMD ["nginx", "-g", "daemon off;"]

# 5. 80 portunu dışarı açıyoruz
EXPOSE 80
