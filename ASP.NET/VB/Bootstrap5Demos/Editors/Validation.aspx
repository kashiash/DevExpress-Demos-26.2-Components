<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Editors_Validation" Codebehind="Validation.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Validation">
        <div class="mb-3">
            <dx:BootstrapTextBox ID="TextBoxName" NullText="Enter Name..." Caption="Name" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ValidationSettings ValidationGroup="Validation">
                    <RequiredField IsRequired="true" ErrorText="Name is required" />
                </ValidationSettings>
            </dx:BootstrapTextBox>
        </div>
        <script type="text/javascript">
            function onBirthdayValidation(s, e) {
                var birthday = e.value;
                if(!birthday)
                    return;
                var today = new Date();
                var msecPerYear = 1000 * 60 * 60 * 24 * 365;
                var years = (today.getTime() - birthday.getTime()) / msecPerYear;
                if(years < 14) {
                    e.isValid = false;
                    e.errorText = "You should be at least 14 years old";
                }
            }
        </script>
        <div class="mb-3">
            <dx:BootstrapDateEdit ID="DateEditBirthday" NullText="Select Birthday..." Caption="Birthday" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ClientSideEvents Validation="onBirthdayValidation" />
                <ValidationSettings ValidationGroup="Validation">
                    <RequiredField IsRequired="true" ErrorText="Birthday is required" />
                </ValidationSettings>
            </dx:BootstrapDateEdit>
        </div>
        <div class="mb-3">
            <dx:BootstrapComboBox ID="ComboBoxOccupation" DropDownStyle="DropDown" NullText="Select Occupation..." Caption="Occupation" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ClearButton DisplayMode="OnHover" />
                <ValidationSettings ValidationGroup="Validation">
                    <RequiredField IsRequired="true" ErrorText="Occupation is required" />
                </ValidationSettings>
                <Items>
                    <%--BeginCollapse--%>
                    <dx:BootstrapListEditItem Value="Academic" />
                    <dx:BootstrapListEditItem Value="Administrative" />
                    <dx:BootstrapListEditItem Value="Art/Entertainment" />
                    <dx:BootstrapListEditItem Value="College Student" />
                    <dx:BootstrapListEditItem Value="Community & Social" />
                    <dx:BootstrapListEditItem Value="Computers" />
                    <dx:BootstrapListEditItem Value="Education" />
                    <dx:BootstrapListEditItem Value="Engineering" />
                    <dx:BootstrapListEditItem Value="Financial Services" />
                    <dx:BootstrapListEditItem Value="Government" />
                    <dx:BootstrapListEditItem Value="High School Student" />
                    <dx:BootstrapListEditItem Value="Law" />
                    <dx:BootstrapListEditItem Value="Managerial" />
                    <dx:BootstrapListEditItem Value="Manufacturing" />
                    <dx:BootstrapListEditItem Value="Medical/Health" />
                    <dx:BootstrapListEditItem Value="Military" />
                    <dx:BootstrapListEditItem Value="Non-government Organization" />
                    <dx:BootstrapListEditItem Value="Other Services" />
                    <dx:BootstrapListEditItem Value="Professional" />
                    <dx:BootstrapListEditItem Value="Retail" />
                    <dx:BootstrapListEditItem Value="Science & Research" />
                    <dx:BootstrapListEditItem Value="Sports" />
                    <dx:BootstrapListEditItem Value="Technical" />
                    <dx:BootstrapListEditItem Value="University Student" />
                    <dx:BootstrapListEditItem Value="Web Building" />
                    <%--EndCollapse--%>
                </Items>
            </dx:BootstrapComboBox>
        </div>
        <div class="mb-3">
            <dx:BootstrapButtonEdit ID="ButtonEditEmail" ClearButton-DisplayMode="OnHover" NullText="Enter E-mail..." Caption="E-mail" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ValidationSettings ValidationGroup="Validation">
                    <RequiredField IsRequired="true" ErrorText="E-mail is required" />
                    <RegularExpression ErrorText="Invalid e-mail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                </ValidationSettings>
                <Buttons>
                    <dx:BootstrapEditButton IconCssClass="fa fa-envelope" />
                </Buttons>
            </dx:BootstrapButtonEdit>
        </div>
        <div class="mb-3">
            <dx:BootstrapTextBox ID="TextBoxPhone" NullText="Enter Phone Number..." Caption="Phone Number" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ValidationSettings ValidationGroup="Validation">
                    <RequiredField IsRequired="true" ErrorText="Phone Number is required" />
                    <RegularExpression ValidationExpression="\(?\b[0-9]{3}\)?[-. ]?[0-9]{3}[-. ]?[0-9]{4}\b" ErrorText="Please input missing digits" />
                </ValidationSettings>
                <MaskSettings Mask="+1 (999) 999-9999" IncludeLiterals="None" />
            </dx:BootstrapTextBox>
        </div>
        <dx:BootstrapButton ID="ButtonOK" runat="server" Text="OK" SettingsBootstrap-RenderOption="Primary">
            <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('Validation'); }" />
            <CssClasses Icon="fa fa-check" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="ButtonCancel" runat="server" Text="Cancel" SettingsBootstrap-RenderOption="Link" AutoPostBack="false">
            <ClientSideEvents Click="function(s, e) { ASPxClientEdit.ClearGroup('Validation'); }" />
        </dx:BootstrapButton>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="CustomValidation">
        <script type="text/javascript">
            function onNameValidation(s, e) {
                var name = e.value;
                if(name == null)
                    return;
                if(name.length < 2)
                    e.isValid = false;
            }
            function onAgeValidation(s, e) {
                if(e.value == null || e.value == "")
                    return;
                var age = Number(e.value);
                if(isNaN(age) || age < 18)
                    e.isValid = false;
            }
            function onArrivalDateValidation(s, e) {
                var selectedDate = s.date;
                if(selectedDate == null || selectedDate == false)
                    return;
                var currentDate = new Date();
                if(currentDate.getFullYear() != selectedDate.getFullYear() || currentDate.getMonth() != selectedDate.getMonth())
                    e.isValid = false;
            }
        </script>
        <div class="mb-3">
            <dx:BootstrapTextBox ID="NameTextBox" Caption="Name" EnableClientSideAPI="true" OnValidation="NameTextBox_Validation" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ClientSideEvents Validation="onNameValidation" />
                <ValidationSettings ValidationGroup="CustomValidation" SetFocusOnError="true" ErrorText="Name must be at least two characters long">
                    <RequiredField IsRequired="true" ErrorText="Name is required" />
                </ValidationSettings>
            </dx:BootstrapTextBox>
        </div>
        <div class="mb-3">
            <dx:BootstrapTextBox ID="AgeTextBox" Caption="Age" EnableClientSideAPI="true" OnValidation="AgeTextBox_Validation" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ClientSideEvents Validation="onAgeValidation" />
                <ValidationSettings ValidationGroup="CustomValidation" SetFocusOnError="true" ErrorText="Age must be greater than or equal 18"></ValidationSettings>
            </dx:BootstrapTextBox>
        </div>
        <div class="mb-3">
            <dx:BootstrapDateEdit ID="ArrivalDateEdit" Caption="Arrival date" EnableClientSideAPI="true" OnValidation="ArrivalDateEdit_Validation" runat="server">
                <%--BeginHide--%>
                <CssClasses Control="ctrl-fixed-width-lg" />
                <%--EndHide--%>
                <ClientSideEvents Validation="onArrivalDateValidation" />
                <ValidationSettings ValidationGroup="CustomValidation" SetFocusOnError="true" ErrorText="Arrival date is required and must belong to the current month">
                    <RequiredField IsRequired="true" ErrorText="" />
                </ValidationSettings>
            </dx:BootstrapDateEdit>
        </div>
        <dx:BootstrapButton ID="OKButton" runat="server" Text="OK" SettingsBootstrap-RenderOption="Primary">
            <ClientSideEvents Click="function(s, e) { e.processOnServer = ASPxClientEdit.ValidateGroup('CustomValidation'); }" />
            <CssClasses Icon="fa fa-check" />
        </dx:BootstrapButton>
        <dx:BootstrapButton ID="CancelButton" runat="server" Text="Cancel" SettingsBootstrap-RenderOption="Link" AutoPostBack="false">
            <ClientSideEvents Click="function(s, e) { ASPxClientEdit.ClearGroup('CustomValidation'); }" />
        </dx:BootstrapButton>
        <script runat="server">
            Protected Sub NameTextBox_Validation(ByVal sender As Object, ByVal e As DevExpress.Web.ValidationEventArgs)
                If (TryCast(e.Value, String)).Length < 2 Then
                    e.IsValid = False
                End If
            End Sub
            Protected Sub AgeTextBox_Validation(ByVal sender As Object, ByVal e As DevExpress.Web.ValidationEventArgs)
                Dim strAge As String = Convert.ToString(e.Value)
                If String.IsNullOrEmpty(strAge) Then
                    Return
                End If
                strAge = strAge.TrimStart("0"c)
                If strAge.Length = 0 Then
                    Return
                End If
                Dim age As Integer = 0
                If (Not Integer.TryParse(strAge, age)) OrElse age < 18 Then
                    e.IsValid = False
                End If
            End Sub
            Protected Sub ArrivalDateEdit_Validation(ByVal sender As Object, ByVal e As DevExpress.Web.ValidationEventArgs)
                If Not(TypeOf e.Value Is Date) Then
                    Return
                End If
                Dim selectedDate As Date = CDate(e.Value)
                Dim currentDate As Date = Date.Now
                If selectedDate.Year <> currentDate.Year OrElse selectedDate.Month <> currentDate.Month Then
                    e.IsValid = False
                End If
            End Sub
        </script>
    </demo:BootstrapDemoItem>
</asp:Content>