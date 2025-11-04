<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>MediStore | Register</title>

  <!-- Bootstrap & Icons -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
  <link href="https://unpkg.com/aos@2.3.1/dist/aos.css" rel="stylesheet">
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">

  <style>
    * { font-family: 'Poppins', sans-serif; scroll-behavior: smooth; }

    body {
      background: url('https://thumbs.dreamstime.com/b/medicine-pharmaceutics-health-care-people-concept-happy-female-pharmacist-giving-medications-to-senior-male-customer-smiling-141947516.jpg') no-repeat center center fixed;
      background-size: cover;
      min-height: 100vh;
      color: #fff;
    }

    .overlay {
      background: rgba(13, 37, 88, 0.7);
      min-height: 100vh;
      padding-top: 100px;
    }

    /* Navbar */
    .navbar {
      background: linear-gradient(90deg, #0d2558, #133e91);
      padding: 15px 0;
    }
    .navbar-brand {
      font-weight: 700; color: #fff !important; font-size: 1.6rem;
    }
    .nav-link {
      color: #fff !important; font-weight: 500; transition: 0.3s;
    }
    .nav-link:hover { color: #ffd700 !important; transform: scale(1.05); }

    /* Header */
    .register-header {
      text-align: center;
      color: #fff;
      font-weight: 700;
      font-size: 2.3rem;
      margin-bottom: 30px;
      animation: fadeInDown 1.2s ease;
    }
    @keyframes fadeInDown {
      0% { opacity: 0; transform: translateY(-40px); }
      100% { opacity: 1; transform: translateY(0); }
    }

    /* Toggle Buttons */
    .toggle-buttons {
      text-align: center;
      margin-bottom: 30px;
    }
    .toggle-buttons button {
      border: none;
      padding: 12px 25px;
      border-radius: 30px;
      background-color: #0d2558;
      color: #fff;
      font-weight: 600;
      margin: 0 10px;
      transition: 0.3s;
    }
    .toggle-buttons button.active {
      background-color: #ffd700;
      color: #0d2558;
    }
    .toggle-buttons button:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-2px);
    }

    /* Form Card */
    .form-card {
      background: rgba(255, 255, 255, 0.95);
      border-radius: 18px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.3);
      padding: 35px 30px;
      max-width: 480px;
      margin: auto;
      color: #0d2558;
      animation: fadeInUp 1s ease;
    }
    @keyframes fadeInUp {
      from { opacity: 0; transform: translateY(40px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .form-card h3 {
      text-align: center;
      color: #0d2558;
      margin-bottom: 25px;
      font-weight: 600;
    }

    .form-control {
      border-radius: 8px;
      border: 1px solid #ccc;
      padding: 10px 12px;
      transition: 0.3s;
    }
    .form-control:focus {
      border-color: #133e91;
      box-shadow: 0 0 6px rgba(19, 62, 145, 0.3);
    }

    button[type="submit"] {
      width: 100%;
      margin-top: 15px;
      background-color: #0d2558;
      color: white;
      border: none;
      padding: 12px;
      border-radius: 30px;
      font-size: 16px;
      font-weight: 600;
      transition: 0.3s ease;
    }
    button[type="submit"]:hover {
      background-color: #ffd700;
      color: #0d2558;
      transform: translateY(-2px);
    }

    .status-msg {
      text-align: center;
      background: #f0f4ff;
      color: #0d2558;
      padding: 10px;
      border-radius: 8px;
      border: 1px solid #133e91;
      font-weight: 500;
      margin-bottom: 15px;
    }

    footer {
      background: linear-gradient(90deg, #133e91, #0d2558);
      color: #fff;
      text-align: center;
      padding: 25px 0;
      font-size: 15px;
      margin-top: 80px;
    }
  </style>
</head>

<body>
  <div class="overlay">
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
            <li class="nav-item"><a class="nav-link active" href="register.jsp">Register</a></li>
            <li class="nav-item"><a class="nav-link" href="login.jsp">Login</a></li>
            <li class="nav-item"><a class="nav-link" href="aboutus.jsp">About Us</a></li>
            <li class="nav-item"><a class="nav-link" href="contactus.jsp">Contact</a></li>
          </ul>
        </div>
      </div>
    </nav>

    <h2 class="register-header" data-aos="fade-down">Create Your Account</h2>

    <!-- Toggle Buttons -->
    <div class="toggle-buttons" data-aos="fade-up">
      <button id="supplierBtn" class="active">Supplier</button>
      <button id="customerBtn">Customer</button>
    </div>

    <!-- Supplier Form -->
    <div class="form-card" id="supplierForm" data-aos="fade-right">
      <h3><i class="fa-solid fa-truck-medical me-2"></i>Supplier Registration</h3>
      <% if (request.getAttribute("s_status") != null) { %>
        <div class="status-msg"><%= request.getAttribute("s_status") %></div>
      <% } %>
      <form action="savesupplier">
        <input type="text" name="name" class="form-control mb-3" placeholder="Full Name" required>
        <input type="text" name="company" class="form-control mb-3" placeholder="Company Name">
        <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
        <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
        <input type="text" name="mobile" class="form-control mb-3" placeholder="Mobile (10 digits)" pattern="[0-9]{10}" maxlength="10" required>
        <textarea name="address" class="form-control mb-3" rows="3" placeholder="Address" required></textarea>
        <button type="submit">Register Supplier</button>
      </form>
    </div>

    <!-- Customer Form -->
    <div class="form-card d-none" id="customerForm" data-aos="fade-left">
      <h3><i class="fa-solid fa-user me-2"></i>Customer Registration</h3>
      <% if (request.getAttribute("c_status") != null) { %>
        <div class="status-msg"><%= request.getAttribute("c_status") %></div>
      <% } %>
      <form action="savecustomer">
        <input type="text" name="name" class="form-control mb-3" placeholder="Full Name" required>
        <input type="email" name="email" class="form-control mb-3" placeholder="Email" required>
        <input type="password" name="password" class="form-control mb-3" placeholder="Password" required>
        <input type="text" name="mobile" class="form-control mb-3" placeholder="Mobile (10 digits)" pattern="[0-9]{10}" maxlength="10" required>
        <textarea name="address" class="form-control mb-3" rows="3" placeholder="Address" required></textarea>
        <button type="submit">Register Customer</button>
      </form>
    </div>

    <footer>
      &copy; 2025 MediStore | Designed with ❤️ for Smarter Healthcare
    </footer>
  </div>

  <!-- JS -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/aos@2.3.1/dist/aos.js"></script>
<script>
  AOS.init({ duration: 1000, once: true });

  const supplierBtn = document.getElementById("supplierBtn");
  const customerBtn = document.getElementById("customerBtn");
  const supplierForm = document.getElementById("supplierForm");
  const customerForm = document.getElementById("customerForm");

  supplierBtn.addEventListener("click", () => {
    supplierBtn.classList.add("active");
    customerBtn.classList.remove("active");
    supplierForm.classList.remove("d-none");
    customerForm.classList.add("d-none");
  });

  customerBtn.addEventListener("click", () => {
    customerBtn.classList.add("active");
    supplierBtn.classList.remove("active");
    customerForm.classList.remove("d-none");
    supplierForm.classList.add("d-none");
  });

  // ✅ Automatically show correct form after submission
  <% if (request.getAttribute("c_status") != null) { %>
    document.addEventListener("DOMContentLoaded", () => {
      customerBtn.click(); // Show customer form
    });
  <% } else if (request.getAttribute("s_status") != null) { %>
    document.addEventListener("DOMContentLoaded", () => {
      supplierBtn.click(); // Show supplier form
    });
  <% } %>
</script>
  
</body>
</html>
