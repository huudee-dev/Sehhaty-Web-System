<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="selectUser.aspx.cs" Inherits="SehatyApp.selectUser" %>

<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>تحديد نوع المستخدم</title>
    <link rel="stylesheet" type="text/css" href="~/style.css" runat="server" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="user-select-box">
                <h1>مرحباً بك في صحتي</h1>
                <p>الرجاء اختيار نوع المستخدم للمتابعة</p>

                <div class="user-options">
                    <asp:Button ID="btnPatient" runat="server" Text="مريض" CssClass="btn option-btn" PostBackUrl="PatientLogin.aspx" />
                    <asp:Button ID="btnDoctor" runat="server" Text="طبيب" CssClass="btn option-btn" PostBackUrl="DoctorLogin.aspx" />
                </div>
            </div>
        </div>
    </form>
    <script src="script.js"></script>
</body>
</html>