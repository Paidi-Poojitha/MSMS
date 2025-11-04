<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <title>Purchase Success | MediStore</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">

  <style>
    * {
      font-family: 'Poppins', sans-serif;
      scroll-behavior: smooth;
    }

    body {
      margin: 0;
      background: url('https://cdn-assets-dynamic.frontify.com/8000198/eyJhc3NldF9pZCI6MzgyNzQsInNjb3BlIjoiYXNzZXQ6dmlldyJ9:uva-health:nmPcwWViUCSD5NTsefOlUUPven5qUQ5K62g8Tzu0ecM') center/cover no-repeat;
      background-attachment: fixed;
      color: #0d2558;
      display: flex;
      flex-direction: column;
      min-height: 100vh;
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

    /* Success Section */
    .success-section {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 100px 20px 60px;
    }

    .success-card {
      background: rgba(255, 255, 255, 0.95);
      border-radius: 25px;
      padding: 50px 40px;
      text-align: center;
      max-width: 600px;
      width: 100%;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
      backdrop-filter: blur(8px);
      animation: fadeIn 1s ease forwards;
    }

    @keyframes fadeIn {
      0% { opacity: 0; transform: translateY(30px); }
      100% { opacity: 1; transform: translateY(0); }
    }

    .checkmark {
      font-size: 60px;
      color: #2ecc71;
      animation: pop 0.6s ease-in-out;
    }

    @keyframes pop {
      0% { transform: scale(0); opacity: 0; }
      70% { transform: scale(1.2); opacity: 1; }
      100% { transform: scale(1); }
    }

    h2 {
      color: #0d2558;
      font-size: 28px;
      font-weight: 700;
      margin: 20px 0 15px;
    }

    p {
      font-size: 16px;
      color: #333;
      line-height: 1.6;
      margin-bottom: 10px;
    }

    b {
      color: #133e91;
    }

    .btn-back {
      display: inline-block;
      margin-top: 25px;
      padding: 12px 30px;
      border-radius: 25px;
      background-color: #0d2558;
      color: white;
      font-weight: 600;
      text-decoration: none;
      transition: 0.3s;
    }

    .btn-back:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-3px);
    }

    /* Footer */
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
      <a class="navbar-brand" href="customer.jsp">
        <i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore
      </a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="customer.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="viewcustomer">View Profile</a></li>
          <li class="nav-item"><a class="nav-link" href="viewmedicinesfp">View Medicines</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Success Content -->
  <section class="success-section">
    <div class="success-card" data-aos="fade-up">
      <div class="checkmark">✅</div>
      <h2>Purchase Successful!</h2>
      <p>
        You have successfully purchased
        <b>${qtyPurchased}</b> unit(s) of
        <b>${medicine.name}</b>.
      </p>
      <p>Thank you for your purchase. We hope to serve you again soon!</p>
      <a href="viewmedicinesfp" class="btn-back"><i class="fa-solid fa-arrow-left me-2"></i>Back to Medicines</a>
    </div>
  </section>

  <!-- Footer -->
  <footer>
    &copy; 2025 MediStore | Designed with ❤️ for Smarter Healthcare
  </footer>

  <!-- JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
