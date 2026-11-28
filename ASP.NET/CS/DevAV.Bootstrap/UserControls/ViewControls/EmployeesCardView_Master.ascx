<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.UserControls_ViewControls_EmployeesCardView_Master" Codebehind="EmployeesCardView_Master.ascx.cs" %>
<dx:BootstrapCardView ID="EmployeeCardView" ClientInstanceName="employeeCardView" EnableViewState="false" 
    EnableCardsCache="False" KeyFieldName="Id" Width="100%" runat="server">
    <CssClasses Control="employees-cards mb-3" Card="employees-card" FocusedCard="employees-focused-card border-primary" />
    <Templates>
        <Card>
            <button type="button" class="edit-btn" onclick="DevAV.Page.EmployeeEditButton_Click('<%# Eval("Id") %>')"></button>
            <div class="card-content">
                <div>
                    <img class="card-image" src="<%# GetEmployeeImageUrl(Convert.ToInt64(Container.KeyValue)) %>" alt="" />
                </div>
                <div class="card-text px-2">
                    <p>
                        <strong><%# HighlightSearchText(Container.DataItem, "FirstName") %> <%# HighlightSearchText(Container.DataItem, "LastName") %></strong>
                    </p>
                    <p class="m-0"><%#: Eval("Address.Line") %></p>
                    <p class="m-0"><%#: Eval("Address.City") %>, <%# Eval("Address.State") %></p>
                    <p class="m-0"><%#: Eval("MobilePhone") %></p>
                    <p class="m-0"><%#: Eval("Email") %></p>
                </div>
            </div>
        </Card>
    </Templates>
    <ClientSideEvents Init="DevAV.CardView_Init" EndCallback="DevAV.CardView_EndCallback" FocusedCardChanged="DevAV.Page.EmployeesGrid_FocusedRowChanged"/>
    <SettingsBehavior AllowFocusedCard="True"></SettingsBehavior>
    <SettingsPager AlwaysShowPager="True" ShowNumericButtons="False" ItemsPerPage="6" EnableAdaptivity="true">
        <Summary Text="Page {0} of {1}"></Summary>
        <PageSizeItemSettings Visible="true" Items="3,6,12,18" />
    </SettingsPager>
    <SettingsLayout CardColSpanLg="4" CardColSpanSm="6" />
    <SettingsSearchPanel CustomEditorID="SearchBox" HighlightResults="True" ColumnNames="FirstName; LastName"></SettingsSearchPanel>
</dx:BootstrapCardView>
