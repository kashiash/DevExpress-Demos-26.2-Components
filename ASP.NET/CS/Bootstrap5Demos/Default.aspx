<%@ Page Language="C#" AutoEventWireup="true" EnableViewState="false" Inherits="DevExpress.Web.Demos.Bootstrap._Default" Codebehind="Default.aspx.cs" %>
<%@ Register TagName="SideBar" Src="~/Shared/SideBar.ascx" TagPrefix="demo" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <title>DevExpress Bootstrap Controls for ASP.NET Demos</title>
    <link type="text/css" rel="stylesheet" href="Content/bundle.styles-landing.css" />
    <script type="text/javascript" src="Scripts/bootstrap.bundle.min.js"></script>
</head>
<body>
    <form runat="server">
        <nav class="navbar fixed-top" id="navbar">
            <div class="navbar-brand">
                <button type="button" class="navbar-toggler" id="collapse-button" aria-label="Toggle navigation">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="logo">
                    <h3><a href="<%= ResolveUrl("~/") %>" target="_top">DevExpress</a></h3>
                    <h4><a href="<%= ResolveUrl("~/") %>" target="_top">Bootstrap Controls</a></h4>
                </div>
            </div>
            <div id="scrollNav">
                <div class="navbar-nav flex-row">
                    <a href="#DXControls" class="nav-item nav-link">Overview</a>
                    <a href="#Features" class="nav-item nav-link">Technologies</a>
                    <a href="#Products" class="nav-item nav-link">Controls</a>
                </div>
            </div>
            <div class="navbar-nav flex-row nav-header d-none d-md-flex">
                <a class="nav-item nav-link" href="<%= DevExpress.Web.Demos.Bootstrap.DemoUtils.TryUrl %>">Free Trial</a>
                <a class="nav-item nav-link" href="<%= DevExpress.Web.Demos.Bootstrap.DemoUtils.BuyUrl %>">Buy</a>
            </div>
        </nav>
        <demo:SideBar runat="server"></demo:SideBar>
        <section class="screen screen-1" id="overview">
            <a id="DXControls"></a>
            <div class="letter-b"></div>
            <ul id="scene" class="clearfix">
                <li class="layer tablet" data-depth="0.10"></li>
                <li class="layer shapes" data-depth="0.60"></li>
            </ul>
            <div class="text-block">
                <h1>DevExpress<br />
                    Bootstrap Controls</h1>
                <span>The power and simplicity of server-side ASP.NET WebForms Controls
                    merges with the client-side responsiveness and render code clarity
                    of Bootstrap framework, bringing you the best of both worlds.</span><br />
                <a class="btn btn-animated" href="<%= DevExpress.Web.Demos.Bootstrap.DemoUtils.StartDemoUrl %>" role="button">SEE DEMOS</a>
            </div>
            <div class="arrow-container">
                <div class="scroll-arrow">
                    Scroll Down
                <div class="line"></div>
                </div>
            </div>
        </section>
        <section class="screen screen-2">
            <a id="Features"></a>
            <h2>A Unique Blend of Technologies</h2>
            <h3>The carefully crafted architecture based on a combination of well-established frameworks is at the heart of this library. Code once and deliver visually consistent, ultra-responsive and truly adaptive applications.</h3>
            <div class="container features" data-trigger="feature">
                <div class="row">
                    <div class="col-xl-4 col-lg-6">
                        <div class="feature invisible">
                            <span class="icon icon-1ic"></span>
                            <h4>Bootstrap-Enabled</h4>
                            <div class="desc">
                                All controls natively integrate into Bootstrap-driven layouts thus contributing to the application's adaptivity and consistent look across browsers and devices.
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <div class="feature invisible">
                            <span class="icon icon-2ic"></span>
                            <h4>Adaptive by Design</h4>
                            <div class="desc">
                                Our rendered code uses Bootstrap CSS components exclusively, meaning that all controls will adjust to any screen resolution.
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <div class="feature invisible">
                            <span class="icon icon-3ic"></span>
                            <h4>Mobile-Friendly</h4>
                            <div class="desc">
                                Extend your site's audience reach and boost search rankings by leveraging lightweight render, responsive layout, and performance approaching native controls.
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <div class="feature invisible">
                            <span class="icon icon-4ic"></span>
                            <h4>Visually Consistent</h4>
                            <div class="desc">
                                Leave it to Bootstrap's myriad of available visual themes to guarantee consistent look and feel throughout your web application &ndash; from early prototype to production.
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <div class="feature invisible">
                            <span class="icon icon-5ic"></span>
                            <h4>An Extensive Control Suite</h4>
                            <div class="desc">
                                The DevExpress Bootstrap Control Suite includes numerous controls for data editing, navigation and layout management.
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <div class="feature invisible">
                            <span class="icon icon-6ic"></span>
                            <h4>Powered by ASP.NET Controls</h4>
                            <div class="desc">
                                Revamped rendering, no-compromise feature set. Expect the same level of server-side and client-side API as in DevExpress ASP.NET WebForms Controls.
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <section class="screen screen-3">
            <a id="Products"></a>
            <h2>What's in the Toolbox</h2>
            <h3>From data entry forms to data shaping and visualization &ndash; a comprehensive control suite for your next business app.
            </h3>
            <div class="container products" data-trigger="product">
                <div class="row">
                    <div class="col-xl-8">
                        <a class="product large invisible" data-animation="left-to-right" href="<%= GetProductUrl("GridView") %>">
                            <h4>Grid View</h4>
                            <div class="text">
                                <span>A powerful grid control with unlimited master-detail levels and unmatched data shaping capabilities.</span>
                                <span class="btn btn-animated">SEE DEMOS</span>
                            </div>
                            <div class="pic pic-grid"></div>
                        </a>
                    </div>
                    <div class="col-xl-4 col-reg">
                        <div class="row">
                            <div class="col-xl-12 col-lg-6">
                                <a class="product regular invisible" href="<%= GetProductUrl("Charts") %>">
                                    <h4>Charts</h4>
                                    <div class="text">
                                        Fast and lightweight chart control with 20+ data presentation types.
                                    </div>
                                    <div class="pic pic-charts"></div>
                                </a>
                            </div>
                            <div class="col-xl-12 col-lg-6">
                                <a class="product regular invisible" href="<%= GetProductUrl("Navigation") %>">
                                    <h4>Navigation</h4>
                                    <div class="text">
                                        Adaptive navigation controls including Menu, TreeView, Accordion, and more.
                                    </div>
                                    <div class="pic pic-nav"></div>
                                </a>
                            </div>
                        </div>
                    </div>
                    <div class="col-xl-8 col-lg-6">
                    <a class="product horizontal invisible" href="<%= GetProductUrl("Scheduler") %>">
                        <h4>Scheduler</h4>
                        <div class="text">
                            A fully-featured and highly customizable scheduling solution with multiple view types.
                        </div>
                        <div class="pic pic-scheduler"></div>
                    </a>
                </div>
                <div class="col-xl-4 col-lg-6">
                    <a class="product regular invisible" href="<%= GetProductUrl("CardView") %>">
                        <h4>Card View</h4>
                        <div class="text">
                            An adaptive card-based data presentation control with rich data shaping and editing capabilities.
                        </div>
                        <div class="pic pic-cardview"></div>
                    </a>
                </div>
                    <div class="col-xl-8 col-lg-6">
                        <a class="product horizontal invisible" href="<%= GetProductUrl("Editors") %>">
                            <h4>Data Editors</h4>
                            <div class="text">An extensive collection of data editors to be used standalone or within container controls.</div>
                            <div class="pic pic-editors"></div>
                        </a>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <a class="product regular invisible" href="<%= GetProductUrl("Layout") %>">
                            <h4>Layout</h4>
                            <div class="text">Optimize your layout with automatic control arrangement, popup windows, and more.</div>
                            <div class="pic pic-layout"></div>
                        </a>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <a class="product regular invisible" href="<%= GetProductUrl("FileManager") %>">
                            <h4>File Manager</h4>
                            <div class="text">An Explorer-like control for managing files and folders.</div>
                            <div class="pic pic-filemanager"></div>
                        </a>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <a class="product regular invisible" href="<%= GetProductUrl("RichEdit") %>">
                            <h4>Rich Text Editor</h4>
                            <div class="text">Microsoft Word&reg; inspired UI, read/write DOCx, DOC, RTF and TXT files.</div>
                            <div class="pic pic-richedit"></div>
                        </a>
                    </div>
                    <div class="col-xl-4 col-lg-6">
                        <a class="product regular invisible" href="<%= GetProductUrl("Spreadsheet") %>">
                            <h4>Spreadsheet</h4>
                            <div class="text">Microsoft Excel&reg; inspired UI, read/write XLSx, XLS, CSV and TXT files.</div>
                            <div class="pic pic-spreadsheet"></div>
                        </a>
                    </div>
                </div>
            </div>
        </section>
        <footer>
            <div class="container">
                <div class="text">
                Copyright &copy; <%=DateTime.Now.Year %> Developer Express Inc.<br />
                All trademarks or registered trademarks are property of their respective owners.
            </div>
            <div class="img">
            </div>
            </div>
        </footer>
    </form>
    <script type="text/javascript" src="Scripts/bundle.scripts-landing.js"></script>
</body>
</html>
