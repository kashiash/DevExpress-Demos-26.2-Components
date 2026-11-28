<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Shaping_Sorting" Codebehind="Sorting.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item" style="padding-top:9px">
            <dx:ASPxLabel ID="ASPxLabel1" runat="server" Text="Sort by:"/>
        </div>
        <div class="options-item">
            <dx:ASPxButton ID="ASPxButton1" runat="server" Text="Department" AutoPostBack="False"
                UseSubmitBehavior="False" EnableClientSideAPI="True">
                <ClientSideEvents Click="function(s, e) { treeList.SortBy(&quot;DepartmentName&quot;); }" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxButton ID="ASPxButton2" runat="server" Text="Location" AutoPostBack="False"
                UseSubmitBehavior="False" EnableClientSideAPI="True">
                <ClientSideEvents Click="function(s, e) { treeList.SortBy(&quot;Location&quot;); }" />
            </dx:ASPxButton>
        </div>
        <div class="options-item">
            <dx:ASPxButton ID="ASPxButton3" runat="server" Text="Budget" AutoPostBack="False"
                UseSubmitBehavior="False" EnableClientSideAPI="True">
                <ClientSideEvents Click="function(s, e) { treeList.SortBy(&quot;Budget&quot;); }" />
            </dx:ASPxButton>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" ClientInstanceName="treeList"
        Width="100%" DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" SortIndex="0" SortOrder="Ascending" />
            <dx:TreeListDataColumn FieldName="Budget" SortIndex="1" SortOrder="Descending" DisplayFormat="{0:C}" />
        </Columns>
        <Settings GridLines="Vertical" SuppressOuterGridLines="true" />
        <SettingsBehavior AutoExpandAllNodes="True" ExpandCollapseAction="NodeDblClick" />
        <Border BorderStyle="Solid" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
