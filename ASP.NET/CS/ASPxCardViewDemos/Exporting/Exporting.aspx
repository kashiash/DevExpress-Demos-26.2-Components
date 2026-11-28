<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_Exporting" Codebehind="Exporting.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxCardView ID="cardView" runat="server" DataSourceID="ProductsDataSource" KeyFieldName="ProductID" AutoGenerateColumns="False">
        <Toolbars>
            <dx:CardViewToolbar>
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:CardViewToolbarItem Command="ExportToPdf" />
                    <dx:CardViewToolbarItem Command="ExportToXls" />
                    <dx:CardViewToolbarItem Command="ExportToXlsx" />
                    <dx:CardViewToolbarItem Command="ExportToDocx" />
                    <dx:CardViewToolbarItem Command="ExportToRtf" />
                </Items>
            </dx:CardViewToolbar>
        </Toolbars>
        <Columns>
            <dx:CardViewTextColumn FieldName="ProductName" />
            <dx:CardViewTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:CardViewTextColumn>
            <dx:CardViewTextColumn FieldName="QuantityPerUnit" />
            <dx:CardViewComboBoxColumn FieldName="CategoryID" Caption="Category Name">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" TextField="CategoryName" ValueField="CategoryID" ValueType="System.Int32" />
            </dx:CardViewComboBoxColumn>
            <dx:CardViewCheckColumn FieldName="Discontinued" />
        </Columns>
        <CardLayoutProperties>
            <Items>
                <dx:CardViewLayoutGroup Caption="Product" GroupBoxDecoration="HeadingLine">
                    <Items>
                        <dx:CardViewColumnLayoutItem Caption="Name" ColumnName="ProductName" />
                        <dx:CardViewColumnLayoutItem ColumnName="CategoryID" />
                    </Items>
                </dx:CardViewLayoutGroup>
                <dx:CardViewLayoutGroup Caption="Details" GroupBoxDecoration="HeadingLine">
                    <Items>
                        <dx:CardViewColumnLayoutItem ColumnName="UnitPrice" />
                        <dx:CardViewColumnLayoutItem ColumnName="QuantityPerUnit" />
                        <dx:CardViewColumnLayoutItem ColumnName="Discontinued" />
                    </Items>
                </dx:CardViewLayoutGroup>
            </Items>
        </CardLayoutProperties>
        <SettingsExport EnableClientSideExportAPI="true" CardWidth="300" />
        <SettingsPager EnableAdaptivity="true">
            <SettingsTableLayout RowsPerPage="2" ColumnCount="2" />
        </SettingsPager>
        <Styles>
            <Card Height="1" />
        </Styles>
    </dx:ASPxCardView>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
