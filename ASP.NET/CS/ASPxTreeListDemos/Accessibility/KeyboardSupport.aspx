<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Accessibility_KeyboardSupport" Codebehind="KeyboardSupport.aspx.cs" %>
<asp:Content ID="Content" ContentPlaceHolderID="ContentHolder" runat="Server">
    <div style="margin-bottom: 16px">
        Press <b>CTRL</b> + <b>SHIFT</b> + <b>D</b> to move focus to the ASPxTreeList control
    </div>
    <dx:ASPxTreeList runat="server" ID="treeList" Width="100%" AutoGenerateColumns="False"
        DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID"
        KeyboardSupport="True" AccessKey="D">
        <columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" />
            <dx:TreeListDataColumn FieldName="Phone1" />
            <dx:TreeListDataColumn FieldName="Phone2" />
        </columns>
        <SettingsSelection enabled="true" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
