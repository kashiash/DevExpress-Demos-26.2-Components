<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Exporting_ExcelDataAware" Codebehind="ExcelDataAware.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="ExportRowTypeComboBox" runat="server" AutoPostBack="true" Caption="Export row type">
                <RootStyle CssClass="OptionsBottomMargin" />
                <Items>
                    <dx:ListEditItem Value="All" Selected="true" />
                    <dx:ListEditItem Value="Selected" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="Grid" runat="server" KeyFieldName="ProductID" DataSourceID="ProductsDataSource" Width="100%">
        <Toolbars>
            <dx:GridViewToolbar SettingsAdaptivity-Enabled="true">
                <Items>
                    <dx:GridViewToolbarItem Command="ExportToXls" />
                    <dx:GridViewToolbarItem Command="ExportToXlsx" />
                    <dx:GridViewToolbarItem Command="ExportToCsv" />
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
        <Columns>
            <dx:GridViewCommandColumn ShowSelectCheckbox="True" SelectAllCheckboxMode="Page" />
            <dx:GridViewDataComboBoxColumn FieldName="CategoryID" Caption="Category Name" GroupIndex="0" Width="150">
                <PropertiesComboBox DataSourceID="CategoriesDataSource" ValueField="CategoryID" TextField="CategoryName" ValueType="System.Int32" />
            </dx:GridViewDataComboBoxColumn>
            <dx:GridViewDataTextColumn FieldName="ProductName" />
            <dx:GridViewDataTextColumn FieldName="QuantityPerUnit" />
            <dx:GridViewDataTextColumn FieldName="UnitPrice">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="UnitsInStock" />
            <dx:GridViewDataTextColumn FieldName="Total" UnboundType="Decimal" UnboundExpression="UnitPrice * UnitsInStock">
                <PropertiesTextEdit DisplayFormatString="c" />
            </dx:GridViewDataTextColumn>
        </Columns>
        <GroupSummary>
            <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count" ShowInGroupFooterColumn="ProductName" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" ShowInGroupFooterColumn="Total" />
        </GroupSummary>
        <TotalSummary>
            <dx:ASPxSummaryItem FieldName="ProductName" SummaryType="Count" />
            <dx:ASPxSummaryItem FieldName="Total" SummaryType="Sum" />
        </TotalSummary>
        <Settings ShowGroupPanel="True" ShowFooter="True" ShowGroupFooter="VisibleAlways" />
        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
        <SettingsPager PageSize="15" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Products" />
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>
