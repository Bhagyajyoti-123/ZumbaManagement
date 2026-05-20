<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Batch | Zumba Management</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #fff;
        }
        .card {
            background: rgba(255,255,255,0.08);
            backdrop-filter: blur(12px);
            border: 1px solid rgba(255,255,255,0.15);
            border-radius: 16px;
            padding: 40px 50px;
            width: 440px;
            max-width: 95%;
        }
        h2 { margin-bottom: 28px; color: #e94560; font-size: 1.5rem; }
        label { display: block; margin-bottom: 6px; font-size: 0.85rem; color: #ccc; }
        input, select {
            width: 100%; padding: 10px 14px;
            background: rgba(255,255,255,0.1);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 8px;
            color: #fff;
            font-size: 0.95rem;
            margin-bottom: 20px;
            outline: none;
        }
        input:focus, select:focus { border-color: #e94560; }
        select option { background: #0f3460; }
        .btn-row { display: flex; gap: 12px; }
        button {
            flex: 1; padding: 11px;
            background: #e94560; color: #fff;
            border: none; border-radius: 8px;
            font-size: 0.95rem; font-weight: 600;
            cursor: pointer;
        }
        button:hover { background: #c73652; }
        a.back {
            flex: 1; padding: 11px;
            display: block; text-align: center;
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 8px;
            color: #ccc; text-decoration: none;
            font-size: 0.95rem;
        }
        a.back:hover { background: rgba(255,255,255,0.08); }
    </style>
</head>
<body>
<div class="card">
    <h2>Edit Batch #${batch.bid}</h2>
    <form action="${pageContext.request.contextPath}/BatchController" method="post">
        <input type="hidden" name="action" value="update">
        <input type="hidden" name="bid"    value="${batch.bid}">

        <label for="batchName">Batch Name</label>
        <input type="text" id="batchName" name="batchName"
               value="${batch.batchName}" required>

        <label for="timing">Timing</label>
        <select id="timing" name="timing" required>
            <option value="6:00 AM - 7:00 AM"  <c:if test="${batch.timing == '6:00 AM - 7:00 AM'}">selected</c:if>>6:00 AM – 7:00 AM</option>
            <option value="7:00 AM - 8:00 AM"  <c:if test="${batch.timing == '7:00 AM - 8:00 AM'}">selected</c:if>>7:00 AM – 8:00 AM</option>
            <option value="8:00 AM - 9:00 AM"  <c:if test="${batch.timing == '8:00 AM - 9:00 AM'}">selected</c:if>>8:00 AM – 9:00 AM</option>
            <option value="5:00 PM - 6:00 PM"  <c:if test="${batch.timing == '5:00 PM - 6:00 PM'}">selected</c:if>>5:00 PM – 6:00 PM</option>
            <option value="6:00 PM - 7:00 PM"  <c:if test="${batch.timing == '6:00 PM - 7:00 PM'}">selected</c:if>>6:00 PM – 7:00 PM</option>
            <option value="7:00 PM - 8:00 PM"  <c:if test="${batch.timing == '7:00 PM - 8:00 PM'}">selected</c:if>>7:00 PM – 8:00 PM</option>
        </select>

        <div class="btn-row">
            <a href="${pageContext.request.contextPath}/BatchController?action=list" class="back">← Cancel</a>
            <button type="submit">Update Batch</button>
        </div>
    </form>
</div>
</body>
</html>
