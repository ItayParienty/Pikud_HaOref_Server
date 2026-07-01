<%@ Page Title="הוספת התרעה - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="AddAlert.aspx.cs" Inherits="Pikud_HaOref.AddAlert" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .form-container { max-width: 700px; margin: 0 auto; background: white; padding: 25px; border-radius: 8px; border: 1px solid var(--border); }
        .form-title { color: var(--navy); font-size: 20px; font-weight: bold; border-bottom: 2px solid var(--border); padding-bottom: 10px; margin-bottom: 15px; }
        .dv-table { width: 100%; border-collapse: collapse; }
        .dv-table td { padding: 8px; border-bottom: 1px solid #eee; }
        .dv-table input[type="text"] { width: 100%; padding: 8px; border: 1px solid var(--border); border-radius: 4px; }
        .dv-table a { display: inline-block; background: var(--orange); color: white; padding: 8px 15px; text-decoration: none; border-radius: 4px; font-weight: bold; margin-top: 10px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="form-container">
        <div class="form-title">ניהול והוספת התרעה (Threat)</div>

        <asp:AccessDataSource ID="AccessDataSourceThreat" runat="server" DataFile="~/App_Data/Pikud_HaOref_DB.accdb" 
            SelectCommand="SELECT * FROM [Threat]" 
            InsertCommand="INSERT INTO [Threat] ([Type], [Date], [Time], [City], [Region], [Severity], [Status]) VALUES (?, ?, ?, ?, ?, ?, ?)">
            <InsertParameters>
                <asp:Parameter Name="Type" Type="String" />
                <asp:Parameter Name="Date" Type="DateTime" />
                <asp:Parameter Name="Time" Type="DateTime" />
                <asp:Parameter Name="City" Type="String" />
                <asp:Parameter Name="Region" Type="String" />
                <asp:Parameter Name="Severity" Type="String" />
                <asp:Parameter Name="Status" Type="String" />
            </InsertParameters>
        </asp:AccessDataSource>

        <asp:DetailsView ID="DetailsViewThreat" runat="server" DataSourceID="AccessDataSourceThreat" AutoGenerateRows="False" DataKeyNames="Threat_ID" DefaultMode="Insert" CssClass="dv-table" OnItemInserted="DetailsViewThreat_ItemInserted">
            <Fields>
                <asp:BoundField DataField="Threat_ID" HeaderText="קוד התרעה" InsertVisible="False" ReadOnly="True" />
                <asp:BoundField DataField="Type" HeaderText="סוג התרעה (Type)" />
                <asp:BoundField DataField="Date" HeaderText="תאריך (Date)" />
                <asp:BoundField DataField="Time" HeaderText="שעה (Time)" />
                <asp:BoundField DataField="City" HeaderText="עיר (City)" />
                <asp:BoundField DataField="Region" HeaderText="אזור (Region)" />
                <asp:BoundField DataField="Severity" HeaderText="חומרה (Severity)" />
                <asp:BoundField DataField="Status" HeaderText="סטטוס (Status)" />
                <asp:CommandField ShowInsertButton="True" InsertText="שמור התרעה" CancelText="ניקוי" />
            </Fields>
        </asp:DetailsView>
    </div>
</asp:Content>