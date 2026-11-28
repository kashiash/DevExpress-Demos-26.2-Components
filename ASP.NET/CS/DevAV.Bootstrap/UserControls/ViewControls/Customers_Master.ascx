<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_Customers_Master" Codebehind="Customers_Master.ascx.cs" %>
<dx:BootstrapGridView ID="CustomerGrid" ClientInstanceName="customerGrid" runat="server" Width="100%" KeyFieldName="Id" >
    <CssClasses Control="mb-3" />
    <Columns>
        <dx:BootstrapGridViewTextColumn FieldName="Name" Settings-AllowFilterBySearchPanel="True" />
        <dx:BootstrapGridViewTextColumn Caption="Address" FieldName="BillingAddress.Line" Settings-AllowFilterBySearchPanel="True" AdaptivePriority="1" />
        <dx:BootstrapGridViewTextColumn Caption="City" FieldName="BillingAddress.City" Settings-AllowFilterBySearchPanel="True" AdaptivePriority="1" />
        <dx:BootstrapGridViewTextColumn Caption="State" FieldName="BillingAddress.State" AdaptivePriority="1" />
        <dx:BootstrapGridViewTextColumn Caption="Zipcode" FieldName="BillingAddress.ZipCode" AdaptivePriority="1" />
        <dx:BootstrapGridViewDataColumn Caption=" " Width="40px" HorizontalAlign="Center">
            <DataItemTemplate>
                <button type="button" id='<%# Eval("ID") %>' onclick="DevAV.GridEditButton_Click(event)" class="edit-btn" title="Edit Customer"></button>
            </DataItemTemplate>
        </dx:BootstrapGridViewDataColumn>
        <dx:BootstrapGridViewTextColumn FieldName="Phone" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="Fax" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="Website" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="AnnualRevenue" Visible="false" PropertiesTextEdit-DisplayFormatString="C" />
        <dx:BootstrapGridViewTextColumn Caption="Customer Status" FieldName="Status" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="TotalStores" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="TotalEmployees" Visible="false" />
    </Columns>
    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
    <SettingsBehavior AllowFocusedRow="true" AllowClientEventsOnLoad="false" />
    <SettingsSearchPanel CustomEditorID="SearchBox"></SettingsSearchPanel>
    <SettingsPager AlwaysShowPager="true" ShowEmptyDataRows="true" PageSize="8">
        <PageSizeItemSettings Visible="true" Items="5,8,12,20" />
    </SettingsPager>
    <ClientSideEvents FocusedRowChanged="DevAV.Page.CustomerGrid_FocusedRowChanged" />
</dx:BootstrapGridView>
