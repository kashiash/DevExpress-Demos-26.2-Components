<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.DataBinding_LargeDatabase" EnableSessionState="ReadOnly" Codebehind="LargeDatabase.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        var start;
        function grid_Init(s, e) {
            grid.Refresh();
        }
        function grid_BeginCallback(s, e) {
            start = new Date();
            ClientCommandLabel.SetText(e.command);
            ClientTimeLabel.SetText("working...");
        }
        function grid_EndCallback(s, e) {
            ClientTimeLabel.SetText(new Date() - start);
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div runat="server" id="DemoTopOptions" class="options">
        <div class="options-item">
            <dx:ASPxRadioButton runat="server" AutoPostBack="True" ID="rbEntityDevExpress" GroupName="DataSource" Checked="True" Text="EntityServerModeDataSource (DevExpress data source)" />
        </div>
        <div class="options-item">
            <dx:ASPxRadioButton runat="server" AutoPostBack="True" ID="rbEntityMS2008" GroupName="DataSource" Text="EntityDataSource (standard .NET data source)" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedEmailTable" />
    <div runat="server" id="Demo">
        <div class="BottomLargeMargin">
            Command: <b><dx:ASPxLabel runat="server" ClientInstanceName="ClientCommandLabel" Text="..." /></b><br />
            Time taken (ms): <b><dx:ASPxLabel runat="server" ClientInstanceName="ClientTimeLabel" Text="..." /></b>
        </div>        
        <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" KeyFieldName="ID"
            Width="100%" AutoGenerateColumns="False" OnCustomColumnDisplayText="grid_CustomColumnDisplayText"
            OnSummaryDisplayText="grid_SummaryDisplayText">
            <Columns>
                <dx:GridViewDataTextColumn FieldName="From" Width="200px" />
                <dx:GridViewDataTextColumn FieldName="Subject" />
                <dx:GridViewDataDateColumn FieldName="Sent" Width="100px" />
                <dx:GridViewDataCheckColumn Caption="Attachment?" FieldName="HasAttachment" Width="100px" />
                <dx:GridViewDataTextColumn FieldName="Size" Width="80px">
                    <Settings AllowAutoFilter="false" />
                </dx:GridViewDataTextColumn>
            </Columns>
            <Settings ShowFilterRow="true" ShowFilterRowMenu="true" ShowGroupPanel="true" ShowFooter="true" />
            <SettingsPager>
                <PageSizeItemSettings Visible="true" Items="10, 20, 50" />
            </SettingsPager>
            <SettingsDataSecurity AllowInsert="false" AllowEdit="false" AllowDelete="false" />
            <ClientSideEvents Init="grid_Init" BeginCallback="grid_BeginCallback" EndCallback="grid_EndCallback" />
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="Size" SummaryType="Sum" />
            </TotalSummary>
            <GroupSummary>
                <dx:ASPxSummaryItem SummaryType="Count" />
            </GroupSummary>
        </dx:ASPxGridView>
        <ef:EntityDataSource ID="EntityDataSource" runat="server" 
            ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" EntitySetName="Emails" />
        <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" runat="server" 
            ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" TableName="Emails" />
    </div>
</asp:Content>
