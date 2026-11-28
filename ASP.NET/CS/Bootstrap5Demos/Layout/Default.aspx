<%@ Page Title="" Language="C#" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Layout_Default" Codebehind="Default.aspx.cs" %>
<%@ Register Src="~/Editors/LoginForm.ascx" TagPrefix="demo" TagName="LoginForm" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoOverviewItem runat="server">
        <div class="overview-fl-container">
            <dx:BootstrapPageControl ID="LoginAndRegistrationPageControl" runat="server">
                <TabPages>
                    <dx:BootstrapTabPage Text="Login">
                        <ContentCollection>
                            <dx:ContentControl ID="ContentControl0" runat="server" SupportsDisabledAttribute="True">
                                <dx:BootstrapFormLayout ID="LoginFormLayout" LayoutType="Vertical" ShowItemCaptionColon="false" RequiredMarkDisplayMode="None" runat="server">
                                    <CssClasses Control="overview-form overview-fl" />
                                    <SettingsItems ShowCaption="False" />
                                    <Items>
                                        <dx:BootstrapLayoutItem ColSpanSm="12">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="LoginUsernameTextBox" NullText="Username">
                                                        <ValidationSettings ValidationGroup="Login">
                                                            <RequiredField IsRequired="true" ErrorText="Username is required" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem ColSpanSm="12">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="LoginPasswordTextBox" Password="true" NullText="Password">
                                                        <ValidationSettings ValidationGroup="Login">
                                                            <RequiredField IsRequired="true" ErrorText="Password is required" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem ColSpanSm="12">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapCheckBox runat="server" ID="RememberCheckBox" Text="Remember me">
                                                        <SettingsBootstrap InlineMode="true" />
                                                    </dx:BootstrapCheckBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem ColSpanSm="12" HorizontalAlign="Center">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapButton ID="LoginButton" Width="100%" runat="server" Text="Login" ValidationGroup="Login">
                                                        <SettingsBootstrap RenderOption="Primary" />
                                                    </dx:BootstrapButton>
                                                    <dx:BootstrapButton runat="server" ID="btnForgotPassword" ClientIDMode="Static" Text="Forgot Password?" 
                                                        UseSubmitBehavior="false" AutoPostBack="false">
                                                        <SettingsBootstrap RenderOption="Link" />
                                                    </dx:BootstrapButton>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                    </Items>
                                </dx:BootstrapFormLayout>
                                <script type="text/javascript">
                                    function OnResetPasswordPopupShow(s, e) {
                                        ASPxClientEdit.ClearGroup('ResetPassword');
                                    }
                                    function OnResetPasswordClick(s, e) {
                                        if(ASPxClientEdit.ValidateGroup('ResetPassword')) {
                                            pcResetPassword.Hide();
                                            ASPxClientEdit.ClearGroup('Login');
                                        }
                                    }
                                </script>
                                <dx:BootstrapPopupControl runat="server" ID="ResetPasswordPopup" Modal="true" PopupElementCssSelector="#btnForgotPassword" Width="500px" 
                                    PopupHorizontalAlign="Center" PopupVerticalAlign="Middle" ClientInstanceName="pcResetPassword">
                                    <ClientSideEvents PopUp="OnResetPasswordPopupShow" />
                                    <HeaderContentTemplate>
                                        <h3 class="modal-title pull-left">Password Reset</h3>
                                    </HeaderContentTemplate>
                                    <ContentCollection>
                                        <dx:ContentControl>
                                            <div class="mb-3">
                                                <dx:BootstrapTextBox runat="server" ID="RecoverEmailTextBox" NullText="Enter your email address">
                                                    <ValidationSettings SetFocusOnError="true" ValidationGroup="ResetPassword">
                                                        <RequiredField IsRequired="true" ErrorText="Email is required" />
                                                        <RegularExpression ErrorText="Invalid email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                                    </ValidationSettings>
                                                </dx:BootstrapTextBox>
                                            </div>
                                            <dx:BootstrapButton ID="RecoverButton" Width="100%" runat="server" Text="Reset Password" AutoPostBack="false" UseSubmitBehavior="false" ValidationGroup="Recover">
                                                <SettingsBootstrap RenderOption="Primary" />
                                                <ClientSideEvents Click="OnResetPasswordClick" />
                                            </dx:BootstrapButton>
                                        </dx:ContentControl>
                                    </ContentCollection>
                                </dx:BootstrapPopupControl>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapTabPage>
                    <dx:BootstrapTabPage Text="Register">
                        <ContentCollection>
                            <dx:ContentControl ID="ContentControl1" runat="server" SupportsDisabledAttribute="True">
                                <fieldset>
                                    <legend class="text-primary">Authorization Data</legend>
                                </fieldset>
                                <script type="text/javascript">
                                    function OnPasswordConfirmation(s, e) {
                                        if(tbConfirmPassword.GetText() !== tbPassword.GetText())
                                            e.isValid = false;
                                    }
                                </script>
                                <dx:BootstrapFormLayout ID="AuthorizationDataFormLayout" LayoutType="Vertical" ShowItemCaptionColon="false" runat="server">
                                    <CssClasses Control="overview-fl" />
                                    <Items>
                                        <dx:BootstrapLayoutItem Caption="Username">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="UsernameTextBox">
                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="Register">
                                                            <RequiredField IsRequired="true" ErrorText="Username is required" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem Caption="Email"> 
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="EmailTextBox" >
                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="Register">
                                                            <RequiredField IsRequired="true" ErrorText="Email is required" />
                                                            <RegularExpression ErrorText="Invalid email" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem Caption="Password">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="PasswordTextBox" ClientInstanceName="tbPassword" Password="true">
                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="Register">
                                                            <RequiredField IsRequired="true" ErrorText="Password is required" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem Caption="Confirm Password">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="ConfirmPasswordTextBox" ClientInstanceName="tbConfirmPassword" Password="true">
                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="Register" ErrorText="The password you entered do not match">
                                                            <RequiredField IsRequired="true" ErrorText="Password is required" />
                                                        </ValidationSettings>
                                                        <ClientSideEvents Validation="OnPasswordConfirmation" />
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                    </Items>
                                </dx:BootstrapFormLayout>
                                <fieldset>
                                    <legend class="text-primary">Personal Data</legend>
                                </fieldset>
                                <dx:BootstrapFormLayout ID="PersonalDataFormLayout" LayoutType="Vertical" ShowItemCaptionColon="false" runat="server">
                                    <CssClasses Control="overview-fl" />
                                    <Items>
                                        <dx:BootstrapLayoutItem Caption="First Name">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="FirstNameTextBox">
                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="Register">
                                                            <RequiredField IsRequired="true" ErrorText="First name is required" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem Caption="Last Name">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapTextBox runat="server" ID="LastNameTextBox">
                                                        <ValidationSettings SetFocusOnError="true" ValidationGroup="Register">
                                                            <RequiredField IsRequired="true" ErrorText="Last name is required" />
                                                        </ValidationSettings>
                                                    </dx:BootstrapTextBox>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem Caption="Date of birth">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapDateEdit ID="BirthdayDateEdit" runat="server">
                                                        <CssClasses IconDropDownButton="fa fa-calendar" />
                                                    </dx:BootstrapDateEdit>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem Caption="Country">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapComboBox ID="CountryComboBox" runat="server" DataSourceID="CountriesDataSource"
                                                        TextField="CountryName" ValueField="CountryName">
                                                        <CssClasses IconDropDownButton="fa fa-flag" />
                                                    </dx:BootstrapComboBox>
                                                    <ef:EntityDataSource ID="CountriesDataSource" runat="server" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContextSL"
                                                        EntitySetName="Countries" OrderBy="it.CountryName">
                                                    </ef:EntityDataSource>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                        <dx:BootstrapLayoutItem BeginRow="true" ShowCaption="False" ColSpanSm="12">
                                            <ContentCollection>
                                                <dx:ContentControl>
                                                    <dx:BootstrapButton ID="RegisterButton" Text="Register" ValidationGroup="Register" runat="server"
                                                        Width="100%">
                                                        <SettingsBootstrap RenderOption="Primary" />
                                                    </dx:BootstrapButton>
                                                </dx:ContentControl>
                                            </ContentCollection>
                                        </dx:BootstrapLayoutItem>
                                    </Items>
                                </dx:BootstrapFormLayout>
                            </dx:ContentControl>
                        </ContentCollection>
                    </dx:BootstrapTabPage>
                </TabPages>
            </dx:BootstrapPageControl>
        </div>
    </demo:BootstrapDemoOverviewItem>
</asp:Content>
