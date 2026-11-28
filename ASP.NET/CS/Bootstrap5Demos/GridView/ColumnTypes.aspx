<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.GridView_ColumnTypes" Codebehind="ColumnTypes.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DataColumn">
        <dx:BootstrapGridView ID="GridViewDataColumn" runat="server" DataSourceID="TasksDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapGridViewDataColumn FieldName="Name" />
                <dx:BootstrapGridViewDataColumn FieldName="StartDate" />
                <dx:BootstrapGridViewDataColumn FieldName="EndDate" />
                <dx:BootstrapGridViewDataColumn FieldName="Done" />
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="BinaryImageColumn">
        <dx:BootstrapGridView ID="GridViewBinaryImageColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="FirstName" ReadOnly="true">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="LastName" ReadOnly="true">
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewTextColumn FieldName="Title" ReadOnly="true">
                </dx:BootstrapGridViewTextColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewBinaryImageColumn FieldName="Photo" Width="120px">
                    <PropertiesBinaryImage ImageHeight="100px" />
                </dx:BootstrapGridViewBinaryImageColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="3" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ButtonEditColumn">
        <dx:BootstrapGridView ID="GridViewButtonEditColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapGridViewButtonEditColumn FieldName="FirstName">
                    <PropertiesButtonEdit>
                        <ClearButton DisplayMode="Always" />
                    </PropertiesButtonEdit>
                </dx:BootstrapGridViewButtonEditColumn>
                <dx:BootstrapGridViewButtonEditColumn FieldName="LastName">
                    <PropertiesButtonEdit>
                        <Buttons>
                            <dx:BootstrapEditButton Text="Button" />
                            <dx:BootstrapEditButton IconCssClass="fa fa-sync" />
                        </Buttons>
                    </PropertiesButtonEdit>
                </dx:BootstrapGridViewButtonEditColumn>
                <dx:BootstrapGridViewButtonEditColumn FieldName="Title">
                    <PropertiesButtonEdit>
                        <Buttons>
                            <dx:BootstrapEditButton IconCssClass="fa fa-download" />
                        </Buttons>
                    </PropertiesButtonEdit>
                </dx:BootstrapGridViewButtonEditColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CheckColumn">
        <dx:BootstrapGridView ID="GridViewCheckColumn" runat="server" DataSourceID="ProductsDataSource" KeyFieldName="ProductID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="ProductName" ReadOnly="true" />
                <%--EndCollapse--%>
                <dx:BootstrapGridViewCheckColumn FieldName="Discontinued" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsDataSecurity AllowEdit="true" />
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ComboBoxColumn">
        <dx:BootstrapGridView ID="GridViewComboBoxColumn" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="ContactName" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewComboBoxColumn FieldName="Country">
                    <PropertiesComboBox TextField="CountryName" ValueField="CountryName" EnableSynchronization="False"
                        IncrementalFilteringMode="StartsWith" DataSourceID="CountriesDataSource">
                    </PropertiesComboBox>
                </dx:BootstrapGridViewComboBoxColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DateEditColumn">
        <dx:BootstrapGridView ID="GridViewDateEditColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn Caption="Employee">
                    <SettingsEditForm Visible="False" />
                    <DataItemTemplate>
                        <%# Eval("FirstName") %> <%# Eval("LastName") %>
                    </DataItemTemplate>
                </dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewDateColumn FieldName="BirthDate">
                </dx:BootstrapGridViewDateColumn>
                <dx:BootstrapGridViewDateColumn FieldName="HireDate">
                </dx:BootstrapGridViewDateColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DropDownEditColumn">
        <dx:BootstrapGridView ID="GridViewDropDownEditColumn" runat="server" DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="OrderID" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewDropDownEditColumn FieldName="EmployeeID">
                    <PropertiesDropDownEdit ClientInstanceName="dropDownEdit">
                        <DropDownWindowTemplate>
                            <dx:BootstrapGridView runat="server" ID="EmployeesGridView" ClientInstanceName="employeesGridView" 
                                DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
                                <ClientSideEvents SelectionChanged="selectionChanged" />
                                <SettingsBehavior AllowSelectByRowClick="true" AllowSelectSingleRowOnly="true" />
                                <Columns>
                                    <dx:BootstrapGridViewDataColumn FieldName="LastName" />
                                    <dx:BootstrapGridViewDataColumn FieldName="FirstName" />
                                    <dx:BootstrapGridViewDataColumn FieldName="Title" />
                                </Columns>
                            </dx:BootstrapGridView>
                        </DropDownWindowTemplate>
                    </PropertiesDropDownEdit>
                </dx:BootstrapGridViewDropDownEditColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <script type="text/javascript">
            function selectionChanged(s, e) {
                dropDownEdit.SetValue(employeesGridView.GetSelectedKeysOnPage()[0]);
                dropDownEdit.HideDropDown();
            }
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HyperLinkColumn">
        <dx:BootstrapGridView ID="GridViewHyperLinkColumn" runat="server" DataSourceID="UsersDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="LastName" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapGridViewHyperLinkColumn FieldName="Email">
                    <PropertiesHyperLinkEdit NavigateUrlFormatString="mailto:{0}">
                    </PropertiesHyperLinkEdit>
                </dx:BootstrapGridViewHyperLinkColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ImageColumn">
        <dx:BootstrapGridView ID="GridViewImageColumn" runat="server" DataSourceID="PersonsDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="LastName"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Email"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapGridViewImageColumn FieldName="Photo" Width="120px">
                    <PropertiesImage ImageUrlFormatString="~/images/persons/{0}" ImageHeight="100px" />
                </dx:BootstrapGridViewImageColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="3" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <asp:ObjectDataSource ID="DataSourceImageColumn" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Person"
            SelectMethod="GetList" TypeName="DevExpress.Web.Demos.Bootstrap.PersonProvider" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MemoColumn">
        <dx:BootstrapGridView ID="GridViewMemoColumn" runat="server" DataSourceID="CategoriesDataSource" KeyFieldName="CategoryID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="CategoryName" ReadOnly="true" />
                <%--EndCollapse--%>     
                <dx:BootstrapGridViewMemoColumn FieldName="Description" />
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing EditFormColumnSpan="12">
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ProgressBarColumn">
        <dx:BootstrapGridView ID="GridViewProgressBarColumn" runat="server" DataSourceID="TasksDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="Name" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapGridViewProgressBarColumn FieldName="Complete">
                    <PropertiesProgressBar Minimum="0" Maximum="1"></PropertiesProgressBar>
                </dx:BootstrapGridViewProgressBarColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SpinEditColumn">
        <dx:BootstrapGridView ID="GridViewSpinEditColumn" runat="server" DataSourceID="ProductsDataSource" KeyFieldName="ProductID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="ProductName" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapGridViewSpinEditColumn FieldName="UnitPrice">
                    <PropertiesSpinEdit LargeIncrement="1" Increment="0.1" NumberType="Float" NumberFormat="Currency">
                        <SpinButtons ShowLargeIncrementButtons="true" />
                    </PropertiesSpinEdit>
                </dx:BootstrapGridViewSpinEditColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <SettingsEditing>
                <FormLayoutProperties LayoutType="Vertical"></FormLayoutProperties>
            </SettingsEditing>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TagBoxColumn">
        <dx:BootstrapGridView ID="GridViewTagBoxColumn" runat="server" DataSourceID="CompanyEmployeesDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FullName" ReadOnly="true"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewTagBoxColumn FieldName="Roles">
                    <PropertiesTagBox TextField="Name" ValueField="ID" DataSourceID="CompanyEmployeeRolesDataSource" />
                </dx:BootstrapGridViewTagBoxColumn>
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager Visible="false"></SettingsPager>
            <SettingsEditing EditFormColumnSpan="12" />
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TextColumn">
        <dx:BootstrapGridView ID="GridViewTextColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapGridViewTextColumn FieldName="FirstName" />
                <dx:BootstrapGridViewTextColumn FieldName="LastName" />
                <dx:BootstrapGridViewTextColumn FieldName="Title" />
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager PageSize="5" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TimeEditColumn">
        <dx:BootstrapGridView ID="GridViewTimeEditColumn" runat="server" DataSourceID="MeetingsDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <CssClasses Control="hide-editbuttons" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewTextColumn FieldName="Name">
                    <SettingsEditForm Visible="False" />
                </dx:BootstrapGridViewTextColumn>
                <dx:BootstrapGridViewDateColumn FieldName="PlannedDate" ReadOnly="true">
                    <SettingsEditForm Visible="False" />
                </dx:BootstrapGridViewDateColumn>
                <%--EndCollapse--%>
                <dx:BootstrapGridViewTimeEditColumn FieldName="StartTime" />
                <dx:BootstrapGridViewTimeEditColumn FieldName="EndTime" />
            </Columns>
            <SettingsDataSecurity AllowEdit="true" />
            <%--BeginCollapse--%>
            <SettingsBehavior AllowSort="false" />
            <SettingsPager Visible="false"></SettingsPager>
            <%--EndCollapse--%>
        </dx:BootstrapGridView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CommandColumn">
        <script type="text/javascript">
            function onCustomButtonClick(s, e) {
                dxbsDemo.showToast("The custom button " + e.buttonID + " has been clicked (row index: " + e.visibleIndex + ")");
            }
        </script>
        <dx:BootstrapGridView ID="GridViewCommandColumn" runat="server" DataSourceID="EmployeesDemoDataSource" KeyFieldName="EmployeeID">
            <Columns>
                <dx:BootstrapGridViewCommandColumn ShowEditButton="true" ShowSelectCheckbox="true"  >
                    <CustomButtons>
                        <dx:BootstrapGridViewCommandColumnCustomButton IconCssClass="fa fa-sync" ID="Refresh" />
                        <dx:BootstrapGridViewCommandColumnCustomButton IconCssClass="fa fa-question" ID="Help" />
                    </CustomButtons>
                </dx:BootstrapGridViewCommandColumn>
                <%--BeginCollapse--%>
                <dx:BootstrapGridViewDataColumn FieldName="FirstName"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="LastName"></dx:BootstrapGridViewDataColumn>
                <dx:BootstrapGridViewDataColumn FieldName="Title"></dx:BootstrapGridViewDataColumn>
                <%--EndCollapse--%>
            </Columns>
            <ClientSideEvents CustomButtonClick="onCustomButtonClick" />
            <SettingsDataSecurity AllowEdit="true" />
        </dx:BootstrapGridView>
        <%--BeginHide--%>
        <demo:DemoDataSource runat="server" ID="EmployeesDemoDataSource" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:DemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="TasksDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.IssueListContextSL" EntitySetName="Tasks">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Employees">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="ProductsDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Products">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CustomersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Customers">
    </ef:EntityDataSource>
    <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL"
        EntitySetName="Countries" OrderBy="it.CountryName">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="OrdersDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Orders">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="UsersDataSource" ContextTypeName="DevExpress.Web.Demos.Bootstrap.IssueListContextSL" EntitySetName="Users">
    </ef:EntityDataSource>
    <ef:EntityDataSource runat="server" ID="CategoriesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL" EntitySetName="Categories">
    </ef:EntityDataSource>
    <asp:ObjectDataSource ID="PersonsDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Person"
        SelectMethod="GetList" TypeName="DevExpress.Web.Demos.Bootstrap.PersonProvider" />
    <asp:ObjectDataSource ID="CompanyEmployeesDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.CompanyEmployee"
        SelectMethod="GetEmployees" TypeName="DevExpress.Web.Demos.Bootstrap.CompanyEmployeeProvider" />
    <asp:ObjectDataSource ID="CompanyEmployeeRolesDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.CompanyEmployeeRole"
        SelectMethod="GetEmployeeRoles" TypeName="DevExpress.Web.Demos.Bootstrap.CompanyEmployeeProvider" />
    <asp:ObjectDataSource ID="MeetingsDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Meeting"
        SelectMethod="GetMeetings" TypeName="DevExpress.Web.Demos.Bootstrap.MeetingProvider" />
</asp:Content>
