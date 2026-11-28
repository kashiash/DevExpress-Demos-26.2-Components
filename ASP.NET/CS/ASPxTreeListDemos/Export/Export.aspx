<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.Shaping_Export" Codebehind="Export.aspx.cs" %>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxTreeList ID="treeList" runat="server" Width="100%" AutoGenerateColumns="False" DataSourceID="DepartmentsDataSource" KeyFieldName="ID" ParentFieldName="ParentID">
        <Settings GridLines="Both" ShowFooter="True" ShowGroupFooter="True" />
        <SettingsBehavior ExpandCollapseAction="NodeDblClick" />
        <SettingsExport EnableClientSideExportAPI="True" />
        <Columns>
            <dx:TreeListDataColumn FieldName="DepartmentName" Caption="Department" VisibleIndex="0" />
            <dx:TreeListDataColumn FieldName="Budget" VisibleIndex="1" DisplayFormat="{0:C}" />
            <dx:TreeListDataColumn FieldName="Location" VisibleIndex="2" />
            <dx:TreeListDataColumn FieldName="Phone1" VisibleIndex="3" />
        </Columns>
        <Summary>
            <dx:TreeListSummaryItem FieldName="DepartmentName" ShowInColumn="DepartmentName" SummaryType="Count" />
            <dx:TreeListSummaryItem DisplayFormat="{0:C}" FieldName="Budget" ShowInColumn="Budget" SummaryType="Sum" />
        </Summary>
        <Toolbars>
            <dx:TreeListToolbar>
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:TreeListToolbarItem Command="ExportToPdf" />
                    <dx:TreeListToolbarItem Command="ExportToXls" />
                    <dx:TreeListToolbarItem Command="ExportToXlsx" />
                    <dx:TreeListToolbarItem Command="ExportToDocx" />
                    <dx:TreeListToolbarItem Command="ExportToRtf" />
                </Items>
            </dx:TreeListToolbar>
        </Toolbars>
    </dx:ASPxTreeList>
    <ef:EntityDataSource ID="DepartmentsDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.DepartmentsContext" EntitySetName="Departments" />
</asp:Content>
<asp:Content ContentPlaceHolderID="ControlOptionsHolder" runat="server">
    <dx:ASPxFormLayout runat="server" ID="OptionsFormLayout">
        <Items>
            <dx:LayoutGroup Caption="Export Settings">
                <Items>
                    <dx:LayoutItem Caption="Auto-width">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkAutoWidth" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Expand all nodes">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkExpandAll" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Show treelist buttons">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="chkShowTreeButtons" runat="server" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
