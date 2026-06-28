<%@ Page Title="לוח התרעות - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Alerts.aspx.cs" Inherits="Pikud_HaOref.Alerts" %>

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
        <div class="page-title">לוח התרעות פעיל (Threat)</div>
        <a href="AddAlert.aspx" class="btn-add">➕ הוספת התרעה חדשה</a>
    </div>

    <asp:AccessDataSource ID="AccessDataSourceAlerts" runat="server" DataFile="~/App_Data/Pikud_HaOref_DB.accdb" 
        SelectCommand="SELECT [Threat_ID], [Type], [Date], [Time], [City], [Region], [Severity], [Status] FROM [Threat] ORDER BY [Threat_ID] DESC">
    </asp:AccessDataSource>

    <asp:GridView ID="GridView1" runat="server" DataSourceID="AccessDataSourceAlerts" AutoGenerateColumns="False" DataKeyNames="Threat_ID" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="Threat_ID" HeaderText="קוד התרעה" InsertVisible="False" ReadOnly="True" SortExpression="Threat_ID" />
            <asp:BoundField DataField="Type" HeaderText="סוג אירוע" SortExpression="Type" />
            <asp:BoundField DataField="Date" HeaderText="תאריך" DataFormatString="{0:dd/MM/yyyy}" SortExpression="Date" />
            <asp:BoundField DataField="Time" HeaderText="שעה" DataFormatString="{0:HH:mm}" SortExpression="Time" />
            <asp:BoundField DataField="City" HeaderText="עיר / יישוב" SortExpression="City" />
            <asp:BoundField DataField="Region" HeaderText="אזור" SortExpression="Region" />
            <asp:BoundField DataField="Severity" HeaderText="חומרה" SortExpression="Severity" />
            <asp:BoundField DataField="Status" HeaderText="סטטוס" SortExpression="Status" />
        </Columns>
    </asp:GridView>
</asp:Content>