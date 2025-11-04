<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>MediStore | Smart Medical Management</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- AOS Animation Library -->
  <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    * {
      font-family: 'Poppins', sans-serif;
      scroll-behavior: smooth;
    }

    body {
      background-color: #f9faff;
    }

    /* Navbar */
    .navbar {
      background: linear-gradient(90deg, #0d2558, #133e91);
      padding: 15px 0;
    }

    .navbar-brand {
      font-weight: 700;
      color: #fff !important;
      font-size: 1.6rem;
    }

    .nav-link {
      color: #fff !important;
      font-weight: 500;
      transition: 0.3s;
    }

    .nav-link:hover {
      color: #ffd700 !important;
      transform: scale(1.05);
    }

    /* Hero Section */
    .hero {
      position: relative;
      height: 90vh;
      background: url('https://cdn.pixabay.com/photo/2016/12/05/19/49/syringe-1884784_1280.jpg') center/cover no-repeat;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      text-align: center;
      overflow: hidden;
    }

    .hero-overlay {
      position: absolute;
      top: 0;
      left: 0;
      width: 100%;
      height: 100%;
      background: rgba(13, 37, 88, 0.6);
    }

    .hero-content {
      position: relative;
      z-index: 2;
      max-width: 700px;
      animation: fadeInUp 1.5s ease forwards;
    }

    @keyframes fadeInUp {
      0% { opacity: 0; transform: translateY(50px); }
      100% { opacity: 1; transform: translateY(0); }
    }

    .hero-content h1 {
      font-size: 3.2rem;
      font-weight: 700;
      line-height: 1.3;
    }

    .hero-content p {
      font-size: 1.1rem;
      margin-top: 15px;
      color: #f1f1f1;
    }

    .hero-content .btn {
      margin-top: 25px;
      background-color: #ffd700;
      color: #0d2558;
      font-weight: 600;
      border-radius: 30px;
      padding: 12px 35px;
      transition: 0.3s;
      border: none;
    }

    .hero-content .btn:hover {
      background-color: #fff;
      color: #0d2558;
      transform: translateY(-3px) scale(1.05);
    }

    /* Features */
    .features-section {
      padding: 80px 0;
      background-color: #f8faff;
    }

    .features-section h2 {
      font-weight: 700;
      color: #0d2558;
      margin-bottom: 50px;
    }

    .feature-card {
      background: #fff;
      border: none;
      border-radius: 15px;
      padding: 40px 20px;
      text-align: center;
      box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
      transition: 0.4s ease;
      height: 100%;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }

    .feature-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
    }

    .feature-card i {
      font-size: 50px;
      color: #133e91;
      margin-bottom: 20px;
      transition: 0.3s;
    }

    .feature-card:hover i {
      color: #ffd700;
      transform: scale(1.1);
    }

    .feature-card h5 {
      font-weight: 600;
      color: #0d2558;
      margin-bottom: 10px;
    }

    .divider {
      height: 5px;
      background: linear-gradient(90deg, #0d2558, #133e91, #0d2558);
      width: 60%;
      margin: 50px auto;
      border-radius: 10px;
    }

    /* Footer */
    footer {
      background: linear-gradient(90deg, #133e91, #0d2558);
      color: #fff;
      text-align: center;
      padding: 25px 0;
      font-size: 15px;
      margin-top: 70px;
    }
  </style>
</head>

<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
      <a class="navbar-brand" href="index.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="index.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
          <li class="nav-item"><a class="nav-link" href="register.jsp">Register</a></li>
          <li class="nav-item"><a class="nav-link" href="aboutus.jsp">About Us</a></li>
          <li class="nav-item"><a class="nav-link" href="contactus.jsp">Contact</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-overlay"></div>
    <div class="hero-content">
      <h1>Smarter Medical Store Management</h1>
      <p>Manage medicines, suppliers, and customers effortlessly with MediStore.</p>
      <a href="login.jsp" class="btn">Get Started</a>
    </div>
  </section>

  <!-- Features Section -->
  <section class="features-section text-center">
    <div class="container">
      <h2 data-aos="fade-up">Our Core Features</h2>
      <div class="row g-4">
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="100">
          <div class="feature-card h-100">
            <i class="fa-solid fa-pills"></i>
            <h5>Medicine Management</h5>
            <p>Effortlessly manage medicines with expiry and batch tracking.</p>
          </div>
        </div>
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="200">
          <div class="feature-card h-100">
            <i class="fa-solid fa-chart-line"></i>
            <h5>Inventory Control</h5>
            <p>Monitor stock levels in real time to prevent shortages.</p>
          </div>
        </div>
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="300">
          <div class="feature-card h-100">
            <i class="fa-solid fa-user-shield"></i>
            <h5>Role-Based Access</h5>
            <p>Admins, suppliers, and customers each have secure dashboards.</p>
          </div>
        </div>
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="400">
          <div class="feature-card h-100">
            <i class="fa-solid fa-laptop-medical"></i>
            <h5>Responsive Dashboard</h5>
            <p>Access MediStore anytime, anywhere — mobile or desktop.</p>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    &copy; 2025 MediStore | Designed with ❤️ for Smarter Healthcare
  </footer>

  <!-- JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
  <script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
  <script>
    AOS.init({
      duration: 1000,
      once: true
    });
  </script>
</body>
</html>
