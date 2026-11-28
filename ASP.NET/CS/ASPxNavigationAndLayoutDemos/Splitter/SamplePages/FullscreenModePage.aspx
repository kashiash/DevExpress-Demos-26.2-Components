<%@ Page Language="C#" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Fullscreen Mode - ASP.NET Splitter Component</title>
    <style>
        .center {
            display: table;
            width: 100%;
            height: 100%;
        }
        .center > span {
            display: table-cell;
            text-align: center;
            vertical-align: middle;
            font-size: 14px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxSplitter ID="splFullScreenMode" runat="server" FullscreenMode="True" Width="100%" Height="100%" Orientation="Vertical">
                <panes>
                    <dx:SplitterPane Size="80px" PaneStyle-BackColor="#DBF4DE">
                        <ContentCollection>
                            <dx:SplitterContentControl runat="server">
                                <div class="center">
                                    <dx:ASPxLabel runat="server" Text="This pane can contain a page's header and a site menu."/>
                                </div>
                            </dx:SplitterContentControl>
                        </ContentCollection>
                    </dx:SplitterPane>
                    <dx:SplitterPane>
                        <Panes>
                            <dx:SplitterPane Size="300px" PaneStyle-BackColor="#F3EAFB">
                                <ContentCollection>
                                    <dx:SplitterContentControl runat="server">
                                        <div class="center">
                                            <dx:ASPxLabel runat="server" Text="This pane can be used for navigation purposes." />
                                        </div>
                                    </dx:SplitterContentControl>
                                </ContentCollection>
                            </dx:SplitterPane>
                            <dx:SplitterPane>
                                <Panes>
                                    <dx:SplitterPane PaneStyle-BackColor="#F4F0DB">
                                        <ContentCollection>
                                            <dx:SplitterContentControl runat="server">
                                                <div class="center">
                                                    <dx:ASPxLabel runat="server" Text="This is the main content pane." />
                                                </div>
                                            </dx:SplitterContentControl>
                                        </ContentCollection>
                                    </dx:SplitterPane>
                                    <dx:SplitterPane Size="60px" PaneStyle-BackColor="#DBEBF4">
                                        <ContentCollection>
                                            <dx:SplitterContentControl runat="server">
                                                <div class="center">
                                                    <dx:ASPxLabel runat="server" Text="This is the footer pane." />
                                                </div>
                                            </dx:SplitterContentControl>
                                        </ContentCollection>
                                    </dx:SplitterPane>
                                </Panes>
                            </dx:SplitterPane>
                        </Panes>
                    </dx:SplitterPane>
                </panes>
            </dx:ASPxSplitter>
        </div>
    </form>
</body>
</html>
