<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.PagingAndScrolling_EndlessPaging" Codebehind="EndlessPaging.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="GridView" runat="server" DataSourceID="OrdersDataSource" Width="100%" KeyFieldName="OrderID">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="ShipName" Width="200" />
            <dx:GridViewDataTextColumn FieldName="ShipCity" />
            <dx:GridViewDataTextColumn FieldName="ShipPostalCode" />
            <dx:GridViewDataTextColumn FieldName="ShipCountry" />
            <dx:GridViewDataTextColumn FieldName="Freight" />
            <dx:GridViewDataDateColumn FieldName="OrderDate" />
            <dx:GridViewDataDateColumn FieldName="ShippedDate" />
        </Columns>
        <Settings ShowGroupPanel="true" VerticalScrollBarMode="Visible"  VerticalScrollableHeight="400" />
        <SettingsPager Mode="EndlessPaging" PageSize="20" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Orders" />
</asp:Content>
