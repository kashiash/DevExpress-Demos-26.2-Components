<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Customization_Toolbar" Codebehind="Toolbar.aspx.cs" %>
<asp:Content runat="server" ContentPlaceHolderID="CustomHeadHolder">
    <%--start highlighted block--%>
    <script type="text/javascript">
        function OnToolbarItemClick(s, e) {
            if(IsCustomExportToolbarCommand(e.item.name)) {
                e.processOnServer=true;
                e.usePostBack=true;
            }
        }
        function IsCustomExportToolbarCommand(command) {
            return command == "CustomExportToXLS" || command == "CustomExportToXLSX";
        }
    </script>
    <%--end highlighted block--%>
</asp:Content>
<asp:Content ContentPlaceHolderID="ContentHolder" runat="server">
    <dx:ASPxGridView runat="server" ID="Grid" ClientInstanceName="grid" Width="100%" DataSourceID="DemoDataSource1" OnToolbarItemClick="Grid_ToolbarItemClick" KeyFieldName="EmployeeID">
        <Toolbars>
            <dx:GridViewToolbar Name="toolbar">
                <SettingsAdaptivity Enabled="true" EnableCollapseRootItemsToIcons="true" />
                <Items>
                    <dx:GridViewToolbarItem Command="New" />
                    <dx:GridViewToolbarItem Command="Edit" />
                    <dx:GridViewToolbarItem Command="Delete" />
                    <dx:GridViewToolbarItem Command="Refresh" BeginGroup="true" AdaptivePriority="2" />
                    <dx:GridViewToolbarItem Text="Export to" Image-IconID="actions_download_16x16office2013" BeginGroup="true" AdaptivePriority="1">
                        <Items>
                            <dx:GridViewToolbarItem Command="ExportToPdf" />
                            <dx:GridViewToolbarItem Command="ExportToDocx" />
                            <dx:GridViewToolbarItem Command="ExportToRtf" />
                            <dx:GridViewToolbarItem Command="ExportToCsv" />
                            <dx:GridViewToolbarItem Command="ExportToXls" Text="Export to XLS(DataAware)" />
                            <dx:GridViewToolbarItem Name="CustomExportToXLS" Text="Export to XLS(WYSIWYG)" Image-IconID="export_exporttoxls_16x16office2013" />
                            <dx:GridViewToolbarItem Command="ExportToXlsx" Text="Export to XLSX(DataAware)" />
                            <dx:GridViewToolbarItem Name="CustomExportToXLSX" Text="Export to XLSX(WYSIWYG)" Image-IconID="export_exporttoxlsx_16x16office2013" />
                        </Items>
                    </dx:GridViewToolbarItem>
                    <dx:GridViewToolbarItem Alignment="Right" Name="toolbarItemSearch" >
                        <Template>
                            <dx:ASPxButtonEdit ID="tbToolbarSearch" runat="server" NullText="Search..." Height="100%">
                                <Buttons>
                                    <dx:SpinButtonExtended />
                                </Buttons>
                            </dx:ASPxButtonEdit>
                        </Template>
                    </dx:GridViewToolbarItem>
                </Items>
            </dx:GridViewToolbar>
        </Toolbars>
        <Columns>
            <dx:GridViewDataTextColumn FieldName="FirstName">
                <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataTextColumn FieldName="LastName">
                <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
            </dx:GridViewDataTextColumn>
            <dx:GridViewDataColumn FieldName="Title" />
            <dx:GridViewDataColumn FieldName="BirthDate" />
            <dx:GridViewDataColumn FieldName="HireDate" />
            <dx:GridViewDataMemoColumn FieldName="Notes" Visible="False" PropertiesMemoEdit-Height="80px"/>
        </Columns>
        <EditFormLayoutProperties ColCount="2">
            <Items>
                <dx:GridViewColumnLayoutItem ColumnName="FirstName" />
                <dx:GridViewColumnLayoutItem ColumnName="LastName" />
                <dx:GridViewColumnLayoutItem ColumnName="BirthDate" />
                <dx:GridViewColumnLayoutItem ColumnName="HireDate" />
                <dx:GridViewColumnLayoutItem ColumnName="Title" ColSpan="2" />
                <dx:GridViewColumnLayoutItem ColumnName="Notes" ColSpan="2" />
                <dx:EditModeCommandLayoutItem ColSpan="2" HorizontalAlign="Right" />
            </Items>
        </EditFormLayoutProperties>
        <SettingsSearchPanel CustomEditorID="tbToolbarSearch" />
        <SettingsBehavior AllowFocusedRow="true" />
        <SettingsExport EnableClientSideExportAPI="true" ExcelExportMode="DataAware" />
        <ClientSideEvents ToolbarItemClick="OnToolbarItemClick" />
    </dx:ASPxGridView>
    <demo:DemoDataSource runat="server" ID="DemoDataSource1" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource" IsSiteMode="true" />
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource"
        ContextTypeName="DevExpress.Web.Demos.NorthwindContext"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True"
        EntitySetName="Employees" />
</asp:Content>
