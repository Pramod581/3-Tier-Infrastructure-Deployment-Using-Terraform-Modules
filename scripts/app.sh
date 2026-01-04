#!/bin/bash
yum update -y
amazon-linux-extras enable php8.0
yum install php php-mysqlnd -y
systemctl start php-fpm
systemctl enable php-fpm

cat <<EOF > /var/www/html/submit.php
<?php
\$conn = new mysqli("RDS_ENDPOINT", "admin", "password123", "mydb");
\$name = \$_POST['name'];
\$email = \$_POST['email'];
\$sql = "INSERT INTO users VALUES ('\$name', '\$email')";
\$conn->query(\$sql);
echo "Registration Successful";
?>
EOF

