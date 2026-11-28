<%@ Page Language="C#" EnableViewState="false" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta id="IECompatibilityMeta" http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, user-scalable=no, maximum-scale=1.0, minimum-scale=1.0" />
    <meta name="apple-mobile-web-app-capable" content="yes" />
    <title>Adaptive Layout - ASP.NET DataView Control</title>
    <style type="text/css">
        .dxbplc {
	        vertical-align: top;
        }
        .itemphoto {
            display: block;
            margin: auto;
            max-width: 200px;
        }
        .contactname {
            display: block;
            width: 100%;
            margin: 6px 0;
        }
        .contactemail {
            display: block;
            text-overflow: ellipsis ;
            overflow: hidden;
        }
        html:not(.dxTheme-Office365Dark) .contentClass,
        html:not(.dxTheme-Office365Dark) .itemClass {
            background-color: white;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxDataView ID="ASPxDataView1" runat="server" DataSourceID="XmlDataSource1" Layout="Breakpoints" Width="100%">
                <SettingsBreakpointsLayout ItemsPerPage="20" ItemsPerRow="6">
                    <Breakpoints>
                        <dx:DataViewBreakpoint DeviceSize="Medium" ItemsPerRow="4" />
                        <dx:DataViewBreakpoint DeviceSize="Small" ItemsPerRow="3" />
                        <dx:DataViewBreakpoint DeviceSize="XSmall" ItemsPerRow="2" />
                        <dx:DataViewBreakpoint DeviceSize="Custom" MaxWidth="545" ItemsPerRow="1" />
                    </Breakpoints>
                </SettingsBreakpointsLayout>
                <ItemTemplate>
                    <div style="width: 100%;">
                        <dx:ASPxImage runat="server" ImageUrl='<%# Eval("PhotoUrl") %>' Width="100%" ShowLoadingImage="true" CssClass="itemphoto" />
                        <dx:ASPxLabel runat="server" Text='<%# Eval("Name") %>' Font-Bold="true" Font-Underline="true" CssClass="contactname" />
                        <dx:ASPxLabel runat="server" Text='<%# "Address: " + Eval("Address") %>' /><br />
                        <dx:ASPxLabel runat="server" Text='<%# "Phone: " + Eval("Phone") %>' Font-Italic="true" /><br />
                        <dx:ASPxHyperLink runat="server" Text='<%# Eval("Email") %>' NavigateUrl='<%# "mailto:" + Eval("Email") %>' CssClass="contactemail" />
                    </div>
                </ItemTemplate>
                <PagerSettings EndlessPagingMode="OnScroll" />
                <ContentStyle CssClass="contentClass"/>
                <ItemStyle Height="100%" CssClass="itemClass" Border-BorderWidth="0" Paddings-Padding="8px" HorizontalAlign="Center" />
            </dx:ASPxDataView>
            <asp:XmlDataSource ID="XmlDataSource1" runat="server" DataFile="~/App_Data/Contacts.xml" XPath="//Contact" />
        </div>
    </form>
</body>
</html>
