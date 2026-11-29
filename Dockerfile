FROM nginx:latest

# 1. पहले सही जगह पर दोनों फ़ोल्डर बनाएँ (-p से पैरेंट फ़ोल्डर भी सुरक्षित रहते हैं)
RUN mkdir -p /usr/share/nginx/html/myweb

# 2. अब अपनी फाइलें कॉपी करें
COPY nginx.conf /etc/nginx/nginx.conf
COPY index.html /usr/share/nginx/html/myweb/

RUN nginx -t
EXPOSE 8080

#     docker build -t nginx-proxy .
#     docker run -d -p 8010:8080 --name nginx-proxy nginx-proxy