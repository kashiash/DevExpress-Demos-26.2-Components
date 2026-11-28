<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Shaping_Preview" Codebehind="Preview.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" DataSourceID="FishDataSource"
        Width="100%" KeyFieldName="ID" ParentFieldName="ParentID" PreviewFieldName="Notes">
        <Columns>
            <dx:TreeListDataColumn Caption="Name" FieldName="Common_Name" />
            <dx:TreeListDataColumn FieldName="Category" />
            <dx:TreeListDataColumn Caption="Species Name" FieldName="Species_Name" />
        </Columns>
        <Settings ShowPreview="True" GridLines="Both" SuppressOuterGridLines="true" />
        <SettingsBehavior ExpandCollapseAction="NodeDblClick" />
        <SettingsPager Mode="ShowPager" PageSize="3" Position="Top" EnableAdaptivity="true" />
        <Border BorderStyle="Solid" />
        <Styles>
            <PagerTopPanel>
                <BorderBottom BorderStyle="Solid" />
            </PagerTopPanel>
        </Styles>
    </dx:ASPxTreeList>
    <ef:EntityDataSource runat="server" ID="FishDataSource" ContextTypeName="DevExpress.Web.Demos.FishContext" EntitySetName="BioLives" />
</asp:Content>
