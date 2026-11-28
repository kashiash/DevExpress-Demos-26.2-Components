<%@ Page Language="C#"  MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Columns_TextEllipsis" Codebehind="TextEllipsis.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .dxgv {
            transition: background 1s ;
        }
        .dxgv[title]{
            background-color: #FFF2C0;
        }
        .dxTheme-Office365Dark .dxgv[title]{
            background-color: darkorange;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID" Width="550">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" Width="100" />
            <dx:GridViewDataColumn FieldName="CompanyName" Width="200" />
            <dx:GridViewDataColumn FieldName="City" Width="100" />
            <dx:GridViewDataColumn FieldName="Region" Width="50" />
            <dx:GridViewDataColumn FieldName="Country" />
        </Columns>
        <SettingsBehavior AllowEllipsisInText="true"/>
        <SettingsResizing ColumnResizeMode="NextColumn" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
