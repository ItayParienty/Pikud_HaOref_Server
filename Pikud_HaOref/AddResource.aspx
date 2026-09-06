<%@ Page Title="הוספת משאב - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddResource.aspx.cs" Inherits="Pikud_HaOref.AddResource" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container { max-width: 700px; margin: 0 auto; background: white; padding: 25px; border-radius: 8px; border: 1px solid var(--border); }
        .form-title { color: var(--navy); font-size: 20px; font-weight: bold; border-bottom: 2px solid var(--border); padding-bottom: 10px; margin-bottom: 15px; }
        .form-table { width: 100%; border-collapse: collapse; }
        .form-table td { padding: 8px; border-bottom: 1px solid #eee; }
        .form-table td:first-child { width: 220px; font-weight: 600; }
        .form-table input[type="text"] { width: 100%; padding: 8px; border: 1px solid var(--border); border-radius: 4px; }
        .btn-save { background: var(--orange); color: white !important; padding: 8px 20px; border: none; border-radius: 4px; font-weight: bold; cursor: pointer; margin-top: 10px; }
        .btn-save:hover { background: var(--orange-hot); }
        .req-star { color: red; font-weight: bold; margin-right: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <div class="form-title">הוספת משאב חדש</div>

        <table class="form-table">
            <tr>
                <td>סוג משאב:</td>
                <td><asp:TextBox ID="txtType" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtType" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>מיקום אחסון:</td>
                <td><asp:TextBox ID="txtStorageLocation" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtStorageLocation" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>כמות:</td>
                <td><asp:TextBox ID="txtAmount" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAmount" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>זמין מיידית?</td>
                <td><asp:CheckBox ID="chkAvailability" runat="server" /></td>
            </tr>
            <tr>
                <td>זמן הגעה משוער (דקות):</td>
                <td><asp:TextBox ID="txtEta" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEta" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>מצב תחזוקת ציוד:</td>
                <td><asp:TextBox ID="txtMaintenance" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtMaintenance" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>קוד צוות משויך:</td>
                <td><asp:TextBox ID="txtAssignedTeams" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAssignedTeams" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>קוד משימה משויכת:</td>
                <td><asp:TextBox ID="txtAssignedMission" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAssignedMission" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
        </table>

        <asp:Button ID="btnSave" runat="server" Text="שמור משאב" CssClass="btn-save" OnClick="btnSave_Click" />
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" style="display:block; margin-top:10px;" />
    </div>
</asp:Content>
