<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_Exporting" Codebehind="Exporting.aspx.vb" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="ProductsDataSource" EnableRecordsCache="false" Width="100%">
        <Toolbars>
            <dx:VerticalGridToolbar>
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:VerticalGridToolbarItem Command="ExportToPdf" />
                    <dx:VerticalGridToolbarItem Command="ExportToXls" />
                    <dx:VerticalGridToolbarItem Command="ExportToXlsx" />
                    <dx:VerticalGridToolbarItem Command="ExportToDocx" />
                    <dx:VerticalGridToolbarItem Command="ExportToRtf" />
                </Items>
            </dx:VerticalGridToolbar>
        </Toolbars>
        <Rows>
            <dx:VerticalGridCategoryRow Caption="Product Info">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="ProductName" />
                    <dx:VerticalGridDataRow FieldName="Category.CategoryName" Visible="false" />
                    <dx:VerticalGridBinaryImageRow FieldName="Category.Picture" Caption="Category">
                        <PropertiesBinaryImage ImageHeight="150" ExportImageSettings-Width="240" ExportImageSettings-Height="150" ToolTipField="Category.CategoryName" />
                        <RecordStyle HorizontalAlign="Center" />
                    </dx:VerticalGridBinaryImageRow>
                    <dx:VerticalGridSpinEditRow FieldName="UnitPrice" PropertiesSpinEdit-DisplayFormatString="c" />
                    <dx:VerticalGridDataRow FieldName="UnitsInStock" />
                    <dx:VerticalGridSpinEditRow FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitsInStock*UnitPrice" PropertiesSpinEdit-DisplayFormatString="c">
                    </dx:VerticalGridSpinEditRow>
                </Rows>
            </dx:VerticalGridCategoryRow>
            <dx:VerticalGridCategoryRow Caption="Supplier Info">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="Supplier.CompanyName" />
                    <dx:VerticalGridDataRow FieldName="Supplier.ContactName" />
                </Rows>
            </dx:VerticalGridCategoryRow>
        </Rows>
        <SettingsExport EnableClientSideExportAPI="true" />
        <SettingsBehavior AllowRowExpanding="false" />
        <Settings RecordWidth="250" ShowCategoryIndents="false" HorizontalScrollBarMode="Auto" />
        <SettingsPager EnableAdaptivity="true" />
    </dx:ASPxVerticalGrid>
    <div class="Note">
        <b>Note:</b>
        If you export grouped data to RTF, be sure to open the resulting file with an editor that fully supports RTF, including tables. 
        For instance, Microsoft WordPad does not support this feature, and thus the file may appear corrupt.
    </div>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" Include="Category, Supplier" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>