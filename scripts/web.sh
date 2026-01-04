#!/bin/bash
yum update -y
yum install nginx -y
systemctl start nginx
systemctl enable nginx

cat <<EOF > /usr/share/nginx/html/index.html
<html>
<body>
<h2>Registration Form</h2>
<form action="http://APP_PRIVATE_IP/submit.php" method="post">
Name: <input type="text" name="name"><br><br>
Email: <input type="email" name="email"><br><br>
<input type="submit">
</form>
</body>
</html>
EOF

