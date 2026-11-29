<%
    String role = (String) session.getAttribute("userRole");
    String sessionName = (String) session.getAttribute("userName");
    String sessionClub = (String) session.getAttribute("archeryClub");
    boolean isAdmin = "ADMIN".equalsIgnoreCase(role);
%>

<jsp:include page="includes/header.jsp">
    <jsp:param name="pageTitle" value="Premise Equipment Rental - Majra Archery" />
</jsp:include>

<jsp:include page="includes/navbar.jsp">
    <jsp:param name="activePage" value="equipment" />
</jsp:include>

<div class="page-header">
    <div>
        <h1 class="page-title"><%= isAdmin ? "Manage Premise Equipment Rentals" : "Premise Equipment Rental" %></h1>
        <p class="page-subtitle">
            <%= isAdmin
                ? "Record bow and arrow rentals at the counter, monitor quantities, and track return after each session."
                : "Rent bows, arrows, and archery gear for use strictly inside the shop premises during your session." %>
        </p>
    </div>
    <a href="${pageContext.request.contextPath}<%= isAdmin ? "/rentals_log.jsp" : "/user_home.jsp" %>" class="btn btn-secondary">
        <%= isAdmin ? "View Rental Log" : "Back to Customer Dashboard" %>
    </a>
</div>

<div class="grid-2">
    <!-- Left: Premise Equipment Rental Form -->
    <section class="card">
        <div class="card-header">
            <h2 class="card-title"><%= isAdmin ? "Counter Rental Entry (Admin)" : "Premise Equipment Request Form" %></h2>
            <span class="badge badge-info">In-Premise Only</span>
        </div>

        <form action="${pageContext.request.contextPath}/EquipmentRentalServlet" method="post">
            <div class="form-grid">
                <div class="form-group">
                    <label for="customerName">Customer Name *</label>
                    <input type="text" id="customerName" name="customerName"
                           value="<%= (!isAdmin && sessionName != null) ? sessionName : "" %>"
                           placeholder="e.g. Nurul Aina" required>
                </div>

                <div class="form-group">
                    <label for="archeryClub">Archery Club (If Any)</label>
                    <input type="text" id="archeryClub" name="archeryClub"
                           value="<%= (!isAdmin && sessionClub != null) ? sessionClub : "" %>"
                           placeholder="e.g. UiTM Archery Club / None">
                </div>

                <div class="form-group">
                    <label for="equipmentItem">Equipment Item *</label>
                    <select id="equipmentItem" name="equipmentItem" required>
                        <option value="">-- Select Equipment --</option>
                        <option value="Recurve Bow Set">Recurve Bow Set (Bow)</option>
                        <option value="Compound Bow Set">Compound Bow Set (Bow)</option>
                        <option value="Arrows Bundle (6 pcs)">Arrows Bundle (6 pcs)</option>
                        <option value="Armguard & Finger Tab Set">Armguard &amp; Finger Tab Set</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="quantity">Quantity Rented *</label>
                    <input type="number" id="quantity" name="quantity" min="1" value="1" required>
                </div>

                <div class="form-group">
                    <label for="sessionTime">Rental Time / Session *</label>
                    <input type="text" id="sessionTime" name="sessionTime" placeholder="e.g. 15:00 - 16:30" required>
                </div>

                <div class="form-group">
                    <label for="counterPayment"><%= isAdmin ? "Counter Payment Status *" : "Payment Method *" %></label>
                    <select id="counterPayment" name="counterPayment" required>
                        <% if (isAdmin) { %>
                            <option value="">-- Select Payment Status --</option>
                            <option value="Paid at Counter (Cash/QR)">Paid at Counter (Cash/QR)</option>
                            <option value="Paid via Bank Transfer">Paid via Bank Transfer</option>
                            <option value="Pending">Pending Payment</option>
                        <% } else { %>
                            <option value="">-- Select Payment Method --</option>
                            <option value="Pay at Counter">Pay at Counter Upon Arrival</option>
                            <option value="QR Payment">QR Payment</option>
                        <% } %>
                    </select>
                </div>

                <div class="form-group full">
                    <label for="premiseNote"><%= isAdmin ? "Session &amp; Return Check Notes (Admin)" : "Session Notes (Optional)" %></label>
                    <textarea id="premiseNote" name="premiseNote" rows="3"
                              placeholder="<%= isAdmin ? "e.g. Inspect bow condition and arrow count before and after session." : "e.g. Used strictly inside shop premises until session ends." %>"></textarea>
                </div>

                <div class="form-group full">
                    <button type="submit" class="btn btn-primary">
                        <%= isAdmin ? "Start Premise Rental Session" : "Submit Equipment Rental Request" %>
                    </button>
                </div>
            </div>
        </form>
    </section>

    <!-- Right: Premise Equipment Availability -->
    <section class="card">
        <div class="card-header">
            <h2 class="card-title">Premise Equipment Availability</h2>
            <span class="badge badge-success">In-Premise</span>
        </div>
        <p class="page-subtitle" style="margin-bottom: 14px;">
            Bows, arrows, and archery gear are used inside the shop premises during the rental session and returned when finished.
        </p>
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Equipment</th>
                        <th>Available</th>
                        <% if (isAdmin) { %>
                            <th>In Session</th>
                        <% } %>
                        <th>Status</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>Recurve Bow Set</td>
                        <td>6</td>
                        <% if (isAdmin) { %><td>2</td><% } %>
                        <td><span class="badge badge-success">Available</span></td>
                    </tr>
                    <tr>
                        <td>Compound Bow Set</td>
                        <td>3</td>
                        <% if (isAdmin) { %><td>1</td><% } %>
                        <td><span class="badge badge-success">Available</span></td>
                    </tr>
                    <tr>
                        <td>Arrows Bundle (6 pcs)</td>
                        <td>10</td>
                        <% if (isAdmin) { %><td>4</td><% } %>
                        <td><span class="badge badge-success">Available</span></td>
                    </tr>
                    <tr>
                        <td>Armguard &amp; Finger Tab Set</td>
                        <td>8</td>
                        <% if (isAdmin) { %><td>2</td><% } %>
                        <td><span class="badge badge-warning">Limited</span></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </section>
</div>

<jsp:include page="includes/footer.jsp" />