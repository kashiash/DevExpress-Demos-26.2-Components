<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Summary_Custom" Codebehind="Custom.aspx.cs" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" Width="100%" AutoGenerateColumns="False"
        DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID"
        OnCustomSummaryCalculate="treeList_CustomSummaryCalculate">
        <Summary>
            <dx:TreeListSummaryItem DisplayFormat="{0:C}" FieldName="Budget" ShowInColumn="Budget" SummaryType="Custom" />
        </Summary>
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" />
            <dx:TreeListDataColumn FieldName="Location" >
                <GroupFooterCellTemplate>
                    Selected:
                </GroupFooterCellTemplate>
                <FooterCellTemplate>
                    SELECTED:
                </FooterCellTemplate>
            </dx:TreeListDataColumn>
            <dx:TreeListDataColumn FieldName="Budget" DisplayFormat="{0:C}" />
        </Columns>
        <Settings ShowFooter="True" ShowGroupFooter="true" GridLines="Both" />
        <SettingsBehavior AutoExpandAllNodes="True" ProcessSelectionChangedOnServer="true" ExpandCollapseAction="NodeDblClick" />
        <SettingsSelection Enabled="True" Recursive="False" />
        <Styles>
            <AlternatingNode Enabled="True" />            
            <GroupFooterCell HorizontalAlign="Right" Font-Bold="true" />
            <FooterCell HorizontalAlign="Right" Font-Bold="true" />
        </Styles>
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
