<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Appearance_GridLines" Codebehind="GridLinesTreeLines.aspx.cs" %>
<asp:Content ID="ControlOptionsTopContent" ContentPlaceHolderID="ControlOptionsTopHolder" runat="server">
    <div class="options">
        <div class="options-item">
            <dx:ASPxComboBox ID="cmbGridLines" runat="server" AutoPostBack="True" SelectedIndex="0" ValueType="System.String" Caption="Grid lines">
                <Items>
                    <dx:ListEditItem Text="None" Value="0" />
                    <dx:ListEditItem Text="Horizontal" Value="1" />
                    <dx:ListEditItem Text="Vertical" Value="2" />
                    <dx:ListEditItem Text="Both" Value="3" />
                </Items>
            </dx:ASPxComboBox>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkTreeLines" runat="server" AutoPostBack="true" Text="Show tree lines"/>
        </div>
        <div class="options-item">
            <dx:ASPxCheckBox ID="chkBorder" runat="server" AutoPostBack="true" Text="Show control's border"/>
        </div>
    </div>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <div id="infoPanelTreeLines" runat="server" class="info-panel"/>
    <div id="infoPanelGridLines" runat="server" class="info-panel"/>
    <br />
    <dx:ASPxTreeList ID="treeList" runat="server" AutoGenerateColumns="False" DataSourceID="DepartmentsDataSource"
        Width="100%" KeyFieldName="ID" ParentFieldName="ParentID">
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" VisibleIndex="0" />
            <dx:TreeListDataColumn FieldName="Location" VisibleIndex="1" />
            <dx:TreeListDataColumn FieldName="Phone1" VisibleIndex="2" Caption="Phone" />
        </Columns>
        <SettingsBehavior AutoExpandAllNodes="True" ExpandCollapseAction="NodeDblClick" />
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
