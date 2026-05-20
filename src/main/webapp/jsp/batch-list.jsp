<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Batches</title>
    <style>
        body { font-family:Arial,sans-serif; background:#f0f2f5; padding:30px; }
        h2  { color:#0f3460; margin-bottom:20px; }
        table { width:100%; border-collapse:collapse; background:white;
                box-shadow:0 2px 12px rgba(0,0,0,.1); border-radius:8px; overflow:hidden; }
        th  { background:#0f3460; color:white; padding:12px 16px; text-align:left; }
        td  { padding:11px 16px; border-bottom:1px solid #eee; font-size:14px; }
        tr:last-child td { border-bottom:none; }
        tr:hover td { background:#f5f7ff; }
        a.edit   { color:#533483; font-weight:bold; text-decoration:none; margin-right:10px; }
        a.del    { color:#e94560; font-weight:bold; text-decoration:none; }
        .top-bar { display:flex; justify-content:space-between; align-items:center; margin-bottom:16px; }
        a.btn    { background:#0f3460; color:white; padding:9px 18px; border-radius:5px;
                   text-decoration:none; font-size:13px; }
        .empty   { text-align:center; padding:30px; color:#999; }
    </style>
</head>
<body>
    <div class="top-bar">
        <h2>📋 All Batches</h2>
        <a class="btn" href="${pageContext.request.contextPath}/add-batch.html">+ Add Batch</a>
    </div>

    <table>
        <tr>
            <th>Batch ID</th>
            <th>Batch Name</th>
            <th>Timing</th>
            <th>Actions</th>
        </tr>
        <c:choose>
            <c:when test="${empty batches}">
                <tr><td colspan="4" class="empty">No batches found. Add one!</td></tr>
            </c:when>
            <c:otherwise>
                <c:forEach var="b" items="${batches}">
                    <tr>
                        <td>${b.bid}</td>
                        <td>${b.batchName}</td>
                        <td>${b.timing}</td>
                        <td>
                            <a class="edit" href="${pageContext.request.contextPath}/BatchController?action=edit&bid=${b.bid}">Edit</a>
                            <a class="del"  href="${pageContext.request.contextPath}/BatchController?action=delete&bid=${b.bid}"
                               onclick="return confirm('Delete this batch?')">Delete</a>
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
