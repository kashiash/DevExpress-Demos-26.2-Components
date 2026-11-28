<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.GridEditing_EditFormLayout" Codebehind="EditFormLayout.aspx.cs" %>
<asp:Content ContentPlaceHolderID="CustomHeadHolder" runat="server">
</asp:Content>
<asp:Content ID="MainContent" ContentPlaceHolderID="ContentHolder" runat="server">
    <script>
        function onDismissalDateChanged(s, e) {
            var dismissalLayoutGroup = clientGrid.GetEditFormLayoutItemOrGroup("DismissalInformation");
            dismissalLayoutGroup.SetVisible(s.GetValue() != null);
            if (s.GetValue() == null) {
                clientGrid.SetEditValue("FireReason", "");
                clientGrid.SetEditValue("NewCompany", "");
                clientGrid.SetEditValue("References", "");
            }
        }
        function onShowHideInfoClick(s, e) {
            var contactLayoutGroup = clientGrid.GetEditFormLayoutItemOrGroup("groupContactInfo");
            var isContactLayoutGroupVisible = contactLayoutGroup.GetVisible();
            s.SetText(isContactLayoutGroupVisible ? "Show Details..." : "Hide Details");
            contactLayoutGroup.SetVisible(!isContactLayoutGroupVisible);
        }
    </script>
    <dx:ASPxGridView ID="grid" runat="server" AutoGenerateColumns="False" Width="100%" DataSourceID="ObjectDataSourceCompanyEmployees" ClientInstanceName="clientGrid"
        KeyFieldName="EmployeeID" PreviewFieldName="Notes" OnEditFormLayoutCreated="grid_EditFormLayoutCreated" OnCellEditorInitialize="grid_CellEditorInitialize">
        <Columns>
            <dx:GridViewCommandColumn ShowNewButtonInHeader="true" ShowEditButton="true" ShowDeleteButton="true" />
            <dx:GridViewDataTextColumn FieldName="FirstName" />
            <dx:GridViewDataTextColumn FieldName="LastName" />
            <dx:GridViewDataDateColumn FieldName="BirthDate" />
            <dx:GridViewDataTextColumn FieldName="Title" Caption="Position" />
            <dx:GridViewDataTextColumn FieldName="Address" Visible="false" />
            <dx:GridViewDataDateColumn FieldName="HireDate" Visible="false" />
            <dx:GridViewDataDateColumn FieldName="FireDate" Visible="false" />
            <dx:GridViewDataTextColumn FieldName="FireReason" Visible="false" />
            <dx:GridViewDataTextColumn FieldName="NewCompany" Visible="false" />
            <dx:GridViewDataMemoColumn FieldName="References" Visible="false">
                <PropertiesMemoEdit Height="70" />
            </dx:GridViewDataMemoColumn>
            <dx:GridViewDataMemoColumn FieldName="Notes" Visible="false">
                <PropertiesMemoEdit Height="130" />
            </dx:GridViewDataMemoColumn>
        </Columns>
        <Settings ShowPreview="true" />
        <SettingsPager PageSize="5" />
        <EditFormLayoutProperties AlignItemCaptionsInAllGroups="true">
            <Items>
                <dx:GridViewTabbedLayoutGroup>
                    <Items>
                        <dx:GridViewLayoutGroup ColumnCount="2" Caption="Employee Information">
                            <Items>
                                <dx:GridViewLayoutGroup GroupBoxDecoration="None" Paddings-PaddingBottom="0">
                                    <Items>
                                        <dx:GridViewColumnLayoutItem ColumnName="FirstName" />
                                        <dx:GridViewColumnLayoutItem ColumnName="LastName" />
                                        <dx:GridViewColumnLayoutItem ColumnName="BirthDate" />
                                    </Items>
                                </dx:GridViewLayoutGroup>
                                <dx:GridViewLayoutGroup GroupBoxDecoration="None" Paddings-PaddingBottom="0">
                                    <Items>
                                        <dx:GridViewColumnLayoutItem ColumnName="HireDate" />
                                        <dx:GridViewColumnLayoutItem ColumnName="Title" />
                                        <dx:GridViewColumnLayoutItem ColumnName="FireDate" Caption="Dismissal Date" HelpText="When you specify a dismissal date, an additional 'Dismissal Information' tab will be shown." />
                                    </Items>
                                </dx:GridViewLayoutGroup>
                                <dx:GridViewLayoutGroup GroupBoxDecoration="None" ColumnSpan="2" Name="groupContactInfo" ClientVisible="false" Paddings-PaddingTop="0">
                                    <Items>
                                        <dx:GridViewColumnLayoutItem ColumnName="Address" />
                                        <dx:GridViewColumnLayoutItem ColumnName="Notes" Width="100%" />
                                    </Items>
                                </dx:GridViewLayoutGroup>
                                <dx:GridViewColumnLayoutItem ShowCaption="False" ColumnSpan="2">
                                    <Template>
                                        <dx:ASPxHyperLink runat="server" ID="hlShowHideInfo" Text="Show Details..." Cursor="pointer" Width="100">
                                            <ClientSideEvents Click="onShowHideInfoClick" />
                                        </dx:ASPxHyperLink>
                                    </Template>
                                </dx:GridViewColumnLayoutItem>
                            </Items>
                        </dx:GridViewLayoutGroup>
                        <dx:GridViewLayoutGroup Caption="Dismissal Information" Name="DismissalInformation">
                            <Items>
                                <dx:GridViewColumnLayoutItem ColumnName="FireReason" Caption="Reason for Dismissal" />
                                <dx:GridViewColumnLayoutItem ColumnName="NewCompany" Caption="New Employer" />
                                <dx:GridViewColumnLayoutItem ColumnName="References" Width="100%" />
                            </Items>
                        </dx:GridViewLayoutGroup>
                    </Items>
                </dx:GridViewTabbedLayoutGroup>
                <dx:EditModeCommandLayoutItem HorizontalAlign="Right" Paddings-PaddingBottom="0" />
            </Items>
            <SettingsAdaptivity AdaptivityMode="SingleColumnWindowLimit" SwitchToSingleColumnAtWindowInnerWidth="700" />
        </EditFormLayoutProperties>
    </dx:ASPxGridView>
    <asp:ObjectDataSource runat="server" ID="ObjectDataSourceCompanyEmployees" DataObjectTypeName="DevExpress.Web.Demos.CompanyEmployee" TypeName="DevExpress.Web.Demos.CompanyEmployeesDataProvider"
        DeleteMethod="DeleteCompanyEmployee"
        InsertMethod="InsertCompanyEmployee"
        SelectMethod="GetCompanyEmployees"
        UpdateMethod="UpdateCompanyEmployee"></asp:ObjectDataSource>
</asp:Content>
