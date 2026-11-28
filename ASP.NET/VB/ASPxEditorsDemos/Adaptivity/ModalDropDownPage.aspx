<%@ Page Language="vb" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <title>Adaptive Modal DropDown - ASP.NET AJAX Data Editors</title>
    <link href="../Content/deviceViewerContent.css" rel="stylesheet" />
    <script src="../Scripts/modalDropDownScript.js"></script>
    <script runat="server">
        Protected Sub Page_Load(ByVal sender As Object, ByVal e As EventArgs)
            deCheckIn.Date = Date.Now.AddDays(5)
        End Sub
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <dx:ASPxFormLayout runat="server" ID="formlayout">
            <Items>
                <dx:LayoutGroup ColumnCount="2" GroupBoxDecoration="HeadingLine" Caption="Reservation Form">
                    <GridSettings>
                        <Breakpoints>
                            <dx:LayoutBreakpoint MaxWidth="600" ColumnCount="1" Name="S" />
                        </Breakpoints>
                    </GridSettings>
                    <Items>
                        <dx:LayoutItem HelpText="Registration will be closed in 5 days" Caption="Check-In">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxDateEdit runat="server" ID="deCheckIn">
                                        <SettingsAdaptivity Mode="OnWindowInnerWidth" />
                                        <CalendarProperties ShowTodayButton="false" ShowClearButton="false"></CalendarProperties>
                                    </dx:ASPxDateEdit>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem HelpText="All special offers are available on the website" Caption="Ticket Type">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxComboBox runat="server" ID="cmbTicketType" DropDownStyle="DropDownList" IncrementalFilteringMode="None">
                                        <SettingsAdaptivity Mode="OnWindowInnerWidth" />
                                        <Items>
                                            <dx:ListEditItem Text="Standard" Value="Standard" Selected="true" />
                                            <dx:ListEditItem Text="Business" Value="Business" />
                                            <dx:ListEditItem Text="Economy" Value="Economy" />
                                            <dx:ListEditItem Text="Special Offer" Value="SO" />
                                        </Items>
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem HelpText="Additional fee charged" Caption="Extra Services">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxDropDownEdit ClientInstanceName="ddeExtraServices" ID="ddeExtraServices" runat="server"
                                        AutoPostBack="false">
                                        <DropDownApplyButton Visibility="Always"></DropDownApplyButton>
                                        <DropDownCloseButton Visibility="Always"></DropDownCloseButton>
                                        <SettingsAdaptivity Mode="OnWindowInnerWidth" ModalDropDownCaption="Select extra services" />
                                        <DropDownWindowTemplate>
                                            <dx:ASPxListBox Width="100%" ID="listBox" ClientInstanceName="listBox" SelectionMode="CheckColumn"
                                                runat="server" Height="200" EnableSelectAll="true">
                                                <Border BorderStyle="None" />
                                                <Items>
                                                    <dx:ListEditItem Text="Extra baggage" Value="0" />
                                                    <dx:ListEditItem Text="Oversize baggage" Value="1" />
                                                    <dx:ListEditItem Text="Special menu" Value="2" />
                                                    <dx:ListEditItem Text="Pre-reserved seats" Value="3" />
                                                </Items>
                                                <ClientSideEvents SelectedIndexChanged="updateText" Init="updateText" />
                                            </dx:ASPxListBox>
                                        </DropDownWindowTemplate>
                                        <ClientSideEvents TextChanged="synchronizeListBoxValues" DropDown="OnDropDown" DropDownCommandButtonClick="OnDropDownCommandButtonClick" />
                                    </dx:ASPxDropDownEdit>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                        <dx:LayoutItem Caption="Country">
                            <LayoutItemNestedControlCollection>
                                <dx:LayoutItemNestedControlContainer>
                                    <dx:ASPxComboBox runat="server" ID="cmbCountry" TextField="CountryName" ValueField="CountryName" DataSourceID="CountriesDataSource"
                                        DropDownStyle="DropDownList" IncrementalFilteringMode="StartsWith" ClearButton-DisplayMode="Always">
                                        <SettingsAdaptivity Mode="OnWindowInnerWidth" ModalDropDownCaption="Select your country" />
                                    </dx:ASPxComboBox>
                                </dx:LayoutItemNestedControlContainer>
                            </LayoutItemNestedControlCollection>
                        </dx:LayoutItem>
                    </Items>
                </dx:LayoutGroup>
            </Items>
        </dx:ASPxFormLayout>
        <ef:EntityDataSource runat="server" ID="CountriesDataSource" ContextTypeName="DevExpress.Web.Demos.WorldCitiesContext" EntitySetName="Countries" OrderBy="it.CountryName" />
    </form>
</body>
</html>