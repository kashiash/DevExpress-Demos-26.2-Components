<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.FilteringAndSorting_DateRangeHeaderFilter" Codebehind="DateRangeHeaderFilter.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cmbHeaderFilterMode" runat="server" Caption="Header filter mode" AutoPostBack="true" SelectedIndex="0" ValueType="DevExpress.Web.GridHeaderFilterMode" >
                <Items>
                    <dx:ListEditItem Value="DateRangePicker" />
                    <dx:ListEditItem Value="DateRangeCalendar" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="ObjectDataSource1" Width="100%">
        <Columns>
            <dx:CardViewTextColumn FieldName="Patient" />
            <dx:CardViewTextColumn FieldName="Doctor" />
            <dx:CardViewTextColumn FieldName="Clinic" />
            <dx:CardViewDateColumn FieldName="VisitDate" Settings-AllowHeaderFilter="True" />
        </Columns>
        <Settings ShowHeaderPanel="true" ShowFilterBar="Visible" />
        <SettingsPager SettingsTableLayout-RowsPerPage="2" EnableAdaptivity="true" />
        <SettingsPopup>
            <HeaderFilter Height="440">
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
            </HeaderFilter>
        </SettingsPopup>
        <FormatConditions>
            <dx:CardViewFormatConditionHighlight FieldName="VisitDate" Expression="[VisitDate] < LocalDateTimeToday()" Format="RedText" />
            <dx:CardViewFormatConditionHighlight FieldName="VisitDate" Expression="[VisitDate] > LocalDateTimeToday()" Format="GreenText" />
        </FormatConditions>
    </dx:ASPxCardView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetInMemoryData" TypeName="DevExpress.Web.Demos.PatientsDataGenerator" />
</asp:Content>
