<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_FilterBuilder" Codebehind="FilterBuilder.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="cbEnableTextTab" Text="Enable text tab" AutoPostBack="true" Checked="true" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="cbAllowHierarchicalColumns" Text="Allow hierarchical columns" AutoPostBack="true" Checked="true" />
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="cbShowAddDataSourceColumns" Text="Show all datasource columns" AutoPostBack="true" Checked="true" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <%--TODO EnableRecordsCache--%>
    <%--TODO Columns--%>
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="ProductsDataSource" EnableRecordsCache="false" OnFilterControlColumnsCreated="VerticalGrid_FilterControlColumnsCreated" Width="100%">
        <Rows>
            <dx:VerticalGridCategoryRow Caption="Product Info">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="ProductName" />
                    <dx:VerticalGridComboBoxRow FieldName="Category.CategoryName">
                        <PropertiesComboBox DataSourceID="CategoriesDataSource" TextField="CategoryName" ValueField="CategoryName" ValueType="System.String" />
                    </dx:VerticalGridComboBoxRow>
                    <dx:VerticalGridBinaryImageRow FieldName="Category.Picture" Caption="Category" Settings-ShowInFilterControl="False">
                        <PropertiesBinaryImage ImageWidth="240" ImageHeight="150" ToolTipField="Category.CategoryName" />
                        <RecordStyle HorizontalAlign="Center" />
                    </dx:VerticalGridBinaryImageRow>
                    <dx:VerticalGridSpinEditRow FieldName="UnitPrice" PropertiesSpinEdit-DisplayFormatString="c" />
                    <dx:VerticalGridDataRow FieldName="UnitsInStock" />
                    <dx:VerticalGridSpinEditRow FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitsInStock*UnitPrice" PropertiesSpinEdit-DisplayFormatString="c" />
                </Rows>
            </dx:VerticalGridCategoryRow>
            <dx:VerticalGridCategoryRow Caption="Supplier Info">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="Supplier.CompanyName" />
                    <dx:VerticalGridDataRow FieldName="Supplier.ContactName" />
                </Rows>
            </dx:VerticalGridCategoryRow>
        </Rows>
        <Settings ShowFilterBar="Visible" RecordWidth="250" ShowCategoryIndents="false" HorizontalScrollBarMode="Auto" />
        <SettingsFilterControl ViewMode="VisualAndText" AllowHierarchicalColumns="true" ShowAllDataSourceColumns="true" MaxHierarchyDepth="1" />
        <SettingsPager EnableAdaptivity="true" />
        <SettingsPopup>
            <FilterControl>
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
            </FilterControl>
        </SettingsPopup>
    </dx:ASPxVerticalGrid>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" Include="Category, Supplier" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
