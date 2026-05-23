# ─── Stage: Base image ───────────────────────────── 
FROM node:20-alpine 
  
# ─── Set working directory inside container ───────── 
WORKDIR /app 
  
# ─── Copy ONLY dependency files first (layer cache) ─ 
COPY package*.json ./ 
  
# ─── Install dependencies inside container ─────────── 
RUN npm install --production 
  
# ─── Copy the rest of the application code ────────── 
COPY . . 
  
# ─── Document which port the app listens on ───────── 
EXPOSE 3000 
  
# ─── Command to run when container starts ──────────── 
CMD ["node", "src/index.js"]
