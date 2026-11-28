<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Toolbar" Codebehind="Toolbar.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Toolbar">
        <dx:BootstrapCardView ID="CardViewToolbar" runat="server" DataSourceID="CardViewToolbarDataSource" KeyFieldName="CustomerID">
            <Toolbars>
                <dx:BootstrapCardViewToolbar>
                    <Items>
                        <dx:BootstrapCardViewToolbarItem Command="New" />
                        <dx:BootstrapCardViewToolbarItem Command="Edit" />
                        <dx:BootstrapCardViewToolbarItem Command="Delete" />
                        <dx:BootstrapCardViewToolbarItem Command="Update" />
                        <dx:BootstrapCardViewToolbarItem Command="Cancel" />
                        <dx:BootstrapCardViewToolbarItem Command="Refresh" BeginGroup="true" />
                        <dx:BootstrapCardViewToolbarItem Command="ClearSorting" />
                        <dx:BootstrapCardViewToolbarItem Command="ShowHeaderPanel" BeginGroup="true" />
                        <dx:BootstrapCardViewToolbarItem Command="ShowSearchPanel" />
                    </Items>
                </dx:BootstrapCardViewToolbar>
            </Toolbars>
            <SettingsBehavior AllowFocusedCard="true" />
            <Settings ShowHeaderPanel="true" />
            <SettingsDataSecurity AllowEdit="true" AllowInsert="true" AllowDelete="true" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="ContactName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Phone" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="CardViewToolbarDataSource" IdentityKey="EmployeeID" DataSourceID="CustomersDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
     <demo:BootstrapDemoItem runat="server" ID="AdaptiveToolbar">
        <dx:BootstrapCardView ID="CardViewAdaptiveToolbar" runat="server" DataSourceID="CardViewAdaptiveToolbarDataSource" KeyFieldName="CustomerID">
            <Toolbars>
                <dx:BootstrapCardViewToolbar ShowInsidePanel="true">
                    <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="True" EnableCollapseToSideMenu="True" />
                    <Items>
                        <dx:BootstrapCardViewToolbarItem Command="New" />
                        <dx:BootstrapCardViewToolbarItem Command="Edit" />
                        <dx:BootstrapCardViewToolbarItem Command="Delete" />
                        <dx:BootstrapCardViewToolbarItem Command="Update" />
                        <dx:BootstrapCardViewToolbarItem Command="Cancel" />
                        <dx:BootstrapCardViewToolbarItem Command="Refresh" BeginGroup="true" />
                        <dx:BootstrapCardViewToolbarItem Command="ClearSorting" />
                        <dx:BootstrapCardViewToolbarItem Command="ShowHeaderPanel" BeginGroup="true" />
                        <dx:BootstrapCardViewToolbarItem Command="ShowSearchPanel" />
                    </Items>
                </dx:BootstrapCardViewToolbar>
            </Toolbars>
            <SettingsBehavior AllowFocusedCard="true" />
            <Settings ShowHeaderPanel="true" />
            <SettingsText Title="Customers Info" />
            <SettingsDataSecurity AllowEdit="true" AllowInsert="true" AllowDelete="true" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="ContactName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Phone" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="CardViewAdaptiveToolbarDataSource" IdentityKey="EmployeeID" DataSourceID="CustomersDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ToolbarCustomItems">
        <script type="text/javascript">
            function onToolbarItemClick(s, e) {
                switch (e.item.name) {
                    case "CustomExportToXLS":
                        e.processOnServer = true;
                        e.usePostBack = true;
                        break;
                }
            }
        </script>
        <script runat="server">
            protected void CardViewCustomToolbar_ToolbarItemClick(object source, BootstrapCardViewToolbarItemClickEventArgs e) {
                switch(e.Item.Name) {
                    case "CustomExportToXLS":
                        CardViewCustomToolbar.ExportXlsToResponse();
                        break;
                    default:
                        break;
                }
            }
        </script>
        <dx:BootstrapCardView ID="CardViewCustomToolbar" runat="server" DataSourceID="CustomersDataSource" OnToolbarItemClick="CardViewCustomToolbar_ToolbarItemClick">
            <ClientSideEvents ToolbarItemClick="onToolbarItemClick" />
            <Toolbars>
                <dx:BootstrapCardViewToolbar>
                    <Items>
                        <dx:BootstrapCardViewToolbarItem Command="ExportToPdf" />
                        <dx:BootstrapCardViewToolbarItem Command="ExportToDocx" />
                        <dx:BootstrapCardViewToolbarItem Command="ExportToXls" />
                        <dx:BootstrapCardViewToolbarItem BeginGroup="true" Name="CustomExportToXLS" Text="Custom Export to XLS(WYSIWYG)" />
                    </Items>
                </dx:BootstrapCardViewToolbar>
            </Toolbars>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="ContactName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Phone" />
            </Columns>
            <SettingsExport EnableClientSideExportAPI="true" />
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
</asp:Content>
