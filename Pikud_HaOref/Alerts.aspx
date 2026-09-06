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
        .btn-ghost {
            background: none;
            border: none;
            color: var(--text-light);
            font-size: 11px;
            font-weight: normal;
            cursor: pointer;
            margin-right: 10px;
            text-decoration: underline;
        }
        .btn-ghost:hover {
            color: var(--orange);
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
        .sync-toast {
            display: block;
            background: var(--off-white);
            border: 1px solid var(--border);
            border-right: 4px solid var(--orange);
            border-radius: 4px;
            padding: 8px 12px;
            margin-bottom: 10px;
            font-size: 13px;
            color: var(--navy);
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="page-header">
        <div class="page-title">
            לוח התרעות פעיל
            <asp:LinkButton ID="btnSyncLive" runat="server" Text="מה ההתרעה האחרונה?" CssClass="btn-ghost" OnClick="btnSyncLive_Click" />
        </div>
        <a href="AddAlert.aspx" class="btn-add">+ הוספת התרעה חדשה</a>
    </div>

    <asp:Panel ID="pnlSyncMessage" runat="server" CssClass="sync-toast" Visible="false">
        <asp:Label ID="lblSyncMessage" runat="server" />
    </asp:Panel>

    <!-- GridView is filled in code from the server (WCF service), not from a database control -->
    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="ThreatId" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="ThreatId" HeaderText="קוד התרעה" />
            <asp:BoundField DataField="Type" HeaderText="סוג אירוע" />
            <asp:BoundField DataField="Date" HeaderText="תאריך" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="Time" HeaderText="שעה" DataFormatString="{0:HH:mm}" />
            <asp:BoundField DataField="City" HeaderText="עיר / יישוב" />
            <asp:BoundField DataField="Region" HeaderText="אזור" />
            <asp:BoundField DataField="Severity" HeaderText="חומרה" />
            <asp:BoundField DataField="Status" HeaderText="סטטוס" />
        </Columns>
    </asp:GridView>
</asp:Content>
