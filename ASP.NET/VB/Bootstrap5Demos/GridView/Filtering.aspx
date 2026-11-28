<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Filtering" Codebehind="Filtering.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="SearchPanel">
        <dx:BootstrapGridView ID="GridViewSearchPanel" runat="server" KeyFieldName="OrderID" DataSourceID="CompaniesOrdersDataSource">
            <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
            <Settings ShowGroupPanel="true" />
            <Columns>                            
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />                
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Discount">
                    <PropertiesTextEdit DisplayFormatString="p0" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HeaderFilter">
        <dx:BootstrapGridView ID="GridViewHeaderFilter" runat="server" KeyFieldName="OrderID" DataSourceID="CompaniesOrdersDataSource">
            <Settings ShowHeaderFilterButton="true" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate" />
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <SettingsHeaderFilter Mode="NumericRangePicker">
                        <NumericRangeSpinEditSettings DisplayFormatString="g" />
                    </SettingsHeaderFilter>
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Discount">
                    <PropertiesTextEdit DisplayFormatString="p0" />
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HeaderFilterWithCheckedListMode">
        <dx:BootstrapGridView ID="GridViewHeaderFilterCheckedList" runat="server" KeyFieldName="ProductID" DataSourceID="SuppliersProductsDataSource">
            <Settings ShowHeaderFilterButton="true" />
            <Columns>
                <dx:BootstrapGridViewDateColumn FieldName="ProductName">
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:BootstrapGridViewDateColumn>
                <dx:BootstrapGridViewDataColumn FieldName="CategoryName">
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" Caption="Supplier">
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <SettingsHeaderFilter Mode="CheckedList" />
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdvancedFiltering">
        <dx:BootstrapGridView ID="GridViewAdvancedFiltering" runat="server" KeyFieldName="OrderID" DataSourceID="CompaniesOrdersDataSource" EnableRowsCache="false" 
            OnBeforeHeaderFilterFillItems="GridViewAdvancedFiltering_BeforeHeaderFilterFillItems" OnHeaderFilterFillItems="GridViewAdvancedFiltering_HeaderFilterFillItems">
            <Settings ShowHeaderFilterButton="true" />
            <Columns>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate">
                    <Settings AllowHeaderFilter="False" />
                </dx:BootstrapGridViewDateColumn>
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <Settings AllowHeaderFilter="False" />
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Quantity" />
                <dx:BootstrapGridViewTextColumn FieldName="Discount">
                    <PropertiesTextEdit DisplayFormatString="p0" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>            
        </dx:BootstrapGridView>
        <script runat="server">
            Dim QuantityFilterStep As Integer = 10
            Dim TotalFilterStep As Integer = 100
            Protected Sub GridViewAdvancedFiltering_BeforeHeaderFilterFillItems(ByVal sender As Object, ByVal e As BootstrapGridViewBeforeHeaderFilterFillItemsEventArgs)
                If e.Column.FieldName = "Total" Then
                    PrepareTotalFilterItems(e)
                End If
            End Sub
            Protected Sub GridViewAdvancedFiltering_HeaderFilterFillItems(ByVal sender As Object, ByVal e As BootstrapGridViewHeaderFilterEventArgs)
                If e.Column.FieldName = "Quantity" Then
                    PrepareQuantityFilterItems(e)
                End If
            End Sub
            Protected Overridable Sub PrepareTotalFilterItems(ByVal e As BootstrapGridViewBeforeHeaderFilterFillItemsEventArgs)
                e.AddShowAll()
                For i As Integer = 0 To 9
                    Dim start As Double = TotalFilterStep * i
                    Dim [end] As Double = start + TotalFilterStep - 0.01
                    e.AddValue(String.Format("from {0:c} to {1:c}", start, [end]), "", String.Format("[Total] >= {0} and [Total] <= {1}", start, [end]))
                Next i
                e.AddValue(String.Format("> {0:c}", 1000), "", "[Total] > 1000")
                e.Handled = True
            End Sub
            Protected Overridable Sub PrepareQuantityFilterItems(ByVal e As BootstrapGridViewHeaderFilterEventArgs)
                Dim max As Integer = e.Values.Max(Function(v)
                    Dim value As Integer = 0
                    If Integer.TryParse(v.Value, value) Then
                        Return value
                    End If
                    Return 0
                End Function)
                e.Values.Clear()
                e.AddShowAll()
                For i As Integer = 0 To max \ QuantityFilterStep
                    Dim start As Integer = QuantityFilterStep * i
                    Dim [end] As Integer = start + QuantityFilterStep - 1
                    e.AddValue(String.Format("from {0} to {1}", start, [end]), "", String.Format("[Quantity] >= {0} and [Quantity] <= {1}", start, [end]))
                Next i
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataFilterRow">
        <dx:BootstrapGridView ID="GridViewDataFilterRow" runat="server" KeyFieldName="OrderID" DataSourceID="CompaniesOrdersDataSource">
            <Settings ShowFilterRow="true" ShowFilterRowMenu="true" ShowFilterRowMenuLikeItem="true"/>
            <SettingsBehavior FilterRowMode="OnClick"  />
            <Columns>
                <dx:BootstrapGridViewDateColumn FieldName="OrderDate">
                    <%--BeginHide--%>
                    <CssClasses DataCell="d-none d-sm-table-cell" HeaderCell="d-none d-sm-table-cell" FooterCell="d-none d-sm-table-cell" FilterCell="d-none d-sm-table-cell" />
                    <%--EndHide--%>
                </dx:BootstrapGridViewDateColumn>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName" />
                <dx:BootstrapGridViewComboBoxColumn FieldName="Country" >
                    <PropertiesComboBox TextField="CountryName" ValueField="CountryName" EnableSynchronization="False"
                        IncrementalFilteringMode="StartsWith" DataSourceID="CountriesDataSource">
                    </PropertiesComboBox>
                </dx:BootstrapGridViewComboBoxColumn>
                <dx:BootstrapGridViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewCommandColumn ShowClearFilterButton="true" ShowApplyFilterButton="true" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>            
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="CompaniesOrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.OrderID, i.Country, i.City, i.UnitPrice, i.Quantity, i.Discount, i.OrderDate FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId ORDER BY c.CompanyName" />

    <ef:EntityDataSource runat="server" ID="SuppliersProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT p.ProductID, p.ProductName, c.CategoryName, s.CompanyName, p.UnitPrice FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID INNER JOIN Suppliers AS s ON s.SupplierID = p.SupplierID" />

    <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL" EntitySetName="Countries" OrderBy="it.CountryName" />
</asp:Content>