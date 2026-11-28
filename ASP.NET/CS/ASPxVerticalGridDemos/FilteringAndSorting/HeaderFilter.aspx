<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_HeaderFilter" Codebehind="HeaderFilter.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="hFModeCheckBox" runat="server" Text="Enable CheckedList mode" Checked="true" AutoPostBack="true" />
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="HomesDataSource" OnHeaderFilterFillItems="VerticalGrid_HeaderFilterFillItems"
        Width="100%" EnableRecordsCache="False" AutoGenerateRows="False">
        <Rows>
            <dx:VerticalGridImageRow FieldName="PhotoUrl" Caption="Photo" Settings-AllowHeaderFilter="False">
                <PropertiesImage ImageWidth="200" ImageHeight="132" />
            </dx:VerticalGridImageRow>
            <dx:VerticalGridTextRow FieldName="Price">
                <PropertiesTextEdit DisplayFormatString="c" />
                <RecordStyle Font-Bold="true" />
            </dx:VerticalGridTextRow>
            <dx:VerticalGridCategoryRow Caption="Information">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="Address" Settings-AllowSort="False" Settings-AllowHeaderFilter="False" />
                    <dx:VerticalGridDataRow FieldName="Status" />
                </Rows>
            </dx:VerticalGridCategoryRow>
            <dx:VerticalGridCategoryRow Caption="Features">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="Baths" />
                    <dx:VerticalGridDataRow FieldName="Beds" />
                    <dx:VerticalGridDataRow FieldName="HouseSize" />
                </Rows>
            </dx:VerticalGridCategoryRow>
        </Rows>
        <Settings HeaderAreaWidth="150" RecordWidth="220" ShowCategoryIndents="false" ShowHeaderFilterButton="true" HorizontalScrollBarMode="Auto" />
        <SettingsPager EnableAdaptivity="true" />
        <SettingsPopup>
            <HeaderFilter MinWidth="250">
                <SettingsAdaptivity Mode="OnWindowInnerWidth" SwitchAtWindowInnerWidth="768" MinHeight="300" />
            </HeaderFilter>
        </SettingsPopup>
    </dx:ASPxVerticalGrid>
    <asp:ObjectDataSource ID="HomesDataSource" runat="server" SelectMethod="SelectHomes" TypeName="DevExpress.Web.Demos.HomesDataProvider" />
</asp:Content>
