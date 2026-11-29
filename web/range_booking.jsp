<%
    String role = (String) session.getAttribute("userRole");
    String sessionName = (String) session.getAttribute("userName");
    String sessionClub = (String) session.getAttribute("archeryClub");
    boolean isAdmin = "ADMIN".equalsIgnoreCase(role);
%>

<jsp:include page="includes/header.jsp">
    <jsp:param name="pageTitle" value="Range &amp; Slot Booking - Majra Archery" />
</jsp:include>

<jsp:include page="includes/navbar.jsp">
    <jsp:param name="activePage" value="range" />
</jsp:include>

<div class="page-header">
    <div>
        <h1 class="page-title"><%= isAdmin ? "Manage Range Bookings &amp; Lock Slots" : "Book an Archery Range Slot" %></h1>
        <p class="page-subtitle">
            <%= isAdmin
                ? "Check slot availability, lock slots after QR or bank transfer payment, and record daily range preparation reminders."
                : "Select your date, time slot, and archery range. Slots are locked once payment is verified." %>
        </p>
    </div>
    <a href="${pageContext.request.contextPath}<%= isAdmin ? "/dashboard.jsp" : "/user_home.jsp" %>" class="btn btn-secondary">
        <%= isAdmin ? "Back to Admin Dashboard" : "Back to Customer Dashboard" %>
    </a>
</div>

<div class="grid-2">
    <!-- Left: Booking / Lock Slot Form -->
    <section class="card">
        <div class="card-header">
            <h2 class="card-title"><%= isAdmin ? "Lock Slot Form (Admin)" : "Slot Booking Form (Customer)" %></h2>
            <span class="badge badge-info"><%= isAdmin ? "Admin Mode" : "Customer Mode" %></span>
        </div>

        <form action="${pageContext.request.contextPath}/RangeBookingServlet" method="post">
            <div class="form-grid">
                <div class="form-group">
                    <label for="customerName">Customer Name *</label>
                    <input type="text" id="customerName" name="customerName"
                           value="<%= (!isAdmin && sessionName != null) ? sessionName : "" %>"
                           placeholder="e.g. Ahmad Faris" required>
                </div>

                <div class="form-group">
                    <label for="archeryClub">Archery Club (If Any)</label>
                    <input type="text" id="archeryClub" name="archeryClub"
                           value="<%= (!isAdmin && sessionClub != null) ? sessionClub : "" %>"
                           placeholder="e.g. Shah Alam Archery Club / Individual">
                </div>

                <div class="form-group">
                    <label for="rentalDate">Rental Date *</label>
                    <input type="date" id="rentalDate" name="rentalDate" required>
                </div>

                <div class="form-group">
                    <label for="timeSlot">Rental Time / Slot *</label>
                    <select id="timeSlot" name="timeSlot" required>
                        <option value="">-- Select Time Slot --</option>
                        <option value="09:00 - 11:00">09:00 - 11:00 (Morning)</option>
                        <option value="11:00 - 13:00">11:00 - 13:00 (Midday)</option>
                        <option value="14:00 - 16:00">14:00 - 16:00 (Afternoon)</option>
                        <option value="16:00 - 18:00">16:00 - 18:00 (Late Afternoon)</option>
                        <option value="20:00 - 22:00">20:00 - 22:00 (Evening)</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="rangeZone">Range / Lane *</label>
                    <select id="rangeZone" name="rangeZone" required>
                        <option value="">-- Select Range --</option>
                        <option value="Indoor Range - Lane A">Indoor Range - Lane A</option>
                        <option value="Indoor Range - Lane B">Indoor Range - Lane B</option>
                        <option value="Main Archery Range">Main Archery Range</option>
                    </select>
                </div>

                <div class="form-group">
                    <label for="paymentMethod"><%= isAdmin ? "Payment Method &amp; Status *" : "Payment Method *" %></label>
                    <select id="paymentMethod" name="paymentMethod" required>
                        <% if (isAdmin) { %>
                            <option value="">-- Select Payment Status --</option>
                            <option value="QR - Paid (Locked)">QR Payment - Paid (Lock Slot)</option>
                            <option value="Bank Transfer - Paid (Locked)">Bank Transfer - Paid (Lock Slot)</option>
                            <option value="Pending Verification">Pending Payment Verification</option>
                        <% } else { %>
                            <option value="">-- Select Payment Method --</option>
                            <option value="QR Payment">QR Payment (Pending Admin Verification)</option>
                            <option value="Bank Transfer">Bank Transfer (Pending Admin Verification)</option>
                        <% } %>
                    </select>
                </div>

                <div class="form-group">
                    <label for="extraEquipment">Additional Equipment (If Any)</label>
                    <input type="text" id="extraEquipment" name="extraEquipment" placeholder="e.g. Recurve Bow, Arrows">
                </div>

                <div class="form-group">
                    <label for="extraQty">Equipment Quantity</label>
                    <input type="number" id="extraQty" name="extraQty" min="0" value="0">
                </div>

                <% if (isAdmin) { %>
                    <div class="form-group full">
                        <label for="prepReminder">Daily Range Preparation Reminder (Admin)</label>
                        <textarea id="prepReminder" name="prepReminder" rows="3" placeholder="e.g. Prepare target butts, arrange lanes, and check lighting before session starts."></textarea>
                    </div>
                <% } else { %>
                    <div class="form-group full">
                        <label for="customerNote">Booking Notes (Optional)</label>
                        <textarea id="customerNote" name="customerNote" rows="2" placeholder="e.g. Number of shooters or session notes."></textarea>
                    </div>
                <% } %>

                <div class="form-group full">
                    <button type="submit" class="btn btn-primary">
                        <%= isAdmin ? "Save &amp; Lock Slot" : "Submit Slot Booking Request" %>
                    </button>
                </div>
            </div>
        </form>
    </section>

    <!-- Right: Slot Availability & Notes -->
    <div style="display: flex; flex-direction: column; gap: 20px;">
        <section class="card">
            <div class="card-header">
                <h2 class="card-title">Today's Slot Availability</h2>
                <span class="badge badge-success">Availability</span>
            </div>
            <p class="page-subtitle" style="margin-bottom: 14px;">
                Quick slot status reference to prevent overlapping bookings from manual logbooks or chat messages.
            </p>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Time</th>
                            <th>Range / Lane</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>09:00 - 11:00</td>
                            <td>Main Archery Range</td>
                            <td><span class="badge badge-warning">Locked</span></td>
                        </tr>
                        <tr>
                            <td>11:00 - 13:00</td>
                            <td>Main Archery Range</td>
                            <td><span class="badge badge-success">Available</span></td>
                        </tr>
                        <tr>
                            <td>14:00 - 16:00</td>
                            <td>Indoor Range - Lane A</td>
                            <td><span class="badge badge-warning">Locked</span></td>
                        </tr>
                        <tr>
                            <td>16:00 - 18:00</td>
                            <td>Indoor Range - Lane B</td>
                            <td><span class="badge badge-success">Available</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </section>

        <section class="card">
            <div class="card-header">
                <h2 class="card-title"><%= isAdmin ? "Admin Operation Note" : "Slot Lock Guidelines" %></h2>
                <span class="badge badge-warning"><%= isAdmin ? "Reminder" : "Info" %></span>
            </div>
            <p class="page-subtitle">
                <%= isAdmin
                    ? "Every slot locked after QR or bank transfer payment should be tracked in the daily reminder list so the range is ready on time."
                    : "After submitting your request and completing QR or bank transfer payment, Majra Archery Shop staff will lock your slot." %>
            </p>
        </section>
    </div>
</div>

<jsp:include page="includes/footer.jsp" />