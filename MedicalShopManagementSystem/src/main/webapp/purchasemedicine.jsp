<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <title>Purchase Medicine | MediStore</title>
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
      background: url('https://s3-eu-west-2.amazonaws.com/images.thepharmacist.co.uk/wp-media-folder-the-pharmacist/wp-content/uploads/2023/11/Studies-back-role-of-community-pharmacy-in-solving-health-challenges.jpg') center/cover no-repeat;
      background-attachment: fixed;
      min-height: 100vh;
      color: #0d2558;
      display: flex;
      flex-direction: column;
    }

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

    /* Content */
    .content-section {
      flex: 1;
      padding: 100px 0 60px;
      display: flex;
      justify-content: center;
      align-items: center;
    }

    .purchase-card {
      background: rgba(255, 255, 255, 0.95);
      border-radius: 25px;
      padding: 40px;
      width: 95%;
      max-width: 650px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.35);
      backdrop-filter: blur(8px);
      animation: fadeIn 1.2s ease forwards;
      text-align: center;
    }

    @keyframes fadeIn {
      0% { opacity: 0; transform: scale(0.9); }
      100% { opacity: 1; transform: scale(1); }
    }

    h2 {
      text-align: center;
      color: #0d2558;
      font-weight: 700;
      margin-bottom: 25px;
    }

    table {
      width: 80%;
      margin: 0 auto 25px;
      border-collapse: collapse;
    }

    th, td {
      padding: 10px 12px;
      text-align: center;
      font-size: 15px;
    }

    th {
      color: #133e91;
      width: 50%;
      font-weight: 600;
    }

    td {
      color: #333;
      text-align: center;
    }

    label {
      font-weight: 600;
      display: block;
      margin-bottom: 8px;
      color: #0d2558;
      text-align: center;
    }

    input[type="number"] {
      width: 60%;
      border-radius: 25px;
      border: 1px solid #ccc;
      padding: 10px 15px;
      font-size: 15px;
      outline: none;
      transition: 0.3s;
      text-align: center;
    }

    input[type="number"]:focus {
      border-color: #133e91;
      box-shadow: 0 0 6px rgba(19, 62, 145, 0.4);
    }

    button {
      background-color: #0d2558;
      color: white;
      border: none;
      border-radius: 25px;
      padding: 12px 25px;
      font-weight: 600;
      display: block;
      width: 60%;
      margin: 20px auto 0;
      transition: 0.3s;
    }

    button:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: scale(1.03);
    }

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
      <a class="navbar-brand" href="customer.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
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

  <!-- Purchase Form -->
  <section class="content-section">
    <div class="purchase-card" data-aos="fade-up">
      <h2><i class="fa-solid fa-cart-shopping me-2"></i>Purchase Medicine</h2>
      <form action="purchase">
        <table>
          <tr><th>ID</th><td>${medicine.id}</td></tr>
          <tr><th>Name</th><td>${medicine.name}</td></tr>
          <tr><th>Category</th><td>${medicine.category}</td></tr>
          <tr><th>Price per Unit</th><td>₹${medicine.price}</td></tr>
          <tr><th>Available Quantity</th><td>${medicine.quantity}</td></tr>
        </table>

        <label for="qty">Enter Quantity:</label>
        <input type="number" id="qty" name="qty" min="1" required>

        <input type="hidden" name="id" value="${medicine.id}">

        <button type="submit"><i class="fa-solid fa-check me-2"></i>Confirm Purchase</button>
      </form>

      <a href="viewmedicinesfp" class="back-btn"><i class="fa-solid fa-arrow-left me-2"></i>Back to Medicines</a>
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
