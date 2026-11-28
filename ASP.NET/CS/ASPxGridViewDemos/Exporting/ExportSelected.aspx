<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_ExportSelected" Codebehind="ExportSelected.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            switch(e.item.name) {
                case 'custRefreshSummaries':
                    grid.PerformCallback('Refresh');
                    break;
                case 'custSelectAll':
                    grid.SelectRows();
                    break;
                case 'custUnselectAll':
                    grid.UnselectRows();
                    break;
                case 'custSelectAllOnPage':
                    grid.SelectAllRowsOnPage();
                    break;
                case 'custUnselectAllOnPage':
                    grid.UnselectAllRowsOnPage();
                    break;
            }
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="ProductsDataSource"
        Width="100%" AutoGenerateColumns="false" KeyFieldName="ProductID" OnCustomUnboundColumnData="grid_CustomUnboundColumnData"
        OnCustomSummaryCalculate="grid_CustomSummaryCalculate" OnCustomCallback="grid_CustomCallback">
        <Toolbars>
            <dx:GridViewToolbar SettingsAdaptivity-Enabled="true">
                <Items>
                    <dx:GridViewToolbarItem Text="Selection">
                        <Items>
                            <dx:GridViewToolbarItem Name="custSelectAll" Text="Select All" BeginGroup="true" />
                            <dx:GridViewToolbarItem Name="custUnselectAll" Text="Unselect All" />
                            <dx:GridViewToolbarItem Name="custSelectAllOnPage" Text="Select all on the page" BeginGroup="true" />
                            <dx:GridViewToolbarItem Name="custUnselectAllOnPage" Text="Unselect all on the page" />
                        </Items>
                    </dx:GridViewToolbarItem>
                    <dx:GridViewToolbarItem Name="custRefreshSummaries" Text="Refresh Summaries" AdaptivePriority="1" BeginGroup="true"/>
                    <dx:GridViewToolbarItem Text="Export" Name="Export" Image-IconID="export_export_16x16" Alignment="Right">
                        <Items>
                            <dx:GridViewToolbarItem Command="ExportToPdf" />
                            <dx:GridViewToolbarItem Command="ExportToXls" />
                            <dx:GridViewToolbarItem Command="ExportToXlsx" />
                            <dx:GridViewToolbarItem Command="ExportToDocx" />
                            <dx:GridViewToolbarItem Command="ExportToRtf" />
                            <dx:GridViewToolbarItem Command="ExportToCsv" />
                        </Items>
                    </dx:GridViewToolbarItem>
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
        <Columns>
            <dx:GridViewCommandColumn ShowSelectCheckbox="true" />
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" />
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="UnitsInStock" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Custom" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Custom" />
        </TotalSummary>
        <Settings ShowGroupPanel="true" ShowFooter="true" ShowFilterRow="true" />
        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" ExportSelectedRowsOnly="true" />
        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
    </dx:ASPxGridView>
    <div class="Note">
        <b>Note:</b>
        If you export grouped data to RTF, be sure to open the resulting file with an editor that fully supports RTF, including tables. 
        For instance, Microsoft WordPad does not support this feature, and thus the file may appear corrupt.
    </div>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
</asp:Content>
