<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_FilteringAndSorting" Codebehind="FilteringAndSorting.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="SearchPanel">
        <dx:BootstrapCardView ID="CardViewSearchPanel" runat="server" DataSourceID="CustomersDataSource">
            <SettingsSearchPanel Visible="true" ShowApplyButton="true" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="ContactName" />
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="Address" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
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
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HeaderFilter">
        <dx:BootstrapCardView ID="CardViewHeaderFilter" runat="server" DataSourceID="CompaniesOrdersDataSource">
            <Settings ShowHeaderFilterButton="true" ShowHeaderPanel="true"/>
            <Columns>
                <dx:BootstrapCardViewDateColumn FieldName="OrderDate" />
                <dx:BootstrapCardViewTextColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewTextColumn FieldName="Country" />
                <dx:BootstrapCardViewTextColumn FieldName="City" />
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="Discount">
                    <PropertiesTextEdit DisplayFormatString="p0" />
                </dx:BootstrapCardViewTextColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HeaderFilterWithCheckedListMode">
        <dx:BootstrapCardView ID="CardViewHeaderFilterCheckedList" runat="server" 
            KeyFieldName="ProductID" DataSourceID="SuppliersProductsDataSource">
            <Settings ShowHeaderFilterButton="true" ShowHeaderPanel="true"/>
            <Columns>
                <dx:BootstrapCardViewDateColumn FieldName="ProductName">
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:BootstrapCardViewDateColumn>
                <dx:BootstrapCardViewTextColumn FieldName="CategoryName">
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="CompanyName" Caption="Supplier">
                    <SettingsHeaderFilter Mode="CheckedList" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <SettingsHeaderFilter Mode="CheckedList" />
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="AdvancedFiltering">
        <dx:BootstrapCardView ID="CardViewAdvancedFiltering" runat="server" KeyFieldName="OrderID" DataSourceID="CompaniesOrdersDataSource" 
            OnHeaderFilterFillItems="CardViewAdvancedFiltering_HeaderFilterFillItems">
            <Settings ShowHeaderFilterButton="true" ShowHeaderPanel="true"/>
            <Columns>
                <dx:BootstrapCardViewDateColumn FieldName="OrderDate">
                    <Settings AllowHeaderFilter="False" />
                </dx:BootstrapCardViewDateColumn>
                <dx:BootstrapCardViewTextColumn FieldName="UnitPrice">
                    <Settings AllowHeaderFilter="False" />
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewColumn FieldName="Quantity" />
                <dx:BootstrapCardViewTextColumn FieldName="Discount">
                    <PropertiesTextEdit DisplayFormatString="p0" />
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * Quantity * (1 - Discount)">
                    <PropertiesTextEdit DisplayFormatString="c" />
                </dx:BootstrapCardViewTextColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
        <script runat="server">
            Dim QuantityFilterStep As Integer = 10
            Dim TotalFilterStep As Integer = 100
            Protected Sub CardViewAdvancedFiltering_HeaderFilterFillItems(ByVal sender As Object, ByVal e As ASPxCardViewHeaderFilterEventArgs)
                Select Case e.Column.FieldName
                    Case "Total"
                        PrepareTotalFilterItems(e)
                    Case "Quantity"
                        PrepareQuantityFilterItems(e)
                End Select
            End Sub
            Protected Overridable Sub PrepareTotalFilterItems(ByVal e As ASPxCardViewHeaderFilterEventArgs)
                e.Values.Clear()
                e.AddShowAll()
                For i As Integer = 0 To 9
                    Dim start As Double = TotalFilterStep * i
                    Dim [end] As Double = start + TotalFilterStep - 0.01
                    e.AddValue(String.Format("from {0:c} to {1:c}", start, [end]), "", String.Format("[Total] >= {0} and [Total] <= {1}", start, [end]))
                Next i
                e.AddValue(String.Format("> {0:c}", 1000), "", "[Total] > 1000")
            End Sub
            Protected Overridable Sub PrepareQuantityFilterItems(ByVal e As ASPxCardViewHeaderFilterEventArgs)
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
    <demo:BootstrapDemoItem runat="server" ID="Sorting">
        <dx:BootstrapCardView ID="CardViewSorting" runat="server" DataSourceID="CustomersDataSource">
            <Settings ShowHeaderPanel="true"/>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="ContactName" SortIndex="0" SortOrder="Ascending" />
                <dx:BootstrapCardViewColumn FieldName="CompanyName" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
                <dx:BootstrapCardViewColumn FieldName="City" />
            </Columns>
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
    <ef:EntityDataSource runat="server" ID="SuppliersProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT p.ProductID, p.ProductName, c.CategoryName, s.CompanyName, p.UnitPrice FROM Products AS p INNER JOIN Categories AS c ON p.CategoryID = c.CategoryID INNER JOIN Suppliers AS s ON s.SupplierID = p.SupplierID" />
    <ef:EntityDataSource runat="server" ID="CompaniesOrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        CommandText="SELECT c.CompanyName, i.OrderID, i.Country, i.City, i.UnitPrice, i.Quantity, i.Discount, i.OrderDate FROM Invoices AS i INNER JOIN Customers AS c ON i.CustomerID = c.CustomerId ORDER BY c.CompanyName" />
</asp:Content>