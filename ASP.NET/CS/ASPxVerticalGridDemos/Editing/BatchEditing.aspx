<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Editing_BatchEditing" Codebehind="BatchEditing.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="StartEditActionCombo" AutoPostBack="true" SelectedIndex="2" Caption="Start edit action">
                <Items>
                    <dx:ListEditItem Value="Click" />
                    <dx:ListEditItem Value="DblClick" />
                    <dx:ListEditItem Value="FocusedCellClick" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox runat="server" ID="cbHighlightDeletedItems" AutoPostBack="true" Checked="true" Text="Highlight deleted records" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="DemoDataSource" KeyFieldName="ProductID" ClientInstanceName="grid" Width="100%">
        <Rows>
            <dx:VerticalGridCommandRow ShowNewButtonInHeader="true" ShowDeleteButton="True">
                <RecordStyle HorizontalAlign="Center" />
            </dx:VerticalGridCommandRow>
            <dx:VerticalGridCategoryRow Caption="Product Info">
                <Rows>
                    <dx:VerticalGridTextRow FieldName="ProductName">
                        <PropertiesTextEdit>
                            <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                        </PropertiesTextEdit>
                    </dx:VerticalGridTextRow>
                    <dx:VerticalGridComboBoxRow FieldName="CategoryID" Caption="Category Name">
                        <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueType="System.Int32" ValueField="CategoryID" TextField="CategoryName">
                            <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                        </PropertiesComboBox>
                    </dx:VerticalGridComboBoxRow>
                    <dx:VerticalGridComboBoxRow FieldName="SupplierID" Caption="Supplier">
                        <PropertiesComboBox DataSourceID="SuppliersDataSource" ValueType="System.Int32" ValueField="SupplierID" TextField="CompanyName">
                            <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                        </PropertiesComboBox>
                    </dx:VerticalGridComboBoxRow>
                </Rows>
            </dx:VerticalGridCategoryRow>
            <dx:VerticalGridCategoryRow Caption="Details">
                <Rows>
                    <dx:VerticalGridTextRow FieldName="QuantityPerUnit" />
                    <dx:VerticalGridSpinEditRow FieldName="UnitPrice">
                        <PropertiesSpinEdit DisplayFormatString="c" DisplayFormatInEditMode="true" MinValue="0" MaxValue="60000">
                            <ValidationSettings Display="Dynamic" RequiredField-IsRequired="true" />
                        </PropertiesSpinEdit>
                    </dx:VerticalGridSpinEditRow>
                    <dx:VerticalGridSpinEditRow FieldName="UnitsInStock">
                        <PropertiesSpinEdit MinValue="0" MaxValue="10000" />
                    </dx:VerticalGridSpinEditRow>
                    <dx:VerticalGridCheckRow FieldName="Discontinued">
                        <PropertiesCheckEdit AllowGrayed="true" AllowGrayedByClick="false" />
                    </dx:VerticalGridCheckRow>
                </Rows>
            </dx:VerticalGridCategoryRow>
        </Rows>
        <Settings HorizontalScrollBarMode="Auto" RecordWidth="150" ShowCategoryIndents="false" />
        <SettingsEditing Mode="Batch" />
        <SettingsBehavior AllowRowExpanding="false" AllowEllipsisInText="true" />
        <SettingsPager PageSize="10" EnableAdaptivity="true" />
    </dx:ASPxVerticalGrid>
    <demo:DemoDataSource runat="server" ID="DemoDataSource" IdentityKey="ProductID" DataSourceID="ProductsDataSource" IsSiteMode="True" />
    <ef:EntityDataSource runat="server" ID="ProductsDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True"
        EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
    <ef:EntityDataSource runat="server" ID="SuppliersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Suppliers" />
</asp:Content>
