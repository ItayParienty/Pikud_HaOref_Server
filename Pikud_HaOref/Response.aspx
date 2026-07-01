<%@ Page Title="כוחות הצלה - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Response.aspx.cs" Inherits="Pikud_HaOref.ResponsePage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .section-title { color: var(--navy); font-size: 15px; font-weight: 700; margin-bottom: 8px; border-bottom: 2px solid var(--border); padding-bottom: 3px; }
        .gv-style { width: 100%; border-collapse: collapse; font-size: 13px; margin-bottom: 15px; }
        .gv-style th { background: var(--navy-mid); color: white; padding: 6px; text-align: right; }
        .gv-style td { padding: 6px; border-bottom: 1px solid var(--border); }
        .dv-box { background: var(--off-white); padding: 8px; border-radius: 6px; border: 1px solid var(--border); max-width: 500px; }
        .dv-style { width: 100%; font-size: 13px; }
        .dv-style td { padding: 4px; }
        .dv-style input[type="text"] { width: 100%; padding: 4px; border: 1px solid var(--border); border-radius: 4px; }
        .dv-style a { background: var(--orange); color: white !important; padding: 4px 10px; text-decoration: none; border-radius: 4px; font-weight: bold; display: inline-block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="section-title">דיווחים ותגובות כוחות בשטח (Response)</div>

    <asp:AccessDataSource ID="AccessDataSourceResponse" runat="server" DataFile="~/App_Data/Pikud_HaOref_DB.accdb" 
        SelectCommand="SELECT [Response_ID], [Threat_ID], [Action_Type], [Status], [Date], [Time], [Coords], [Resources], [Teams_Assigned] FROM [Response] ORDER BY [Response_ID] DESC" 
        InsertCommand="INSERT INTO [Response] ([Threat_ID], [Action_Type], [Status], [Date], [Time], [Coords], [Resources], [Teams_Assigned]) VALUES (?, ?, ?, ?, ?, ?, ?, ?)">
    </asp:AccessDataSource>

    <asp:GridView ID="GridViewResponse" runat="server" DataSourceID="AccessDataSourceResponse" AutoGenerateColumns="False" DataKeyNames="Response_ID" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="Response_ID" HeaderText="קוד תגובה" ReadOnly="True" InsertVisible="False" />
            <asp:BoundField DataField="Threat_ID" HeaderText="מזהה איום קשור" />
            <asp:BoundField DataField="Action_Type" HeaderText="סוג פעולה" />
            <asp:BoundField DataField="Status" HeaderText="סטטוס" />
            <asp:BoundField DataField="Date" HeaderText="תאריך" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="Time" HeaderText="שעה" DataFormatString="{0:HH:mm}" />
            <asp:BoundField DataField="Coords" HeaderText="נ" />
            <asp:BoundField DataField="Resources" HeaderText="מזהה משאב" />
            <asp:BoundField DataField="Teams_Assigned" HeaderText="מזהה צוות" />
        </Columns>
    </asp:GridView>

    <div class="section-title">➕ הוספת דיווח פעילות כוחות חדש</div>
    <div class="dv-box">
        <asp:DetailsView ID="DetailsViewResponse" runat="server" DataSourceID="AccessDataSourceResponse" AutoGenerateRows="False" DataKeyNames="Response_ID" DefaultMode="Insert" CssClass="dv-style" OnItemInserted="DetailsViewResponse_ItemInserted">
            <Fields>
                <asp:BoundField DataField="Threat_ID" HeaderText="מזהה איום (Threat_ID):" />
                <asp:BoundField DataField="Action_Type" HeaderText="סוג פעולה (Action_Type):" />
                <asp:BoundField DataField="Status" HeaderText="סטטוס תפעולי:" />
                <asp:BoundField DataField="Date" HeaderText="תאריך דיווח:" />
                <asp:BoundField DataField="Time" HeaderText="שעת דיווח:" />
                <asp:BoundField DataField="Coords" HeaderText="נ" />
                <asp:BoundField DataField="Resources" HeaderText="קוד משאבים:" />
                <asp:BoundField DataField="Teams_Assigned" HeaderText="קוד צוות משויך:" />
                <asp:CommandField ShowInsertButton="True" InsertText="שמור פעילות" CancelText="ניקוי" />
            </Fields>
        </asp:DetailsView>
    </div>
</asp:Content>