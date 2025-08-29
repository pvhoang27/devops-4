# Dùng Node 18 phiên bản nhẹ
FROM node:18-alpine

# Tạo thư mục làm việc bên trong container
WORKDIR /app

# Copy file package.json và package-lock.json để cài dependencies
COPY package*.json ./

# Cài dependencies
RUN npm install

# Copy toàn bộ mã nguồn vào container
COPY . .

# Build ứng dụng React
RUN npm run build

# Dùng gói serve để chạy React app
RUN npm install -g serve

# Expose port 3000
EXPOSE 3000

# Lệnh chạy React app khi container khởi động
CMD ["serve", "-s", "build", "-l", "3000"]
