<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.*, javax.servlet.*" %>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <title>Admin Dashboard | MediStore</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
  <!-- AOS Animation -->
  <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

  <style>
    * {
      font-family: 'Poppins', sans-serif;
      scroll-behavior: smooth;
    }

    body {
      margin: 0;
      background: url('https://e0.pxfuel.com/wallpapers/844/20/desktop-wallpaper-pharmacy-hospital.jpg') center/cover no-repeat fixed;
      color: #0d2558;
    }

    /* Overlay */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background: rgba(13, 37, 88, 0.65);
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
      text-align: center;
      color: white;
      padding-top: 100px;
    }

    .hero-content {
      padding: 50px;
      border-radius: 25px;
      animation: fadeInUp 1.5s ease forwards;
      max-width: 800px;
      
    }

    @keyframes fadeInUp {
      0% { opacity: 0; transform: translateY(40px); }
      100% { opacity: 1; transform: translateY(0); }
    }

    .hero-content h1 {
      font-size: 3rem;
      font-weight: 700;
      margin-bottom: 20px;
    }

    .hero-content p {
      font-size: 1.2rem;
      color: #f0f0f0;
    }

    /* Dashboard Section */
    .dashboard-section {
      background-color: #f8faff;
      padding: 80px 0;
    }

    .dashboard-card {
      background: #fff;
      border-radius: 15px;
      box-shadow: 0 4px 18px rgba(0, 0, 0, 0.08);
      padding: 30px 20px;
      text-align: center;
      transition: 0.4s ease;
      height: 100%;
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
      background-color: #0d2558;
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
      <a class="navbar-brand" href="admin.jsp"><i class="fa-solid fa-hospital-user me-2"></i>MediStore</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="admin.jsp">Home</a></li>
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown">View</a>
            <ul class="dropdown-menu">
              <li><a class="dropdown-item" href="viewsuppliers">View Suppliers</a></li>
              <li><a class="dropdown-item" href="viewcustomers">View Customers</a></li>
              <li><a class="dropdown-item" href="viewmedicinesap">View Medicines</a></li>
              <li><a class="dropdown-item" href="viewpurchases">View Purchases</a></li>
            </ul>
          </li>
          <li class="nav-item"><a class="nav-link" href="lowstock">Low Stock Alerts</a></li>
          <li class="nav-item"><a class="nav-link" href="expiryalerts">Expiry Alerts</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Hero Section -->
  <section class="hero">
    <div class="hero-content" data-aos="fade-up">
      <h1>Welcome, Admin!</h1>
      <p>Manage customers, suppliers, medicines, and purchases efficiently with your MediStore dashboard.</p>
      
    </div>
  </section>

  <!-- Dashboard Cards -->
  <section class="dashboard-section text-center">
    <div class="container">
      <div class="row g-4 justify-content-center">
        <div class="col-md-3" data-aos="fade-up">
          <div class="dashboard-card">
            <i class="fa-solid fa-truck-medical"></i>
            <h5>View Suppliers</h5>
            <p>Manage all registered suppliers.</p>
            <a href="viewsuppliers" class="btn btn-golden mt-3">Go</a>
          </div>
        </div>
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="150">
          <div class="dashboard-card">
            <i class="fa-solid fa-users"></i>
            <h5>View Customers</h5>
            <p>Monitor and manage customer records.</p>
            <a href="viewcustomers" class="btn btn-golden mt-3">Go</a>
          </div>
        </div>
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="300">
          <div class="dashboard-card">
            <i class="fa-solid fa-pills"></i>
            <h5>View Medicines</h5>
            <p>Track and update medicine details.</p>
            <a href="viewmedicinesap" class="btn btn-golden mt-3">Go</a>
          </div>
        </div>
        <div class="col-md-3" data-aos="fade-up" data-aos-delay="450">
          <div class="dashboard-card">
            <i class="fa-solid fa-cart-shopping"></i>
            <h5>View Purchases</h5>
            <p>Review all customer purchases.</p>
            <a href="viewpurchases" class="btn btn-golden mt-3">Go</a>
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
  <script>AOS.init({ duration: 1000, once: true });</script>

</body>
</html>
