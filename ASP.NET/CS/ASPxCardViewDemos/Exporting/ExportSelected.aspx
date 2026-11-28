<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Export_ExportSelected" Codebehind="ExportSelected.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            switch(e.item.name) {
                case 'custSelectAll':
                    cardView.SelectCards();
                    break;
                case 'custUnselectAll':
                    cardView.UnselectCards();
                    break;
                case 'custSelectAllOnPage':
                    cardView.SelectAllCardsOnPage();
                    break;
                case 'custUnselectAllOnPage':
                    cardView.UnselectAllCardsOnPage();
                    break;
            }
        }
    </script>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxCardView ID="cardView" ClientInstanceName="cardView" runat="server" DataSourceID="HomesDataSource" KeyFieldName="ID" EnableCardsCache="false" Width="100%" OnExportRenderBrick="cardView_RenderBrick">
        <Toolbars>
            <dx:CardViewToolbar SettingsAdaptivity-Enabled="true">
                <Items>
                    <dx:CardViewToolbarItem Text="Selection">
                        <Items>
                            <dx:CardViewToolbarItem Name="custSelectAll" Text="Select All" BeginGroup="true" />
                            <dx:CardViewToolbarItem Name="custUnselectAll" Text="Unselect All" />
                            <dx:CardViewToolbarItem Name="custSelectAllOnPage" Text="Select all on the page" BeginGroup="true" />
                            <dx:CardViewToolbarItem Name="custUnselectAllOnPage" Text="Unselect all on the page" />
                        </Items>
                    </dx:CardViewToolbarItem>
                    <dx:CardViewToolbarItem Text="Export" Name="Export" Image-IconID="export_exportfile_16x16gray" Alignment="Right">
                        <Items>
                            <dx:CardViewToolbarItem Command="ExportToPdf" />
                            <dx:CardViewToolbarItem Command="ExportToXls" />
                            <dx:CardViewToolbarItem Command="ExportToXlsx" />
                            <dx:CardViewToolbarItem Command="ExportToDocx" />
                            <dx:CardViewToolbarItem Command="ExportToRtf" />
                        </Items>
                    </dx:CardViewToolbarItem>
                </Items>
            </dx:CardViewToolbar>
        </Toolbars>
        <ClientSideEvents Init="function(s, e) { cardView.SelectAllCardsOnPage(); }" ToolbarItemClick="OnToolbarItemClick" />
        <Columns>
            <dx:CardViewColumn FieldName="Address" />
            <dx:CardViewColumn FieldName="Baths" />
            <dx:CardViewColumn FieldName="Beds" />
            <dx:CardViewColumn FieldName="HouseSize" />
            <dx:CardViewTextColumn FieldName="Price">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:CardViewTextColumn>
            <dx:CardViewColumn FieldName="Status" />
            <dx:CardViewImageColumn FieldName="PhotoUrl">
                <PropertiesImage ImageWidth="200">
                    <ExportImageSettings Width="200" Height="133" />
                </PropertiesImage>
            </dx:CardViewImageColumn>
        </Columns>
        <Settings ShowSummaryPanel="true" />
        <CardLayoutProperties ColCount="2">
            <Items>
                <dx:CardViewColumnLayoutItem ColumnName="PhotoUrl" ShowCaption="False" RowSpan="6" />
                <dx:CardViewCommandLayoutItem ShowSelectCheckbox="true" HorizontalAlign="Right" />
                <dx:CardViewColumnLayoutItem ColumnName="Baths" />
                <dx:CardViewColumnLayoutItem ColumnName="Beds" />
                <dx:CardViewColumnLayoutItem ColumnName="HouseSize" />
                <dx:CardViewColumnLayoutItem ColumnName="Price" />
                <dx:CardViewColumnLayoutItem ColumnName="Address" />
            </Items>
        </CardLayoutProperties>
        <SettingsBehavior AllowSelectByCardClick="true" />
        <SettingsExport EnableClientSideExportAPI="true" CardWidth="430" ExportSelectedCardsOnly="true" />
        <SettingsPager EnableAdaptivity="true">
            <SettingsTableLayout ColumnCount="2" RowsPerPage="2" />
        </SettingsPager>
        <Styles Card-Width="450" />
        <TotalSummary>
            <dx:ASPxCardViewSummaryItem FieldName="Price" SummaryType="Min" ValueDisplayFormat="c0" />
            <dx:ASPxCardViewSummaryItem FieldName="Price" SummaryType="Max" ValueDisplayFormat="c0" />
        </TotalSummary>
    </dx:ASPxCardView>
    <asp:ObjectDataSource ID="HomesDataSource" runat="server" SelectMethod="SelectHomes" TypeName="DevExpress.Web.Demos.HomesDataProvider" />
</asp:Content>
