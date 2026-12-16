<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DoctorDashboard.aspx.cs" Inherits="SehatyApp.DoctorDashboard" %>

<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>لوحة تحكم الطبيب</title>

    <link rel="stylesheet" type="text/css" href="~/style.css" runat="server" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-navbar">
            <asp:Button ID="btnBack" runat="server" Text="➔" CssClass="back-btn" OnClick="btnBack_Click" />
            <asp:Button ID="btnLogout" runat="server" Text="تسجيل خروج" CssClass="logout-btn" OnClick="btnLogout_Click" />
        </div>

        <div class="container">
            <div class="doctor-dashboard">
                <h1>لوحة تحكم الطبيب</h1>
                <p>مواعيد اليوم</p>

                <!-- هنا تظهر الكروت تلقائياً أو يمكنك وضع الكروت الثابتة مؤقتاً لزميلتك -->
                <div class="appointment-card">
                    <h3>سارة محمد</h3>
                    <p>الوقت: 09:00 صباحاً</p>
                    <p>العيادة: طب الأسرة</p>
                    <asp:Button ID="btnView1" runat="server" Text="عرض تفاصيل المريض" CssClass="btn" PostBackUrl="PatientDetails.aspx" />
                </div>

                <div class="appointment-card">
                    <h3>خالد أحمد</h3>
                    <p>الوقت: 10:30 صباحاً</p>
                    <p>العيادة: طب الأسرة</p>
                    <asp:Button ID="btnView2" runat="server" Text="عرض تفاصيل المريض" CssClass="btn" PostBackUrl="PatientDetails.aspx" />
                </div>

                <div class="appointment-card">
                    <h3>نورة عبدالله</h3>
                    <p>الوقت: 01:00 مساءً</p>
                    <p>العيادة: طب الأسرة</p>
                    <asp:Button ID="btnView3" runat="server" Text="عرض تفاصيل المريض" CssClass="btn" PostBackUrl="PatientDetails.aspx" />
                </div>
            </div>
        </div>
    </form>
</body>
</html>