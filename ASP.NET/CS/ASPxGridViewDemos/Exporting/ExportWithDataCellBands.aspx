<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_ExportWithDataCellBands" Codebehind="ExportWithDataCellBands.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .price-cell
        {
            font-size: 1.6em;
        }
        .address-cell
        {
            font-size: 1.3em;
            font-weight: 600;
            border-bottom: 0 !important;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="HomesDataSource" Width="100%" OnExportRenderBrick="grid_RenderBrick">
        <Toolbars>
            <dx:GridViewToolbar>
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:GridViewToolbarItem Command="ExportToPdf" />
                    <dx:GridViewToolbarItem Command="ExportToXls" />
                    <dx:GridViewToolbarItem Command="ExportToXlsx" />
                    <dx:GridViewToolbarItem Command="ExportToDocx" />
                    <dx:GridViewToolbarItem Command="ExportToRtf" />
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
        <Columns>
            <dx:GridViewDataSpinEditColumn FieldName="Price">
                <PropertiesSpinEdit DisplayFormatString="c0" />
                <CellStyle CssClass="price-cell" />
            </dx:GridViewDataSpinEditColumn>
            <dx:GridViewDataColumn FieldName="Address">
                <Columns>
                    <dx:GridViewDataColumn FieldName="Features">
                        <Columns>
                            <dx:GridViewDataColumn FieldName="Beds" ExportWidth="80" />
                            <dx:GridViewDataColumn FieldName="Baths" ExportWidth="80" />
                            <dx:GridViewDataColumn FieldName="HouseSize" ExportWidth="80" />
                            <dx:GridViewDataColumn FieldName="YearBuilt" CellStyle-HorizontalAlign="Right" ExportWidth="80" />
                        </Columns>
                    </dx:GridViewDataColumn>
                </Columns>
                <CellStyle CssClass="address-cell" />
            </dx:GridViewDataColumn>
            <dx:GridViewDataImageColumn FieldName="PhotoUrl" Caption="Photo" CellStyle-CssClass="photo-cell">
                <PropertiesImage ImageWidth="200" />
            </dx:GridViewDataImageColumn>
        </Columns>
        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
        <SettingsPager PageSize="3" />
        <Styles>
            <Header HorizontalAlign="Center" />
        </Styles>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="HomesDataSource" runat="server" SelectMethod="SelectHomes" TypeName="DevExpress.Web.Demos.HomesDataProvider" />
</asp:Content>
