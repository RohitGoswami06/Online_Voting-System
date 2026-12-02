const container = document.getElementById("container");
const toggleBtn = document.getElementById("toggleBtn");

let signupActive = false;

toggleBtn.addEventListener("click", () => {
    container.classList.toggle("active");
    signupActive = !signupActive;
    toggleBtn.textContent = signupActive ? "Admin Login" : "Admin Sign Up";
});

// SIGNUP HANDLER
function handleSignup(event) {
    event.preventDefault();
    
    const formData = new FormData(event.target);
    const adminName = formData.get('adminName');
    const email = formData.get('email');
    const phone = formData.get('phone');
    const password = formData.get('password');
    
    // Save admin data to localStorage
    const adminData = { adminName, email, phone, password };
    localStorage.setItem('adminData', JSON.stringify(adminData));
    
    alert('Account Created Successfully!');
    event.target.reset();
    
    // Switch to login form
    container.classList.remove("active");
    signupActive = false;
    toggleBtn.textContent = "Admin Sign Up";
    
    return false;
}

// LOGIN HANDLER
function handleLogin(event) {
    event.preventDefault();
    
    const formData = new FormData(event.target);
    const adminId = formData.get('adminId');
    const password = formData.get('password');
    
    if (adminId && password) {
        localStorage.setItem("adminLoggedIn", "true");
        alert("Login Successful");
        window.location.href = "Admin_Dashboard.jsp";
    } else {
        alert("Invalid Login Details");
    }
    
    return false;
}
