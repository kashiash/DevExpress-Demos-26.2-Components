<%@ Page Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_LargeDataBase" Codebehind="LargeDataBase.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="BindingToLargeDatabase">
        <%--BeginHide--%>
        <demo:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedEmailTable" />
        <asp:PlaceHolder runat="server" ID="ExamplePlaceHolder">
        <script type="text/javascript">
            var cardViewSW;
            function onCardViewInit(s, e) {
                s.Refresh();
            }
            function onCardViewBeginCallback(s, e) {
                cardViewSW = new Date();
                var container = $(s.GetMainElement().parentNode);
                container.find(".alert > .perf-cmd-name").text(e.command);
                container.find(".alert > b").text("working...");
            }
            function onCardViewEndCallback(s, e) {
                var container = $(s.GetMainElement().parentNode);
                container.find(".alert > b").text(new Date() - cardViewSW + "ms");
            }
        </script>
        <div class="alert alert-success" role="alert"><span class="perf-cmd-name"></span>: <b>100ms</b></div>
        <%--EndHide--%>
        <dx:BootstrapCardView ID="CardViewServerMode" ClientInstanceName="cardView" runat="server" DataSourceID="EntityServerModeDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClassesPager PageNumber="hidden-md hidden-sm hidden-xs" Ellipsis="hidden-md hidden-sm hidden-xs" Summary="hidden-sm hidden-xs" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="From" />
                <dx:BootstrapCardViewColumn FieldName="Subject" />
                <dx:BootstrapCardViewDateColumn FieldName="Sent" />
                <dx:BootstrapCardViewColumn FieldName="Size" />
                <dx:BootstrapCardViewCheckColumn FieldName="HasAttachment">
                </dx:BootstrapCardViewCheckColumn>
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="From" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Size" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Sent" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Subject" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="HasAttachment" Caption="Attachment" />
                </Items>
            </CardLayoutProperties>
            <Settings ShowHeaderPanel="true" />
            <SettingsPager NumericButtonCount="6" ItemsPerPage="4">
                <PageSizeItemSettings Visible="true" Items="2,4,8,16" />
            </SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--BeginHide--%>
            <ClientSideEvents Init="onCardViewInit" BeginCallback="onCardViewBeginCallback" EndCallback="onCardViewEndCallback" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.LargeDatabaseContext" TableName="Emails" />
        <%--BeginHide--%>
        </asp:PlaceHolder>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>
