<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="en">

<head>
  <meta charset="UTF-8">
  <title>Update Medicine (Admin View) | MediStore</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <!-- Font Awesome -->
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <!-- Google Fonts -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
  <!-- AOS -->
  <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">

  <style>
    * {
      font-family: 'Poppins', sans-serif;
      scroll-behavior: smooth;
    }

    body {
      background: url("https://thumbs.dreamstime.com/b/pharmacy-aisle-shelves-various-health-supplies-view-inside-well-organized-stocked-variety-medications-illustrating-323668499.jpg") 
                  no-repeat center center fixed;
      background-size: cover;
      color: #0d2558;
      min-height: 100vh;
      display: flex;
      flex-direction: column;
    }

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

    /* Form Section */
    .form-section {
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      padding: 100px 0;
    }

    .form-card {
      background: rgba(255, 255, 255, 0.96);
      border-radius: 25px;
      padding: 40px;
      width: 100%;
      max-width: 550px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.35);
      text-align: center;
      backdrop-filter: blur(10px);
      animation: fadeIn 1.2s ease forwards;
    }

    @keyframes fadeIn {
      0% { opacity: 0; transform: scale(0.9); }
      100% { opacity: 1; transform: scale(1); }
    }

    h2 {
      font-weight: 700;
      color: #0d2558;
      margin-bottom: 25px;
    }

    label {
      font-weight: 600;
      color: #0d2558;
      margin-top: 10px;
      text-align: left;
      display: block;
    }

    input, select, textarea {
      width: 100%;
      border-radius: 10px;
      border: 1px solid #ccc;
      padding: 10px;
      font-size: 15px;
      transition: 0.3s;
      margin-top: 5px;
    }

    input:focus, select:focus, textarea:focus {
      border-color: #133e91;
      box-shadow: 0 0 5px rgba(19, 62, 145, 0.4);
      outline: none;
    }

    textarea {
      resize: none;
    }

    button {
      width: 100%;
      margin-top: 25px;
      padding: 12px;
      background-color: #0d2558;
      color: #fff;
      border: none;
      border-radius: 25px;
      font-weight: 600;
      transition: 0.3s;
    }

    button:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-2px);
    }

    .back-btn {
      display: inline-block;
      background-color: #17a2b8;
      color: #fff;
      text-decoration: none;
      padding: 10px 25px;
      border-radius: 25px;
      font-weight: 600;
      margin-top: 15px;
      transition: 0.3s;
    }

    .back-btn:hover {
      background-color: #138496;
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
      <a class="navbar-brand" href="adminhome.jsp"><i class="fa-solid fa-prescription-bottle-medical me-2"></i>MediStore</a>
      <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
        <span class="navbar-toggler-icon"></span>
      </button>
      <div class="collapse navbar-collapse justify-content-end" id="navbarNav">
        <ul class="navbar-nav">
          <li class="nav-item"><a class="nav-link" href="adminhome.jsp">Home</a></li>
          <li class="nav-item"><a class="nav-link" href="viewsuppliers">View Suppliers</a></li>
          <li class="nav-item"><a class="nav-link active" href="viewmedicinesap">View Medicines</a></li>
          <li class="nav-item"><a class="nav-link" href="logout">Logout</a></li>
        </ul>
      </div>
    </div>
  </nav>

  <!-- Update Form Section -->
  <section class="form-section">
    <div class="form-card" data-aos="fade-up">
      <h2><i class="fa-solid fa-pen-to-square me-2"></i>Update Medicine</h2>

      <form action="savemedicineupdateap">
        <label for="id">Medicine ID</label>
        <input type="text" id="id" name="id" value="${medicine.id}" readonly>

        <label for="name">Medicine Name</label>
        <input type="text" id="name" name="name" value="${medicine.name}" required>

        <label for="category">Category</label>
        <select id="category" name="category" required>
          <option value="">-- Select Category --</option>
          <option value="Tablet" ${medicine.category == 'Tablet' ? 'selected' : ''}>Tablet</option>
          <option value="Syrup" ${medicine.category == 'Syrup' ? 'selected' : ''}>Syrup</option>
          <option value="Injection" ${medicine.category == 'Injection' ? 'selected' : ''}>Injection</option>
          <option value="Capsule" ${medicine.category == 'Capsule' ? 'selected' : ''}>Capsule</option>
          <option value="Ointment" ${medicine.category == 'Ointment' ? 'selected' : ''}>Ointment</option>
        </select>

        <label for="quantity">Quantity</label>
        <input type="number" id="quantity" name="quantity" value="${medicine.quantity}" readonly>

        <label for="mfg">Manufacturing Date</label>
        <input type="date" id="mfg" name="mfg" value="${medicine.mfg}" required>

        <label for="exp">Expiry Date</label>
        <input type="date" id="exp" name="exp" value="${medicine.exp}" required>

        <label for="price">Price per Unit</label>
        <input type="number" id="price" name="price" step="0.01" value="${medicine.price}" required>

        <label for="desc">Description</label>
        <textarea id="desc" name="desc" rows="3">${medicine.desc}</textarea>

        <button type="submit"><i class="fa-solid fa-rotate me-2"></i>Update Medicine</button>
      </form>

      <center>
        <a href="viewmedicinesap" class="back-btn mt-3"><i class="fa-solid fa-arrow-left me-1"></i> Back to Medicines</a>
      </center>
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
