<%
    String authMsg = request.getParameter("msg");
    String initialMode = request.getParameter("mode");
    boolean isSignupInitial = "signup".equalsIgnoreCase(initialMode);
%>

<jsp:include page="includes/header.jsp">
    <jsp:param name="pageTitle" value="Login &amp; Sign Up - Majra Archery" />
</jsp:include>

<jsp:include page="includes/navbar.jsp">
    <jsp:param name="activePage" value="dashboard" />
</jsp:include>

<div class="auth-wrapper">
    <div class="page-header" style="margin-bottom: 16px;">
        <div>
            <h1 class="page-title">Majra Archery Account Access</h1>
            <p class="page-subtitle">Choose <strong>Login</strong> for Admin or existing customers, or <strong>Sign Up</strong> to create a new customer account.</p>
        </div>
    </div>

    <%
        if (authMsg != null && !authMsg.trim().isEmpty()) {
    %>
    <div class="card" style="margin-bottom: 16px; border-left: 4px solid var(--primary); background-color: var(--primary-soft);">
        <strong>Notice:</strong> <%= authMsg %>
    </div>
    <%
        }
    %>

    <section class="card">
        <div class="auth-tabs" role="tablist">
            <button type="button"
                    id="tabLogin"
                    class="auth-tab-btn <%= !isSignupInitial ? "active" : "" %>"
                    onclick="switchAuthTab('login')">
                Login (Admin / User)
            </button>
            <button type="button"
                    id="tabSignup"
                    class="auth-tab-btn <%= isSignupInitial ? "active" : "" %>"
                    onclick="switchAuthTab('signup')">
                Sign Up (New User)
            </button>
        </div>

        <!-- LOGIN PANEL -->
        <div id="panelLogin" class="auth-panel <%= !isSignupInitial ? "active" : "" %>">
            <div class="card-header">
                <h2 class="card-title">Account Login</h2>
                <span class="badge badge-info">Admin &amp; User</span>
            </div>

            <form action="${pageContext.request.contextPath}/AuthServlet" method="post">
                <input type="hidden" name="actionType" value="login">

                <div class="form-grid">
                    <div class="form-group full">
                        <label for="loginRole">Account Role *</label>
                        <select id="loginRole" name="role" required>
                            <option value="USER">User / Customer </option>
                            <option value="ADMIN">Admin / Shop Staff </option>
                        </select>
                    </div>

                    <div class="form-group full">
                        <label for="loginIdentifier">Email or Username *</label>
                        <input type="text" id="loginIdentifier" name="identifier" placeholder="e.g. customer@majra.com or admin" required>
                    </div>

                    <div class="form-group full">
                        <label for="loginPassword">Password *</label>
                        <input type="password" id="loginPassword" name="password" placeholder="Enter your password" required>
                    </div>

                    <div class="form-group full" style="margin-top: 6px;">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Login</button>
                    </div>
                </div>
            </form>
        </div>

        <!-- SIGN UP PANEL -->
        <div id="panelSignup" class="auth-panel <%= isSignupInitial ? "active" : "" %>">
            <div class="card-header">
                <h2 class="card-title">Create New User Account</h2>
                <span class="badge badge-success">New User</span>
            </div>

            <form action="${pageContext.request.contextPath}/AuthServlet" method="post">
                <input type="hidden" name="actionType" value="signup">
                <input type="hidden" name="role" value="USER">

                <div class="form-grid">
                    <div class="form-group full">
                        <label for="signupName">Full Name *</label>
                        <input type="text" id="signupName" name="fullName" placeholder="e.g. Muhammad Danial Hakimi" required>
                    </div>

                    <div class="form-group">
                        <label for="signupEmail">Email *</label>
                        <input type="email" id="signupEmail" name="email" placeholder="name@example.com" required>
                    </div>

                    <div class="form-group">
                        <label for="signupPhone">Phone Number *</label>
                        <input type="tel" id="signupPhone" name="phone" placeholder="01X-XXXXXXX" required>
                    </div>

                    <div class="form-group full">
                        <label for="signupClub">Archery Club (If Any)</label>
                        <input type="text" id="signupClub" name="archeryClub" placeholder="e.g. Shah Alam Archery Club / None">
                    </div>

                    <div class="form-group">
                        <label for="signupPassword">Password *</label>
                        <input type="password" id="signupPassword" name="password" placeholder="At least 6 characters" required>
                    </div>

                    <div class="form-group">
                        <label for="signupConfirmPassword">Confirm Password *</label>
                        <input type="password" id="signupConfirmPassword" name="confirmPassword" placeholder="Re-enter password" required>
                    </div>

                    <div class="form-group full" style="margin-top: 6px;">
                        <button type="submit" class="btn btn-primary" style="width: 100%;">Sign Up &amp; Go to Login</button>
                    </div>
                </div>
            </form>
        </div>
    </section>
</div>

<script>
    function switchAuthTab(mode) {
        var tabLogin = document.getElementById("tabLogin");
        var tabSignup = document.getElementById("tabSignup");
        var panelLogin = document.getElementById("panelLogin");
        var panelSignup = document.getElementById("panelSignup");

        if (mode === "signup") {
            tabSignup.classList.add("active");
            tabLogin.classList.remove("active");
            panelSignup.classList.add("active");
            panelLogin.classList.remove("active");
        } else {
            tabLogin.classList.add("active");
            tabSignup.classList.remove("active");
            panelLogin.classList.add("active");
            panelSignup.classList.remove("active");
        }
    }
</script>

<jsp:include page="includes/footer.jsp" />