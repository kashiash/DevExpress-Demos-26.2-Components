<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_SearchPanel" Codebehind="SearchPanel.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="server">
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="CustomersDataSource" Width="100%">
        <Rows>
            <dx:VerticalGridDataRow FieldName="ContactName" />
            <dx:VerticalGridDataRow FieldName="CompanyName" />
            <dx:VerticalGridDataRow FieldName="Phone" />
            <dx:VerticalGridDataRow FieldName="AddressInfo" UnboundType="String" UnboundExpression="[Address] + ', ' + [City]">
                <Rows>
                    <dx:VerticalGridDataRow FieldName="Country" />
                    <dx:VerticalGridDataRow FieldName="City" />
                    <dx:VerticalGridDataRow FieldName="Address" />
                    <dx:VerticalGridDataRow FieldName="PostalCode" />
                </Rows>
            </dx:VerticalGridDataRow>
        </Rows>
        <Settings RecordWidth="200" HorizontalScrollBarMode="Auto" />
        <SettingsPager EnableAdaptivity="true" />
        <SettingsSearchPanel Visible="true" />
    </dx:ASPxVerticalGrid>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
