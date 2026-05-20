<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Participant</title>
    <style>
        body { font-family:Arial,sans-serif; background:#f0f2f5;
               display:flex; align-items:center; justify-content:center; min-height:100vh; }
        .card { background:white; padding:36px 44px; border-radius:10px;
                box-shadow:0 4px 20px rgba(0,0,0,.15); width:420px; }
        h3 { color:#e94560; margin-bottom:24px; }
        label { display:block; margin-bottom:4px; color:#555; font-size:13px; font-weight:bold; }
        input { width:100%; padding:9px 12px; margin-bottom:16px;
                border:1px solid #ccc; border-radius:5px; font-size:14px; }
        input[type=submit] { background:#e94560; color:white; border:none;
                             cursor:pointer; font-size:15px; padding:11px; }
        input[type=submit]:hover { background:#c73050; }
        a { display:block; text-align:center; margin-top:14px;
            color:#0f3460; font-size:13px; text-decoration:none; }
    </style>
</head>
<body>
    <div class="card">
        <h3>✏️ Edit Participant</h3>
        <form action="${pageContext.request.contextPath}/ParticipantController" method="post">
            <input type="hidden" name="action" value="update">

            <label>Participant ID</label>
            <input type="number" name="pid" value="${participant.pid}" readonly>

            <label>Full Name</label>
            <input type="text" name="name" value="${participant.name}" required>

            <label>Phone</label>
            <input type="text" name="phone" value="${participant.phone}" required>

            <label>Email</label>
            <input type="email" name="email" value="${participant.email}" required>

            <label>Batch ID</label>
            <input type="number" name="bid" value="${participant.bid}" required>

            <input type="submit" value="Update Participant">
        </form>
        <a href="${pageContext.request.contextPath}/ParticipantController?action=list">← Back to List</a>
    </div>
</body>
</html>
