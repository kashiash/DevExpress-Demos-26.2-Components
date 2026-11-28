<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_BarsAndDialogs" Codebehind="BarsAndDialogs.aspx.vb" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<%@ Register assembly="DevExpress.Web.v26.2" namespace="DevExpress.Web" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Toolbar">
        <dx:BootstrapGridView ID="GridViewToolbar" runat="server" DataSourceID="GridViewToolbarDataSource" KeyFieldName="EmployeeID">
            <Toolbars>
                <dx:BootstrapGridViewToolbar>
                    <Items>
                        <dx:BootstrapGridViewToolbarItem Command="New" />
                        <dx:BootstrapGridViewToolbarItem Command="Edit" />
                        <dx:BootstrapGridViewToolbarItem Command="Delete" />
                        <dx:BootstrapGridViewToolbarItem Command="Refresh" BeginGroup="true" />
                        <dx:BootstrapGridViewToolbarItem Command="ClearGrouping" />
                        <dx:BootstrapGridViewToolbarItem Command="ClearSorting" />
                        <dx:BootstrapGridViewToolbarItem Command="ShowGroupPanel" BeginGroup="true" />
                        <dx:BootstrapGridViewToolbarItem Command="ShowSearchPanel" />
                    </Items>
                </dx:BootstrapGridViewToolbar>
            </Toolbars>
            <SettingsBehavior AllowFocusedRow="true" />
            <Settings ShowGroupPanel="true" />
            <SettingsDataSecurity AllowEdit="true" AllowInsert="true" AllowDelete="true" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <%--EndCollapse--%>
            </Columns>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="GridViewToolbarDataSource" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource"/>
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
            Protected Sub GridViewCustomToolbar_ToolbarItemClick(ByVal source As Object, ByVal e As BootstrapGridViewToolbarItemClickEventArgs)
                Select Case e.Item.Name
                    Case "CustomExportToXLS"
                        GridViewCustomToolbar.ExportXlsToResponse(New XlsExportOptions())
                    Case Else
                End Select
            End Sub
        </script>
        <dx:BootstrapGridView ID="GridViewCustomToolbar" runat="server" DataSourceID="CustomersDataSource" OnToolbarItemClick="GridViewCustomToolbar_ToolbarItemClick">
            <ClientSideEvents ToolbarItemClick="onToolbarItemClick" />
            <Toolbars>
                <dx:BootstrapGridViewToolbar>
                    <Items>
                        <dx:BootstrapGridViewToolbarItem Command="ExportToPdf" />
                        <dx:BootstrapGridViewToolbarItem Command="ExportToDocx" />
                        <dx:BootstrapGridViewToolbarItem Command="ExportToXls" />
                        <dx:BootstrapGridViewToolbarItem BeginGroup="true" Name="CustomExportToXLS" Text="Custom Export to XLS(WYSIWYG)" />
                    </Items>
                </dx:BootstrapGridViewToolbar>
            </Toolbars>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" GroupIndex="0" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Phone" />
                <%--EndCollapse--%>
            </Columns>
            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdaptiveToolbar">
        <dx:BootstrapGridView ID="GridViewAdaptiveToolbar" runat="server" DataSourceID="GridViewAdaptiveToolbarDataSource" KeyFieldName="EmployeeID">
            <Toolbars>
                <dx:BootstrapGridViewToolbar Position="Top" ShowInsidePanel="true">
                    <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="True" MinRootItemsCount="4" />
                    <Items>
                        <dx:BootstrapGridViewToolbarItem Command="New" />
                        <dx:BootstrapGridViewToolbarItem Command="Edit" />
                        <dx:BootstrapGridViewToolbarItem Command="Delete" />
                        <dx:BootstrapGridViewToolbarItem Command="Refresh" BeginGroup="true" />
                        <dx:BootstrapGridViewToolbarItem Command="ClearGrouping" BeginGroup="true" AdaptivePriority="2" />
                        <dx:BootstrapGridViewToolbarItem Command="ClearSorting"  AdaptivePriority="1" />
                        <dx:BootstrapGridViewToolbarItem Command="ShowGroupPanel" BeginGroup="true" />
                        <dx:BootstrapGridViewToolbarItem Command="ShowSearchPanel" />
                    </Items>
                </dx:BootstrapGridViewToolbar>
            </Toolbars>
            <SettingsBehavior AllowFocusedRow="true" />
            <Settings ShowGroupPanel="true"  />
            <SettingsDataSecurity AllowEdit="true" AllowInsert="true" AllowDelete="true" />
            <SettingsText Title="Customers Info" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <%--EndCollapse--%>
            </Columns>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="GridViewAdaptiveToolbarDataSource" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource"/>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomizationDialog">
        <dx:BootstrapGridView ID="GridViewHeaderCustomizationDialog" runat="server" KeyFieldName="OrderID" DataSourceID="CompaniesOrdersDataSource">
            <Settings ShowGroupPanel="true" ShowHeaderFilterButton="true" ShowFilterRow="true" ShowFilterRowMenu="true" />
            <SettingsCustomizationDialog Enabled="true" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate">
                    <Settings AllowAutoFilter="False" />
                </dx:BootstrapGridViewDateColumn>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName">
                    <Settings AllowAutoFilter="False" />
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Country">
                    <Settings AllowAutoFilter="False" />
                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="City">
                    <Settings AllowAutoFilter="False" />
                    <SettingsHeaderFilter Mode="CheckedList"></SettingsHeaderFilter>
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice" Width="100px">
                    <PropertiesTextEdit DisplayFormatString="c" />
                    <Settings AllowHeaderFilter="False" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Discount" Width="100px">
                    <PropertiesTextEdit DisplayFormatString="p0" />
                    <Settings AllowHeaderFilter="False" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <Toolbars>
                <dx:BootstrapGridViewToolbar Position="Top">
                    <Items>
                        <dx:BootstrapGridViewToolbarItem Command="ShowCustomizationDialog">
                        </dx:BootstrapGridViewToolbarItem>
                    </Items>
                </dx:BootstrapGridViewToolbar>
            </Toolbars>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-lg-block" />
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndHide--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ContextMenu">
        <script type="text/javascript">
            function OnContextMenuItemClick(sender, args) {
                if(args.item.name == "CustomExportToXLS") {
                    args.processOnServer = true;
                    args.usePostBack = true;
                }
            }
        </script>
        <script runat="server">
            Protected Sub GridViewContextMenu_ContextMenuInitialize(ByVal sender As Object, ByVal e As BootstrapGridViewContextMenuInitializeEventArgs)
                If e.MenuType = GridViewContextMenuType.Rows Then
                    Dim item = e.CreateItem("Export", "Export")
                    item.BeginGroup = True
                    e.ContextMenu.Items.Insert(e.ContextMenu.Items.IndexOfCommand(GridViewContextMenuCommand.Refresh), item)
                    item.Items.Add(e.CreateItem(GridViewContextMenuCommand.ExportToPdf))
                    item.Items.Add(e.CreateItem(GridViewContextMenuCommand.ExportToRtf))
                    item.Items.Add(e.CreateItem(GridViewContextMenuCommand.ExportToXls))
                    item.Items.Add("Custom Export to XLS(WYSIWYG)", "CustomExportToXLS")
                End If
            End Sub
            Protected Sub GridViewContextMenu_ContextMenuItemClick(ByVal sender As Object, ByVal e As BootstrapGridViewContextMenuItemClickEventArgs)
                Dim gridView = DirectCast(sender, ASPxGridView)
                Select Case e.Item.Name
                    Case "CustomExportToXLS"
                        gridView.ExportXlsToResponse(New XlsExportOptions())
                End Select
            End Sub
            Protected Sub GridViewContextMenu_AddSummaryItemViaContextMenu(ByVal sender As Object, ByVal e As BootstrapGridViewAddSummaryItemViaContextMenuEventArgs)
                If e.SummaryItem.FieldName = "UnitsInStock" AndAlso e.SummaryItem.SummaryType = DevExpress.Data.SummaryItemType.Average Then
                    e.SummaryItem.ValueDisplayFormat = "{0:0.00}"
                End If
            End Sub
        </script>
        <dx:BootstrapGridView runat="server" ID="GridViewContextMenu" ClientInstanceName="Grid" 
            DataSourceID="DataSourceContextMenu" KeyFieldName="ProductID"
            OnContextMenuInitialize="GridViewContextMenu_ContextMenuInitialize"
            OnAddSummaryItemViaContextMenu="GridViewContextMenu_AddSummaryItemViaContextMenu"
            OnContextMenuItemClick="GridViewContextMenu_ContextMenuItemClick">
            <SettingsContextMenu Enabled="true" />
            <ClientSideEvents ContextMenuItemClick="function(s,e) { OnContextMenuItemClick(s, e); }" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="ProductName" />
                <dx:BootstrapGridViewComboBoxColumn FieldName="CategoryID" Caption="Category Name" GroupIndex="0" SortOrder="Descending">
                    <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32"
                        ValueField="CategoryID" TextField="CategoryName" />
                </dx:BootstrapGridViewComboBoxColumn>
                <dx:BootstrapGridViewTextColumn FieldName="QuantityPerUnit" />
                <dx:BootstrapGridViewSpinEditColumn FieldName="UnitPrice">
                    <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewSpinEditColumn FieldName="UnitsInStock">
                    <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
                </dx:BootstrapGridViewSpinEditColumn>
                <dx:BootstrapGridViewCheckColumn FieldName="Discontinued">
                    <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
                </dx:BootstrapGridViewCheckColumn>
                <%--EndCollapse--%>
            </Columns>
            <SettingsBehavior ConfirmDelete="true" />
            <Settings ShowFooter="true" ShowGroupPanel="true" ShowGroupFooter="VisibleIfExpanded" />
            <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
            <%--BeginCollapse--%>
            <TotalSummary>
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Sum" />
            </TotalSummary>
            <GroupSummary>
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Sum" ShowInGroupFooterColumn="UnitPrice" />
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Min" />
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Max" />
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Count" Visible="false" />
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Average" Visible="false" />
                <dx:ASPxSummaryItem FieldName="UnitPrice" SummaryType="Sum" Visible="false" />
            </GroupSummary>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:DemoDataSource runat="server" ID="DataSourceContextMenu" IdentityKey="EmployeeID" DataSourceID="ProductsDataSource">
        </demo:DemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>

    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" EntitySetName="Employees">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CompaniesOrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.OrderID, i.Country, i.City, i.UnitPrice, i.Quantity, i.Discount, i.OrderDate FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId ORDER BY c.CompanyName" />

    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Categories" />
</asp:Content>