<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.GroupingSorting_FixedGroups" Codebehind="FixedGroups.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="Grid" ClientInstanceName="grid" runat="server" DataSourceID="CustomersDataSource"
        KeyFieldName="CustomerID" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" />
            <dx:GridViewDataColumn FieldName="CompanyName" />
            <dx:GridViewDataColumn FieldName="City" />
            <dx:GridViewDataColumn FieldName="Region" />
            <dx:GridViewDataColumn FieldName="Country" GroupIndex="0" />
        </Columns>
        <Settings ShowGroupPanel="True" VerticalScrollBarMode="Visible" VerticalScrollableHeight="300" />
        <SettingsBehavior AllowFixedGroups="true" />
        <SettingsPager Mode="ShowAllRecords" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers"/>
</asp:Content>
