<%@ Page Language="vb" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Data_Linear" Codebehind="Linear.aspx.vb" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <style>
        .highlightedCell {
            background-color: #ffebb1;
        }
        .dxTheme-Office365Dark .highlightedCell {
            background-color: darkorange;
        }
    </style>
</asp:Content>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkServiceColumns" runat="server" AutoPostBack="True" Text="Show service columns"/>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" DataSourceID="DepartmentsDataSource" Width="100%" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Budget" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Location" />
            <dx:TreeListDataColumn FieldName="Phone1" Caption="Phone" />
            <dx:TreeListDataColumn FieldName="ID" Visible="False">
                <CellStyle CssClass="highlightedCell" />
            </dx:TreeListDataColumn>
            <dx:TreeListDataColumn FieldName="ParentID" Visible="False">
                <CellStyle CssClass="highlightedCell" />
            </dx:TreeListDataColumn>            
        </Columns>
        <SettingsBehavior ExpandCollapseAction="NodeDblClick" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>