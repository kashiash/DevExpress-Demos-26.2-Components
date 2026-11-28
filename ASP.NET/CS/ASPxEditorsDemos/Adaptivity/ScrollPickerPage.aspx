<%@ Page Language="C#" AutoEventWireup="true" Inherits="DevExpress.Web.Demos.Adaptivity_Default" Codebehind="ScrollPickerPage.aspx.cs" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Scroll Pickers - ASP.NET AJAX Data Editors</title>
    <link href="../Content/deviceViewerContent.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxFormLayout runat="server" ID="formlayout" Width="100%">
            <Items>
                <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" ColumnCount="2">
                    <GridSettings>
                        <Breakpoints>
                            <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="1" Name="S" />
                        </Breakpoints>
                    </GridSettings>
                    <Items>
                        <dx:LayoutGroup Caption="Scroll Picker" GroupBoxDecoration="HeadingLine" UseDefaultPaddings="false">
                            <Items>
                                <dx:LayoutItem ShowCaption="False">
                                    <LayoutItemNestedControlCollection>
                                        <dx:LayoutItemNestedControlContainer>
                                            <dx:ASPxDateEdit runat="server" ID="DateEdit" Width="100%">
                                                <SettingsAdaptivity Mode="OnWindowInnerWidth" />
                                                <CalendarProperties ShowTodayButton="false" ShowClearButton="false"></CalendarProperties>
                                            </dx:ASPxDateEdit>
                                        </dx:LayoutItemNestedControlContainer>
                                    </LayoutItemNestedControlCollection>
                                </dx:LayoutItem>
                            </Items>
                        </dx:LayoutGroup>
                        <dx:LayoutGroup GroupBoxDecoration="None" CssClass="FormLayoutOptions">                            
                            <CellStyle CssClass="GroupFormLayout"></CellStyle>
                            <Items>
                                <dx:LayoutGroup Caption="Options" GroupBoxDecoration="HeadingLine">
                                    <GroupBoxStyle CssClass="OptionsGroupBox"></GroupBoxStyle>
                                    <CellStyle CssClass="OptionsGroupFormLayout"></CellStyle>
                                    <Items>
                                        <dx:LayoutItem Caption="Picker Display Mode">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxComboBox runat="server" ID="cmbPickerDisplayMode" AutoPostBack="true" Width="100%">
                                                        <Items>
                                                            <dx:ListEditItem Value="Auto" Text="Auto" Selected="true" />
                                                            <dx:ListEditItem Value="ScrollPicker" Text="ScrollPicker" />
                                                            <dx:ListEditItem Value="Calendar" Text="Calendar" />
                                                        </Items>
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Show Time Section">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxCheckBox runat="server" ID="cbShowTimeSection" AutoPostBack="true" Width="100%">
                                                    </dx:ASPxCheckBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Picker Type">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer>
                                                    <dx:ASPxComboBox runat="server" ID="cmbPickerType" AutoPostBack="true" Width="100%">
                                                        <Items>
                                                            <dx:ListEditItem Value="Days" Text="Days" Selected="true" />
                                                            <dx:ListEditItem Value="Months" Text="Months" />
                                                        </Items>
                                                    </dx:ASPxComboBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:LayoutGroup>
                    </Items>
                </dx:LayoutGroup>
            </Items>
        </dx:ASPxFormLayout>
    </form>
</body>
</html>
