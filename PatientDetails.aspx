
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PatientDetails.aspx.cs" Inherits="SehatyApp.PatientDetails" %>

<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head runat="server">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>تفاصيل المريض</title>
    <link rel="stylesheet" type="text/css" href="~/style.css" runat="server" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">
</head>
<body>
    <form id="form1" runat="server">
        <div class="top-navbar">
            <asp:Button ID="btnBack" runat="server" CssClass="back-btn" Text="➔" PostBackUrl="DoctorDashboard.aspx" />
            <asp:Button ID="btnLogout" runat="server" CssClass="logout-btn" Text="تسجيل خروج" PostBackUrl="selectUser.aspx" />
        </div>

        <div class="container">
            <div class="patient-details">
                <h1>تفاصيل المريض</h1>

                <div class="details-card">
                    <p><strong>الاسم:</strong> <asp:Label ID="lblName" runat="server" Text="-"></asp:Label></p>
                    <p><strong>رقم الهوية:</strong> <asp:Label ID="lblNationalId" runat="server" Text="-"></asp:Label></p>
                    <p><strong>العمر:</strong> <asp:Label ID="lblAge" runat="server" Text="-"></asp:Label></p>
                    <p><strong>الجنس:</strong> <asp:Label ID="lblGender" runat="server" Text="-"></asp:Label></p>
                    <p><strong>رقم الجوال:</strong> <asp:Label ID="lblPhone" runat="server" Text="-"></asp:Label></p>
                </div>

                <div class="details-card">
                    <h2>تفاصيل الموعد</h2>
                    <p><strong>التاريخ:</strong> <asp:Label ID="lblDate" runat="server" Text="-"></asp:Label></p>
                    <p><strong>الوقت:</strong> <asp:Label ID="lblTime" runat="server" Text="-"></asp:Label></p>
                    <p><strong>التخصص:</strong> <asp:Label ID="lblSpecialty" runat="server" Text="-"></asp:Label></p>
                    <p><strong>سبب الزيارة:</strong> <asp:Label ID="lblReason" runat="server" Text="-"></asp:Label></p>
                </div>

                <asp:Button ID="btnVisitForm" runat="server" Text="فتح نموذج ملخص الزيارة" CssClass="btn" PostBackUrl="visit-form.aspx" />
            </div>
        </div>
    </form>
    <script src="script.js"></script>
</body>
</html>