<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.ASPxProgressBar_ProgressBar" Codebehind="ProgressBar.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxGridView ID="grid" ClientInstanceName="grid" runat="server" AutoGenerateColumns="False"
        DataSourceID="TasksDataSource" KeyFieldName="ID" Width="100%">
        <Columns>
            <dx:GridViewDataTextColumn FieldName="Name" VisibleIndex="0" />
            <dx:GridViewDataTextColumn FieldName="Priority" VisibleIndex="1" />
            <dx:GridViewDataTextColumn FieldName="Status" VisibleIndex="2" />            
            <dx:GridViewDataProgressBarColumn FieldName="Complete" VisibleIndex="3" />
            <dx:GridViewDataTextColumn FieldName="Assigned_To" VisibleIndex="4" />            
        </Columns>
    </dx:ASPxGridView>
    <ef:EntityDataSource runat="server" ID="TasksDataSource" ContextTypeName="DevExpress.Web.Demos.EditorsSampleDBContext" EntitySetName="Tasks" />
</asp:Content>
