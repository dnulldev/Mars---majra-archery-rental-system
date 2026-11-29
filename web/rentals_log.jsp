<jsp:include page="includes/header.jsp">
    <jsp:param name="pageTitle" value="Rental Tracking Log - Majra Archery" />
</jsp:include>

<jsp:include page="includes/navbar.jsp">
    <jsp:param name="activePage" value="log" />
</jsp:include>

<div class="page-header">
    <div>
        <h1 class="page-title">Rental &amp; Customer Tracking Log</h1>
        <p class="page-subtitle">Track active customers, locked slots, archery clubs, rental times, and rented items or quantities.</p>
    </div>
    <div style="display: flex; gap: 10px; flex-wrap: wrap;">
        <a href="${pageContext.request.contextPath}/range_booking.jsp" class="btn btn-secondary">+ Lock Range Slot</a>
        <a href="${pageContext.request.contextPath}/equipment_rental.jsp" class="btn btn-primary">+ Rent Premise Gear</a>
    </div>
</div>

<section class="card">
    <div class="card-header">
        <h2 class="card-title">Current Rental Records</h2>
        <span class="badge badge-info">Tracking View</span>
    </div>

    <form action="${pageContext.request.contextPath}/RentalLogServlet" method="get" class="filter-bar">
        <div class="form-group">
            <label for="searchKeyword">Search Customer or Archery Club</label>
            <input type="text" id="searchKeyword" name="keyword" placeholder="Type customer name or club name...">
        </div>

        <div class="form-group">
            <label for="rentalType">Rental Type</label>
            <select id="rentalType" name="type">
                <option value="">All Types</option>
                <option value="Range / Slot">Range / Slot</option>
                <option value="Premis Equipment">Premise Equipment (Bow / Arrows)</option>
            </select>
        </div>

        <div class="form-group">
            <label for="statusFilter">Status</label>
            <select id="statusFilter" name="status">
                <option value="">All Statuses</option>
                <option value="Locked">Locked (Paid QR/Transfer)</option>
                <option value="Active">Active Session</option>
                <option value="Completed">Completed / Returned</option>
            </select>
        </div>

        <div class="form-group">
            <button type="submit" class="btn btn-secondary">Filter</button>
        </div>
    </form>

    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Customer</th>
                    <th>Archery Club</th>
                    <th>Type &amp; Item / Slot</th>
                    <th>Quantity</th>
                    <th>Rental Time</th>
                    <th>Payment &amp; Status</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><strong>Ahmad Faris</strong></td>
                    <td>Shah Alam Archery Club</td>
                    <td>Main Archery Range (Slot Locked)</td>
                    <td>1 Slot</td>
                    <td>09:00 - 11:00</td>
                    <td>
                        <span class="badge badge-warning">Locked</span><br>
                        <small style="color: var(--text-muted);">QR Paid</small>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/RentalActionServlet?id=1&action=complete" class="btn btn-secondary btn-sm">Complete</a>
                    </td>
                </tr>
                <tr>
                    <td><strong>Nurul Aina</strong></td>
                    <td>UiTM Archery Club</td>
                    <td>Recurve Bow Set + Arrows (Premise)</td>
                    <td>2 Bows, 12 Arrows</td>
                    <td>15:00 - 16:30</td>
                    <td>
                        <span class="badge badge-info">Active</span><br>
                        <small style="color: var(--text-muted);">Counter Paid</small>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/RentalActionServlet?id=2&action=return" class="btn btn-secondary btn-sm">Return</a>
                    </td>
                </tr>
                <tr>
                    <td><strong>Luqman Hakim</strong></td>
                    <td>- (Individual)</td>
                    <td>Indoor Range - Lane A</td>
                    <td>1 Slot</td>
                    <td>14:00 - 16:00</td>
                    <td>
                        <span class="badge badge-warning">Locked</span><br>
                        <small style="color: var(--text-muted);">Bank Transfer</small>
                    </td>
                    <td>
                        <a href="${pageContext.request.contextPath}/RentalActionServlet?id=3&action=complete" class="btn btn-secondary btn-sm">Complete</a>
                    </td>
                </tr>
                <tr>
                    <td><strong>Hafizuddin</strong></td>
                    <td>- (Individual)</td>
                    <td>Compound Bow Set (Premise)</td>
                    <td>1 Bow</td>
                    <td>11:00 - 12:30</td>
                    <td>
                        <span class="badge badge-success">Completed</span><br>
                        <small style="color: var(--text-muted);">Returned</small>
                    </td>
                    <td>
                        <span style="color: var(--text-muted); font-size: 0.85rem;">Closed</span>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
</section>

<jsp:include page="includes/footer.jsp" />