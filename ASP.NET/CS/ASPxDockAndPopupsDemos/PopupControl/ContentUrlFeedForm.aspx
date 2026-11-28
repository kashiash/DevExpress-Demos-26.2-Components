<!DOCTYPE html>
<%@ Page Language="C#" AutoEventWireup="true"
    Inherits="DevExpress.Web.Demos.PopupControl_ContentUrldata2" Codebehind="ContentUrlFeedForm.aspx.cs" %>
<html xmlns="http://www.w3.org/1999/xhtml" xml:lang="en" lang="en">
<head id="Head1" runat="server">
    <title>Feedback form</title>
    <link rel="stylesheet" type="text/css" href="Css/ContentUrlFeedForm.css" />
</head>
<body style="background-image: none;">
    <form id="MailForm" runat="server">
        <dx:ASPxFormLayout runat="server" ID="FeedBackFormLayout" Width="100%" Height="100%">
            <Items>
                <dx:LayoutItem Caption="Email">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer>
                            <dx:ASPxTextBox ID="TextBoxEmail" runat="server" Width="100%" EnableViewState="False">
                                <ValidationSettings ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Left">
                                    <RequiredField ErrorText="E-mail is required" IsRequired="True" />
                                    <RegularExpression ErrorText="Invalid e-mail" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" />
                                </ValidationSettings>
                                <ClientSideEvents GotFocus="function(s, e) { s.SelectAll() }" />
                            </dx:ASPxTextBox>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
                <dx:LayoutItem Caption="Subject">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer>
                            <dx:ASPxTextBox ID="TextBoxSubject" runat="server" Width="100%" EnableViewState="False">
                                <ValidationSettings ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Left" EnableCustomValidation="true" ErrorText="Must be under 50 characters">
                                    <RegularExpression ValidationExpression="^[\w\s]{0,50}" />
                                </ValidationSettings>
                                <ClientSideEvents GotFocus="function(s, e) { s.SelectAll() }" />
                            </dx:ASPxTextBox>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
                <dx:LayoutItem Caption="Message" Height="100%">
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer>
                            <dx:ASPxMemo ID="TextBoxMessage" runat="server" Height="100%" Width="100%" EnableViewState="False">
                                <ValidationSettings ErrorDisplayMode="ImageWithTooltip" ErrorTextPosition="Left">
                                    <RequiredField ErrorText="Message is required" IsRequired="True" />
                                </ValidationSettings>
                                <ClientSideEvents GotFocus="function(s, e) { s.SelectAll(); }" />
                            </dx:ASPxMemo>
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
                <dx:LayoutItem ShowCaption="False" HorizontalAlign="Right">
                    <ParentContainerStyle Paddings-PaddingTop="5" />
                    <LayoutItemNestedControlCollection>
                        <dx:LayoutItemNestedControlContainer>
                            <dx:ASPxButton ID="ButtonSend" runat="server" Text="Send" OnClick="ButtonSend_Click" />
                        </dx:LayoutItemNestedControlContainer>
                    </LayoutItemNestedControlCollection>
                </dx:LayoutItem>
            </Items>
        </dx:ASPxFormLayout>
    </form>
</body>
</html>
