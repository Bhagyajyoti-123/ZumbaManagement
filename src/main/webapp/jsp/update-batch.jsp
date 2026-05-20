<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Batch</title>
    <style>
        body { font-family:Arial,sans-serif; background:#f0f2f5;
               display:flex; align-items:center; justify-content:center; min-height:100vh; }
        .card { background:white; padding:36px 44px; border-radius:10px;
                box-shadow:0 4px 20px rgba(0,0,0,.15); width:420px; }
        h3 { color:#533483; margin-bottom:24px; }
        label { display:block; margin-bottom:4px; color:#555; font-size:13px; font-weight:bold; }
        input, select { width:100%; padding:9px 12px; margin-bottom:16px;
                        border:1px solid #ccc; border-radius:5px; font-size:14px; }
        input[type=submit] { background:#533483; color:white; border:none;
                             cursor:pointer; font-size:15px; padding:11px; }
        input[type=submit]:hover { background:#3d2562; }
        a { display:block; text-align:center; margin-top:14px;
            color:#0f3460; font-size:13px; text-decoration:none; }
    </style>
</head>
<body>
    <div class="card">
        <h3>✏️ Edit Batch</h3>
        <form action="${pageContext.request.contextPath}/BatchController" method="post">
            <input type="hidden" name="action" value="update">

            <label>Batch ID</label>
            <input type="number" name="bid" value="${batch.bid}" readonly>

            <label>Batch Name</label>
            <input type="text" name="batchName" value="${batch.batchName}" required>

            <label>Timing</label>
            <select name="timing" required>
                <option value="Morning 6:00 AM" ${batch.timing == 'Morning 6:00 AM' ? 'selected' : ''}>Morning 6:00 AM</option>
                <option value="Morning 7:00 AM" ${batch.timing == 'Morning 7:00 AM' ? 'selected' : ''}>Morning 7:00 AM</option>
                <option value="Morning 8:00 AM" ${batch.timing == 'Morning 8:00 AM' ? 'selected' : ''}>Morning 8:00 AM</option>
                <option value="Evening 5:00 PM" ${batch.timing == 'Evening 5:00 PM' ? 'selected' : ''}>Evening 5:00 PM</option>
                <option value="Evening 6:00 PM" ${batch.timing == 'Evening 6:00 PM' ? 'selected' : ''}>Evening 6:00 PM</option>
                <option value="Evening 7:00 PM" ${batch.timing == 'Evening 7:00 PM' ? 'selected' : ''}>Evening 7:00 PM</option>
            </select>

            <input type="submit" value="Update Batch">
        </form>
        <a href="${pageContext.request.contextPath}/BatchController?action=list">← Back to List</a>
    </div>
</body>
</html>
