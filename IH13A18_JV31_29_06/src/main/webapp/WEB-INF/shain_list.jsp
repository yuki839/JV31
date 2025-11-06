<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.*, model.Shain" %>
<!DOCTYPE html>
<html>
<head>
<title>社員一覧</title>
<style>
body {
  font-family: sans-serif;
  max-width: 900px;
  margin: 40px auto;
  padding: 20px;
  background: #fafafa;
  color: #333;
}

h2 {
  text-align: center;
  margin-bottom: 20px;
}

a.button, button {
  display: inline-block;
  padding: 6px 14px;
  border-radius: 4px;
  font-size: 14px;
  cursor: pointer;
  text-decoration: none;
  border: none;
}
a.button { background: #4285f4; color: #fff; margin-bottom: 15px; }
a.button:hover { background: #3367d6; }
button { background: #e5e7eb; }
button:hover { background: #d1d5db; }


.search-form {
  display: grid;
  grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
  gap: 16px;
  margin-bottom: 20px;
  padding: 16px;
  background: #fff;
  border: 1px solid #ddd;
  border-radius: 6px;
}
.search-form label {
  display: flex;
  flex-direction: column;
  font-weight: 600;
  font-size: 13px;
  color: #444;
}
.search-form input, .search-form select {
  margin-top: 6px;
  padding: 6px 8px;
  border: 1px solid #ccc;
  border-radius: 4px;
}
.search-actions {
  grid-column: 1 / -1;
  display: flex;
  justify-content: flex-end;
  gap: 10px;
}

table {
  width: 100%;
  border-collapse: collapse;
}

th, td {
  border: 1px solid #ddd;
  padding: 10px;
}

th {
  background: #f2f2f2;
}

.bikou-cell {
  max-width: 200px;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
}
.no-data {
  text-align: center;
  color: #777;
  padding: 20px;
}
</style>
</head>
<body>

<h2>社員一覧</h2>
<a href="maintenance?action=add" class="button">新規登録</a>


<form action="maintenance" method="get" class="search-form" id="searchForm">
  <input type="hidden" name="action" value="search">

  <label>氏名
    <input type="text" name="shimei"
      value="<%= request.getParameter("shimei") != null ? request.getParameter("shimei") : "" %>">
  </label>

  <label>性別
    <select name="seibetsu">
      <option value="">全て</option>
      <option value="M" <%= "M".equals(request.getParameter("seibetsu")) ? "selected" : "" %>>男性</option>
      <option value="F" <%= "F".equals(request.getParameter("seibetsu")) ? "selected" : "" %>>女性</option>
      <option value="O" <%= "O".equals(request.getParameter("seibetsu")) ? "selected" : "" %>>その他</option>
    </select>
  </label>

  <label>備考
    <input type="text" name="bikou"
      value="<%= request.getParameter("bikou") != null ? request.getParameter("bikou") : "" %>">
  </label>

  <label>並び替え
    <select name="sortField" id="sortField">
      <option value="">指定なし</option>
      <option value="id" <%= "id".equals(request.getParameter("sortField")) ? "selected" : "" %>>ユーザID</option>
      <option value="name" <%= "name".equals(request.getParameter("sortField")) ? "selected" : "" %>>氏名</option>
      <option value="gender" <%= "gender".equals(request.getParameter("sortField")) ? "selected" : "" %>>性別</option>
      <option value="note" <%= "note".equals(request.getParameter("sortField")) ? "selected" : "" %>>備考</option>
    </select>
    <select name="sortOrder" id="sortOrder">
      <option value="asc" <%= "asc".equals(request.getParameter("sortOrder")) ? "selected" : "" %>>昇順</option>
      <option value="desc" <%= "desc".equals(request.getParameter("sortOrder")) ? "selected" : "" %>>降順</option>
    </select>
  </label>

  <div class="search-actions">
    <button type="submit" style="background:#4285f4;color:#fff;">検索</button>
    <a href="maintenance?action=list" class="button" style="background:#999;">リセット</a>
  </div>
</form>

<table>
  <tr>
    <th>ユーザID</th>
    <th>氏名</th>
    <th>性別</th>
    <th>備考</th>
    <th>操作</th>
  </tr>

  <%
    List<Shain> list = (List<Shain>) request.getAttribute("shainList");
    if (list != null && !list.isEmpty()) {
        for (Shain s : list) {
  %>
  <tr>
    <td><%= s.getId() %></td>
    <td><%= s.getName() %></td>
    <td><%= s.getGenderLabel() %></td>
    <td class="bikou-cell"><%= s.getNote() != null ? s.getNote() : "" %></td>
    <td>
      <form action="maintenance" method="get" style="display:inline;">
        <input type="hidden" name="action" value="edit">
        <input type="hidden" name="id" value="<%= s.getId() %>">
        <button type="submit">編集</button>
      </form>
      <form action="maintenance" method="get" style="display:inline;">
        <input type="hidden" name="action" value="delete">
        <input type="hidden" name="id" value="<%= s.getId() %>">
        <button type="submit" style="background:#ef4444;color:#fff;">削除</button>
      </form>
    </td>
  </tr>
  <% } } else { %>
  <tr>
    <td colspan="5" class="no-data">データがありません</td>
  </tr>
  <% } %>
</table>

<script>
	document.addEventListener('DOMContentLoaded', function() {
	  const sortField = document.getElementById('sortField');
	  const sortOrder = document.getElementById('sortOrder');
	  const searchForm = document.getElementById('searchForm');
	  function autoSubmit() { searchForm.submit(); }
	  sortField.addEventListener('change', autoSubmit);
	  sortOrder.addEventListener('change', autoSubmit);
	});
</script>

</body>
</html>
