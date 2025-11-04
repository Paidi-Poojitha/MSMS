<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>MediStore | Contact Us</title>

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- AOS Animation -->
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
      height: 70vh;
      background: url('https://media.istockphoto.com/id/1406496671/photo/psychiatrist-or-professional-psychologist-counseling-or-therapy-session-to-male-patients.jpg?s=612x612&w=0&k=20&c=8hA0uzGJoMWohJWEtNUgNemRHawAR5Sw2frrEwW_ldY=') center/cover no-repeat;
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
      background: rgba(13, 37, 88, 0.65);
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
      font-size: 3rem;
      font-weight: 700;
    }

    .hero-content p {
      font-size: 1.1rem;
      margin-top: 15px;
      color: #f1f1f1;
    }

    /* Contact Info Section */
    .contact-section {
      padding: 80px 0;
      background: linear-gradient(180deg, #ffffff, #f3f6fb);
    }

    .contact-card {
      background: #fff;
      border-radius: 15px;
      box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
      text-align: center;
      padding: 40px 20px;
      transition: all 0.3s ease;
      height: 100%;
    }

    .contact-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
    }

    .contact-card i {
      font-size: 45px;
      color: #133e91;
      margin-bottom: 20px;
      transition: 0.3s;
    }

    .contact-card:hover i {
      color: #ffd700;
      transform: scale(1.2);
    }

    .contact-card h5 {
      font-weight: 600;
      color: #0d2558;
      margin-bottom: 10px;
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

    @media (max-width: 900px) {
      .hero-content h1 {
        font-size: 2.3rem;
      }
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
          <li class="nav-item"><a class="nav-link active" href="contactus.jsp">Contact</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-overlay"></div>
    <div class="hero-content">
      <h1>Contact Our Team</h1>
      <p>We’re here to help you with any queries related to your healthcare or our services.</p>
    </div>
  </section>

  <!-- Contact Info Section -->
  <section class="contact-section">
    <div class="container">
      <div class="row g-4 text-center">
        <div class="col-md-4" data-aos="fade-up">
          <div class="contact-card">
            <i class="fa-solid fa-envelope"></i>
            <h5>Email Us</h5>
            <p>support@medistore.com</p>
          </div>
        </div>
        <div class="col-md-4" data-aos="fade-up" data-aos-delay="100">
          <div class="contact-card">
            <i class="fa-solid fa-phone"></i>
            <h5>Call Us</h5>
            <p>+91 9876543210</p>
          </div>
        </div>
        <div class="col-md-4" data-aos="fade-up" data-aos-delay="200">
          <div class="contact-card">
            <i class="fa-solid fa-location-dot"></i>
            <h5>Visit Us</h5>
            <p>123 Health Street, Vijayawada, Andhra Pradesh</p>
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
