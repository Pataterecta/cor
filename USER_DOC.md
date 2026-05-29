### What services are provided by stack
This stack provides: <br>
: NGINX as the HTTPS web server and reverse proxy<br>
WordPress running on PHP-FPM<br>
MariaDB as the database server<br>
Persistent storage on Docker volumes<br>
Secure credential management using Docker<br>

### Start and stop the project

start all services: do make on your terminal<br>
or docker compose up -d --build<br>
to stop all services: make down<br>
docker compose down <br>
stop and remove volumes : docker compose down -v<br>

### Access the website and administration
Website : https://yookyeoc.42.fr/ <br>
WordPress admin panel: https://yookyeoc.42.fr/wp-admin/<br>

### Locate and manage credentials
Environment variables in : .env<br>
Docker secrets: <br>
in secrets folder db_password.txt db_root_password.txt wp_admin_password.txt wp_user_password.txt