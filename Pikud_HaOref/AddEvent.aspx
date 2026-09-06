<%@ Page Title="הוספת אירוע - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddEvent.aspx.cs" Inherits="Pikud_HaOref.AddEvent" %>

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
        <div class="form-title">פתיחת אירוע חירום חדש</div>

        <table class="form-table">
            <tr>
                <td>שם האירוע:</td>
                <td><asp:TextBox ID="txtEventName" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEventName" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>תאריך התחלה:</td>
                <td><asp:TextBox ID="txtStartDate" runat="server" placeholder="dd/MM/yyyy" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtStartDate" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>תאריך סיום:</td>
                <td><asp:TextBox ID="txtEndDate" runat="server" placeholder="dd/MM/yyyy" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEndDate" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>מיקום:</td>
                <td><asp:TextBox ID="txtLocation" runat="server" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtLocation" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
            <tr>
                <td>אירוע פעיל כרגע?</td>
                <td><asp:CheckBox ID="chkInProgress" runat="server" /></td>
            </tr>
            <tr>
                <td>תיאור ופרטים:</td>
                <td><asp:TextBox ID="txtDescription" runat="server" TextMode="MultiLine" Rows="3" /> <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDescription" ErrorMessage="*" CssClass="req-star" Display="Dynamic" /></td>
            </tr>
        </table>

        <asp:Button ID="btnSave" runat="server" Text="פתח אירוע" CssClass="btn-save" OnClick="btnSave_Click" />
        <asp:Label ID="lblMessage" runat="server" ForeColor="Red" style="display:block; margin-top:10px;" />
    </div>
</asp:Content>
