<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.HintControl_Ellipsis" Codebehind="Ellipsis.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .dxgv[title] {
            background-color: #fff2c0;
        }
        .dxTheme-Office365Dark .dxgv[title] {
            background-color: #555555;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxHint ID="ASPxHint1" runat="server" TargetSelector=".dx-ellipsis"></dx:ASPxHint>
    <dx:ASPxGridView ID="Grid" runat="server" DataSourceID="EmployeesDataSource"
        KeyFieldName="CustomerID" Width="550">
        <Columns>
            <dx:GridViewDataColumn FieldName="ContactName" VisibleIndex="1" Width="100" />
            <dx:GridViewDataColumn FieldName="CompanyName" VisibleIndex="2" Width="200" />
            <dx:GridViewDataColumn FieldName="City" VisibleIndex="3" Width="100" />
            <dx:GridViewDataColumn FieldName="Region" VisibleIndex="4" Width="50" />
            <dx:GridViewDataColumn FieldName="Country" VisibleIndex="5" />
        </Columns>
        <SettingsBehavior AllowEllipsisInText="True"/>
        <SettingsResizing ColumnResizeMode="NextColumn" />
        <%--start highlighted block--%>
        <ClientSideEvents EndCallback="function(s, e) {
            ASPxClientHint.Update();
        }" />
        <%--end highlighted block--%>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Customers" />
</asp:Content>
