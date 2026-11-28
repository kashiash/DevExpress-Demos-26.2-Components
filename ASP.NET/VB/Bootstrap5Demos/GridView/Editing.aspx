<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_Editing" Codebehind="Editing.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="EditingWithEditForm">
        <dx:BootstrapGridView ID="GridViewEditingEditForm" runat="server" DataSourceID="DataSourceEditingEditForm" KeyFieldName="EmployeeID" EnableRowsCache="False">
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowEditButton="true" ShowDeleteButton="true" ShowNewButtonInHeader="true" />
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDateColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="BatchEditingAndUpdating">
        <dx:BootstrapGridView ID="GridViewBatchEditing" runat="server" DataSourceID="DataSourceBatchEditing" KeyFieldName="EmployeeID" EnableRowsCache="False">
            <SettingsEditing Mode="Batch"></SettingsEditing>
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowCancelButton="true" ShowDeleteButton="true" ShowNewButtonInHeader="true" Width="80px" />
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDateColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceBatchEditing" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EditingInPopupEditForm">
        <dx:BootstrapGridView ID="GridViewEditingPopupEditForm" runat="server" DataSourceID="DataSourceEditingPopupEditForm" KeyFieldName="EmployeeID" EnableRowsCache="False">
            <SettingsEditing Mode="PopupEditForm"></SettingsEditing>
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowEditButton="true" ShowDeleteButton="true" ShowNewButtonInHeader="true" />
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDateColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="City" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>            
            <SettingsPopup>
                <EditForm Width="600" />
            </SettingsPopup>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingPopupEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="InlineEditing">
        <dx:BootstrapGridView ID="GridViewInlineEditing" runat="server" DataSourceID="DataSourceInlineEditing" KeyFieldName="EmployeeID" EnableRowsCache="False">
            <SettingsEditing Mode="Inline"></SettingsEditing>
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowEditButton="true" ShowDeleteButton="true" ShowNewButtonInHeader="true" Width="150px" />
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                <dx:BootstrapGridViewDataColumn FieldName="Title" />
                <dx:BootstrapGridViewDateColumn FieldName="BirthDate" />
                <dx:BootstrapGridViewDataColumn FieldName="Country" />                
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceInlineEditing" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CascadingComboBoxes">
        <script type="text/javascript">
            function onCountryChanged(cmbCountry) {
                var cmbCity = grid.GetEditor("City");
                cmbCountry.SetReadOnly(true);
                cmbCity.PerformCallback(cmbCountry.GetValue().toString(), function() {
                    cmbCountry.SetReadOnly(false);
                    cmbCity.SetSelectedIndex(0);
                });
            }
        </script>
        <dx:BootstrapGridView ID="GridViewCascadingComboBoxes" ClientInstanceName="grid" runat="server" DataSourceID="DataSourceCascadingComboBoxes"
            KeyFieldName="CustomerID" OnCellEditorInitialize="grid_CellEditorInitialize">
            <SettingsEditing Mode="Inline" />
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowEditButton="true" />
                <dx:BootstrapGridViewComboBoxColumn FieldName="Country">
                    <PropertiesComboBox DataSourceID="CountriesDataSource" TextField="CountryName"
                        ValueField="CountryName" EnableSynchronization="False" IncrementalFilteringMode="StartsWith">
                        <ClientSideEvents SelectedIndexChanged="onCountryChanged"></ClientSideEvents>
                    </PropertiesComboBox>
                </dx:BootstrapGridViewComboBoxColumn>
                <dx:BootstrapGridViewComboBoxColumn FieldName="City">
                    <PropertiesComboBox EnableSynchronization="False" IncrementalFilteringMode="StartsWith"
                        DataSourceID="CitiesDataSource" TextField="CityName" ValueField="CityName">
                    </PropertiesComboBox>
                </dx:BootstrapGridViewComboBoxColumn>                
                <dx:BootstrapGridViewDataColumn FieldName="ContactName">
                </dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="CompanyName">
                </dx:BootstrapGridViewDataColumn>                
            </Columns>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-sm-block" Ellipsis="d-none d-sm-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="7"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceCascadingComboBoxes" DataSourceID="CustomersDataSource"></demo:InMemoryDemoDataSource>
        <%--EndHide--%>
        <script runat="server">
            Protected Sub grid_CellEditorInitialize(ByVal sender As Object, ByVal e As BootstrapGridViewEditorEventArgs)
                Dim grid As BootstrapGridView = DirectCast(sender, BootstrapGridView)
                If (Not grid.IsEditing) OrElse e.Column.FieldName <> "City" OrElse e.KeyValue Is DBNull.Value OrElse e.KeyValue Is Nothing Then
                    Return
                End If
                Dim country As String = CStr(grid.GetRowValuesByKeyValue(e.KeyValue, "Country"))
                Dim cmbCity As BootstrapComboBox = CType(e.Editor, BootstrapComboBox)
                FillCityComboBox(cmbCity, country)
                AddHandler cmbCity.Callback, AddressOf cmbCity_OnCallback
            End Sub
            Protected Sub FillCityComboBox(ByVal cmbCity As BootstrapComboBox, ByVal country As String)
                cmbCity.Items.Clear()
                For Each city As String In GetCities(country)
                    cmbCity.Items.Add(city)
                Next city
            End Sub
            Function GetCities(ByVal country As String) As List(Of String)
                Using context = New DevExpress.Web.Demos.WorldCitiesContextSL()
                    Return context.Cities.Where(Function(c) c.Country.CountryName = country).OrderBy(Function(c) c.CityName).Select(Function(c) c.CityName).ToList()
                End Using
            End Function
            Sub cmbCity_OnCallback(ByVal source As Object, ByVal e As CallbackEventArgsBase)
                FillCityComboBox(DirectCast(source, BootstrapComboBox), e.Parameter)
            End Sub
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataValidation">
        <dx:BootstrapGridView ID="GridViewDataValidation" runat="server" DataSourceID="InMemoryPersonsDataSource" KeyFieldName="Id" EnableRowsCache="False"
            OnHtmlRowPrepared="grid_HtmlRowPrepared" OnRowValidating="grid_RowValidating" OnStartRowEditing="grid_StartRowEditing">
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowEditButton="true" />
                <dx:BootstrapGridViewTextColumn FieldName="Name" UnboundType="String" UnboundExpression="[FirstName] + ' ' + [LastName]">
                    <SettingsEditForm Visible="False" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Age">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Email">
                    <PropertiesTextEdit ValidationSettings-RequiredField-IsRequired="true" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDateColumn FieldName="ArrivalDate">
                    <PropertiesDateEdit ValidationSettings-RequiredField-IsRequired="true"/>
                </dx:BootstrapGridViewDateColumn>
            </Columns>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="InMemoryPersonsDataSource" DataSourceID="PersonsDataSource" />
        <asp:ObjectDataSource ID="PersonsDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Person" SelectMethod="GetList" TypeName="DevExpress.Web.Demos.Bootstrap.PersonProvider" />
        <%--EndHide--%>
        <script runat="server">
            Protected Sub grid_RowValidating(ByVal sender As Object, ByVal e As DevExpress.Web.Data.ASPxDataValidationEventArgs)
                Dim errors = ValidateRow(CStr(e.NewValues("Email")), CInt((e.NewValues("Age"))), CDate(e.NewValues("ArrivalDate")))
                If String.IsNullOrEmpty(e.RowError) AndAlso errors.Any() Then
                    e.RowError = "Please, correct all errors."
                End If
                For Each key In errors.Keys
                    e.Errors(GridViewDataValidation.Columns(key)) = errors(key)
                Next key
            End Sub
            Protected Sub grid_HtmlRowPrepared(ByVal sender As Object, ByVal e As ASPxGridViewTableRowEventArgs)
                If Not Object.Equals(e.RowType, GridViewRowType.Data) Then
                    Return
                End If
                Dim errors = ValidateRow(CStr(e.GetValue("Email")), CInt((e.GetValue("Age"))), CDate(e.GetValue("ArrivalDate")))
                If errors.Any() Then
                    e.Row.CssClass = "text-danger"
                End If
            End Sub
            Protected Sub grid_StartRowEditing(ByVal sender As Object, ByVal e As DevExpress.Web.Data.ASPxStartRowEditingEventArgs)
                If Not GridViewDataValidation.IsNewRowEditing Then
                    GridViewDataValidation.DoRowValidation()
                End If
            End Sub
            Protected Function ValidateRow(ByVal email As String, ByVal age As Integer, ByVal arrival As Date) As Dictionary(Of String, String)
                Dim errors = New Dictionary(Of String, String)()
                If Not email.Contains("@") Then
                    errors("Email") = "Invalid e-mail."
                End If
                If age < 18 Then
                    errors("Age") = "Age must be greater than or equal 18."
                End If
                If Date.Today.Year <> arrival.Year OrElse Date.Today.Month <> arrival.Month Then
                    errors("ArrivalDate") = "Arrival date is required and must belong to the current month."
                End If
                Return errors
            End Function
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EditingWithFAB">
         <script type="text/javascript">
            function OnActionItemClick(s, e) {
                if(e.actionName === "NewRow") {
                    gridFAB.AddNewRow();
                }
                else if(e.actionName === "EditRow") {
                    gridFAB.StartEditRow(gridFAB.GetFocusedRowIndex());
                    gridFAB.SetFocusedRowIndex(-1);
                }
                else if(e.actionName === "DeleteRow") {
                    gridFAB.DeleteRow(gridFAB.GetFocusedRowIndex());
                    gridFAB.SetFocusedRowIndex(-1);
                }
                else if(e.actionName === "Save") {
                    gridFAB.UpdateEdit();
                }
                else if(e.actionName === "Cancel") {
                    gridFAB.CancelEdit();
                }
            }
            function OnActionCollapsing(s, e) {
                if((e.contextName === "FocusedRowContext" || e.contextName === "EditingRowContext") && e.collapseReason === ASPxClientFloatingActionButtonCollapseReason.CollapseButton) {
                    setTimeout(function () {
                        gridFAB.CancelEdit();
                        gridFAB.SetFocusedRowIndex(-1);
                        fab.SetActionContext("NewRowContext");
                    }, 100);
                }
            }
            function OnGridViewInit(s, e) {
                fab.SetActionContext("NewRowContext");
                s.SetFocusedRowIndex(-1);
            }
            function OnRowClick(s, e) {
                if(s.IsNewRowEditing() || s.IsEditing())
                    e.cancel = true;
                else
                    fab.SetActionContext("FocusedRowContext", true);
            }
            function OnEndCallback(s, e) {
                if(s.IsNewRowEditing() || s.IsEditing()) {
                    fab.SetActionContext("CancelContext", true);
                    ASPxClientEdit.AttachEditorModificationListener(onEditorsChanged, function (control) {
                        var parent = control.GetParentControl();
                        if(parent && parent instanceof dx.BootstrapClientFormLayout)
                            return parent.GetParentControl() === gridFAB
                        else
                            return false;
                    });
                }
                else {
                    fab.SetActionContext("NewRowContext");
                    s.SetFocusedRowIndex(-1);
                }
            }
            function onEditorsChanged(s, e) {
                fab.SetActionContext("EditingRowContext", true);
            }
        </script>
        <dx:BootstrapFloatingActionButton ID="EditingFAB" ClientInstanceName="fab" runat="server" 
            ContainerCssSelector="#container" InitialActionContext="NewRowContext">
            <Items>
                <dx:BootstrapFABAction ActionName="NewRow" ContextName="NewRowContext" Text="Add new row"></dx:BootstrapFABAction>
                <dx:BootstrapFABAction ActionName="Cancel" ContextName="CancelContext" IconCssClass="dxbs-icon dxbs-icon-fab-collapse"></dx:BootstrapFABAction>
                <dx:BootstrapFABActionGroup ContextName="FocusedRowContext">
                    <Items>
                        <dx:BootstrapFABActionItem ActionName="DeleteRow" IconCssClass="icon icon-Delete"></dx:BootstrapFABActionItem>
                        <dx:BootstrapFABActionItem ActionName="EditRow" IconCssClass="icon icon-Edit"></dx:BootstrapFABActionItem>
                    </Items>
                </dx:BootstrapFABActionGroup>
                <dx:BootstrapFABActionGroup ContextName="EditingRowContext" Text="Cancel" CollapseIconCssClass="dxbs-icon dxbs-icon-fab-collapse">
                    <Items>
                        <dx:BootstrapFABActionItem ActionName="Save" IconCssClass="icon icon-Save"></dx:BootstrapFABActionItem>
                    </Items>
                </dx:BootstrapFABActionGroup>
            </Items>
            <ClientSideEvents 
                ActionItemClick="OnActionItemClick"
                ActionCollapsing="OnActionCollapsing"
            />
        </dx:BootstrapFloatingActionButton>
        <div id="container">
            <dx:BootstrapGridView ID="GridViewEditingWithFAB" runat="server" DataSourceID="DataSourceEditingWithFAB" KeyFieldName="EmployeeID" 
                EnableRowsCache="False" ClientInstanceName="gridFAB" OnCommandButtonInitialize="GridViewDataValidation_CommandButtonInitialize">
                <ClientSideEvents
                    Init="OnGridViewInit"
                    RowClick="OnRowClick"
                    EndCallback="OnEndCallback"
                />
                <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
                <SettingsBehavior AllowFocusedRow="true" />
                <Columns>
                    <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                    <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                    <dx:BootstrapGridViewDataColumn FieldName="Title" />
                    <dx:BootstrapGridViewDateColumn FieldName="BirthDate" />
                    <dx:BootstrapGridViewDataColumn FieldName="City" />
                    <dx:BootstrapGridViewDataColumn FieldName="Country" />
                </Columns>
            </dx:BootstrapGridView>
        </div>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingWithFAB" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EditFormLayout">
        <script type="text/javascript">
            function onDismissalDateChanged(s, e) {
                var dismissalLayoutGroup = gridEditFormLayout.GetEditFormLayoutItemOrGroup("DismissalInformation");
                dismissalLayoutGroup.SetVisible(s.GetValue() != null);
                if (s.GetValue() == null) {
                    gridEditFormLayout.SetEditValue("FireReason", "");
                    gridEditFormLayout.SetEditValue("NewCompany", "");

                    gridEditFormLayout.SetEditValue("References", "");
                }
            }
            function onShowHideInfoClick(s, e) {
                var contactLayoutGroup = gridEditFormLayout.GetEditFormLayoutItemOrGroup("groupContactInfo");
                var isContactLayoutGroupVisible = contactLayoutGroup.GetVisible();
                s.SetText(isContactLayoutGroupVisible ? "Show Details..." : "Hide Details");
                contactLayoutGroup.SetVisible(!isContactLayoutGroupVisible);
            }
        </script>
        <script runat="server">
            Protected Sub grid_EditFormLayoutCreated(ByVal sender As Object, ByVal e As BootstrapGridViewEditFormLayoutEventArgs)
                Dim layoutGroupDismissal = CType(e.FindLayoutItemOrGroup("DismissalInformation"), BootstrapGridViewLayoutGroup)
                If layoutGroupDismissal Is Nothing Then
                    Return
                End If
                If GridViewEditFormLayout.IsNewRowEditing Then
                    layoutGroupDismissal.Visible = False
                    Return
                End If
                Dim fireDate = GridViewEditFormLayout.GetRowValues(e.RowVisibleIndex, "FireDate")
                layoutGroupDismissal.ClientVisible = fireDate IsNot Nothing AndAlso CDate(fireDate) <> Date.MinValue
            End Sub
            Protected Sub gridView_CellEditorInitialize(ByVal sender As Object, ByVal e As BootstrapGridViewEditorEventArgs)
                If e.Column.FieldName = "FireDate" Then
                    Dim fireDateEditor As BootstrapDateEdit = TryCast(e.Editor, BootstrapDateEdit)
                    fireDateEditor.ClientEnabled = Not GridViewEditFormLayout.IsNewRowEditing
                    fireDateEditor.ClearButton.DisplayMode = ClearButtonDisplayMode.OnHover
                    fireDateEditor.ClientSideEvents.ValueChanged = "onDismissalDateChanged"
                End If
            End Sub
        </script>
       <dx:BootstrapGridView ID="GridViewEditFormLayout" runat="server" AutoGenerateColumns="false" Width="100%" ClientInstanceName="gridEditFormLayout" 
           KeyFieldName="EmployeeID" OnCellEditorInitialize="gridView_CellEditorInitialize" OnEditFormLayoutCreated="grid_EditFormLayoutCreated"
           DataSourceID="CompanyEmployeesDataSource">
           <Columns>
               <%--BeginCollapse--%>
               <dx:BootstrapGridViewCommandColumn ShowNewButtonInHeader ="true" ShowEditButton="true" ShowDeleteButton="true"/>
               <dx:BootstrapGridViewDataColumn FieldName="FirstName" />               
               <dx:BootstrapGridViewDataColumn FieldName="LastName" />
               <dx:BootstrapGridViewDataColumn FieldName="BirthDate" />
               <dx:BootstrapGridViewDataColumn FieldName="Title" Caption="Position" />
               <dx:BootstrapGridViewDataColumn FieldName="Address" Visible="false" />
               <dx:BootstrapGridViewDateColumn FieldName="HireDate" Visible="false" />
               <dx:BootstrapGridViewDateColumn FieldName="FireDate" Visible="false" />
               <dx:BootstrapGridViewDataColumn FieldName="FireReason" Visible="false" />
               <dx:BootstrapGridViewDataColumn FieldName="NewCompany" Visible="false" />
               <dx:BootstrapGridViewMemoColumn FieldName="References" Visible="false" />
               <dx:BootstrapGridViewMemoColumn FieldName="Notes" Visible="false" />
               <%--EndCollapse--%>
           </Columns>
           <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
           <Settings ShowPreview="true" />
           <SettingsPager PageSize="5"/>
           <SettingsEditing>
               <FormLayoutProperties>
                   <Items>
                        <dx:BootstrapGridViewTabbedLayoutGroup>
                            <Items>
                                <dx:BootstrapGridViewLayoutGroup  Caption="Employee Information">
                                    <Items >
                                        <dx:BootstrapGridViewLayoutGroup ShowCaption="False">
                                            <Items>
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="FirstName" />
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="LastName" />
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="BirthDate" />
                                            </Items>
                                        </dx:BootstrapGridViewLayoutGroup>
                                        <dx:BootstrapGridViewLayoutGroup ShowCaption="False">
                                            <Items>
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="HireDate" />
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Title" />
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="FireDate" 
                                                    Caption="Dismissal Date" HelpText="When you specify a dismissal date, an additional 'Dismissal Information' tab will be shown." />
                                            </Items>
                                        </dx:BootstrapGridViewLayoutGroup>
                                        <dx:BootstrapGridViewLayoutGroup Name="groupContactInfo" ClientVisible="false" ShowCaption="False">
                                            <Items>
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Address" ColSpanMd="12"/>
                                                <dx:BootstrapGridViewColumnLayoutItem ColumnName="Notes" ColSpanMd="12" />
                                            </Items>
                                        </dx:BootstrapGridViewLayoutGroup>
                                        <dx:BootstrapGridViewColumnLayoutItem ShowCaption="False" >
                                            <Template>
                                                <dx:ASPxHyperLink runat="server" ID="hlShowHideInfo" Text="Show Details..." Cursor="pointer" Width="100" >
                                                    <ClientSideEvents Click="onShowHideInfoClick" />
                                                </dx:ASPxHyperLink>
                                            </Template>
                                        </dx:BootstrapGridViewColumnLayoutItem>
                                    </Items>
                                </dx:BootstrapGridViewLayoutGroup>
                                <dx:BootstrapGridViewLayoutGroup Caption="Dismissal Information" Name="DismissalInformation" >
                                    <Items>
                                        <dx:BootstrapGridViewColumnLayoutItem ColumnName="FireReason" Caption="Reason for Dismissal" ColSpanMd="12"/>
                                        <dx:BootstrapGridViewColumnLayoutItem ColumnName="NewCompany" Caption="New Employer" ColSpanMd="12"/>
                                        <dx:BootstrapGridViewColumnLayoutItem ColumnName="References" ColSpanMd="12"/>
                                    </Items>
                                </dx:BootstrapGridViewLayoutGroup>
                            </Items>
                        </dx:BootstrapGridViewTabbedLayoutGroup>
                       <dx:BootstrapEditModeCommandLayoutItem HorizontalAlign="Right" />
                   </Items>
               </FormLayoutProperties>
           </SettingsEditing>
       </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <asp:ObjectDataSource runat="server" ID="CompanyEmployeesDataSource" DataObjectTypeName="DevExpress.Web.Demos.CompanyEmployee" TypeName="DevExpress.Web.Demos.CompanyEmployeesDataProviderSL"
        DeleteMethod="DeleteCompanyEmployee"
        InsertMethod="InsertCompanyEmployee"
        SelectMethod="GetCompanyEmployees"
        UpdateMethod="UpdateCompanyEmployee"/>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" EntitySetName="Employees">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" EntitySetName="Customers">
    </ef:EntityDataSource>

    <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL"
        EntitySetName="Countries" OrderBy="it.CountryName">
    </ef:EntityDataSource>
    <ef:EntityDataSource ID="CitiesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL" 
        EntitySetName="Cities" OrderBy="it.CityName">
    </ef:EntityDataSource>
</asp:Content>