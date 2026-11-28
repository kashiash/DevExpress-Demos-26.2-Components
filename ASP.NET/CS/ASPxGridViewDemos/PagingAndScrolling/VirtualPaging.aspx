<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.PagingAndScrolling_VirtualPaging" Codebehind="VirtualPaging.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="ASPxGridView1" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="SalesPersonsDataSource">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="FirstName" Width="100" />
            <dx:GridViewDataTextColumn FieldName="LastName" Width="100" />
            <dx:GridViewDataTextColumn FieldName="ProductName" Width="200" />
            <dx:GridViewDataDateColumn FieldName="OrderDate" Width="100" />
            <dx:GridViewDataTextColumn FieldName="Quantity" Width="80" />
        </Columns>
        <Settings VerticalScrollBarMode="Visible" VerticalScrollBarStyle="VirtualSmooth" />
        <SettingsPager>
            <PageSizeItemSettings Visible="true" />
        </SettingsPager>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="SalesPersonsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="SalesPersons" OrderBy="it.OrderDate" />
</asp:Content>
