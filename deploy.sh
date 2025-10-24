#!/bin/bash

echo "=== Déploiement PayMyBuddy ==="

# Appliquer tous les manifests dans le bon ordre
kubectl apply -f namespace.yaml
kubectl apply -f persistent-volume.yaml
kubectl apply -f persistent-volume-claim.yaml
kubectl apply -f mysql-deployment.yaml
kubectl apply -f mysql-service.yaml

echo "Attente du démarrage de MySQL..."
kubectl wait --for=condition=ready pod -l app=mysql -n paymybuddy --timeout=180s

kubectl apply -f paymybuddy-deployment.yaml
kubectl apply -f paymybuddy-service.yaml

echo "=== Déploiement terminé ==="
echo "Vérification: kubectl get all -n paymybuddy"
echo "URL: http://<node-ip>:30080"