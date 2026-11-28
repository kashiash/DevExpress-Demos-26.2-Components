<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Rows_PreviewRow" Codebehind="PreviewRow.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView ID="grid" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID" PreviewFieldName="Notes" Width="100%">
        <Columns>
            <dx:GridViewDataColumn FieldName="FirstName" />
            <dx:GridViewDataColumn FieldName="LastName" />
            <dx:GridViewDataColumn FieldName="BirthDate" />
            <dx:GridViewDataColumn FieldName="Title" />
            <dx:GridViewDataColumn FieldName="HireDate" />
        </Columns>
        <Settings ShowPreview="true" />
        <SettingsPager PageSize="5" />
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContext" EntitySetName="Employees" />
</asp:Content>
