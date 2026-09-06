<%@ Page Title="ניהול צוותים - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Team.aspx.cs" Inherits="Pikud_HaOref.Team" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            border-bottom: 2px solid var(--border);
            padding-bottom: 8px;
        }
        .page-title {
            color: var(--navy);
            font-size: 18px;
            font-weight: 700;
        }
        .btn-add {
            background: var(--orange);
            color: white !important;
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 4px;
            font-size: 13px;
            font-weight: bold;
            transition: 0.2s;
        }
        .btn-add:hover {
            background: var(--orange-hot);
        }
        .gv-style {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            font-size: 14px;
        }
        .gv-style th {
            background: var(--navy-mid);
            color: white;
            padding: 8px;
            text-align: right;
        }
        .gv-style td {
            padding: 8px;
            border-bottom: 1px solid var(--border);
        }
        .gv-style tr:hover {
            background: var(--off-white);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-header">
        <div class="page-title">מערך צוותי החירום</div>
        <a href="AddTeam.aspx" class="btn-add">+ הקמת צוות חדש</a>
    </div>

    <asp:GridView ID="GridViewTeam" runat="server" AutoGenerateColumns="False" DataKeyNames="TeamId" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="TeamId" HeaderText="קוד צוות" />
            <asp:BoundField DataField="Department" HeaderText="מחלקה" />
            <asp:CheckBoxField DataField="Availability" HeaderText="זמין?" />
            <asp:BoundField DataField="Eta" HeaderText="זמן הגעה (דק')" />
            <asp:BoundField DataField="Maintenance" HeaderText="סטטוס תחזוקה" />
            <asp:BoundField DataField="Location" HeaderText="מיקום בסיס" />
            <asp:BoundField DataField="Mission" HeaderText="קוד משימה" />
            <asp:BoundField DataField="ResourcesAssigned" HeaderText="משאבים" />
        </Columns>
    </asp:GridView>
</asp:Content>
