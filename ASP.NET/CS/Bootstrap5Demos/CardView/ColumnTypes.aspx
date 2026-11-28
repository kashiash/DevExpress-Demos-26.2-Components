<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_ColumnTypes" Codebehind="ColumnTypes.aspx.cs" %>
<%@ Register assembly="DevExpress.Web.Bootstrap.v26.2" namespace="DevExpress.Web.Bootstrap" tagprefix="dx" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="DataColumn">
        <dx:BootstrapCardView ID="CardViewDataColumn" runat="server" DataSourceID="TasksDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="Name" />
                <dx:BootstrapCardViewColumn FieldName="StartDate" />
                <dx:BootstrapCardViewColumn FieldName="EndDate" />
                <dx:BootstrapCardViewColumn FieldName="Done" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="BinaryImageColumn">
        <dx:BootstrapCardView ID="CardViewBinaryImageColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <SettingsDataSecurity AllowEdit="true" />
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewTextColumn FieldName="FirstName" ReadOnly="true">
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="LastName" ReadOnly="true">
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="Title" ReadOnly="true">
                </dx:BootstrapCardViewTextColumn>
                <%--EndCollapse--%>
                <dx:BootstrapCardViewBinaryImageColumn FieldName="Photo" Width="120px">
                    <PropertiesBinaryImage ImageHeight="100px">
                        <EditingSettings Enabled="true"></EditingSettings>
                    </PropertiesBinaryImage>
                </dx:BootstrapCardViewBinaryImageColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ButtonEditColumn">
        <dx:BootstrapCardView ID="CardViewButtonEditColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapCardViewButtonEditColumn FieldName="FirstName">
                    <PropertiesButtonEdit>
                        <ClearButton DisplayMode="Always" />
                    </PropertiesButtonEdit>
                </dx:BootstrapCardViewButtonEditColumn>
                <dx:BootstrapCardViewButtonEditColumn FieldName="LastName">
                    <PropertiesButtonEdit>
                        <Buttons>
                            <dx:BootstrapEditButton Text="Button" />
                            <dx:BootstrapEditButton IconCssClass="fa fa-sync" />
                        </Buttons>
                    </PropertiesButtonEdit>
                </dx:BootstrapCardViewButtonEditColumn>
                <dx:BootstrapCardViewButtonEditColumn FieldName="Title">
                    <PropertiesButtonEdit>
                        <Buttons>
                            <dx:BootstrapEditButton IconCssClass="fa fa-download" />
                        </Buttons>
                    </PropertiesButtonEdit>
                </dx:BootstrapCardViewButtonEditColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CheckColumn">
        <dx:BootstrapCardView ID="CardViewCheckColumn" runat="server" DataSourceID="ProductsDataSource" KeyFieldName="ProductID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewTextColumn FieldName="ProductName" ReadOnly="true" />
                <%--EndCollapse--%>
                <dx:BootstrapCardViewCheckColumn FieldName="Discontinued" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ComboBoxColumn">
        <dx:BootstrapCardView ID="CardViewComboBoxColumn" runat="server" DataSourceID="CustomersDataSource" KeyFieldName="CustomerID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="ContactName" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>
                <dx:BootstrapCardViewComboBoxColumn FieldName="Country">
                    <PropertiesComboBox TextField="CountryName" ValueField="CountryName" EnableSynchronization="False"
                        IncrementalFilteringMode="StartsWith" DataSourceID="CountriesDataSource">
                    </PropertiesComboBox>
                </dx:BootstrapCardViewComboBoxColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DateEditColumn">
        <dx:BootstrapCardView ID="CardViewDateEditColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn Caption="Employee">
                    <DataItemTemplate>
                        <%# Eval("FirstName") %> <%# Eval("LastName") %>
                    </DataItemTemplate>
                    <EditItemTemplate>
                        <div class="form-control-static">
                            <%# Eval("FirstName") %> <%# Eval("LastName") %>
                        </div>
                    </EditItemTemplate>
                </dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>
                <dx:BootstrapCardViewDateColumn FieldName="BirthDate">
                </dx:BootstrapCardViewDateColumn>
                <dx:BootstrapCardViewDateColumn FieldName="HireDate">
                </dx:BootstrapCardViewDateColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DropDownEditColumn">
        <dx:BootstrapCardView ID="CardViewDropDownEditColumn" runat="server" DataSourceID="OrdersDataSource" KeyFieldName="OrderID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="OrderID" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>
                <dx:BootstrapCardViewDropDownEditColumn FieldName="EmployeeID">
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
                </dx:BootstrapCardViewDropDownEditColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <script type="text/javascript">
            function selectionChanged(s, e) {
                dropDownEdit.SetValue(employeesGridView.GetSelectedKeysOnPage()[0]);
                dropDownEdit.HideDropDown();
            }
        </script>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="HyperLinkColumn">
        <dx:BootstrapCardView ID="CardViewHyperLinkColumn" runat="server" DataSourceID="UsersDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="FirstName" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="LastName" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapCardViewHyperLinkColumn FieldName="Email">
                    <PropertiesHyperLinkEdit NavigateUrlFormatString="mailto:{0}">
                    </PropertiesHyperLinkEdit>
                </dx:BootstrapCardViewHyperLinkColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ImageColumn">
        <dx:BootstrapCardView ID="CardViewImageColumn" runat="server" DataSourceID="PersonsDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="FirstName"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="LastName"></dx:BootstrapCardViewColumn>
                <dx:BootstrapCardViewColumn FieldName="Email"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapCardViewImageColumn FieldName="Photo" Width="120px">
                    <PropertiesImage ImageUrlFormatString="~/images/persons/{0}" ImageHeight="100px" />
                </dx:BootstrapCardViewImageColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <asp:ObjectDataSource ID="DataSourceImageColumn" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Person"
            SelectMethod="GetList" TypeName="DevExpress.Web.Demos.Bootstrap.PersonProvider" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="MemoColumn">
        <dx:BootstrapCardView ID="CardViewMemoColumn" runat="server" DataSourceID="CategoriesDataSource" KeyFieldName="CategoryID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="CategoryName" ReadOnly="true" />
                <%--EndCollapse--%>     
                <dx:BootstrapCardViewMemoColumn FieldName="Description" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ProgressBarColumn">
        <dx:BootstrapCardView ID="CardViewProgressBarColumn" runat="server" DataSourceID="TasksDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="Name" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapCardViewProgressBarColumn FieldName="Complete">
                    <PropertiesProgressBar Minimum="0" Maximum="1"></PropertiesProgressBar>
                </dx:BootstrapCardViewProgressBarColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="SpinEditColumn">
        <dx:BootstrapCardView ID="CardViewSpinEditColumn" runat="server" DataSourceID="ProductsDataSource" KeyFieldName="ProductID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="ProductName" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>     
                <dx:BootstrapCardViewSpinEditColumn FieldName="UnitPrice">
                    <PropertiesSpinEdit LargeIncrement="1" Increment="0.1" NumberType="Float" NumberFormat="Currency">
                        <SpinButtons ShowLargeIncrementButtons="true" />
                    </PropertiesSpinEdit>
                </dx:BootstrapCardViewSpinEditColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TagBoxColumn">
        <dx:BootstrapCardView ID="CardViewTagBoxColumn" runat="server" DataSourceID="CompanyEmployeesDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewColumn FieldName="FullName" ReadOnly="true"></dx:BootstrapCardViewColumn>
                <%--EndCollapse--%>
                <dx:BootstrapCardViewTagBoxColumn FieldName="Roles">
                    <PropertiesTagBox TextField="Name" ValueField="ID" DataSourceID="CompanyEmployeeRolesDataSource" />
                </dx:BootstrapCardViewTagBoxColumn>
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TextColumn">
        <dx:BootstrapCardView ID="CardViewTextColumn" runat="server" DataSourceID="EmployeesDataSource" KeyFieldName="EmployeeID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <dx:BootstrapCardViewTextColumn FieldName="FirstName" />
                <dx:BootstrapCardViewTextColumn FieldName="LastName" />
                <dx:BootstrapCardViewTextColumn FieldName="Title" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="TimeEditColumn">
        <dx:BootstrapCardView ID="CardViewTimeEditColumn" runat="server" DataSourceID="MeetingsDataSource" KeyFieldName="ID">
            <%--BeginHide--%>
            <SettingsDataSecurity AllowEdit="true" />
            <%--EndHide--%>
            <Columns>
                <%--BeginCollapse--%>
                <dx:BootstrapCardViewTextColumn FieldName="Name" ReadOnly="true" />
                <dx:BootstrapCardViewDateColumn FieldName="PlannedDate" ReadOnly="true">
                    <PropertiesDateEdit DropDownButton-Visible="false" />
                </dx:BootstrapCardViewDateColumn>
                <%--EndCollapse--%>
                <dx:BootstrapCardViewTimeEditColumn FieldName="StartTime" />
                <dx:BootstrapCardViewTimeEditColumn FieldName="EndTime" />
            </Columns>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2" Visible="false"></SettingsPager>
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />            
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndHide--%>
        </dx:BootstrapCardView>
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
