<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Doctors.aspx.cs" Inherits="SehatyApp.Doctors" %>

<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>الأطباء</title>
    <link rel="stylesheet" type="text/css" href="~/style.css" runat="server" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-navbar">
            <asp:Button ID="btnBack" runat="server" CssClass="back-btn" Text="➔" PostBackUrl="PatientHome.aspx" />
            <asp:Button ID="btnLogout" runat="server" CssClass="logout-btn" Text="تسجيل خروج" PostBackUrl="selectUser.aspx" />
        </div>

        <div class="container">
            <h1 class="page-title">الأطباء</h1>

            <div class="doctor-cards">
    <asp:Repeater ID="rptDoctors" runat="server">
        <ItemTemplate>
            <div class="doctor-card">
                <i class="fa-solid fa-user-doctor" style="font-size: 50px; color: #0b8f5a; margin-bottom: 15px;"></i>
                <h3><%# Eval("FullName") %></h3>
                <p><%# Eval("Specialty") %></p>
                <p>مستشفى الشفاء</p>
                <p>⭐ 4.8</p>
                <asp:Button ID="btnBook" runat="server" Text="حجز موعد" CssClass="btn" PostBackUrl="Booking.aspx" />
            </div>
        </ItemTemplate>
    </asp:Repeater>
</div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>
    </form>
    <script src="script.js"></script>
</body>
</html>