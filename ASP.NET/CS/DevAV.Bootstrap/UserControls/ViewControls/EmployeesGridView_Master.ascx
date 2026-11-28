<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_EmployeesGridView_Master" Codebehind="EmployeesGridView_Master.ascx.cs" %>
<dx:BootstrapGridView ID="EmployeesGrid" ClientInstanceName="employeesGrid" runat="server" Width="100%" AutoGenerateColumns="false" 
    KeyFieldName="Id" EnableRowsCache="false">
    <CssClasses Control="mb-3" />
    <Columns>
        <dx:BootstrapGridViewTextColumn FieldName="FirstName" Settings-AllowFilterBySearchPanel="True" />
        <dx:BootstrapGridViewTextColumn FieldName="LastName" Settings-AllowFilterBySearchPanel="True" />
        <dx:BootstrapGridViewTextColumn FieldName="Title" Settings-AllowFilterBySearchPanel="True" AdaptivePriority="1" />
        <dx:BootstrapGridViewDateColumn FieldName="BirthDate" Width="15%" AdaptivePriority="1">
            <PropertiesDateEdit DisplayFormatString="MM/dd/yyyy" />
        </dx:BootstrapGridViewDateColumn>
        <dx:BootstrapGridViewDateColumn FieldName="HireDate" Width="15%" AdaptivePriority="1">
            <PropertiesDateEdit DisplayFormatString="MM/dd/yyyy" />
        </dx:BootstrapGridViewDateColumn>
        <dx:BootstrapGridViewDataColumn Caption=" " Width="40px" HorizontalAlign="Center">
            <DataItemTemplate>
                <button type="button" id='<%# Eval("ID") %>' onclick="DevAV.GridEditButton_Click(event)" class="edit-btn" title="Edit Employee"></button>
            </DataItemTemplate>
        </dx:BootstrapGridViewDataColumn>
        <dx:BootstrapGridViewTextColumn FieldName="Department" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="Email" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="HomePhone" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="MobilePhone" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="PersonalProfile" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="Prefix" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="Skype" Visible="false" />
        <dx:BootstrapGridViewTextColumn FieldName="Status" Visible="false" />
    </Columns>
    <SettingsAdaptivity AdaptivityMode="HideDataCells"></SettingsAdaptivity>
    <SettingsBehavior AllowFocusedRow="true" AllowClientEventsOnLoad="false" />
    <SettingsPager AlwaysShowPager="true" ShowEmptyDataRows="true" PageSize="8">
        <PageSizeItemSettings Visible="true" Items="5,8,12,20" />
    </SettingsPager>
    <SettingsSearchPanel CustomEditorID="SearchBox" HighlightResults="True" ColumnNames="FirstName; LastName"></SettingsSearchPanel>
    <ClientSideEvents Init="DevAV.Page.EmployeesGrid_Init" FocusedRowChanged="DevAV.Page.EmployeesGrid_FocusedRowChanged" 
        EndCallback="DevAV.Page.EmployeesGrid_EndCallback" />
</dx:BootstrapGridView>
