<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Participants</title>
    <style>
        body { font-family:Arial,sans-serif; background:#f0f2f5; padding:30px; }
        h2  { color:#06923e; margin-bottom:20px; }
        table { width:100%; border-collapse:collapse; background:white;
                box-shadow:0 2px 12px rgba(0,0,0,.1); border-radius:8px; overflow:hidden; }
        th  { background:#06923e; color:white; padding:12px 16px; text-align:left; }
        td  { padding:11px 16px; border-bottom:1px solid #eee; font-size:14px; }
        tr:last-child td { border-bottom:none; }
        tr:hover td { background:#f5fff8; }
        a.edit   { color:#533483; font-weight:bold; text-decoration:none; margin-right:10px; }
        a.del    { color:#e94560; font-weight:bold; text-decoration:none; }
        .top-bar { display:flex; justify-content:space-between; align-items:center; margin-bottom:16px; }
        a.btn    { background:#06923e; color:white; padding:9px 18px; border-radius:5px;
                   text-decoration:none; font-size:13px; }
        .empty   { text-align:center; padding:30px; color:#999; }
    </style>
</head>
<body>
    <div class="top-bar">
        <h2>👤 All Participants</h2>
        <a class="btn" href="${pageContext.request.contextPath}/add-participant.html">+ Add Participant</a>
    </div>

    <table>
        <tr>
            <th>PID</th>
            <th>Name</th>
            <th>Phone</th>
            <th>Email</th>
            <th>Batch ID</th>
            <th>Actions</th>
        </tr>
        <c:choose>
            <c:when test="${empty participants}">
                <tr><td colspan="6" class="empty">No participants found. Add one!</td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="p" items="${participants}">
                    <tr>
                        <td>${p.pid}</td>
                        <td>${p.name}</td>
                        <td>${p.phone}</td>
                        <td>${p.email}</td>
                        <td>${p.bid}</td>
                        <td>
                            <a class="edit" href="${pageContext.request.contextPath}/ParticipantController?action=edit&pid=${p.pid}">Edit</a>
                            <a class="del"  href="${pageContext.request.contextPath}/ParticipantController?action=delete&pid=${p.pid}"
                               onclick="return confirm('Delete this participant?')">Delete</a>
                        </td>
                    </tr>
                </c:forEach>
            </c:otherwise>
        </c:choose>
    </table>
    <br>
    <a href="${pageContext.request.contextPath}/index.html">← Back to Home</a>
</body>
</html>
