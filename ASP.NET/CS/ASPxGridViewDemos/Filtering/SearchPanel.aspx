<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Filtering_SearchPanel" Codebehind="SearchPanel.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" Runat="Server">
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="CustomersDataSource" Width="100%">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ContactName" />
            <dx:GridViewDataTextColumn FieldName="CompanyName" />
            <dx:GridViewDataTextColumn FieldName="Address" />
            <dx:GridViewDataTextColumn FieldName="City" />
            <dx:GridViewDataTextColumn FieldName="PostalCode" />
            <dx:GridViewDataTextColumn FieldName="Country" />
            <dx:GridViewDataTextColumn FieldName="Phone" />
        </Columns>
        <SettingsSearchPanel Visible="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
