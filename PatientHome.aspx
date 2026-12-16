<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientHome.aspx.cs" Inherits="SehatyApp.PatientHome" %>

<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>الرئيسية</title>
    <link rel="stylesheet" type="text/css" href="~/style.css" runat="server" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-navbar">
            <asp:Button ID="btnBack" runat="server" CssClass="back-btn" OnClick="btnBack_Click" Text="➔" PostBackUrl="selectUser.aspx" />
            <asp:Button ID="btnLogout" runat="server" CssClass="logout-btn" OnClick="btnLogout_Click" Text="تسجيل خروج" PostBackUrl="selectUser.aspx" />
        </div>

        <div class="container">
            <div class="home-header">
                <h1>مرحباً، <asp:Label ID="lblPatientName" runat="server" Text="المريض"></asp:Label></h1>
                <p>نتمنى لك دوام الصحة والعافية</p>
            </div>

            <div class="appointment-card">
                <h2>موعدك القادم</h2>
                <p><strong>الطبيب:</strong> <asp:Label ID="lblDoctor" runat="server" Text="-"></asp:Label></p>
                <p><strong>التخصص:</strong> <asp:Label ID="lblSpecialty" runat="server" Text="-"></asp:Label></p>
                <p><strong>التاريخ:</strong> <asp:Label ID="lblDate" runat="server" Text="-"></asp:Label></p>
                <p><strong>الوقت:</strong> <asp:Label ID="lblTime" runat="server" Text="-"></asp:Label></p>
            </div>

            <div class="services">
                <div class="service-card">
                    <i class="fa-solid fa-user-doctor"></i>
                    <h3>الأطباء</h3>
                    <asp:Button ID="btnDoctors" runat="server" Text="عرض الأطباء" CssClass="btn" PostBackUrl="Doctors.aspx" />
                </div>

                <div class="service-card">
                    <i class="fa-solid fa-calendar-check"></i>
                    <h3>المواعيد</h3>
                    <asp:Button ID="btnAppointments" runat="server" Text="عرض المواعيد" CssClass="btn" PostBackUrl="Appointments.aspx" />
                </div>

                <div class="service-card">
                    <i class="fa-solid fa-bell"></i>
                    <h3>الإشعارات</h3>
                    <asp:Button ID="btnNotifications" runat="server" Text="عرض الإشعارات" CssClass="btn" PostBackUrl="Notification.aspx" />
                </div>
            </div>
        </div>
    </form>
    <script src="script.js"></script>
</body>
</html>