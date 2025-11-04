<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>

<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Supplier Dashboard | MediStore</title>

  <!-- Bootstrap CSS -->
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
      margin: 0;
      background: url('https://images.ctfassets.net/pdf29us7flmy/3M7C5gm82vJaXwDP4oHpw6/664408e61160af5f23b77c706b142374/GettyImages-922526264_OPTIMIZED.jpg?w=720&q=100&fm=jpg') center/cover no-repeat;
      background-attachment: fixed;
      color: #0d2558;
    }

    /* Overlay */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background: rgba(13, 37, 88, 0.6);
      z-index: -1;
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
      min-height: 90vh;
      display: flex;
      align-items: center;
      justify-content: center;
      color: white;
      text-align: center;
      overflow: hidden;
    }

    .hero-content {
      position: relative;
      z-index: 2;
      max-width: 800px;
      animation: fadeInUp 1.5s ease forwards;
    }

    @keyframes fadeInUp {
      0% { opacity: 0; transform: translateY(50px); }
      100% { opacity: 1; transform: translateY(0); }
    }

    .hero-content h1 {
      font-size: 3rem;
      font-weight: 700;
      margin-bottom: 20px;
    }

    .hero-content p {
      font-size: 1.2rem;
      margin-bottom: 25px;
    }

    /* Cards Section */
    .cards-section {
      padding: 80px 0;
      background-color: #f8faff;
    }

    .dashboard-card {
      background: #fff;
      border: none;
      border-radius: 15px;
      padding: 30px 20px;
      text-align: center;
      box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
      transition: 0.4s ease;
      height: 100%;
      display: flex;
      flex-direction: column;
      justify-content: space-between;
    }

    .dashboard-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
    }

    .dashboard-card i {
      font-size: 45px;
      color: #133e91;
      margin-bottom: 15px;
      transition: 0.3s;
    }

    .dashboard-card:hover i {
      color: #ffd700;
      transform: scale(1.1);
    }

    .dashboard-card h5 {
      font-weight: 600;
      color: #0d2558;
      margin-bottom: 10px;
    }

    .btn-golden {
      background-color:#0d2558;
      color: white;
      font-weight: 600;
      border-radius: 25px;
      padding: 10px 30px;
      border: none;
      transition: 0.3s;
    }

    .btn-golden:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-3px);
    }

    /* Footer */
    footer {
      background: linear-gradient(90deg, #133e91, #0d2558);
      color: #fff;
      text-align: center;
      padding: 25px 0;
      font-size: 15px;
    }
  </style>
</head>

<body>

  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
      <a class="navbar-brand" href="supplier.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="supplier.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="viewsupplier">View Profile</a></li>
          <li class="nav-item"><a class="nav-link" href="viewmedicines">View Medicines</a></li>
          <li class="nav-item"><a class="nav-link" href="addmedicine.jsp">Add Medicine</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-content">
      <h1>Welcome, <%= session.getAttribute("email") != null ? session.getAttribute("email") : "Guest" %>!</h1>
      <p>Manage your profile, view medicines, and add new products to the store efficiently.</p>
    </div>
  </section>

  <!-- Dashboard Cards -->
  <section class="cards-section text-center">
    <div class="container">
      <div class="row g-4">
        <div class="col-md-4" data-aos="fade-up">
          <div class="dashboard-card">
            <i class="fa-solid fa-user"></i>
            <h5>View Profile</h5>
            <p>Check and update your supplier information.</p>
            <a href="viewsupplier" class="btn btn-golden mt-3">Go</a>
          </div>
        </div>
        <div class="col-md-4" data-aos="fade-up" data-aos-delay="150">
          <div class="dashboard-card">
            <i class="fa-solid fa-pills"></i>
            <h5>View Medicines</h5>
            <p>See all medicines currently in the inventory.</p>
            <a href="viewmedicines" class="btn btn-golden mt-3">Go</a>
          </div>
        </div>
        <div class="col-md-4" data-aos="fade-up" data-aos-delay="300">
          <div class="dashboard-card">
            <i class="fa-solid fa-plus-circle"></i>
            <h5>Add Medicine</h5>
            <p>Add new medicines to the store inventory easily.</p>
            <a href="addmedicine.jsp" class="btn btn-golden mt-3">Go</a>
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
    AOS.init({ duration: 1000, once: true });
  </script>
</body>
</html>
