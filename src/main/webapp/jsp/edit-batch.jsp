<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Edit Batch</title>
  <style>
    body { font-family: Arial, sans-serif; background: #f0f4f8; display: flex; justify-content: center; padding: 40px; }
    .center { margin: auto; width: 60%; border: 3px solid #2222FF; padding: 30px; background: white; border-radius: 8px; }
    h3 { color: #2222FF; margin-bottom: 20px; }
    label { display: block; margin-top: 14px; font-weight: bold; color: #333; }
    input, select { width: 100%; padding: 8px; margin-top: 4px; border: 1px solid #ccc; border-radius: 4px; }
    input[type=submit] { margin-top: 20px; background: #228B22; color: white; border: none; cursor: pointer; font-size: 15px; padding: 10px; }
    input[type=submit]:hover { background: #006400; }
    a { display: inline-block; margin-top: 15px; color: #2222FF; }
  </style>
</head>
<body>
  <div class="center">
    <h3>✏️ Edit Batch (ID: ${batch.bid})</h3>
    <form action="BatchController" method="post">
      <input type="hidden" name="action" value="update">
      <input type="hidden" name="bid"    value="${batch.bid}">

      <label>Batch Name:</label>
      <input type="text" name="batchName" value="${batch.batchName}" required>

      <label>Timing:</label>
      <select name="timing" required>
        <option value="6:00 AM - 7:00 AM"  ${batch.timing == '6:00 AM - 7:00 AM'  ? 'selected' : ''}>6:00 AM – 7:00 AM</option>
        <option value="7:00 AM - 8:00 AM"  ${batch.timing == '7:00 AM - 8:00 AM'  ? 'selected' : ''}>7:00 AM – 8:00 AM</option>
        <option value="8:00 AM - 9:00 AM"  ${batch.timing == '8:00 AM - 9:00 AM'  ? 'selected' : ''}>8:00 AM – 9:00 AM</option>
        <option value="5:00 PM - 6:00 PM"  ${batch.timing == '5:00 PM - 6:00 PM'  ? 'selected' : ''}>5:00 PM – 6:00 PM</option>
        <option value="6:00 PM - 7:00 PM"  ${batch.timing == '6:00 PM - 7:00 PM'  ? 'selected' : ''}>6:00 PM – 7:00 PM</option>
        <option value="7:00 PM - 8:00 PM"  ${batch.timing == '7:00 PM - 8:00 PM'  ? 'selected' : ''}>7:00 PM – 8:00 PM</option>
      </select>

      <label>Days:</label>
      <select name="days" required>
        <option value="Mon-Wed-Fri"  ${batch.days == 'Mon-Wed-Fri'  ? 'selected' : ''}>Mon-Wed-Fri</option>
        <option value="Tue-Thu-Sat"  ${batch.days == 'Tue-Thu-Sat'  ? 'selected' : ''}>Tue-Thu-Sat</option>
        <option value="Mon to Sat"   ${batch.days == 'Mon to Sat'   ? 'selected' : ''}>Mon to Sat</option>
        <option value="Weekends"     ${batch.days == 'Weekends'     ? 'selected' : ''}>Weekends Only</option>
      </select>

      <input type="submit" value="Update Batch">
    </form>
    <a href="BatchController?action=list">← Back to Batch List</a>
  </div>
</body>
</html>
