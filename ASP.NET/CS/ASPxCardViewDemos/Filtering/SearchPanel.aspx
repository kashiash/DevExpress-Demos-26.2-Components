<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_SearchPanel" Codebehind="SearchPanel.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxCardView ID="CardView" runat="server" DataSourceID="CustomersDataSource" Width="100%">
        <Columns>
            <dx:CardViewColumn FieldName="ContactName" />
            <dx:CardViewColumn FieldName="CompanyName" />
            <dx:CardViewColumn FieldName="Address" />
            <dx:CardViewColumn FieldName="City" />
            <dx:CardViewColumn FieldName="PostalCode" />
            <dx:CardViewColumn FieldName="Country" />
            <dx:CardViewColumn FieldName="Phone" />
        </Columns>
        <SettingsPager EnableAdaptivity="true" />
        <SettingsSearchPanel Visible="true" />
    </dx:ASPxCardView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
