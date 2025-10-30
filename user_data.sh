#!/bin/bash
set -x
exec > >(tee /var/log/user-data.log)
exec 2>&1

echo "=== Starting user_data script ==="

# Mise à jour du système
dnf update -y

# Installation d'Apache
dnf install -y httpd

# Démarrage d'Apache
systemctl start httpd
systemctl enable httpd

# Récupérer les métadonnées de l'instance
INSTANCE_ID=$(ec2-metadata --instance-id | cut -d " " -f 2)
AZ=$(ec2-metadata --availability-zone | cut -d " " -f 2)
LOCAL_IP=$(ec2-metadata --local-ipv4 | cut -d " " -f 2)
PUBLIC_IP=$(ec2-metadata --public-ipv4 | cut -d " " -f 2)

# Création de la page web personnalisée
cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>Terraform EC2 Demo</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 800px;
            margin: 50px auto;
            padding: 20px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .container {
            background: rgba(255, 255, 255, 0.1);
            padding: 30px;
            border-radius: 10px;
            backdrop-filter: blur(10px);
        }
        h1 { margin-top: 0; }
        .info { 
            background: rgba(255, 255, 255, 0.2);
            padding: 15px;
            border-radius: 5px;
            margin: 10px 0;
        }
    </style>
</head>
<body>
    <div class="container">
        <h1>🚀 Instance EC2 déployée avec Terraform !</h1>
        <div class="info">
            <strong>Projet:</strong> ${project_name}<br>
            <strong>Environment:</strong> ${environment}<br>
            <strong>Instance ID:</strong> INSTANCE_ID_PLACEHOLDER<br>
            <strong>Availability Zone:</strong> AZ_PLACEHOLDER<br>
            <strong>Local IP:</strong> LOCAL_IP_PLACEHOLDER<br>
            <strong>Public IP:</strong> PUBLIC_IP_PLACEHOLDER
        </div>
        <p>✅ Apache est installé et fonctionne correctement.</p>
        <p>📅 Déployé le: DATE_PLACEHOLDER</p>
    </div>
</body>
</html>
EOF

# Remplacer les placeholders avec les vraies valeurs
sed -i "s/INSTANCE_ID_PLACEHOLDER/$INSTANCE_ID/g" /var/www/html/index.html
sed -i "s/AZ_PLACEHOLDER/$AZ/g" /var/www/html/index.html
sed -i "s/LOCAL_IP_PLACEHOLDER/$LOCAL_IP/g" /var/www/html/index.html
sed -i "s/PUBLIC_IP_PLACEHOLDER/$PUBLIC_IP/g" /var/www/html/index.html
sed -i "s/DATE_PLACEHOLDER/$(date)/g" /var/www/html/index.html

# Créer le health check
echo "OK" > /var/www/html/health.html

# Permissions correctes
chown -R apache:apache /var/www/html/
chmod -R 755 /var/www/html/

# Test
sleep 2
curl -I localhost

echo "=== User_data script completed successfully ==="