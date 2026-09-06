<%@ Page Title="הוספת דיווח - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddResponse.aspx.cs" Inherits="Pikud_HaOref.AddResponse" %>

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
        <div class="form-title">הוספת דיווח פעילות כוחות</div>

        <table class="form-table">
            <tr>
                <td>מזהה איום:</td>
                <td><asp:TextBox ID="txtThreatId" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtThreatId" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>סוג פעולה:</td>
                <td><asp:TextBox ID="txtActionType" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtActionType" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>סטטוס תפעולי:</td>
                <td><asp:TextBox ID="txtStatus" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtStatus" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>תאריך דיווח:</td>
                <td><asp:TextBox ID="txtDate" runat="server" placeholder="dd/MM/yyyy" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDate" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>שעת דיווח:</td>
                <td><asp:TextBox ID="txtTime" runat="server" placeholder="HH:mm" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTime" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>קואורדינטות:</td>
                <td><asp:TextBox ID="txtCoords" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCoords" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>קוד משאבים:</td>
                <td><asp:TextBox ID="txtResources" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtResources" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>קוד צוות משויך:</td>
                <td><asp:TextBox ID="txtTeamsAssigned" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtTeamsAssigned" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
        </table>

        <asp:Button ID="btnSave" runat="server" Text="שמור פעילות" CssClass="btn-save" OnClick="btnSave_Click" />
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" style="display:block; margin-top:10px;" />
    </div>
</asp:Content>
