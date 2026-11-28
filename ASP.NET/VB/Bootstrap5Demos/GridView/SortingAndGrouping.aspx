<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_GroupingAndSorting" Codebehind="SortingAndGrouping.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Sorting">
        <dx:BootstrapGridView ID="GridViewSorting" runat="server" DataSourceID="CustomersDataSource">
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" SortIndex="0" SortOrder="Ascending" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Grouping">
        <dx:BootstrapGridView ID="GridViewGrouping" runat="server" DataSourceID="CustomersDataSource">
            <Settings ShowGroupPanel="True" />
            <SettingsBehavior AutoExpandAllGroups="true" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" GroupIndex="0" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MergedGroups">
        <dx:BootstrapGridView ID="GridViewMergedGroups" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <Settings ShowGroupPanel="True" />
            <SettingsBehavior MergeGroupsMode="Always" AutoExpandAllGroups="true" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" GroupIndex="0" />
                <dx:BootstrapGridViewDataColumn FieldName="City" GroupIndex="1" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="IntervalGrouping">
       <dx:BootstrapGridView ID="GridViewIntervalGrouping" runat="server" DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="OrderDate" GroupIndex="0">
                    <Settings GroupInterval="DateMonth" />
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="CustomerID" />
                <dx:BootstrapGridViewDataColumn FieldName="ShipName" />
                <dx:BootstrapGridViewDataColumn FieldName="ShipAddress" />
                <dx:BootstrapGridViewDataColumn FieldName="ShipCity" />
                <dx:BootstrapGridViewDataColumn FieldName="ShipCountry" />
            </Columns>
            <%--BeginCollapse--%>
            <ClientSideEvents Init="function(s, e) { s.ExpandRow(2); }" />
            <Settings ShowGroupPanel="True" />
            <SettingsBehavior MergeGroupsMode="Always" />
            <SettingsPager NumericButtonCount="6"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="UsingGroupingAPI">
        <%--BeginCollapse--%>
        <div class="form-inline">
            <dx:BootstrapComboBox runat="server" ID="cbFields" ValueType="System.String" SelectedIndex="1" Caption="Group by">
                <Items>
                    <dx:BootstrapListEditItem Text="Country" Value="Country" />
                    <dx:BootstrapListEditItem Text="Country, City" Value="CountryAndCity" />
                    <dx:BootstrapListEditItem Text="Company Name" Value="CompanyName" />
                </Items>
                <ClientSideEvents SelectedIndexChanged="function(s) { onApplyLayout(s.GetValue()); }" />
            </dx:BootstrapComboBox>
            <div class="form-group btn-group mx-sm-3">
                <dx:BootstrapButton runat="server" ID="btnCollapse" Text="Collapse All Rows" UseSubmitBehavior="false"
                    AutoPostBack="false">
                    <ClientSideEvents Click="onCollapseAllClick" />
                </dx:BootstrapButton>
                <dx:BootstrapButton runat="server" ID="btnExpand" Text="Expand All Rows" UseSubmitBehavior="false"
                    AutoPostBack="false">
                    <ClientSideEvents Click="onExpandAllClick" />
                </dx:BootstrapButton>
            </div>
        </div>
        <br />
        <%--EndCollapse--%>
        <script>
            function onCollapseAllClick() {
                grid.CollapseAll();
            }
            function onExpandAllClick() {
                grid.ExpandAll();
            }
            function onApplyLayout(index) {
                grid.PerformCallback(index);
            }
        </script>
        <dx:BootstrapGridView ID="GridViewGroupingApi" ClientInstanceName="grid" runat="server" DataSourceID="CustomersDataSource"
            KeyFieldName="CustomerID" OnCustomCallback="GridViewGroupingApi_CustomCallback">
            <Settings ShowGroupPanel="True" />
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Region" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <SettingsPager NumericButtonCount="6"></SettingsPager>            
        </dx:BootstrapGridView>
        <script runat="server">
            '
            Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
                If Not IsPostBack Then
                    ApplyGroupState("CountryAndCity")
                End If
            End Sub
            Protected Sub GridViewGroupingApi_CustomCallback(ByVal sender As Object, ByVal e As ASPxGridViewCustomCallbackEventArgs)
                ApplyGroupState(e.Parameters)
            End Sub
            Sub ApplyGroupState(ByVal layout As String)
                GridViewGroupingApi.BeginUpdate()
                Try
                    GridViewGroupingApi.ClearSort()
                    Select Case layout
                        Case "Country"
                            GridViewGroupingApi.GroupBy(GridViewGroupingApi.Columns("Country"))
                        Case "CountryAndCity"
                            GridViewGroupingApi.GroupBy(GridViewGroupingApi.Columns("Country"))
                            GridViewGroupingApi.GroupBy(GridViewGroupingApi.Columns("City"))
                        Case "CompanyName"
                            GridViewGroupingApi.GroupBy(GridViewGroupingApi.Columns("CompanyName"))
                    End Select
                Finally
                    GridViewGroupingApi.EndUpdate()
                End Try
                GridViewGroupingApi.ExpandAll()
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers" />
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Orders" />
</asp:Content>