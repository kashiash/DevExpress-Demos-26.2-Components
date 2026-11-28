<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_Products_Master" Codebehind="Products_Master.ascx.cs" %>
<dx:BootstrapGridView ID="ProductGrid" ClientInstanceName="productGrid" runat="server" KeyFieldName="Id" Width="100%" >
    <CssClasses Control="mb-3" />
    <Columns>
        <dx:BootstrapGridViewTextColumn Caption="Product Name" FieldName="Name" Settings-AllowFilterBySearchPanel="True" />
        <dx:BootstrapGridViewTextColumn FieldName="Cost" PropertiesTextEdit-DisplayFormatString="C" />
        <dx:BootstrapGridViewTextColumn FieldName="SalePrice" PropertiesTextEdit-DisplayFormatString="C" />
        <dx:BootstrapGridViewTextColumn FieldName="RetailPrice" PropertiesTextEdit-DisplayFormatString="C" />
        <dx:BootstrapGridViewTextColumn Caption="Inventory" FieldName="CurrentInventory" />
        <dx:BootstrapGridViewTextColumn FieldName="Manufacturing" />
        <dx:BootstrapGridViewCheckColumn Caption="Backordered" FieldName="Backorder" />
        <dx:BootstrapGridViewTextColumn FieldName="Category" Visible="false" />
        <dx:BootstrapGridViewDateColumn FieldName="ProductionStart" Visible="false" />
        <dx:BootstrapGridViewCheckColumn FieldName="Available" Visible="false" />
        <dx:BootstrapGridViewTextColumn Caption="Support" FieldName="Support.FullName" Visible="false" />
    </Columns>
    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
    <SettingsSearchPanel CustomEditorID="SearchBox"></SettingsSearchPanel>
    <SettingsBehavior AllowFocusedRow="true" AllowClientEventsOnLoad="false" />
    <SettingsPager AlwaysShowPager="true" ShowEmptyDataRows="true" PageSize="5">
        <PageSizeItemSettings Visible="true" Items="5,10,20" />
    </SettingsPager>
    <ClientSideEvents FocusedRowChanged="DevAV.Page.ProductGrid_FocusedRowChanged" />
</dx:BootstrapGridView>
