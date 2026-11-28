<%@ Page Language="C#" MasterPageFile="~/Site.master" AutoEventWireup="true" %>
<asp:Content ID="localCss" ContentPlaceHolderID="CustomHeadHolder" runat="server">
    <style type="text/css">
        @media(max-width:733px) {
            .mobileAlign {
                text-align: center !important;
                width: auto !important;
            }
                .mobileAlign > table, .mobileAlign > div {
                    margin-left: auto;
                    margin-right: auto;
                }
        }
    </style>
    <script runat="server">
        protected void Page_Init()
        {
            DemoHelper.Instance.ControlAreaMaxWidth = Unit.Pixel(1200);
        }
    </script>
</asp:Content>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentHolder" runat="Server">
    <dx:ASPxFormLayout ID="ContentFormLayout" runat="server" UseDefaultPaddings="false" Width="100%" ColumnCount="3">
        <SettingsAdaptivity>
            <GridSettings>
                <Breakpoints>
                    <dx:LayoutBreakpoint ColumnCount="1" MaxWidth="700" Name="S" />
                    <dx:LayoutBreakpoint ColumnCount="2" MaxWidth="1050" Name="M" />
                </Breakpoints>
            </GridSettings>
        </SettingsAdaptivity>
        <SettingsItemCaptions Location="Top" />
        <Styles>
            <LayoutGroup>
                <Cell>
                    <Paddings PaddingTop="20" />
                </Cell>
            </LayoutGroup>
        </Styles>
        <Items>
            <dx:LayoutItem Caption="TextBox">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTextBox ID="ASPxTextBox1" runat="server" Text="123456" DisplayFormatString="[ 00 - 00 - 00 ]"
                            Width="100%">
                        </dx:ASPxTextBox>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="ComboBox">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxComboBox ID="ASPxComboBox1" runat="server" Width="100%">
                            <Items>
                                <dx:ListEditItem Value="Ana Trujillo" />
                                <dx:ListEditItem Value="Giovanni Rovelli" />
                                <dx:ListEditItem Value="Jaime Yorres" />
                                <dx:ListEditItem Value="John Steel" Selected="true" />
                            </Items>
                        </dx:ASPxComboBox>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="SpinEdit">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxSpinEdit ID="ASPxSpinEdit1" runat="server" Width="100%" Increment="100" Number="100" NumberType="Integer"
                            MinValue="0" MaxValue="10000">
                        </dx:ASPxSpinEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="DateEdit">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxDateEdit ID="ASPxDateEdit1" runat="server" EditFormat="Custom" Date="2009-11-02 09:23" Width="100%">
                            <CalendarProperties>
                                <FastNavProperties DisplayMode="Inline" />
                            </CalendarProperties>
                            <TimeSectionProperties>
                                <TimeEditProperties EditFormatString="hh:mm tt" />
                            </TimeSectionProperties>
                        </dx:ASPxDateEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="TimeEdit">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTimeEdit ID="ASPxTimeEdit1" Border-BorderStyle="NotSet" runat="server" Width="100%" NullText="12:00 AM">
                        </dx:ASPxTimeEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="DropDownEdit">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxDropDownEdit ID="ASPxDropDownEdit1" runat="server" NullText="Text area" Width="100%">
                            <DropDownWindowTemplate>
                                <div style="padding: 10px 0 10px 3px">Dropdown content</div>
                            </DropDownWindowTemplate>
                        </dx:ASPxDropDownEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="ButtonEdit">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxButtonEdit ID="ASPxButtonEdit1" Text="Andy McKee - Rylynn" Width="100%" runat="server">
                            <Buttons>
                                <dx:EditButton>
                                </dx:EditButton>
                            </Buttons>
                        </dx:ASPxButtonEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="ColorEdit">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxColorEdit ID="ASPxColorEdit1" runat="server" Width="100%" Color="#FF9900">
                        </dx:ASPxColorEdit>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="ProgressBar">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxProgressBar ID="ASPxProgressBar1" ShowPosition="true" runat="server" Position="42" Width="100%">
                        </dx:ASPxProgressBar>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="TokenBox">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTokenBox ID="ASPxTokenBox1" runat="server" IncrementalFilteringMode="Contains"
                            Width="100%" NullText="Type Jaime">
                            <Items>
                                <dx:ListEditItem Value="Ana Trujillo" />
                                <dx:ListEditItem Value="Giovanni Rovelli" />
                                <dx:ListEditItem Value="Jaime Yorres" />
                                <dx:ListEditItem Value="John Steel" />
                            </Items>
                        </dx:ASPxTokenBox>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="RadioButtonList">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxRadioButtonList ID="ASPxRadioButtonList1" runat="server" Width="100%" BackColor="Transparent"
                            RepeatDirection="Horizontal">
                            <Items>
                                <dx:ListEditItem Value="ASP" Selected="true" />
                                <dx:ListEditItem Value="WPF" />
                            </Items>
                        </dx:ASPxRadioButtonList>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="CheckBoxList">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxCheckBoxList ID="ASPxCheckBoxList1" runat="server" Width="100%" RepeatDirection="Horizontal">
                            <Items>
                                <dx:ListEditItem Value="Wi-Fi" Selected="true" />
                                <dx:ListEditItem Value="3G" />
                            </Items>
                        </dx:ASPxCheckBoxList>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="TrackBar" CssClass="mobileAlign">
                <ParentContainerStyle CssClass="mobileAlign"></ParentContainerStyle>
                <NestedControlCellStyle>
                    <Paddings PaddingTop="36" PaddingBottom="36" />
                </NestedControlCellStyle>
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxTrackBar ID="ASPxTrackBar1" runat="server" Width="285px" MinValue="0" MaxValue="50" Step="1" LargeTickInterval="10"
                            PositionStart="10" ScalePosition="LeftOrTop">
                        </dx:ASPxTrackBar>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Memo">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxMemo ID="ASPxMemo1" runat="server" Text="Confections - Desserts, candies, and sweet breads." Height="120px"
                            Width="100%">
                        </dx:ASPxMemo>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" UseDefaultPaddings="false">
                <Items>
                    <dx:LayoutItem Caption="RadioButton">
                        <CaptionCellStyle>
                            <Paddings PaddingTop="6px" />
                        </CaptionCellStyle>
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxRadioButton ID="ASPxRadioButton1" runat="server" Text="Click to change state" />
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Checkbox">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCheckBox ID="ASPxCheckBox1" runat="server" Text="Click to change state">
                                </dx:ASPxCheckBox>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
            <dx:LayoutItem Caption="ListBox">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxListBox ID="ASPxListBox1" runat="server" Width="100%" Height="260px">
                            <Items>
                                <dx:ListEditItem Value="Ana Trujillo" />
                                <dx:ListEditItem Value="Giovanni Rovelli" Selected="true" />
                                <dx:ListEditItem Value="Jaime Yorres" />
                                <dx:ListEditItem Value="John Steel" />
                            </Items>
                        </dx:ASPxListBox>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutItem Caption="Calendar">
                <LayoutItemNestedControlCollection>
                    <dx:LayoutItemNestedControlContainer>
                        <dx:ASPxCalendar ID="ASPxCalendar1" runat="server" ShowWeekNumbers="false" EnableYearNavigation="false" EnableMonthNavigation="false">
                            <FastNavProperties DisplayMode="Inline" />
                        </dx:ASPxCalendar>
                    </dx:LayoutItemNestedControlContainer>
                </LayoutItemNestedControlCollection>
            </dx:LayoutItem>
            <dx:LayoutGroup ShowCaption="False" GroupBoxDecoration="None" UseDefaultPaddings="false" CssClass="mobileAlign">
                <ParentContainerStyle CssClass="mobileAlign"></ParentContainerStyle>
                <Items>
                    <dx:LayoutItem Caption="Captcha">
                        <CaptionCellStyle>
                            <Paddings PaddingTop="6px" />
                        </CaptionCellStyle>
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxCaptcha ID="Captcha" runat="server" CodeLength="7">
                                    <TextBox Position="Bottom" />
                                    <ChallengeImage Width="285"></ChallengeImage>
                                    <TextBoxStyle Width="100%" />
                                    <RefreshButton Position="Bottom" Text=""></RefreshButton>
                                    <ValidationSettings ErrorText="The code is incorrect"></ValidationSettings>
                                </dx:ASPxCaptcha>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                    <dx:LayoutItem Caption="Button">
                        <LayoutItemNestedControlCollection>
                            <dx:LayoutItemNestedControlContainer>
                                <dx:ASPxButton ID="ASPxButton1" Width="285px" runat="server" Text="Submit" AutoPostBack="true">
                                </dx:ASPxButton>
                            </dx:LayoutItemNestedControlContainer>
                        </LayoutItemNestedControlCollection>
                    </dx:LayoutItem>
                </Items>
            </dx:LayoutGroup>
        </Items>
    </dx:ASPxFormLayout>
</asp:Content>
