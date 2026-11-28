<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.CardView_Editing" Codebehind="Editing.aspx.cs" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="EditingWithEditForm">
        <dx:BootstrapCardView ID="CardViewEditingEditForm" runat="server" DataSourceID="DataSourceEditingEditForm" KeyFieldName="EmployeeID">
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="FirstName" />
                <dx:BootstrapCardViewColumn FieldName="LastName" />
                <dx:BootstrapCardViewColumn FieldName="Title" />
                <dx:BootstrapCardViewColumn FieldName="BirthDate" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowEditButton="true" ShowDeleteButton="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                    <dx:BootstrapEditModeCommandLayoutItem HorizontalAlign="Right" />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="EditingInPopupEditForm">
        <dx:BootstrapCardView ID="CardViewEditingPopupEditForm" runat="server" DataSourceID="DataSourceEditingPopupEditForm" KeyFieldName="EmployeeID">
            <SettingsEditing Mode="PopupEditForm" EditFormColumnSpan="6" >
                <FormLayoutProperties>
                    <Items>
                        <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" />
                        <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" />
                        <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" />
                        <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" />
                        <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                        <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                        <dx:BootstrapEditModeCommandLayoutItem HorizontalAlign="Right" />
                    </Items>
                </FormLayoutProperties>
            </SettingsEditing>
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="FirstName" />
                <dx:BootstrapCardViewColumn FieldName="LastName" />
                <dx:BootstrapCardViewColumn FieldName="Title" />
                <dx:BootstrapCardViewColumn FieldName="BirthDate" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowEditButton="true" ShowDeleteButton="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceEditingPopupEditForm" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="BatchEditingAndUpdating">
        <dx:BootstrapCardView ID="CardViewBatchEditing" runat="server" DataSourceID="DataSourceBatchEditing" KeyFieldName="EmployeeID">
            <SettingsEditing Mode="Batch"></SettingsEditing>
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapCardViewColumn FieldName="FirstName" />
                <dx:BootstrapCardViewColumn FieldName="LastName" />
                <dx:BootstrapCardViewColumn FieldName="Title" />
                <dx:BootstrapCardViewColumn FieldName="BirthDate" />
                <dx:BootstrapCardViewColumn FieldName="City" />
                <dx:BootstrapCardViewColumn FieldName="Country" />
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowDeleteButton="true" ShowNewButton="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Title" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="BirthDate" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="City" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Country" />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <demo:InMemoryDemoDataSource runat="server" ID="DataSourceBatchEditing" IdentityKey="EmployeeID" DataSourceID="EmployeesDataSource">
        </demo:InMemoryDemoDataSource>
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="DataValidation">
        <dx:BootstrapCardView ID="CardViewDataValidation" runat="server" DataSourceID="PersonsDataSource" KeyFieldName="Id"
            OnCardValidating="card_CardValidating" OnStartCardEditing="card_StartCardEditing" OnHtmlCardPrepared="card_HtmlCardPrepared">
            <SettingsDataSecurity AllowEdit="true" AllowDelete="true" AllowInsert="true" />
            <Columns>
                <dx:BootstrapCardViewTextColumn FieldName="FirstName" ReadOnly="true" />
                <dx:BootstrapCardViewTextColumn FieldName="LastName" ReadOnly="true" />
                <dx:BootstrapCardViewTextColumn FieldName="Age">
                    <PropertiesTextEdit>
                        <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                    </PropertiesTextEdit>
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewTextColumn FieldName="Email">
                    <PropertiesTextEdit>
                        <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                    </PropertiesTextEdit>
                </dx:BootstrapCardViewTextColumn>
                <dx:BootstrapCardViewDateColumn FieldName="ArrivalDate">
                    <PropertiesDateEdit>
                        <ValidationSettings RequiredField-IsRequired="true"></ValidationSettings>
                    </PropertiesDateEdit>
                </dx:BootstrapCardViewDateColumn>
            </Columns>
            <CardLayoutProperties>
                <Items>
                    <dx:BootstrapCardViewCommandLayoutItem ShowEditButton="true" HorizontalAlign="Right" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="FirstName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="LastName" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Age" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="Email" />
                    <dx:BootstrapCardViewColumnLayoutItem ColumnName="ArrivalDate" />
                    <dx:BootstrapEditModeCommandLayoutItem  />
                </Items>
            </CardLayoutProperties>
            <%--BeginCollapse--%>
            <SettingsPager NumericButtonCount="6" ItemsPerPage="2"></SettingsPager>
            <SettingsLayout CardColSpanLg="6" CardColSpanSm="12" />
            <%--EndCollapse--%>
            <%--BeginHide--%>
            <CssClassesPager PageNumber="d-none d-md-block" Ellipsis="d-none d-md-block" Summary="d-none d-xl-block" />
            <%--EndHide--%>            
        </dx:BootstrapCardView>
        <%--BeginHide--%>
        <asp:ObjectDataSource ID="PersonsDataSource" runat="server" DataObjectTypeName="DevExpress.Web.Demos.Bootstrap.Person"
            SelectMethod="GetList" TypeName="DevExpress.Web.Demos.Bootstrap.PersonProvider" UpdateMethod="Update" InsertMethod="Insert" />
        <%--EndHide--%>
        <script runat="server">
            protected void card_CardValidating(object sender, ASPxCardViewDataValidationEventArgs e) {
                var errors = ValidateCard((string)e.NewValues["Email"], (int)e.NewValues["Age"], (DateTime)e.NewValues["ArrivalDate"]);
                if(string.IsNullOrEmpty(e.CardError) && errors.Any())
                    e.CardError = "Please, correct all errors.";
                foreach(var key in errors.Keys)
                    e.Errors[CardViewDataValidation.Columns[key]] = errors[key];
            }
            protected void card_HtmlCardPrepared(object sender, ASPxCardViewHtmlCardPreparedEventArgs e) {
                if(CardViewDataValidation.EditingCardVisibleIndex == e.VisibleIndex)
                    return;
                object[] values = (object[])CardViewDataValidation.GetCardValues(e.VisibleIndex, "Email", "Age", "ArrivalDate");
                var errors = ValidateCard((string)values[0], (int)values[1], (DateTime)values[2]);
                if(errors.Any())
                    e.Card.CssClass = e.Card.CssClass + " text-danger";
            }
            protected void card_StartCardEditing(object sender, ASPxStartCardEditingEventArgs e) {
                if(!CardViewDataValidation.IsNewCardEditing)
                    CardViewDataValidation.DoCardValidation();
            }
            protected Dictionary<string, string> ValidateCard(string email, int age, DateTime arrival) {
                var errors = new Dictionary<string, string>();
                if(!email.Contains("@"))
                    errors["Email"] = "Invalid e-mail.";
                if(age < 18)
                    errors["Age"] = "Age must be greater than or equal 18.";
                if(DateTime.Today.Year != arrival.Year || DateTime.Today.Month != arrival.Month)
                    errors["ArrivalDate"] = "Arrival date is required and must belong to the current month.";
                return errors;
            }
        </script>
    </demo:BootstrapDemoItem>
    <ef:EntityDataSource runat="server" ID="EmployeesDataSource" ContextTypeName="DevExpress.Web.Demos.NorthwindContextSL"
        EnableDelete="True" EnableInsert="True" EnableUpdate="True" EntitySetName="Employees">
    </ef:EntityDataSource>
</asp:Content>
