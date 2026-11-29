<%
    String currentRole = (String) session.getAttribute("userRole");
    String currentName = (String) session.getAttribute("userName");
    boolean isAdmin = "ADMIN".equalsIgnoreCase(currentRole);
    boolean isUser = "USER".equalsIgnoreCase(currentRole);
    boolean isLoggedIn = isAdmin || isUser;
%>
<header class="topbar">
    <div class="topbar-inner <%= !isLoggedIn ? "topbar-guest" : "" %>">
        <a href="${pageContext.request.contextPath}<%= isAdmin ? "/dashboard.jsp" : (isUser ? "/user_home.jsp" : "/auth.jsp") %>" class="brand">
            <img src="${pageContext.request.contextPath}/assets/images/majra-logo.png"
                 alt="Majra Archery Shop Logo"
                 class="brand-logo-img">
            <div class="brand-text">
                <strong>MaRS <span class="brand-tag">Majra Archery</span></strong>
                <span>Academy &amp; Training Centre</span>
            </div>
        </a>

        <% if (isLoggedIn) { %>
            <nav class="nav-links" aria-label="Main Navigation">
                <% if (isAdmin) { %>
                    <a href="${pageContext.request.contextPath}/dashboard.jsp"
                       class="nav-link ${param.activePage == 'dashboard' ? 'active' : ''}">Dashboard</a>
                    <a href="${pageContext.request.contextPath}/range_booking.jsp"
                       class="nav-link ${param.activePage == 'range' ? 'active' : ''}">Range &amp; Lock Slot</a>
                    <a href="${pageContext.request.contextPath}/equipment_rental.jsp"
                       class="nav-link ${param.activePage == 'equipment' ? 'active' : ''}">Equipment</a>
                    <a href="${pageContext.request.contextPath}/rentals_log.jsp"
                       class="nav-link ${param.activePage == 'log' ? 'active' : ''}">Rental Log</a>
                <% } else { %>
                    <a href="${pageContext.request.contextPath}/user_home.jsp"
                       class="nav-link ${param.activePage == 'dashboard' ? 'active' : ''}">My Dashboard</a>
                    <a href="${pageContext.request.contextPath}/range_booking.jsp"
                       class="nav-link ${param.activePage == 'range' ? 'active' : ''}">Book Range Slot</a>
                    <a href="${pageContext.request.contextPath}/equipment_rental.jsp"
                       class="nav-link ${param.activePage == 'equipment' ? 'active' : ''}">Premise Equipment</a>
                <% } %>
            </nav>

            <div class="topbar-meta" style="display: flex; align-items: center; gap: 10px;">
                <span class="shift-pill"><%= isAdmin ? "Admin" : "Customer" %><%= currentName != null ? ": " + currentName : "" %></span>
                <a href="${pageContext.request.contextPath}/AuthServlet?action=logout" class="btn btn-secondary btn-sm">Logout</a>
            </div>
        <% } %>
    </div>
</header>
<main class="main-content">
    <div class="container">