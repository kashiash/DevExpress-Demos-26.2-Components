<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Filtering_RangeHeaderFilter" Codebehind="DateRangeHeaderFilter.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cmbHeaderFilterMode" runat="server" Caption="Date column filter mode"
                AutoPostBack="true" SelectedIndex="0" ValueType="DevExpress.Web.GridHeaderFilterMode">
                <Items>
                    <dx:ListEditItem Value="DateRangePicker" />
                    <dx:ListEditItem Value="DateRangeCalendar" />
                </Items>
            </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="ObjectDataSource1" Width="100%">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="Patient" />
            <dx:GridViewDataTextColumn FieldName="Doctor" />
            <dx:GridViewDataTextColumn FieldName="Clinic" />
            <dx:GridViewDataDateColumn FieldName="VisitDate" Settings-AllowHeaderFilter="true" />
            <dx:GridViewDataColumn FieldName="Duration" Settings-AllowHeaderFilter="true">
                <SettingsHeaderFilter Mode="NumericRangePicker" />
            </dx:GridViewDataColumn>
        </Columns>
        <Settings ShowFilterBar="Visible" />
        <SettingsPopup>
            <HeaderFilter>
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" />
            </HeaderFilter>
        </SettingsPopup>
        <FormatConditions>
            <dx:GridViewFormatConditionHighlight FieldName="VisitDate" Expression="[VisitDate] < LocalDateTimeToday()" Format="RedText" />
            <dx:GridViewFormatConditionHighlight FieldName="VisitDate" Expression="[VisitDate] > LocalDateTimeToday()" Format="GreenText" />
        </FormatConditions>
    </dx:ASPxGridView>
    <asp:ObjectDataSource ID="ObjectDataSource1" runat="server" SelectMethod="GetInMemoryData"
        TypeName="DevExpress.Web.Demos.PatientsDataGenerator" />
</asp:Content>
