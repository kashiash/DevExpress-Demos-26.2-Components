<%@ Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Templates_DataCell" Codebehind="DataCell.aspx.vb" %>
<asp:Content ID="ContentStyle" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        .categoryProduct {
            background-color: #F0F0F0;
            margin-right: 5px;
            margin-bottom: 5px;
            padding: 4px;
            display: inline-block;
            border: 1px solid #ACACAC;
        }
        .dxTheme-Office365Dark .categoryProduct {
            background-color: #222222;
            border-color: black;
        }
    </style>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxVerticalGrid ID="VerticalGrid" runat="server" DataSourceID="CategoriesDataSource" KeyFieldName="CategoryID" EnableRecordsCache="false" Width="100%">
        <Rows>
            <dx:VerticalGridBinaryImageRow FieldName="Picture">
                <PropertiesBinaryImage ImageHeight="150" />
                <RecordStyle HorizontalAlign="Center" />
            </dx:VerticalGridBinaryImageRow>
            <dx:VerticalGridDataRow FieldName="CategoryName" />
            <dx:VerticalGridDataRow FieldName="Description" />
            <dx:VerticalGridDataRow Caption="Products" RecordStyle-VerticalAlign="Top">
                <DataItemTemplate>
                    <%#GetProductsHtml(Container)%>
                </DataItemTemplate>
            </dx:VerticalGridDataRow>
        </Rows>
        <Settings RecordWidth="260" HorizontalScrollBarMode="Auto" />
        <SettingsPager EnableAdaptivity="true" />
    </dx:ASPxVerticalGrid>
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Categories" />
</asp:Content>