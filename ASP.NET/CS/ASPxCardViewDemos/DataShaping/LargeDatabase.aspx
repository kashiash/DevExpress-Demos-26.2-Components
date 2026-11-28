<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Data_LargeDatabase" Codebehind="LargeDatabase.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        var start;
        function cardView_Init(s, e) {
            cardView.Refresh();
        }
        function cardView_BeginCallback(s, e) {
            start = new Date();
            ClientCommandLabel.SetText(e.command);
            ClientTimeLabel.SetText("working...");
        }
        function cardView_EndCallback(s, e) {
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
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedEmailTable" />
    <div runat="server" id="Demo">
        Command: <b><dx:ASPxLabel runat="server" ClientInstanceName="ClientCommandLabel" Text="..." /></b><br />
        Time taken (ms): <b><dx:ASPxLabel runat="server" ClientInstanceName="ClientTimeLabel" Text="..." /></b><br />
        <dx:ASPxCardView ID="CardView" ClientInstanceName="cardView" runat="server" KeyFieldName="ID" Width="100%" >
            <Columns>
                <dx:CardViewColumn FieldName="From" />
                <dx:CardViewColumn FieldName="Subject" />
                <dx:CardViewDateColumn FieldName="Sent" />
                <dx:CardViewColumn FieldName="Size" />
                <dx:CardViewCheckColumn FieldName="HasAttachment">
                    <PropertiesCheckEdit>
                        <DisplayImageChecked IconID="mail_attachmentobject_16x16gray" ToolTip="Has attachment" />
                        <DisplayImageUnchecked Url="~/Content/1x1.gif" />
                    </PropertiesCheckEdit>
                </dx:CardViewCheckColumn>
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:CardViewColumnLayoutItem ColumnName="HasAttachment" HorizontalAlign="Right" ShowCaption="False" />
                    <dx:CardViewColumnLayoutItem ColumnName="From" />
                    <dx:CardViewColumnLayoutItem ColumnName="Size" />
                    <dx:CardViewColumnLayoutItem ColumnName="Sent" />
                    <dx:CardViewColumnLayoutItem ColumnName="Subject" />
                </Items>
            </CardLayoutProperties>
            <Settings ShowHeaderPanel="true" />
            <SettingsPager EnableAdaptivity="true" />
            <ClientSideEvents Init="cardView_Init" BeginCallback="cardView_BeginCallback" EndCallback="cardView_EndCallback" />
        </dx:ASPxCardView>
        <ef:EntityDataSource ID="EntityDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext"
            EntitySetName="Emails" />
        <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext"
            TableName="Emails" />
    </div>
</asp:Content>
