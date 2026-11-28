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
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="ProductsDataSource" OnFilterControlColumnsCreated="grid_FilterControlColumnsCreated" EnableRowsCache="false" Width="100%">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataComboBoxColumn FieldName="Category.CategoryName">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" TextField="CategoryName" ValueField="CategoryName" ValueType="System.String" />
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="Supplier.CompanyName" />
            <dx:GridViewDataSpinEditColumn FieldName="UnitPrice">
                <PropertiesSpinEdit DisplayFormatString="c" />
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataSpinEditColumn FieldName="UnitsInStock" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice*UnitsInStock">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowFilterBar="Visible" />
        <SettingsFilterControl ViewMode="VisualAndText" AllowHierarchicalColumns="true" ShowAllDataSourceColumns="true" MaxHierarchyDepth="1" />
        <SettingsPager PageSize="8" />
        <SettingsPopup>
            <FilterControl>
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
            </FilterControl>
        </SettingsPopup>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" Include="Category, Supplier" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
