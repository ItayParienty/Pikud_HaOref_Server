<%@ Page Title="ניהול אירועים - פיקוד העורף" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Event.aspx.cs" Inherits="Pikud_HaOref.EventPage" %>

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
    <div class="section-title">אירועי חירום במערכת (Emergency_Event)</div>

    <asp:AccessDataSource ID="AccessDataSourceEvent" runat="server" DataFile="~/App_Data/Pikud_HaOref_DB.accdb" 
        SelectCommand="SELECT [Event_ID], [Event_Name], [Start_Date], [End_Date], [Location], [In_Progress], [Description] FROM [Emergency_Event] ORDER BY [Event_ID] DESC" 
        InsertCommand="INSERT INTO [Emergency_Event] ([Event_Name], [Start_Date], [End_Date], [Location], [In_Progress], [Description]) VALUES (?, ?, ?, ?, ?, ?)">
    </asp:AccessDataSource>

    <asp:GridView ID="GridViewEvent" runat="server" DataSourceID="AccessDataSourceEvent" AutoGenerateColumns="False" DataKeyNames="Event_ID" CssClass="gv-style">
        <Columns>
            <asp:BoundField DataField="Event_ID" HeaderText="מזהה אירוע" ReadOnly="True" InsertVisible="False" />
            <asp:BoundField DataField="Event_Name" HeaderText="שם האירוע" />
            <asp:BoundField DataField="Start_Date" HeaderText="תאריך התחלה" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="End_Date" HeaderText="תאריך סיום" DataFormatString="{0:dd/MM/yyyy}" />
            <asp:BoundField DataField="Location" HeaderText="מיקום" />
            <asp:CheckBoxField DataField="In_Progress" HeaderText="בטיפול פעיל?" />
            <asp:BoundField DataField="Description" HeaderText="תיאור" />
        </Columns>
    </asp:GridView>

    <div class="section-title">➕ פתיחת אירוע חירום חדש</div>
    <div class="dv-box">
        <asp:DetailsView ID="DetailsViewEvent" runat="server" DataSourceID="AccessDataSourceEvent" AutoGenerateRows="False" DataKeyNames="Event_ID" DefaultMode="Insert" CssClass="dv-style" OnItemInserted="DetailsViewEvent_ItemInserted">
            <Fields>
                <asp:BoundField DataField="Event_Name" HeaderText="שם האירוע:" />
                <asp:BoundField DataField="Start_Date" HeaderText="תאריך התחלה:" />
                <asp:BoundField DataField="End_Date" HeaderText="תאריך סיום:" />
                <asp:BoundField DataField="Location" HeaderText="מיקום אירוע:" />
                <asp:CheckBoxField DataField="In_Progress" HeaderText="אירוע פעיל כרגע?" />
                <asp:BoundField DataField="Description" HeaderText="תיאור ופרטים:" />
                <asp:CommandField ShowInsertButton="True" InsertText="פתח אירוע" CancelText="ניקוי" />
            </Fields>
        </asp:DetailsView>
    </div>
</asp:Content>