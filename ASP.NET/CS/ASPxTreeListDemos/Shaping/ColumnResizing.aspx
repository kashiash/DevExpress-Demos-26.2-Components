<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Shaping_ColumnResizing" Codebehind="ColumnResizing.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlResizingMode" AutoPostBack="true" SelectedIndex="1" Caption="Column resizing mode:">
                <Items>
                    <dx:ListEditItem Value="Disabled" />
                    <dx:ListEditItem Value="NextColumn" />
                    <dx:ListEditItem Value="Control" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxComboBox runat="server" ID="ddlResizingVisualization" AutoPostBack="true" SelectedIndex="0" Caption="Resizing visualization:">
                    <Items>
                        <dx:ListEditItem Value="Live" />
                        <dx:ListEditItem Value="Postponed" />
                    </Items>
                </dx:ASPxComboBox>
        </div>
    </div>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="false" DataSourceID="DepartmentsDataSource" 
        KeyFieldName="ID" ParentFieldName="ParentID" Width="700">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Departments" />            
            <dx:TreeListDataColumn FieldName="Budget" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Location" />
            <dx:TreeListDataColumn FieldName="Phone1" />
            <dx:TreeListDataColumn FieldName="Phone2" />
        </Columns>
        <Settings GridLines="Both" />
        <SettingsBehavior AllowEllipsisInText="True" AutoExpandAllNodes="true"></SettingsBehavior>
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
