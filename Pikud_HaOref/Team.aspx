<%@ Page Title="ניהול צוותים - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Team.aspx.cs" Inherits="Pikud_HaOref.Team" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .section-title { color: var(--navy); font-size: 16px; font-weight: 700; margin-bottom: 8px; border-bottom: 2px solid var(--border); padding-bottom: 3px; }
        .gv-style { width: 100%; border-collapse: collapse; font-size: 13px; margin-bottom: 15px; }
        .gv-style th { background: var(--navy-mid); color: white; padding: 6px; text-align: right; }
        .gv-style td { padding: 6px; border-bottom: 1px solid var(--border); }
        .dv-box { background: var(--off-white); padding: 10px; border-radius: 6px; border: 1px solid var(--border); }
        .dv-style { width: 100%; font-size: 13px; }
        .dv-style td { padding: 4px; }
        .dv-style input[type="text"] { width: 100%; padding: 4px; border: 1px solid var(--border); border-radius: 4px; }
        .dv-style a { background: var(--orange); color: white !important; padding: 4px 10px; text-decoration: none; border-radius: 4px; font-weight: bold; display: inline-block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="section-title">מערך צוותי החירום (Team)</div>

    <asp:AccessDataSource ID="AccessDataSourceTeam" runat="server" DataFile="~/App_Data/Pikud_HaOref_DB.accdb" 
        SelectCommand="SELECT * FROM [Team] ORDER BY [Team_ID] DESC" 
        InsertCommand="INSERT INTO [Team] ([Department], [Availability], [ETA], [Maintenance], [Location], [Mission], [Resources_Assigned]) VALUES (?, ?, ?, ?, ?, ?, ?)">
        <InsertParameters>
            <asp:Parameter Name="Department" Type="String" />
            <asp:Parameter Name="Availability" Type="Boolean" />
            <asp:Parameter Name="ETA" Type="Int32" />
            <asp:Parameter Name="Maintenance" Type="String" />
            <asp:Parameter Name="Location" Type="String" />
            <asp:Parameter Name="Mission" Type="Int32" />
            <asp:Parameter Name="Resources_Assigned" Type="Int32" />
        </InsertParameters>
    </asp:AccessDataSource>

    <asp:GridView ID="GridViewTeam" runat="server" DataSourceID="AccessDataSourceTeam" AutoGenerateColumns="False" DataKeyNames="Team_ID" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="Team_ID" HeaderText="קוד צוות" ReadOnly="True" InsertVisible="False" />
            <asp:BoundField DataField="Department" HeaderText="מחלקה" />
            <asp:CheckBoxField DataField="Availability" HeaderText="זמין?" />
            <asp:BoundField DataField="ETA" HeaderText="זמן הגעה (דק')" />
            <asp:BoundField DataField="Maintenance" HeaderText="סטטוס תחזוקה" />
            <asp:BoundField DataField="Location" HeaderText="מיקום בסיס" />
            <asp:BoundField DataField="Mission" HeaderText="קוד משימה" />
            <asp:BoundField DataField="Resources_Assigned" HeaderText="משאבים" />
        </Columns>
    </asp:GridView>

    <div class="section-title">➕ הקמת צוות חירום חדש</div>
    <div class="dv-box">
        <asp:DetailsView ID="DetailsViewTeam" runat="server" DataSourceID="AccessDataSourceTeam" AutoGenerateRows="False" DataKeyNames="Team_ID" DefaultMode="Insert" CssClass="dv-style" OnItemInserted="DetailsViewTeam_ItemInserted">
            <Fields>
                <asp:BoundField DataField="Department" HeaderText="שם המחלקה/הכוח:" />
                <asp:CheckBoxField DataField="Availability" HeaderText="הצוות זמין מיידית?" />
                <asp:BoundField DataField="ETA" HeaderText="זמן הגעה משוער (בדקות):" />
                <asp:BoundField DataField="Maintenance" HeaderText="מצב תחזוקת ציוד:" />
                <asp:BoundField DataField="Location" HeaderText="מיקום נוכחי בשטח:" />
                <asp:BoundField DataField="Mission" HeaderText="שיוך לקוד משימה:" />
                <asp:BoundField DataField="Resources_Assigned" HeaderText="מזהה משאב משויך:" />
                <asp:CommandField ShowInsertButton="True" InsertText="רשום צוות חדש" CancelText="ניקוי" />
            </Fields>
        </asp:DetailsView>
    </div>
</asp:Content>