Mini-projet Kubernetes : Déploiement de PayMyBuddy

 Description
Déploiement complet de l'application PayMyBuddy (Spring Boot + MySQL) sur Kubernetes à l'aide de manifests YAML.

 Architecture
- MySQL: Base de données avec service ClusterIP
- PayMyBuddy : Application Spring Boot avec service NodePort
- Stockage persistant : Volumes Kubernetes pour la persistance des données
- Namespace : Isolation dans l'espace 'paymybuddy'

 Déploiement rapide

 Depuis la racine du projet :

kubectl apply -f k8s/


 Depuis le dossier k8s :

kubectl apply -f .


 Accès à l'application

 Méthode recommandée (Port-Forward) :

kubectl port-forward deployment/paymybuddy 8080:8080 -n paymybuddy

Puis ouvrez : http://localhost:8080

Via Service NodePort :

kubectl get svc paymybuddy -n paymybuddy

Port indiqué dans la colonne 'PORT(S)' (généralement 30080)

 Vérification

 Voir tous les composants
kubectl get all -n paymybuddy

 Vérifier les pods
kubectl get pods -n paymybuddy

 Voir les logs
kubectl logs -l app=paymybuddy -n paymybuddy


 Nettoyage


 Supprimer tout le namespace
kubectl delete namespace paymybuddy

 OU supprimer ressource par ressource
kubectl delete -f k8s/


 Structure des manifests

k8s/
├── namespace.yaml            Espace de noms 'paymybuddy'
├── persistent-volume.yaml    Volume persistant (10Gi)
├── persistent-volume-claim.yaml  Réclamation de volume
├── mysql-deployment.yaml     Déploiement MySQL
├── mysql-service.yaml        Service MySQL (ClusterIP)
├── paymybuddy-deployment.yaml   Déploiement application
└── paymybuddy-service.yaml     Service application (NodePort)


 Configuration

- Base de données: MySQL sur \`mysql.paymybuddy.svc.cluster.local:3306\`
- Utilisateur DB : paymybuddy
- Mot de passe DB : password123
- Application : Spring Boot sur le port 8080

Validation

L'application a été testée et validée avec :
- Connexion réussie à la base de données MySQL
- Interface Spring Boot accessible et fonctionnelle
- Persistance des données via volumes Kubernetes
- Déploiement reproductible avec les manifests YAML



Déployé avec succès sur Kubernetes via Docker Desktop