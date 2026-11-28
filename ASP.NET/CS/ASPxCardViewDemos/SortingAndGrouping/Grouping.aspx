<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.SortingAndGrouping_Grouping" Codebehind="Grouping.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="HeadphonesDataSource" Width="100%" EnableCardsCache="false">
        <Columns>
            <dx:CardViewImageColumn FieldName="PhotoUrl" Caption="Photo" />
            <dx:CardViewTextColumn FieldName="Brand" GroupIndex="0" />
            <dx:CardViewTextColumn FieldName="Fit" />
            <dx:CardViewSpinEditColumn FieldName="Power" Caption="Power, MW" />
            <dx:CardViewSpinEditColumn FieldName="Discount">
                <PropertiesSpinEdit DisplayFormatString="{0}%" />
            </dx:CardViewSpinEditColumn>
            <dx:CardViewSpinEditColumn FieldName="Price">
                <PropertiesSpinEdit DisplayFormatString="c" />
            </dx:CardViewSpinEditColumn>
        </Columns>
        <CardLayoutProperties>
            <Items>
                <dx:CardViewColumnLayoutItem ColumnName="PhotoUrl" ShowCaption="False" HorizontalAlign="Center" />
                <dx:CardViewColumnLayoutItem ColumnName="Fit" />
                <dx:CardViewColumnLayoutItem ColumnName="Power" />
                <dx:CardViewColumnLayoutItem ColumnName="Discount" />
                <dx:CardViewColumnLayoutItem ColumnName="Price" />
            </Items>
        </CardLayoutProperties>
        <SettingsAdaptivity>
            <BreakpointsLayoutSettings CardsPerRow="5">
                <Breakpoints>
                    <dx:CardViewBreakpoint DeviceSize="Custom" MaxWidth="1400" CardsPerRow="4" />
                    <dx:CardViewBreakpoint DeviceSize="Custom" MaxWidth="900" CardsPerRow="3" />
                    <dx:CardViewBreakpoint DeviceSize="Custom" MaxWidth="700" CardsPerRow="2" />
                    <dx:CardViewBreakpoint DeviceSize="Custom" MaxWidth="500" CardsPerRow="1" />
                </Breakpoints>
            </BreakpointsLayoutSettings>
        </SettingsAdaptivity>
        <Settings LayoutMode="Breakpoints" ShowGroupSelector="true" ShowHeaderPanel="true" />
        <SettingsPager Mode="ShowAllRecords" />
        <Styles BreakpointsCard-Height="320" />
    </dx:ASPxCardView>
    <asp:ObjectDataSource ID="HeadphonesDataSource" runat="server" SelectMethod="SelectHeadphones" TypeName="DevExpress.Web.Demos.HeadphonesDataProvider" />
</asp:Content>
