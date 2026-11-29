<jsp:include page="includes/header.jsp">
    <jsp:param name="pageTitle" value="Customer Dashboard - Majra Archery" />
</jsp:include>

<jsp:include page="includes/navbar.jsp">
    <jsp:param name="activePage" value="dashboard" />
</jsp:include>

<div class="page-header">
    <div>
        <h1 class="page-title">Customer Dashboard - Majra Archery</h1>
        <p class="page-subtitle">Learn about the Majra Archery Shop rental system, review your booking status, and book a range slot or premise equipment.</p>
    </div>
    <div style="display: flex; gap: 10px; flex-wrap: wrap;">
        <a href="${pageContext.request.contextPath}/range_booking.jsp" class="btn btn-primary">Book Range Slot</a>
        <a href="${pageContext.request.contextPath}/equipment_rental.jsp" class="btn btn-secondary">Rent Premise Equipment</a>
    </div>
</div>

<!-- System Overview & Description -->
<section class="card" style="margin-bottom: 24px; border-left: 4px solid var(--primary);">
    <div class="card-header" style="margin-bottom: 10px;">
        <h2 class="card-title">About Majra Archery Shop Rental System</h2>
        <span class="badge badge-success">System Overview</span>
    </div>
    <p class="page-subtitle" style="margin-top: 0; margin-bottom: 14px;">
        This system helps customers and staff organize archery range bookings and premise equipment rentals more clearly than manual logbooks and chat messages. You can book as an individual or with an archery club, specify your preferred rental time and equipment quantity, and track your booking status in one place.
    </p>
    <div class="grid-2" style="gap: 14px;">
        <div style="background-color: var(--bg-subtle); padding: 14px; border-radius: var(--radius-sm);">
            <strong>Range / Slot Booking</strong>
            <p class="page-subtitle" style="margin-top: 4px;">
                Choose your preferred date, time slot, and range lane. Slots are locked after payment (QR or bank transfer) is verified by shop staff.
            </p>
        </div>
        <div style="background-color: var(--bg-subtle); padding: 14px; border-radius: var(--radius-sm);">
            <strong>Premise Equipment Rental</strong>
            <p class="page-subtitle" style="margin-top: 4px;">
                Bows, arrows, and archery gear rented are for use inside the shop premises throughout your session and returned once your session ends.
            </p>
        </div>
    </div>
</section>

<!-- Customer Summary Cards -->
<section class="grid-4" style="margin-bottom: 24px;">
    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">My Active Bookings</span>
            <span class="badge badge-warning">Locked</span>
        </div>
        <div style="font-size: 1.75rem; font-weight: 700;">1 Slot</div>
        <p class="page-subtitle">Awaiting scheduled session time</p>
    </div>

    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Completed Sessions</span>
            <span class="badge badge-success">Completed</span>
        </div>
        <div style="font-size: 1.75rem; font-weight: 700;">1 Session</div>
        <p class="page-subtitle">Premise equipment session finished</p>
    </div>

    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Equipment Policy</span>
            <span class="badge badge-info">Premise Only</span>
        </div>
        <div style="font-size: 1.2rem; font-weight: 700;">In-Premises</div>
        <p class="page-subtitle">Not taken outside shop premises</p>
    </div>

    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Payment Options</span>
            <span class="badge badge-info">QR / Transfer</span>
        </div>
        <div style="font-size: 1.2rem; font-weight: 700;">QR / Bank / Counter</div>
        <p class="page-subtitle">Follow booking payment details</p>
    </div>
</section>

<!-- Customer Booking History & Status -->
<section class="card">
    <div class="card-header">
        <h2 class="card-title">My Bookings &amp; Rentals</h2>
        <span class="badge badge-info">Customer View</span>
    </div>
    <div class="table-wrap">
        <table>
            <thead>
                <tr>
                    <th>Rental Type</th>
                    <th>Archery Club</th>
                    <th>Item / Slot &amp; Quantity</th>
                    <th>Rental Time</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td>Range Slot</td>
                    <td>Shah Alam Archery Club</td>
                    <td>Main Archery Range (1 Slot)</td>
                    <td>09:00 - 11:00</td>
                    <td><span class="badge badge-warning">Slot Locked</span></td>
                </tr>
                <tr>
                    <td>Premise Equipment</td>
                    <td>- (Individual)</td>
                    <td>Recurve Bow Set + Arrows (1 Set)</td>
                    <td>15:00 - 16:30</td>
                    <td><span class="badge badge-success">Completed</span></td>
                </tr>
            </tbody>
        </table>
    </div>
</section>

<jsp:include page="includes/footer.jsp" />