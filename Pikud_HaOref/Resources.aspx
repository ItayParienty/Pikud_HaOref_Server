<%@ Page Title="ניהול משאבים - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Resources.aspx.cs" Inherits="Pikud_HaOref.Resources" %>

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
    <div class="section-title">מאגר משאבים וציוד (Resources)</div>

    <asp:AccessDataSource ID="AccessDataSourceResources" runat="server" DataFile="~/App_Data/Pikud_HaOref_DB.accdb"
        SelectCommand="SELECT [Resource_ID], [Type], [Storage_Location], [Amount], [Availability], [ETA], [Status], [Maintenance] FROM [Resources] ORDER BY [Resource_ID] DESC"
        InsertCommand="INSERT INTO [Resources] ([Type], [Storage_Location], [Amount], [Availability], [ETA], [Status], [Maintenance]) VALUES (?, ?, ?, ?, ?, ?, ?)">
        <InsertParameters>
            <asp:Parameter Name="Type" Type="String" />
            <asp:Parameter Name="Storage_Location" Type="String" />
            <asp:Parameter Name="Amount" Type="Int32" />
            <asp:Parameter Name="Availability" Type="Boolean" />
            <asp:Parameter Name="ETA" Type="Int32" />
            <asp:Parameter Name="Status" Type="String" />
            <asp:Parameter Name="Maintenance" Type="String" />
        </InsertParameters>
    </asp:AccessDataSource>

    <asp:GridView ID="GridViewResources" runat="server" DataSourceID="AccessDataSourceResources" AutoGenerateColumns="False" DataKeyNames="Resource_ID" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="Resource_ID" HeaderText="קוד משאב" ReadOnly="True" InsertVisible="False" />
            <asp:BoundField DataField="Type" HeaderText="סוג משאב" />
            <asp:BoundField DataField="Storage_Location" HeaderText="מיקום אחסון" />
            <asp:BoundField DataField="Amount" HeaderText="כמות" />
            <asp:CheckBoxField DataField="Availability" HeaderText="זמין?" />
            <asp:BoundField DataField="ETA" HeaderText="זמן אספקה (דק')" />
            <asp:BoundField DataField="Status" HeaderText="סטטוס" />
            <asp:BoundField DataField="Maintenance" HeaderText="מצב תחזוקה" />
        </Columns>
    </asp:GridView>

    <div class="section-title">➕ הוספת משאב חדש למאגר</div>
    <div class="dv-box">
        <asp:DetailsView ID="DetailsViewResources" runat="server" DataSourceID="AccessDataSourceResources" AutoGenerateRows="False" DataKeyNames="Resource_ID" DefaultMode="Insert" CssClass="dv-style" OnItemInserted="DetailsViewResources_ItemInserted">
            <Fields>
                <asp:BoundField DataField="Type" HeaderText="סוג משאב (Type):" />
                <asp:BoundField DataField="Storage_Location" HeaderText="מיקום אחסון (Storage_Location):" />
                <asp:BoundField DataField="Amount" HeaderText="כמות (Amount):" />
                <asp:CheckBoxField DataField="Availability" HeaderText="זמין מיידית?" />
                <asp:BoundField DataField="ETA" HeaderText="זמן אספקה משוער (דקות):" />
                <asp:BoundField DataField="Status" HeaderText="סטטוס (Status):" />
                <asp:BoundField DataField="Maintenance" HeaderText="מצב תחזוקת ציוד:" />
                <asp:CommandField ShowInsertButton="True" InsertText="שמור משאב" CancelText="ניקוי" />
            </Fields>
        </asp:DetailsView>
    </div>
</asp:Content>
