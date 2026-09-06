<%@ Page Title="כוחות הצלה - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Response.aspx.cs" Inherits="Pikud_HaOref.ResponsePage" %>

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
        <div class="page-title">דיווחים ותגובות כוחות בשטח</div>
        <a href="AddResponse.aspx" class="btn-add">+ הוספת דיווח חדש</a>
    </div>

    <asp:GridView ID="GridViewResponse" runat="server" AutoGenerateColumns="False" DataKeyNames="ResponseId" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="ResponseId" HeaderText="קוד תגובה" />
            <asp:BoundField DataField="ThreatId" HeaderText="מזהה איום קשור" />
            <asp:BoundField DataField="ActionType" HeaderText="סוג פעולה" />
            <asp:BoundField DataField="Status" HeaderText="סטטוס" />
            <asp:BoundField DataField="Date" HeaderText="תאריך" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="Time" HeaderText="שעה" DataFormatString="{0:HH:mm}" />
            <asp:BoundField DataField="Coords" HeaderText="קואורדינטות" />
            <asp:BoundField DataField="Resources" HeaderText="מזהה משאב" />
            <asp:BoundField DataField="TeamsAssigned" HeaderText="מזהה צוות" />
        </Columns>
    </asp:GridView>
</asp:Content>
