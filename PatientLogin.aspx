<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientLogin.aspx.cs" Inherits="SehatyApp.PatientLogin" %>

<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>تسجيل دخول المريض</title>
    <link rel="stylesheet" type="text/css" href="~/style.css" runat="server" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="login-box">
                <h1>تسجيل دخول المريض</h1>

                <asp:Label ID="lblError" runat="server" ForeColor="Red" Font-Bold="true" Visible="false" Style="display:block; margin-bottom:15px; text-align:center;"></asp:Label>

                <label>رقم الهوية / الإقامة</label>
                <asp:TextBox ID="txtNationalId" runat="server" placeholder="أدخل رقم الهوية أو الإقامة" required="required"></asp:TextBox>

                <label>كلمة المرور</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="أدخل كلمة المرور" required="required"></asp:TextBox>

                <asp:Button ID="btnLogin" runat="server" Text="تسجيل الدخول" CssClass="btn" OnClick="btnLogin_Click" />

                <a href="#" class="forgot-link">نسيت كلمة المرور؟</a>
            </div>
        </div>
    </form>
    <script src="script.js"></script>
</body>
</html>
