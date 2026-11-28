<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Data_VirtualMode" Codebehind="VirtualMode.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxTreeList ID="treeList" runat="server" Width="100%" OnVirtualModeCreateChildren="treeList_VirtualModeCreateChildren"
        OnVirtualModeNodeCreating="treeList_VirtualModeNodeCreating">
        <Columns>
            <dx:TreeListDataColumn FieldName="name" Caption="File name" />
            <dx:TreeListDataColumn FieldName="date" Caption="Creation Date" Width="10%" DisplayFormat="{0:g}" />
        </Columns>
        <SettingsBehavior ExpandCollapseAction="NodeDblClick" />
    </dx:ASPxTreeList>
</asp:Content>
