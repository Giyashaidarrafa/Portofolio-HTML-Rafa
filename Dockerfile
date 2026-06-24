# Menggunakan base image nginx resmi
FROM nginx:latest

# Install git untuk melakukan cloning
RUN apt-get update && apt-get install -y git && rm -rf /var/lib/apt/lists/*

# Menghapus file bawaan nginx yang ada di direktori default
RUN rm -rf /usr/share/nginx/html/*

# Melakukan git clone langsung ke folder /tmp/repo, lalu memindahkannya
RUN git clone https://github.com/Giyashaidarrafa/UAS_cloud_computing_2.git /tmp/repo \
    && cp -r /tmp/repo/* /usr/share/nginx/html/ \
    && rm -rf /tmp/repo