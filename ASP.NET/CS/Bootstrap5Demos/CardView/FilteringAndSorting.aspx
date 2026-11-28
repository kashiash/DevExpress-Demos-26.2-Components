<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_FilteringAndSorting" Codebehind="FilteringAndSorting.aspx.cs" %>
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
            int QuantityFilterStep = 10;
            int TotalFilterStep = 100;
            protected void CardViewAdvancedFiltering_HeaderFilterFillItems(object sender, ASPxCardViewHeaderFilterEventArgs e) {
                switch(e.Column.FieldName) {
                    case "Total":
                        PrepareTotalFilterItems(e);
                        break;
                    case "Quantity":
                        PrepareQuantityFilterItems(e);
                        break;
                }
            }
            protected virtual void PrepareTotalFilterItems(ASPxCardViewHeaderFilterEventArgs e) {
                e.Values.Clear();
                e.AddShowAll();
                for(int i = 0; i < 10; i++) {
                    double start = TotalFilterStep * i;
                    double end = start + TotalFilterStep - 0.01;
                    e.AddValue(string.Format("from {0:c} to {1:c}", start, end), "", string.Format("[Total] >= {0} and [Total] <= {1}", start, end));
                }
                e.AddValue(string.Format("> {0:c}", 1000), "", "[Total] > 1000");
            }
            protected virtual void PrepareQuantityFilterItems(ASPxCardViewHeaderFilterEventArgs e) {
                int max = e.Values.Max(v => {
                    int value = 0;
                    if(int.TryParse(v.Value, out value))
                        return value;
                    return 0;
                });
                e.Values.Clear();
                e.AddShowAll();
                for(int i = 0; i < max / QuantityFilterStep + 1; i++) {
                    int start = QuantityFilterStep * i;
                    int end = start + QuantityFilterStep - 1;
                    e.AddValue(string.Format("from {0} to {1}", start, end), "", string.Format("[Quantity] >= {0} and [Quantity] <= {1}", start, end));
                }
            }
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
