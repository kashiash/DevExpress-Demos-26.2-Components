<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ServerModeDemo" Codebehind="ServerMode.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxLabel runat="server" ID="ASPxLabel3" Text="Time taken (ms):" />
            <dx:ASPxLabel runat="server" ID="ASPxLabel4" ClientInstanceName="ClientTimeLabel" Text="..." />
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:CreateDatabaseControl runat="server" ID="CreateDatabaseControl" TableKey="GeneratedServerModeTable" />
    <div runat="server" id="Demo">
        <script type="text/javascript">
            // <![CDATA[
            var start;
            function pivotGrid_Init(s, e) {
                pivotGrid.PerformCallback("Reload");
            }
            function pivotGrid_BeginCallback(s, e) {
                start = new Date();
                ClientTimeLabel.SetText("working...");
            }
            function pivotGrid_EndCallback(s, e) {
                ClientTimeLabel.SetText(new Date() - start);
            }
            // ]]>         
        </script>
        <dx:ASPxPivotGrid ID="ASPxPivotGrid1" DataSourceID="EntityServerModeDataSource" runat="server" ClientInstanceName="pivotGrid" OptionsFilter-FilterPanelMode="Filter"
            CustomCallback="ASPxPivotGrid1_CustomCallback" Width="100%">
            <Fields>
                <dx:PivotGridField ID="fieldOrderID" Visible="False" Caption="OrderID" DisplayFolder="Order">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="OrderID" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldQuantity" Area="DataArea" Caption="Quantity" DisplayFolder="Order">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Quantity" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldUnitPrice" Area="DataArea" Caption="Unit Price" DisplayFolder="Order">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="UnitPrice" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldRevenue" Area="DataArea" Caption="Revenue" DisplayFolder="Order" CellFormat-FormatType="Numeric" CellFormat-FormatString="c">
                    <DataBindingSerializable>
                        <dx:ExpressionDataBinding Expression="UnitPrice * Quantity" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldCustomer" Visible="False" Caption="Customer" DisplayFolder="Customer">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.Customer.CustomerName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldCustomerID" Visible="False" Caption="CustomerID" DisplayFolder="Customer">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.CustomerID" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldOrderDate" Visible="False" Caption="Order Date" DisplayFolder="Order Date">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.OrderDate" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldOrderYear" Area="ColumnArea" Caption="Order Year" DisplayFolder="Order Date">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.OrderDate" GroupInterval="DateYear" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldOrderQuarter" Visible="False" Area="ColumnArea" Caption="Order Quarter" DisplayFolder="Order Date">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.OrderDate" GroupInterval="DateQuarter" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldOrderMonth" Visible="False" Area="ColumnArea" Caption="Order Month" DisplayFolder="Order Date">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.OrderDate" GroupInterval="DateMonth" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldProduct" Area="RowArea" Caption="Product" DisplayFolder="Product">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Product.ProductName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldProductID" Visible="False" Caption="ProductID" DisplayFolder="Product">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="ProductID" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldCategoryName" Area="RowArea" AreaIndex="0" Caption="Category Name" DisplayFolder="Product">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Product.Category.CategoryName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldCategoryID" Visible="False" Caption="CategoryID" DisplayFolder="Product">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Product.CategoryID" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldSalesPerson" Area="FilterArea" Caption="Sales Person" DisplayFolder="Sales Person">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.SalesPerson.SalesPersonName" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
                <dx:PivotGridField ID="fieldSalesPersonID" Visible="False" Caption="SalesPersonID" DisplayFolder="Sales Person">
                    <DataBindingSerializable>
                        <dx:DataSourceColumnBinding ColumnName="Order.SalesPersonID" />
                    </DataBindingSerializable>
                </dx:PivotGridField>
            </Fields>
            <ClientSideEvents Init="pivotGrid_Init" BeginCallback="pivotGrid_BeginCallback" EndCallback="pivotGrid_EndCallback" />
            <OptionsView HorizontalScrollBarMode="Visible" />
            <OptionsCustomization CustomizationFormStyle="Excel2007" />
            <OptionsPager RowsPerPage="15" ColumnsPerPage="10" />
        </dx:ASPxPivotGrid>
        <dx:EntityServerModeDataSource ID="EntityServerModeDataSource" ContextTypeName="PivotGridDemoModel.PivotGridDemoContext" OnSelecting="EntityServerModeDataSource_Selecting" TableName="Sales" runat="server" />
    </div>
</asp:Content>
