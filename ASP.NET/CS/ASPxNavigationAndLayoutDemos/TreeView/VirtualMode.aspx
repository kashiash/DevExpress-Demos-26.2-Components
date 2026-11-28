<%@ Page Title="" Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.TreeView_VirtualMode" Codebehind="VirtualMode.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeView ID="treeView" runat="server" EnableCallBacks="true" OnVirtualModeCreateChildren="treeView_VirtualModeCreateChildren">
        <Images NodeImage-Width="13px">
        </Images>
        <Styles NodeImage-Paddings-PaddingTop="2px">
        </Styles>
    </dx:ASPxTreeView>
</asp:Content>
