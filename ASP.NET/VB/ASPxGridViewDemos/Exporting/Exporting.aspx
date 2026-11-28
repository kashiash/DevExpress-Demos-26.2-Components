<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_Exporting" Codebehind="Exporting.aspx.vb" %>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" DataSourceID="CustomerReportsDataSource" Width="100%" AutoGenerateColumns="False">
        <Toolbars>
            <dx:GridViewToolbar>
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:GridViewToolbarItem Command="ExportToPdf" />
                    <dx:GridViewToolbarItem Command="ExportToXls" />
                    <dx:GridViewToolbarItem Command="ExportToXlsx" />
                    <dx:GridViewToolbarItem Command="ExportToDocx" />
                    <dx:GridViewToolbarItem Command="ExportToRtf" />
                    <dx:GridViewToolbarItem Command="ExportToCsv" />
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
        <Columns>
            <dx:GridViewDataColumn Caption="Product Name" FieldName="ProductName" GroupIndex="0" />
            <dx:GridViewDataColumn Caption="Company Name" FieldName="CompanyName" />
            <dx:GridViewDataColumn Caption="Order Date" FieldName="OrderDate" />
            <dx:GridViewDataTextColumn Caption="Product Amount" FieldName="ProductAmount" ReadOnly="True">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <Settings ShowGroupPanel="True" ShowFooter="True" ShowFilterRow="True"/>
        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="WYSIWYG" />
        <GroupSummary>
            <dx:ASPxSummaryItem FieldName="ProductAmount" SummaryType="Sum" />
            <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
        </GroupSummary>
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="CompanyName" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="ProductAmount" SummaryType="Sum" />
        </TotalSummary>
    </dx:ASPxGridView>
    <div class="Note">
        <b>Note:</b>
        If you export grouped data to RTF, be sure to open the resulting file with an editor that fully supports RTF, including tables. 
        For instance, Microsoft WordPad does not support this feature, and thus the file may appear corrupt.
    </div>
    <ef:EntityDataSource runat="server" ID="CustomerReportsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="CustomerReports" />
</asp:Content>