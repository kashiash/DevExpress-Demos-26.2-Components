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
        Command: <b><dx:ASPxLabel runat="server" ClientInstanceName="ClientCommandLabel" Text="..." /></b><br />
        Time taken (ms): <b><dx:ASPxLabel runat="server" ClientInstanceName="ClientTimeLabel" Text="..." /></b><br />
        <dx:ASPxVerticalGrid ID="VerticalGrid" ClientInstanceName="grid" runat="server" KeyFieldName="ID" Width="100%" OnCustomRowDisplayText="grid_CustomRowDisplayText">
            <Rows>
                <dx:VerticalGridTextRow FieldName="From">
                    <RecordStyle Font-Size="Large" Font-Bold="true" />
                </dx:VerticalGridTextRow>
                <dx:VerticalGridTextRow FieldName="Subject" />
                <dx:VerticalGridTextRow FieldName="Size" />
                <dx:VerticalGridDateRow FieldName="Sent" />
                <dx:VerticalGridCheckRow Caption="Attachment?" FieldName="HasAttachment">
                    <PropertiesCheckEdit>
                        <DisplayImageChecked IconID="mail_attachmentobject_32x32gray" ToolTip="Has attachment" />
                        <DisplayImageUnchecked Url="~/Content/1x1.gif" ToolTip="Doesn't have attachment" />
                    </PropertiesCheckEdit>
                </dx:VerticalGridCheckRow>
            </Rows>
            <Settings RecordWidth="200" HeaderAreaWidth="100" HorizontalScrollBarMode="Auto" />
            <SettingsPager PageSize="10" EnableAdaptivity="true" />
            <ClientSideEvents Init="grid_Init" BeginCallback="grid_BeginCallback" EndCallback="grid_EndCallback" />
            <Styles>
                <Record HorizontalAlign="Center" />
            </Styles>
        </dx:ASPxVerticalGrid>
        <ef:EntityDataSource ID="EntityDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" EntitySetName="Emails" />
        <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" TableName="Emails" />
    </div>
</asp:Content>
