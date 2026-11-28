<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Selection" Codebehind="Selection.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="FocusedRow">
        <script type="text/javascript">
            function onFocusedRowChanged(s, e) {
                $("#focusedRowLabel").html("Focused row index: " + s.GetFocusedRowIndex());
            }
        </script>
        <%--BeginHide--%>
        <div id="focusedRowLabel" class="badge bg-secondary demo-label"></div>
        <%--EndHide--%>
        <dx:BootstrapGridView ID="GridViewFocusedRow" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior AllowFocusedRow="true" />
            <ClientSideEvents FocusedRowChanged="onFocusedRowChanged" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Selection">
        <script type="text/javascript">
            function onSelectionGridViewAction(s, e) {
                $("#selectionLabel").html("Total rows selected: " + s.GetSelectedRowCount());
            }
        </script>
        <%--BeginHide--%>
        <span id="selectionLabel" class="badge bg-secondary demo-label"></span>
        <%--EndHide--%>
        <dx:BootstrapGridView ID="GridViewSelection" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior AllowSelectByRowClick="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="AllPages" />
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <ClientSideEvents Init="onSelectionGridViewAction" SelectionChanged="onSelectionGridViewAction" EndCallback="onSelectionGridViewAction" />
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SingleRowOnlyMode">
        <dx:BootstrapGridView ID="GridViewSelectSingleRowOnly" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <SettingsBehavior AllowSelectSingleRowOnly="true" AllowSelectByRowClick="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowSelectCheckbox="True" />
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SelectionAPI">
        <script type="text/javascript">
            function onSelectAllRowsClick() {
                grid.SelectRows();
            }
            function onSelectAllRowsOnPageClick() {
                grid.SelectAllRowsOnPage();
            }
            function onClearSelectionClick() {
                grid.UnselectRows();
            }
            function onUpdateSelection(s, e) {
                btnSelectAllRows.SetEnabled(s.GetSelectedRowCount() < s.cpVisibleRowCount);
                btnClearSelection.SetEnabled(s.GetSelectedRowCount() > 0);
                btnSelectAllRowsOnPage.SetEnabled(s.GetSelectedKeysOnPage().length < s.GetVisibleRowsOnPage());
                $("#info4").html("Total rows selected: " + s.GetSelectedRowCount());
            }
        </script>
        <%--BeginCollapse--%>
        <div class="mb-3">
            <dx:BootstrapButton ClientInstanceName="btnSelectAllRows" Text="Select all rows" runat="server" ClientSideEvents-Click="onSelectAllRowsClick" AutoPostBack="false" />
            <dx:BootstrapButton ClientInstanceName="btnSelectAllRowsOnPage" Text="Select all rows on page" runat="server" ClientSideEvents-Click="onSelectAllRowsOnPageClick" AutoPostBack="false" />
            <dx:BootstrapButton ClientInstanceName="btnClearSelection" Text="Clear selection" runat="server" ClientSideEvents-Click="onClearSelectionClick" AutoPostBack="false" />
        </div>
        <span id="info4" class="badge bg-secondary demo-label"></span>
        <%--EndCollapse--%>
        <dx:BootstrapGridView ID="GridViewSelectionAPI" ClientInstanceName="grid" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID"
            OnCustomJSProperties="GridViewSelectionAPI_CustomJSProperties">
            <ClientSideEvents Init="onUpdateSelection" SelectionChanged="onUpdateSelection" EndCallback="onUpdateSelection" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowSelectCheckbox="True" />
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
        <script runat="server">
            Protected Sub GridViewSelectionAPI_CustomJSProperties(ByVal sender As Object, ByVal e As ASPxGridViewClientJSPropertiesEventArgs)
                e.Properties("cpVisibleRowCount") = GridViewSelectionAPI.VisibleRowCount
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
</asp:Content>