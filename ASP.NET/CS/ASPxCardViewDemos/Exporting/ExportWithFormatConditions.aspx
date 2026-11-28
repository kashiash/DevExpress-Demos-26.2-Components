<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_ExportWithFormatConditions" Codebehind="ExportWithFormatConditions.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxCardView ID="cardView" runat="server" DataSourceID="HomesDataSource" EnableCardsCache="false" Width="100%" OnExportRenderBrick="cardView_RenderBrick">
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
                <dx:CardViewColumnLayoutItem ColumnName="PhotoUrl" ShowCaption="False" RowSpan="6" VerticalAlign="Top" />
                <dx:CardViewColumnLayoutItem ColumnName="Baths" />
                <dx:CardViewColumnLayoutItem ColumnName="Beds" />
                <dx:CardViewColumnLayoutItem ColumnName="HouseSize" />
                <dx:CardViewColumnLayoutItem ColumnName="Price" />
                <dx:CardViewColumnLayoutItem ColumnName="Address" />
            </Items>
        </CardLayoutProperties>
        <FormatConditions>
            <dx:CardViewFormatConditionTopBottom Rule="BottomItems" Threshold="10" FieldName="Price" Format="BoldText" />
            <dx:CardViewFormatConditionTopBottom Rule="BottomItems" Threshold="10" FieldName="Price" Format="GreenText" />
            <dx:CardViewFormatConditionTopBottom Rule="TopItems" Threshold="10" FieldName="Price" Format="BoldText" />
            <dx:CardViewFormatConditionTopBottom Rule="TopItems" Threshold="10" FieldName="Price" Format="RedText" />
            <dx:CardViewFormatConditionIconSet FieldName="Baths" Format="Arrows3Colored" />
            <dx:CardViewFormatConditionIconSet FieldName="Beds" Format="Arrows3Colored" />
            <dx:CardViewFormatConditionTopBottom FieldName="HouseSize" Rule="TopItems" Threshold="5" Format="GreenText" />
            <dx:CardViewFormatConditionTopBottom FieldName="HouseSize" Rule="BottomItems" Threshold="5" Format="RedText" />
        </FormatConditions>
        <SettingsExport EnableClientSideExportAPI="true" CardWidth="430" />
        <SettingsPager SettingsTableLayout-ColumnCount="2" EnableAdaptivity="true" />
        <Styles>
            <Card Width="450" />
        </Styles>
        <TotalSummary>
            <dx:ASPxCardViewSummaryItem FieldName="Price" SummaryType="Min" />
            <dx:ASPxCardViewSummaryItem FieldName="Price" SummaryType="Max" />
        </TotalSummary>
    </dx:ASPxCardView>
    <asp:ObjectDataSource ID="HomesDataSource" runat="server" SelectMethod="SelectHomes" TypeName="DevExpress.Web.Demos.HomesDataProvider" />
</asp:Content>
