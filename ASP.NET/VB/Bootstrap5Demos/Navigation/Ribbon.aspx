<%@ Page Title="" Language="vb" MasterPageFile="~/Shared/DemoLayout.master" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Ribbon" MaintainScrollPositionOnPostback="true" Codebehind="Ribbon.aspx.vb" %>
<asp:Content ID="ContentHolder" ContentPlaceHolderID="Content" runat="server">
    <demo:BootstrapDemoItem runat="server" ID="Default">
        <dx:BootstrapRibbon runat="server" ID="DefaultRibbon" AutoGenerateAccessKeys="true">
            <Tabs>
                <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
                    <Groups>
                        <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                            DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Name="paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Font" IconCssClass="fa fa-font" ShowDialogBoxLauncher="true">
                            <Items>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Arial"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Times New Roman"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Calibri"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Verdana"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font Family"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="10"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="11"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="12"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="14"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="16"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="18"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font size"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                                </dx:BootstrapRibbonColorButtonItem>
                                <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                                </dx:BootstrapRibbonColorButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                            <Items>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right"></dx:BootstrapRibbonOptionButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Search" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Name="View" Text="View">
                    <Groups>
                        <dx:BootstrapRibbonGroup Name="Zoom" Text="Zoom">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Zoom" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom In" IconCssClass="fa fa-search-plus">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom Out" IconCssClass="fa fa-search-minus">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Fullscreen" Text="Fullscreen">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Fullscreen" IconCssClass="fa fa-arrows-alt">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Settings" Text="Settings">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Settings" Size="Large" DropDownMode="false" IconCssClass="fa fa-cog">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="WordWrap" Text="Word Wrap">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem> 
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="NonprintingCharacters" Text="Nonprinting Characters">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
            </Tabs>
        </dx:BootstrapRibbon>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Data_Binding">
        <script runat="server">
            Protected Sub DataBoundRibbon_TabDataBound(ByVal source As Object, ByVal e As DevExpress.Web.Bootstrap.BootstrapRibbonTabEventArgs)
                If e.Tab.ContextTabCategory IsNot Nothing Then
                    e.Tab.ContextTabCategory.ClientVisible = True
                End If
            End Sub
        </script>
        <dx:BootstrapRibbon runat="server" ID="RibbonDataBinding" DataSourceID="RibbonDataSource" OnTabDataBound="DataBoundRibbon_TabDataBound">
            <ItemDataFields IconCssClassField="Icon" />
            <GroupDataFields IconCssClassField="Icon" ShowDialogBoxLauncherField="HasDialog" />
            <TabDataFields TextField="TabText" AccessKeyField="AccessKey" ContextTabCategoryNameField="Category" CssClassField="CategoryCssClass" />
        </dx:BootstrapRibbon>
        <asp:XmlDataSource ID="RibbonDataSource" runat="server" DataFile="~/App_Data/MathInterface.xml" XPath="/MathInterface/*"></asp:XmlDataSource>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="KeyboardSupport">
        <div class="alert alert-info" role="alert">
            To show key tips, press 
            <span class="font-weight-bold">F10</span>
            or button 
            <dx:BootstrapButton runat="server" AutoPostBack="false" Text="Show key tips">
                <SettingsBootstrap RenderOption="Info" />
                <ClientSideEvents Click="function(s, e) { KeyboardSupportRibbon.ShowKeyTips(); }" />
            </dx:BootstrapButton>
        </div>
        <dx:BootstrapRibbon runat="server" ID="RibbonKeyboardSupport" ClientInstanceName="KeyboardSupportRibbon"
            KeyboardSupport="true" AutoGenerateAccessKeys="true" KeyTipModeShortcut="F10">
            <Tabs>
                <%--BeginCollapse--%>
                <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
                    <Groups>
                        <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                            DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Name="paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Font" IconCssClass="fa fa-font" ShowDialogBoxLauncher="true">
                            <Items>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Arial"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Times New Roman"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Calibri"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Verdana"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font Family"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="10"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="11"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="12"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="14"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="16"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="18"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font size"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                                </dx:BootstrapRibbonColorButtonItem>
                                <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                                </dx:BootstrapRibbonColorButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                            <Items>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right"></dx:BootstrapRibbonOptionButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Search" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Name="View" Text="View">
                    <Groups>
                        <dx:BootstrapRibbonGroup Name="Zoom" Text="Zoom">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Zoom" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom In" IconCssClass="fa fa-search-plus">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom Out" IconCssClass="fa fa-search-minus">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Fullscreen" Text="Fullscreen">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Fullscreen" IconCssClass="fa fa-arrows-alt">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Settings" Text="Settings">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Settings" Size="Large" DropDownMode="false" IconCssClass="fa fa-cog">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="WordWrap" Text="Word Wrap">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem> 
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="NonprintingCharacters" Text="Nonprinting Characters">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <%--EndCollapse--%>
            </Tabs>
        </dx:BootstrapRibbon>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="QuickAccessToolbar">
        <dx:BootstrapRibbon runat="server" ID="QuickAccessToolbarRibbon" Minimized="true">
            <Toolbar>
                <Items>
                    <dx:BootstrapRibbonButtonItem BeginGroup="true" IconCssClass="fa fa-undo" Name="undo">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-redo" Name="redo">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem BeginGroup="true" IconCssClass="fa fa-copy" Name="copy">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-cut" Name="cut">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paste" Name="paste">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem BeginGroup="true" IconCssClass="fa fa-bold" Name="bold">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fa fa-italic" Name="italic">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-underline" Name="italic">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-strikethrough" Name="strikethrough">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-subscript" Name="subscript">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-superscript" Name="superscript">
                    </dx:BootstrapRibbonToggleButtonItem>
                </Items>
            </Toolbar>
            <Tabs>
                <%--BeginCollapse--%>
                <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
                    <Groups>
                        <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                            DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Name="paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Font" IconCssClass="fa fa-font" ShowDialogBoxLauncher="true">
                            <Items>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Arial"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Times New Roman"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Calibri"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Verdana"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font Family"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="10"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="11"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="12"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="14"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="16"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="18"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font size"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                                </dx:BootstrapRibbonColorButtonItem>
                                <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                                </dx:BootstrapRibbonColorButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                            <Items>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right"></dx:BootstrapRibbonOptionButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Search" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Name="View" Text="View">
                    <Groups>
                        <dx:BootstrapRibbonGroup Name="Zoom" Text="Zoom">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Zoom" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom In" IconCssClass="fa fa-search-plus">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom Out" IconCssClass="fa fa-search-minus">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Fullscreen" Text="Fullscreen">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Fullscreen" IconCssClass="fa fa-arrows-alt">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Settings" Text="Settings">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Settings" Size="Large" DropDownMode="false" IconCssClass="fa fa-cog">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="WordWrap" Text="Word Wrap">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem> 
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="NonprintingCharacters" Text="Nonprinting Characters">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <%--EndCollapse--%>
            </Tabs>
        </dx:BootstrapRibbon>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="OneLineMode">
        <dx:BootstrapRibbon runat="server" ID="RibbonOneLineMode" OneLineMode="true">
            <Tabs>
                <%--BeginCollapse--%>
                <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
                    <Groups>
                        <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                            DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Name="paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Font" IconCssClass="fa fa-font" ShowDialogBoxLauncher="true">
                            <Items>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Arial"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Times New Roman"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Calibri"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Verdana"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font Family"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="10"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="11"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="12"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="14"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="16"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="18"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font size"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                                </dx:BootstrapRibbonColorButtonItem>
                                <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                                </dx:BootstrapRibbonColorButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                            <Items>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right"></dx:BootstrapRibbonOptionButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Search" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Name="View" Text="View">
                    <Groups>
                        <dx:BootstrapRibbonGroup Name="Zoom" Text="Zoom">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Zoom" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom In" IconCssClass="fa fa-search-plus">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom Out" IconCssClass="fa fa-search-minus">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Fullscreen" Text="Fullscreen">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Fullscreen" IconCssClass="fa fa-arrows-alt">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Settings" Text="Settings">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Settings" Size="Large" DropDownMode="false" IconCssClass="fa fa-cog">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="WordWrap" Text="Word Wrap">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem> 
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="NonprintingCharacters" Text="Nonprinting Characters">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <%--EndCollapse--%>
            </Tabs>
        </dx:BootstrapRibbon>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Adaptivity">
        <demo:IFrameViewer runat="server" DemoUrl="~/Navigation/Ribbon_Adaptivity.ascx" Large="true" Orientation="Horizontal" />
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="Templates">
        <dx:BootstrapRibbon runat="server" ID="RibbonTemplates" ShowGroupLabels="false" AllowMinimize="false">
            <FileTabTemplate>
                <span class="chat-link nav-link bg-info text-white" style="cursor: pointer;">
                    <span class="fas fa-comments mr-1"></span>Live chat
                </span>
            </FileTabTemplate>
            <Tabs>
                <dx:BootstrapRibbonTab Text="Contact">
                    <Groups>
                        <dx:BootstrapRibbonGroup>
                            <Items>
                                <dx:BootstrapRibbonTemplateItem>
                                    <Template>
                                        <div class="p-2">
                                            <p class="font-weight-bold">Technical Support</p>
                                            <p><span class="mr-1">Internet:</span> <a href="javascript:;">https://supportcenter.devexpress.com/</a></p>
                                            <p><span class="mr-1">Email:</span> <a href="javascript:;">info@devexpress.com</a></p>
                                        </div>
                                        <div class="p-2">
                                            <p class="font-weight-bold">Corporate & Multi-Seat Pricing</p>
                                            <p><span class="mr-1">Tel:</span> <a href="javascript:;">+ 1 (818) 844 3383</a></p>
                                            <p><span class="mr-1">Email:</span> <a href="javascript:;">CorpSales@devexpress.com</a></p>
                                        </div>
                                    </Template>
                                </dx:BootstrapRibbonTemplateItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Text="Search">
                    <Groups>
                        <dx:BootstrapRibbonGroup>
                            <Items>
                                <dx:BootstrapRibbonTemplateItem>
                                    <Template>
                                        <div class="p-2 w-100">
                                            <dx:BootstrapButtonEdit runat="server" NullText="Type keywords here" NullTextDisplayMode="UnfocusedAndFocused">
                                                <CssClasses Control="mb-2" />
                                                <Buttons>
                                                    <dx:BootstrapEditButton Text="Search" />
                                                </Buttons>
                                            </dx:BootstrapButtonEdit>
                                            <dx:BootstrapCheckBoxList runat="server" RepeatDirection="Horizontal">
                                                <Items>
                                                    <dx:BootstrapListEditItem Text="User tickets"></dx:BootstrapListEditItem>
                                                    <dx:BootstrapListEditItem Text="Documentation"></dx:BootstrapListEditItem>
                                                    <dx:BootstrapListEditItem Text="What's new"></dx:BootstrapListEditItem>
                                                    <dx:BootstrapListEditItem Text="Code examples"></dx:BootstrapListEditItem>
                                                </Items>
                                            </dx:BootstrapCheckBoxList>
                                        </div>
                                    </Template>
                                </dx:BootstrapRibbonTemplateItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
            </Tabs>
        </dx:BootstrapRibbon>
        <dx:BootstrapPopupControl runat="server" PopupElementCssSelector=".chat-link" HeaderText="Live Chat" >
            <%--BeginCollapse--%>
            <SettingsBootstrap Sizing="Large" />
            <SettingsAdaptivity HorizontalAlign="WindowCenter" VerticalAlign="WindowCenter" Mode="Always" />
            <ContentCollection>
                <dx:ContentControl>
                    <div class="d-block mb-4"><strong>John:&nbsp;</strong>Hello, Thank you for contacting DevExpress. How may I assist you today?</div>
                    <div class="d-flex">
                        <dx:BootstrapTextBox runat="server" NullText="Type in your message here and press the Send button">
                            <CssClasses Control="flex-grow-1 mr-2" />
                        </dx:BootstrapTextBox>
                        <dx:BootstrapButton runat="server" Text="Send"></dx:BootstrapButton>
                    </div>
                </dx:ContentControl>
            </ContentCollection>
            <%--EndCollapse--%>
        </dx:BootstrapPopupControl>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideEvents">
        <script type="text/javascript">
            function onInit(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'Init');
                ShowKeyTipsButton.Click.AddHandler(function () {
                    s.ShowKeyTips();
                });
            }
            function onActiveTabChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'ActiveTabChanged');
            }
            function onCommandExecuted(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'CommandExecuted');
            }
            function onDialogBoxLauncherClicked(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'DialogBoxLauncherClicked');
            }
            function onFileTabClicked(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'FileTabClicked');
            }
            function onKeyTipsClosedOnEscape(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'KeyTipsClosedOnEscape');
            }
            function onMinimizationStateChanged(s, e) {
                dxbsDemo.eventMonitor.trace(s, e, 'MinimizationStateChanged');
            }
        </script>
        <div class="alert alert-info" role="alert">
            To show key tips, press
            <span class="font-weight-bold">F11</span>
            or button
            <dx:BootstrapButton runat="server" ClientInstanceName="ShowKeyTipsButton" AutoPostBack="false" Text="Show key tips">
                <SettingsBootstrap RenderOption="Info" />
            </dx:BootstrapButton>
        </div>
        <dx:BootstrapRibbon runat="server" ID="RibbonClientSideEvents"
            KeyboardSupport="true" AutoGenerateAccessKeys="true" KeyTipModeShortcut="F11">
            <ClientSideEvents Init="onInit" ActiveTabChanged="onActiveTabChanged" CommandExecuted="onCommandExecuted"
                DialogBoxLauncherClicked="onDialogBoxLauncherClicked" FileTabClicked="onFileTabClicked"
                KeyTipsClosedOnEscape="onKeyTipsClosedOnEscape" MinimizationStateChanged="onMinimizationStateChanged" />
           <Toolbar>
                <%--BeginCollapse--%>
               <Items>
                    <dx:BootstrapRibbonButtonItem BeginGroup="true" IconCssClass="fa fa-undo" Name="undo">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-redo" Name="redo">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem BeginGroup="true" IconCssClass="fa fa-copy" Name="copy">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-cut" Name="cut">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paste" Name="paste">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem BeginGroup="true" IconCssClass="fa fa-bold" Name="bold">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fa fa-italic" Name="italic">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-underline" Name="italic">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-strikethrough" Name="strikethrough">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-subscript" Name="subscript">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-superscript" Name="superscript">
                    </dx:BootstrapRibbonToggleButtonItem>
               </Items>
                <%--EndCollapse--%>
           </Toolbar>
            <Tabs>
                <%--BeginCollapse--%>
                <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
                    <Groups>
                        <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                            DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Name="paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Font" IconCssClass="fa fa-font" ShowDialogBoxLauncher="true">
                            <Items>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Arial"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Times New Roman"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Calibri"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Verdana"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font Family"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="10"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="11"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="12"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="14"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="16"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="18"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font size"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                                </dx:BootstrapRibbonColorButtonItem>
                                <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                                </dx:BootstrapRibbonColorButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                            <Items>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right"></dx:BootstrapRibbonOptionButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Search" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Name="View" Text="View">
                    <Groups>
                        <dx:BootstrapRibbonGroup Name="Zoom" Text="Zoom">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Zoom" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom In" IconCssClass="fa fa-search-plus">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom Out" IconCssClass="fa fa-search-minus">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Fullscreen" Text="Fullscreen">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Fullscreen" IconCssClass="fa fa-arrows-alt">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Settings" Text="Settings">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Settings" Size="Large" DropDownMode="false" IconCssClass="fa fa-cog">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="WordWrap" Text="Word Wrap">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem> 
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="NonprintingCharacters" Text="Nonprinting Characters">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <%--EndCollapse--%>
            </Tabs>
        </dx:BootstrapRibbon>
        <%--BeginHide--%>
        <demo:EventMonitor runat="server" ID="EventMonitor" EventNames="Init ActiveTabChanged CommandExecuted DialogBoxLauncherClicked FileTabClicked KeyTipsClosedOnEscape MinimizationStateChanged" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
    <demo:BootstrapDemoItem runat="server" ID="ClientSideAPI">
        <dx:BootstrapRibbon runat="server" ID="RibbonClientSideAPI" ClientInstanceName="RibbonClientSideAPI" KeyboardSupport="true"
            AutoGenerateAccessKeys="true" KeyTipModeShortcut="F9">
            <Toolbar>
                <%--BeginCollapse--%>
                <Items>
                    <dx:BootstrapRibbonButtonItem BeginGroup="true" IconCssClass="fa fa-undo" Name="undo">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-redo" Name="redo">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem BeginGroup="true" IconCssClass="fa fa-copy" Name="copy">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-cut" Name="cut">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paste" Name="paste">
                    </dx:BootstrapRibbonButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem BeginGroup="true" IconCssClass="fa fa-bold" Name="bold">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fa fa-italic" Name="italic">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-underline" Name="italic">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-strikethrough" Name="strikethrough">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-subscript" Name="subscript">
                    </dx:BootstrapRibbonToggleButtonItem>
                    <dx:BootstrapRibbonToggleButtonItem IconCssClass="fas fa-superscript" Name="superscript">
                    </dx:BootstrapRibbonToggleButtonItem>
                </Items>
                <%--EndCollapse--%>
            </Toolbar>
            <Tabs>
                <%--BeginCollapse--%>
                <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
                    <Groups>
                        <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                            DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Name="paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Font" IconCssClass="fa fa-font" ShowDialogBoxLauncher="true">
                            <Items>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="Arial"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Times New Roman"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Calibri"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="Verdana"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font Family"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonComboBoxItem>
                                    <Items>
                                        <dx:BootstrapListEditItem Text="10"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="11"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="12"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="14"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="16"></dx:BootstrapListEditItem>
                                        <dx:BootstrapListEditItem Text="18"></dx:BootstrapListEditItem>
                                    </Items>
                                    <PropertiesComboBox AllowNull="true" NullText="Font size"></PropertiesComboBox>
                                </dx:BootstrapRibbonComboBoxItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript"></dx:BootstrapRibbonToggleButtonItem>
                                <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                                </dx:BootstrapRibbonColorButtonItem>
                                <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                                </dx:BootstrapRibbonColorButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                            <Items>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph"></dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center"></dx:BootstrapRibbonOptionButtonItem>
                                <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right"></dx:BootstrapRibbonOptionButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Text="Search" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                        <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                        </dx:BootstrapRibbonDropDownButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt"></dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <dx:BootstrapRibbonTab Name="View" Text="View">
                    <Groups>
                        <dx:BootstrapRibbonGroup Name="Zoom" Text="Zoom">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Zoom" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom In" IconCssClass="fa fa-search-plus">
                                </dx:BootstrapRibbonButtonItem>
                                <dx:BootstrapRibbonButtonItem Text="Zoom Out" IconCssClass="fa fa-search-minus">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Fullscreen" Text="Fullscreen">
                            <Items>
                                <dx:BootstrapRibbonButtonItem Size="Large" Text="Fullscreen" IconCssClass="fa fa-arrows-alt">
                                </dx:BootstrapRibbonButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                        <dx:BootstrapRibbonGroup Name="Settings" Text="Settings">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Settings" Size="Large" DropDownMode="false" IconCssClass="fa fa-cog">
                                    <Items>
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="WordWrap" Text="Word Wrap">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem> 
                                        <dx:BootstrapRibbonDropDownToggleButtonItem Name="NonprintingCharacters" Text="Nonprinting Characters">
                                        </dx:BootstrapRibbonDropDownToggleButtonItem>
                                    </Items>
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonGroup>
                    </Groups>
                </dx:BootstrapRibbonTab>
                <%--EndCollapse--%>
            </Tabs>
        </dx:BootstrapRibbon>
        <%--BeginHide--%>
        <demo:CodeSampleEditor runat="server" ID="CodeSampleEditor" />
        <%--EndHide--%>
    </demo:BootstrapDemoItem>
</asp:Content>