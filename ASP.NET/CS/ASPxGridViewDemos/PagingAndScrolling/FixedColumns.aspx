<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.PagingAndScrolling_FixedColumns" Codebehind="FixedColumns.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" Width="150" FixedStyle="Left" />
            <dx:GridViewDataColumn FieldName="CompanyName" Width="180" FixedStyle="Left" />
            <dx:GridViewDataColumn FieldName="City" Width="130" />
            <dx:GridViewDataColumn FieldName="Region" Width="80" />
            <dx:GridViewDataColumn FieldName="Country" GroupIndex="1" />
            <dx:GridViewDataColumn FieldName="Address" Width="200" />
            <dx:GridViewDataColumn FieldName="PostalCode" Width="100" />
            <dx:GridViewDataColumn FieldName="Phone" Width="150" />
            <dx:GridViewDataColumn FieldName="Fax" Width="150" />
        </Columns>
        <Settings HorizontalScrollBarMode="Visible" />
        <SettingsBehavior AutoExpandAllGroups="true" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
