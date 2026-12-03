#!/bin/bash
dnf install -y httpd php php-mysqlnd
systemctl enable httpd

cat > /var/www/html/index.php <<'EOF'
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VetCare | Clínica Veterinaria</title>
<style>
*{box-sizing:border-box;margin:0;padding:0}
html{scroll-behavior:smooth}
body{font-family:Arial,sans-serif;background:#f8faf8;color:#203c35}
header{background:white;padding:22px 8%;display:flex;justify-content:space-between;align-items:center;flex-wrap:wrap;gap:20px}
.logo{font-size:30px;font-weight:bold;color:#16765d}
nav a{margin:12px;color:#203c35;text-decoration:none;font-weight:bold;font-size:14px}
.hero{min-height:540px;display:flex;align-items:center;padding:70px 8%;background:linear-gradient(110deg,#123e32ee,#123e3244),url('https://images.unsplash.com/photo-1548199973-03cce0bbc87b?w=1600&q=85') center/cover;color:white}
.hero-content{max-width:620px}
.hero h1{font-size:clamp(38px,5vw,65px);line-height:1.1;margin:24px 0}
.hero p{font-size:19px;line-height:1.7;margin-bottom:30px}
.tag{background:#ffffff25;padding:10px 18px;border-radius:30px;font-size:13px}
.btn{display:inline-block;background:#16866a;color:white;padding:16px 30px;border-radius:8px;text-decoration:none;border:0;font-size:16px;font-weight:bold;cursor:pointer}
.hero .btn{background:#fff;color:#16765d}
.stats{display:flex;justify-content:space-around;flex-wrap:wrap;gap:30px;background:#e2f1e9;padding:35px;text-align:center}
.stats strong{display:block;font-size:27px;color:#16765d;margin-bottom:8px}
section{padding:75px 8%}
.heading{text-align:center;margin-bottom:40px}
.heading span{color:#16866a;font-size:13px;letter-spacing:3px;font-weight:bold}
.heading h2{font-size:36px;margin:15px 0}
.heading p{color:#64766f;line-height:1.6}
.services{display:grid;grid-template-columns:repeat(auto-fit,minmax(230px,1fr));gap:24px}
.card{background:white;border-radius:16px;padding:30px;box-shadow:0 5px 25px #163e3210;border:1px solid #e1ebe5}
.card .icon{font-size:36px;margin-bottom:20px}
.card h3{margin-bottom:15px;font-size:21px}
.card p{color:#64766f;line-height:1.7}
.about{display:grid;grid-template-columns:repeat(auto-fit,minmax(280px,1fr));gap:45px;align-items:center;background:#edf4ef}
.about img{width:100%;height:350px;object-fit:cover;border-radius:20px}
.about h2{font-size:38px;margin-bottom:20px}
.about p{line-height:1.8;color:#526b61;margin-bottom:20px}
.booking{background:#123e32;color:white}
.booking .heading p{color:#c4d9d0}
form{max-width:800px;margin:auto;background:white;padding:35px;border-radius:18px;color:#203c35}
.fields{display:grid;grid-template-columns:repeat(auto-fit,minmax(220px,1fr));gap:20px}
label{display:block;font-size:14px;font-weight:bold;margin-bottom:8px}
input,select{width:100%;padding:14px;border:1px solid #cbd8d0;border-radius:7px;background:#f9fbfa;font-size:15px}
form button{margin-top:25px;width:100%}
.notice{font-size:13px;color:#64766f;margin-top:15px;text-align:center}
footer{background:#092a21;color:#d1e3db;padding:40px 8%;text-align:center;line-height:1.9}
footer h2{color:white;margin-bottom:12px}
.server{font-size:12px;color:#91b3a4;margin-top:20px}
@media(max-width:600px){nav a{margin:5px}.hero{min-height:480px}section{padding:50px 6%}}
</style>
</head>
<body>

<header>
<div class="logo">&#128062; VetCare</div>
<nav>
<a href="#inicio">Inicio</a>
<a href="#servicios">Servicios</a>
<a href="#nosotros">Nosotros</a>
<a href="#citas">Reservar cita</a>
</nav>
</header>

<div class="hero" id="inicio">
<div class="hero-content">
<span class="tag">MEDICINA VETERINARIA INTEGRAL</span>
<h1>Su bienestar.<br>Nuestra pasión.</h1>
<p>Cuidamos a quienes llenan tu vida de alegría. Atención veterinaria profesional, cercana y comprometida con tu mascota.</p>
<a class="btn" href="#citas">Reserva tu cita &#8594;</a>
</div>
</div>

<div class="stats">
<div><strong>Atención integral</strong>Medicina preventiva</div>
<div><strong>Equipo profesional</strong>Cuidado especializado</div>
<div><strong>Bienestar animal</strong>Nuestro compromiso</div>
</div>

<section id="servicios">
<div class="heading">
<span>NUESTROS SERVICIOS</span>
<h2>Todo lo que tu mascota necesita</h2>
<p>Soluciones veterinarias para cada etapa de su vida.</p>
</div>
<div class="services">
<div class="card">
<div class="icon">&#129658;</div>
<h3>Consulta general</h3>
<p>Evaluación médica, diagnóstico y seguimiento personalizado.</p>
</div>
<div class="card">
<div class="icon">&#128137;</div>
<h3>Vacunación</h3>
<p>Programas preventivos y protección contra enfermedades.</p>
</div>
<div class="card">
<div class="icon">&#128300;</div>
<h3>Laboratorio</h3>
<p>Exámenes clínicos para apoyar el diagnóstico veterinario.</p>
</div>
<div class="card">
<div class="icon">&#128054;</div>
<h3>Nutrición animal</h3>
<p>Orientación nutricional según edad, tamaño y necesidades.</p>
</div>
</div>
</section>

<section class="about" id="nosotros">
<img src="https://images.unsplash.com/photo-1583337130417-3346a1be7dee?w=1000&q=85" alt="Mascota">
<div>
<h2>Porque son parte de tu familia.</h2>
<p>En VetCare creemos que cada mascota merece una atención de calidad, basada en el respeto, la confianza y el bienestar animal.</p>
<p>Nuestro objetivo es acompañarte en cada etapa de su vida mediante una atención cercana y responsable.</p>
<a class="btn" href="#citas">Agenda una consulta</a>
</div>
</section>

<section class="booking" id="citas">
<div class="heading">
<h2>Reserva tu cita veterinaria</h2>
<p>Completa tus datos para solicitar una atención.</p>
</div>

<form id="appointment">
<div class="fields">
<div>
<label>Nombre del propietario</label>
<input name="propietario" placeholder="Nombre completo" required>
</div>
<div>
<label>Nombre de la mascota</label>
<input name="mascota" placeholder="Nombre de tu mascota" required>
</div>
<div>
<label>Correo electrónico</label>
<input type="email" name="correo" placeholder="correo@ejemplo.com" required>
</div>
<div>
<label>Teléfono</label>
<input type="tel" name="telefono" placeholder="+56 9" required>
</div>
<div>
<label>Servicio veterinario</label>
<select name="servicio" required>
<option value="">Seleccionar servicio</option>
<option>Consulta general</option>
<option>Vacunación</option>
<option>Laboratorio</option>
<option>Nutrición animal</option>
</select>
</div>
<div>
<label>Fecha de atención</label>
<input type="date" name="fecha" required>
</div>
</div>
<button class="btn" type="submit">Solicitar cita</button>
<p class="notice">Formulario demostrativo. Integración con base de datos pendiente.</p>
</form>
</section>

<footer>
<h2>&#128062; VetCare</h2>
<p>Clínica veterinaria | Santiago de Chile</p>
<p>Proyecto académico EFT - Soluciones Cloud CCY0010</p>
<p>Duoc UC | JLCF | 2026</p>
<div class="server">
Infraestructura AWS |
Servidor: <?php echo htmlspecialchars(gethostname()); ?>
</div>
</footer>

<script>
document.getElementById('appointment').addEventListener('submit',function(e){
e.preventDefault();
alert('Formulario demostrativo. El registro de citas se habilitará al conectar Amazon RDS.');
});
</script>
</body>
</html>
EOF

systemctl enable --now httpd
systemctl restart httpd
