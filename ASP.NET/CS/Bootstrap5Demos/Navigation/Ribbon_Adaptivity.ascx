<%--BeginHide--%>
<%@ Control Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Bootstrap.Navigation_Adaptivity_Ribbon" Codebehind="Ribbon_Adaptivity.ascx.cs" %>
<%--EndHide--%>
<dx:BootstrapRibbon runat="server" ID="RibbonAdaptivity">
    <Tabs>
        <%--BeginCollapse--%>
        <dx:BootstrapRibbonTab Text="Home" Name="Home" AccessKey="H">
            <Groups>
                <dx:BootstrapRibbonGroup Text="Clipboard" ShowDialogBoxLauncher="true" Name="Clipboard"
                    DialogBoxLauncherAccessKey="FO" IconCssClass="fa fa-cut">
                    <Items>
                        <dx:BootstrapRibbonDropDownButtonItem Text="Paste" Size="Large" AccessKey="V" IconCssClass="fa fa-paste">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Plain text" IconCssClass="fa fa-paste">
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Source formatting" IconCssClass="fa fa-paste">
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonDropDownButtonItem>
                        <dx:BootstrapRibbonButtonItem Text="Cut" Name="Cut" AccessKey="X" IconCssClass="fa fa-cut">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem Text="Copy" Name="Copy" AccessKey="C" IconCssClass="fa fa-copy">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem Text="Clear" Name="Clear" AccessKey="D" IconCssClass="fa fa-eraser">
                        </dx:BootstrapRibbonButtonItem>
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
                        <dx:BootstrapRibbonToggleButtonItem Name="bold" IconCssClass="fa fa-bold">
                        </dx:BootstrapRibbonToggleButtonItem>
                        <dx:BootstrapRibbonToggleButtonItem Name="italic" IconCssClass="fa fa-italic">
                        </dx:BootstrapRibbonToggleButtonItem>
                        <dx:BootstrapRibbonToggleButtonItem Name="underline" IconCssClass="fas fa-underline">
                        </dx:BootstrapRibbonToggleButtonItem>
                        <dx:BootstrapRibbonToggleButtonItem Name="strikethrough" IconCssClass="fas fa-strikethrough">
                        </dx:BootstrapRibbonToggleButtonItem>
                        <dx:BootstrapRibbonToggleButtonItem Name="subscript" IconCssClass="fas fa-subscript">
                        </dx:BootstrapRibbonToggleButtonItem>
                        <dx:BootstrapRibbonToggleButtonItem Name="superscript" IconCssClass="fas fa-superscript">
                        </dx:BootstrapRibbonToggleButtonItem>
                        <dx:BootstrapRibbonColorButtonItem EnableCustomColors="true" IconCssClass="fas fa-highlighter">
                        </dx:BootstrapRibbonColorButtonItem>
                        <dx:BootstrapRibbonColorButtonItem IconCssClass="fas fa-fill-drip">
                        </dx:BootstrapRibbonColorButtonItem>
                    </Items>
                </dx:BootstrapRibbonGroup>
                <dx:BootstrapRibbonGroup Text="Paragraph" IconCssClass="fa fa-paragraph">
                    <Items>
                        <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ul">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-list-ol">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-indent">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-outdent">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-sort-alpha-down">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonButtonItem IconCssClass="fa fa-paragraph">
                        </dx:BootstrapRibbonButtonItem>
                        <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-justify">
                        </dx:BootstrapRibbonOptionButtonItem>
                        <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-left">
                        </dx:BootstrapRibbonOptionButtonItem>
                        <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-center">
                        </dx:BootstrapRibbonOptionButtonItem>
                        <dx:BootstrapRibbonOptionButtonItem OptionGroupName="align" IconCssClass="fa fa-align-right">
                        </dx:BootstrapRibbonOptionButtonItem>
                    </Items>
                </dx:BootstrapRibbonGroup>
                <dx:BootstrapRibbonGroup Name="Editing" IconCssClass="fa fa-search">
                    <Items>
                        <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                            <Items>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Find" IconCssClass="fa fa-search">
                                </dx:BootstrapRibbonDropDownButtonItem>
                                <dx:BootstrapRibbonDropDownButtonItem Text="Go To" IconCssClass="fa fa-external-link-alt">
                                </dx:BootstrapRibbonDropDownButtonItem>
                            </Items>
                        </dx:BootstrapRibbonDropDownButtonItem>
                        <dx:BootstrapRibbonButtonItem Text="Replace" IconCssClass="fa fa-exchange-alt">
                        </dx:BootstrapRibbonButtonItem>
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
