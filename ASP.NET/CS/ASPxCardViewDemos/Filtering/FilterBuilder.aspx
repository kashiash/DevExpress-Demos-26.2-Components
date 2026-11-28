<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_FilterBuilder" Codebehind="FilterBuilder.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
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
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="ProductsDataSource" OnFilterControlColumnsCreated="CardView_FilterControlColumnsCreated" EnableCardsCache="false" Width="100%">
        <Columns>
            <dx:CardViewTextColumn FieldName="ProductName" />
            <dx:CardViewComboBoxColumn FieldName="Category.CategoryName">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" TextField="CategoryName" ValueField="CategoryName" ValueType="System.String" />
            </dx:CardViewComboBoxColumn>
            <dx:CardViewTextColumn FieldName="Supplier.CompanyName" />
            <dx:CardViewTextColumn FieldName="Supplier.ContactName" />
            <dx:CardViewSpinEditColumn FieldName="UnitPrice">
                <PropertiesSpinEdit DisplayFormatString="c" />
            </dx:CardViewSpinEditColumn>
            <dx:CardViewSpinEditColumn FieldName="UnitsInStock" />
            <dx:CardViewTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitsInStock*UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:CardViewTextColumn>
        </Columns>
        <Settings ShowFilterBar="Visible" />
        <SettingsPager EnableAdaptivity="true">
            <SettingsTableLayout RowsPerPage="2" />
        </SettingsPager>
        <SettingsPopup>
            <FilterControl>
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
            </FilterControl>
        </SettingsPopup>
        <SettingsFilterControl ViewMode="VisualAndText" AllowHierarchicalColumns="true" ShowAllDataSourceColumns="true" MaxHierarchyDepth="1" />
    </dx:ASPxCardView>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" Include="Category, Supplier" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products"></ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
