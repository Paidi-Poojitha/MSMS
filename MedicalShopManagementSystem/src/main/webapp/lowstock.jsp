<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Low Stock Alerts | MediStore</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- Bootstrap -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- AOS Animation -->
  <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    * { font-family: 'Poppins', sans-serif; scroll-behavior: smooth; }

    body {
      background: url("https://pharmaceutical-journal.com/wp-content/uploads/2021/01/hospital_pharmacy_shelves_ss18-1024x683.png") center/cover no-repeat;
      background-attachment: fixed;
      min-height: 100vh;
      color: #0d2558;
      display: flex;
      flex-direction: column;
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
    .nav-link:hover { color: #ffd700 !important; transform: scale(1.05); }

    /* Section */
    .content-section {
      flex: 1;
      padding: 90px 0 60px;
      display: flex;
      justify-content: center;
      align-items: flex-start;
    }

    .content-card {
      background: rgba(255, 255, 255, 0.96);
      border-radius: 25px;
      padding: 35px;
      width: 95%;
      max-width: 1200px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.35);
      backdrop-filter: blur(8px);
      animation: fadeIn 1.2s ease forwards;
    }

    @keyframes fadeIn {
      0% { opacity: 0; transform: scale(0.9); }
      100% { opacity: 1; transform: scale(1); }
    }

    h2 {
      text-align: center;
      color: #b22222;
      font-weight: 700;
      margin-bottom: 25px;
    }

    /* Search Form */
    .search-form {
      text-align: center;
      margin-bottom: 25px;
    }
    .search-form input {
      border-radius: 25px;
      border: 1px solid #ccc;
      padding: 10px 15px;
      width: 260px;
      outline: none;
    }
    .search-form button {
      border-radius: 25px;
      background-color: #0d2558;
      color: white;
      border: none;
      padding: 10px 22px;
      margin-left: 10px;
      font-weight: 600;
      transition: 0.3s;
    }
    .search-form button:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: scale(1.05);
    }

    /* Table */
    table {
      border-radius: 12px;
      overflow: hidden;
    }
    thead {
      background-color: #b22222;
      color: white;
    }
    th, td {
      text-align: center;
      vertical-align: middle;
      padding: 14px;
    }
    tbody tr.low { background-color: #ffe5e5; }
    tbody tr:hover { background: #fbeaea; transition: 0.3s; }

    /* Status Message */
    .status-msg {
      text-align: center;
      color: #0d2558;
      font-weight: 600;
      margin-top: 20px;
    }

    /* Back Button */
    .back-btn {
      display: block;
      width: fit-content;
      margin: 30px auto 0;
      background-color: #0d2558;
      color: white;
      padding: 12px 28px;
      border-radius: 25px;
      text-decoration: none;
      font-weight: 600;
      transition: 0.3s;
    }
    .back-btn:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-3px);
    }

    footer {
      background: linear-gradient(90deg, #133e91, #0d2558);
      color: #fff;
      text-align: center;
      padding: 20px 0;
      font-size: 15px;
    }
  </style>
</head>

<body>
  <!-- Navbar -->
  <nav class="navbar navbar-expand-lg navbar-dark fixed-top">
    <div class="container">
      <a class="navbar-brand" href="admin.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="admin.jsp">Home</a></li>
          <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" href="#" id="viewDropdown" role="button" data-bs-toggle="dropdown">View</a>
            <ul class="dropdown-menu">
              <li><a class="dropdown-item" href="viewsuppliers">View Suppliers</a></li>
              <li><a class="dropdown-item" href="viewcustomers">View Customers</a></li>
              <li><a class="dropdown-item" href="viewmedicinesap">View Medicines</a></li>
              <li><a class="dropdown-item" href="viewpurchases">View Purchases</a></li>
            </ul>
          </li>
          <li class="nav-item"><a class="nav-link active" href="lowstock">Low Stock Alerts</a></li>
          <li class="nav-item"><a class="nav-link" href="expiryalerts">Expiry Alerts</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Content -->
  <section class="content-section">
    <div class="content-card" data-aos="fade-up">
      <h2><i class="fa-solid fa-triangle-exclamation me-2"></i>Low Stock Medicines Alert</h2>

      <!-- Search Threshold -->
      <form action="lowstockbythreshold" class="search-form">
        <input type="number" name="threshold" placeholder="Enter stock threshold..." value="${param.threshold}">
        <button type="submit"><i class="fa-solid fa-search me-1"></i> Search</button>
      </form>

      <!-- Medicines Table -->
      <c:if test="${not empty lowStocks}">
        <div class="table-responsive">
          <table class="table table-bordered align-middle">
            <thead>
              <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Category</th>
                <th>Quantity</th>
                <th>MFG Date</th>
                <th>EXP Date</th>
                <th>Price</th>
                <th>Description</th>
              </tr>
            </thead>
            <tbody>
              <c:forEach items="${lowStocks}" var="m">
                <tr class="low">
                  <td>${m.id}</td>
                  <td>${m.name}</td>
                  <td>${m.category}</td>
                  <td>${m.quantity}</td>
                  <td>${m.mfg}</td>
                  <td>${m.exp}</td>
                  <td>${m.price}</td>
                  <td>${m.desc}</td>
                </tr>
              </c:forEach>
            </tbody>
          </table>
        </div>
      </c:if>

      <!-- No Data -->
      <c:if test="${empty lowStocks}">
        <p class="status-msg">✅ No medicines found under this stock threshold.</p>
      </c:if>

      <a href="admin.jsp" class="back-btn"><i class="fa-solid fa-arrow-left me-2"></i> Back to Dashboard</a>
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
