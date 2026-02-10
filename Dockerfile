FROM pytorch/pytorch:2.0.1-cuda11.7-cudnn8-runtime

WORKDIR /app

# Installer les dépendances pip avec des versions compatibles
RUN pip install --no-cache-dir \
    huggingface_hub>=0.20.2 \
    diffusers==0.27.0 \
    transformers==4.32.1 \
    decord==0.6.0 \
    einops \
    omegaconf

# Copier tout le code du projet
COPY . .

# Commande par défaut
CMD ["python", "inference.py", "--inference_config", "configs/test.yaml"]