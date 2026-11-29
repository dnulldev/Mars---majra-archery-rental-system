<jsp:include page="includes/header.jsp">
    <jsp:param name="pageTitle" value="Admin Dashboard - Majra Archery" />
</jsp:include>

<jsp:include page="includes/navbar.jsp">
    <jsp:param name="activePage" value="dashboard" />
</jsp:include>

<div class="page-header">
    <div>
        <h1 class="page-title">Admin Operations Dashboard</h1>
        <p class="page-subtitle">Daily overview of locked range slots, active premise equipment rentals, payment verifications, and range preparation reminders.</p>
    </div>
    <div style="display: flex; gap: 10px; flex-wrap: wrap;">
        <a href="${pageContext.request.contextPath}/range_booking.jsp" class="btn btn-secondary">Book / Lock Slot</a>
        <a href="${pageContext.request.contextPath}/equipment_rental.jsp" class="btn btn-primary">Rent Premise Gear</a>
    </div>
</div>

<%
    String statusMsg = request.getParameter("msg");
    if (statusMsg != null && !statusMsg.trim().isEmpty()) {
%>
<div class="card" style="margin-bottom: 20px; border-left: 4px solid var(--primary); background-color: var(--primary-soft);">
    <strong>System Status:</strong> <%= statusMsg %>
</div>
<%
    }
%>

<!-- Admin Summary Cards -->
<section class="grid-4" style="margin-bottom: 24px;">
    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Locked Slots Today</span>
            <span class="badge badge-warning">Locked</span>
        </div>
        <div style="font-size: 1.75rem; font-weight: 700;">4 Slots</div>
        <p class="page-subtitle">Confirmed via QR &amp; Bank Transfer</p>
    </div>

    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Active Premise Rentals</span>
            <span class="badge badge-info">In-Premise</span>
        </div>
        <div style="font-size: 1.75rem; font-weight: 700;">3 Sessions</div>
        <p class="page-subtitle">Bows &amp; arrows currently in use</p>
    </div>

    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Pending Verification</span>
            <span class="badge badge-warning">Pending</span>
        </div>
        <div style="font-size: 1.75rem; font-weight: 700;">2 Requests</div>
        <p class="page-subtitle">Awaiting admin payment confirmation</p>
    </div>

    <div class="card">
        <div class="card-header" style="margin-bottom: 8px;">
            <span class="page-subtitle" style="margin-top: 0;">Prep Reminders</span>
            <span class="badge badge-success">Daily Check</span>
        </div>
        <div style="font-size: 1.75rem; font-weight: 700;">2 Ranges</div>
        <p class="page-subtitle">Require setup before session start</p>
    </div>
</section>

<div class="grid-2">
    <!-- Daily Range Preparation Reminders -->
    <section class="card">
        <div class="card-header">
            <h2 class="card-title">Daily Range Preparation Reminders (Admin)</h2>
            <span class="badge badge-warning">Daily</span>
        </div>
        <div class="table-wrap">
            <table>
                <thead>
                    <tr>
                        <th>Time</th>
                        <th>Range / Lane</th>
                        <th>Preparation Notes</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>09:00 - 11:00</td>
                        <td>Main Archery Range</td>
                        <td>Set up target butts &amp; check lane distance for Shah Alam Archery Club</td>
                    </tr>
                    <tr>
                        <td>14:00 - 16:00</td>
                        <td>Indoor Range - Lane A</td>
                        <td>Verify lane lighting &amp; confirm slot lock after bank transfer</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </section>

    <!-- Operational Workflow Guide -->
    <section class="card">
        <div class="card-header">
            <h2 class="card-title">Customer &amp; Admin Workflow</h2>
            <span class="badge badge-info">Operations</span>
        </div>
        <div style="display: flex; flex-direction: column; gap: 14px;">
            <div>
                <strong>Customer Flow:</strong>
                <p class="page-subtitle">
                    Check available range slots or premise equipment, submit booking details (Name, Archery Club if any, rental time, and item/quantity), and complete payment.
                </p>
            </div>
            <div>
                <strong>Admin / Staff Flow:</strong>
                <p class="page-subtitle">
                    Verify QR, bank transfer, or counter payments, lock slots in the system, monitor daily range preparation reminders, and track active customers and premise equipment returns.
                </p>
            </div>
            <div style="display: flex; gap: 10px; flex-wrap: wrap; padding-top: 4px;">
                <a href="${pageContext.request.contextPath}/rentals_log.jsp" class="btn btn-secondary">Open Rental Log</a>
                <a href="${pageContext.request.contextPath}/range_booking.jsp" class="btn btn-primary">Manage Range Slots</a>
            </div>
        </div>
    </section>
</div>

<jsp:include page="includes/footer.jsp" />