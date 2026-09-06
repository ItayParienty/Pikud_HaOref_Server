<%@ Page Title="ניהול אירועים - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Event.aspx.cs" Inherits="Pikud_HaOref.EventPage" %>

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
        <div class="page-title">אירועי חירום במערכת</div>
        <a href="AddEvent.aspx" class="btn-add">+ פתיחת אירוע חדש</a>
    </div>

    <asp:GridView ID="GridViewEvent" runat="server" AutoGenerateColumns="False" DataKeyNames="EventId" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="EventId" HeaderText="מזהה אירוע" />
            <asp:BoundField DataField="EventName" HeaderText="שם האירוע" />
            <asp:BoundField DataField="StartDate" HeaderText="תאריך התחלה" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="EndDate" HeaderText="תאריך סיום" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="Location" HeaderText="מיקום" />
            <asp:CheckBoxField DataField="InProgress" HeaderText="בטיפול פעיל?" />
            <asp:BoundField DataField="Description" HeaderText="תיאור" />
        </Columns>
    </asp:GridView>
</asp:Content>
