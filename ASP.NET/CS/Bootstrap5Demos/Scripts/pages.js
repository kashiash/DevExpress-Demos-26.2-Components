(function($, dxbsDemo) {
    var MIDDLE_SIZE = 992,
        THEME_COOKIE_KEY = "DXBS5CurrentTheme",
        DEFAULT_THEME = "Default";
    hljs.highlightAll();
    dxbsDemo.onThemeMenuClick = function(s, e) {
        setTheme(e.item.name);
    };
    dxbsDemo.onCollapseButtonClick = function() {
        var sideBar = $("#sidebar");
        if($(window).scrollTop() || sideBar.width())
            sideBar.css({ 'height' : '' });
        else
            sideBar.height($(window).height() - 80);
    };
    dxbsDemo.onScreenSizeValueChanged = function(s, e) {
        var resolution = s.GetValue();
        var resetValue = null;
        if (window == window.top) {
            resetValue = "FullScreen";
            var newURI = URI(document.location.href).addQuery("resolution", resolution);
            if (newURI.fragment())
                newURI.addQuery("hash", newURI.fragment()).fragment("");
            document.location = newURI.toString();
        }
        else if (resolution === "FullScreen") {
            resetValue = URI(window.top.document.location.href).query(true)["resolution"];
            var fragment = URI(document.location.href).fragment();
            window.top.document.location = URI(window.top.document.location.href).removeQuery("hash").removeQuery("resolution").fragment(fragment).toString();
        }
        else {
            dxbsDemo.setFrameResolution(resolution);
            var url = URI(window.top.document.location.href).setQuery("resolution", resolution).toString();
            window.top.history.pushState({ resolution: resolution }, resolution, url);
        }
        if (resetValue)
            setTimeout(function() { s.SetValue(resetValue); }, 1000);
    };
    dxbsDemo.setFrameResolution = function(resolution) {
        var demoContainer = $(window.top.document).find(".demoContainer");
        demoContainer.removeClass("Large Medium Small XtraSmall").addClass(resolution);
        dxbsDemo.updateNodesWithResolution(navTreeView.GetRootNode(), resolution);
    };
    dxbsDemo.updateNodesWithResolution = function(parent, resolution) {
        var count = parent.GetNodeCount();
        for(var i = 0; i < count; i++) {
            var node = parent.GetNode(i);
            var navigateUrl = node.GetNavigateUrl();
            node.SetNavigateUrl(URI(navigateUrl).setQuery("resolution", resolution));
            dxbsDemo.updateNodesWithResolution(node, resolution);
        }
    };
    dxbsDemo.onHistoryPopState = function(evt) {
        if(!window || window.top === window) return;
        var resolution = URI(window.top.document.location.href).query(true)["resolution"];
        if(resolution)
            dxbsDemo.setFrameResolution(resolution)
    };

    dxbsDemo.toastTimeoutID = -1;
    dxbsDemo.showToast = function(message, additionalMessage, timeout) {
        $(".demo-toast").remove();
        if(additionalMessage)
            message += "<br><em>" + additionalMessage + "</em>";

        $("<div class=\"toast demo-toast\" role=\"alert\">" +
            "<div class=\"toast-body alert-success d-flex flex-row align-items-center\">" +
            "<span>" + message + "</span>" +
            "<button type=\"button\" class=\"close ml-4 mb-1\" data-dismiss=\"toast\" aria-label=\"Close\"><span aria-hidden=\"true\">×</span></button>" +
            "</div>" +
        "</div>").appendTo("body");
        $(".demo-toast").toast({ delay: timeout || 5000 });
        $(".demo-toast").toast('show');
    };

    var dbCreateTimer = -1,
        dbCreateProgressTimer = -1,
        dbCreateContainer = null,
        dbCreator = {};
    dbCreator.onCreateDbButtonClick = function(s, e) {
        dbCreateContainer = s.GetMainElement().parentNode;
        $(dbCreateContainer).find(".message").text("Creating Database...");
        s.SetVisible(false);
        progressBar.SetVisible(true);

        createDbCallback.PerformCallback("create");
        dbCreateProgressTimer = window.setInterval(function() {
            createDbCallback.PerformCallback("getRecordCount");
        }.bind(dxbsDemo.dbCreator), 1000);
    };
    dbCreator.onCallbackComplete = function(s, e) {
        if(e.parameter == "create") {
            window.clearTimeout(dbCreateTimer);
            if(e.result === 'true') {
                window.clearInterval(dbCreateProgressTimer);
                document.location.reload();
            } else
                dbCreateTimer = window.setTimeout(function() { createDbCallback.PerformCallback("create") }, 1000);
        }
        else if(e.parameter == "getRecordCount") {
            progressBar.SetValue(Math.round(e.result));
        }
    };
    dbCreator.onCallbackError = function(s, e) {
        e.handled = true;
        window.clearInterval(this.progressTimer);
        alert(e.message);
        document.location.reload();
    };
    dxbsDemo.dbCreator = dbCreator;

    var search = {
        searchTimeout: null,
        lastSearch: null,
        selectedItem: null,
        isInCallback: false,

        onSearchBoxGotFocus: function() {
            if(search.listenerTimeout)
                clearTimeout(search.listenerTimeout);
            search.listenerTimeout = setInterval(function() {
                var text = searchEditor.GetValue();
                if(search.lastText !== text) {
                    search.lastText = text;
                    search.doSearch(text);
                }
            }, 100);
        },
        onSearchBoxLostFocus: function() {
            if(search.listenerTimeout)
                clearTimeout(search.listenerTimeout);
            search.listenerTimeout = null;
        },


        doSearch: function(text) {
            search.selectedItem = null;
            if(text && text.length > 2) {
                searchResults.PerformCallback(text);
                search.setContainerVisiblity(true);
            }
            else
                search.setContainerVisiblity(false);
        },
        onSearchPopupBeginCallback: function() {
            search.isInCallback = true;
        },
        onSearchPopupEndCallback: function() {
            search.isInCallback = false;
        },
        setContainerVisiblity: function(visible) {
            if(visible)
                $(searchResults.GetMainElement()).slideDown();
            else
                $(searchResults.GetMainElement()).slideUp();
        }
    };
    dxbsDemo.search = search;

    var eventMonitor = {
        timerId: -1,
        pendingUpdates: [],

        trace: function(sender, e, eventName, frameIndex, encodeHtml) {
            var name = sender.name;
            var lastSeparator = name.lastIndexOf("_");
            if(lastSeparator > -1)
                name = name.substr(lastSeparator + 1);
            var html = eventMonitor.createTraceHtml(name, eventName, e, encodeHtml);

            $(".eventLogPanel")
                .filter(function() {
                    var events = $(this).data("events").split(",");
                    if(events.indexOf(eventName) > -1) {
                        var control = $(this).data("control");
                        return !control || control === name;
                    }
                })
                .each(function() {
                    var $panel = $(this);
                    var $eventCheckBox = $panel.find("[name=" + eventName + "]");
                    if($eventCheckBox.is(":checked")) {
                        eventMonitor.pendingUpdates.unshift(html);
                        if(eventMonitor.timerId < 0) {
                            eventMonitor.timerId = window.setTimeout(function() {
                                eventMonitor.Update($panel, frameIndex);
                            }, 0);
                        }
                    }
                });
        },

        createTraceHtml: function(name, eventName, e, encodeHtml) {
            var builder = ["<div class=\"alert alert-info\" style=\"display: none\">"];
            eventMonitor.buildTraceRowHtml(builder, "Sender", name, 100);
            eventMonitor.buildTraceRowHtml(builder, "EventType", eventName.replace(/_/g, " "));
            var count = 0;
            for(var child in e) {
                if(typeof e[child] == "function") continue;
                var childValue = e[child];
                if(typeof e[child] == "object") {
                    var objName = e[child] ? (e[child].name || e[child].NAME) : "";
                    if(e[child] && (e[child].text && typeof e[child].text != "function"))
                        childValue = "[text: '" + e[child].text + "']";
                    if(e[child] && e[child].tagName)
                        childValue = "[object HTMLElement]";
                    else if(e[child] && e[child] instanceof jQuery)
                        childValue = "[object jQuery]";
                    else if(e[child] && e[child] instanceof jQuery.Event)
                        childValue = "[object jQuery.Event]";
                    if(objName)
                        childValue = "[name: '" + objName + "']";
                    if(e[child] && e[child].getOptions) {
                        var strOptions = [];
                        var options = e[child].getOptions();
                        if(objName)
                            strOptions.push("name: '" + objName + "'");
                        if(options.type)
                            strOptions.push("type: '" + options.type + "'");
                        if(options.symbol)
                            strOptions.push("symbol: '" + options.symbol + "'");
                        childValue = "[" + strOptions.join(", ") + "]";
                    }
                }
                if(encodeHtml)
                    childValue = eventMonitor.escapeHtml(childValue);
                eventMonitor.buildTraceRowHtml(builder, count ? "" : "Arguments", child + " = " + childValue);
                count++;
            }
            builder.push("</div>");
            return builder.join("");
        },

        buildTraceRowHtml: function(builder, name, text, width) {
            builder.push("<div><span");
            if(width)
                builder.push(" style='width: ", width, "px'");
            builder.push(">");
            if(name)
                builder.push("<b>", name, ":</b>");
            builder.push("</span><span>", text, "</span></div>");
        },

        getLogElement: function($panel) {
            return $panel.find(".card-body");
        },

        Update: function($panel, frameIndex) {
            var self = eventMonitor;
            var $element = self.getLogElement($panel);

            if($.isNumeric(frameIndex))
                $element = $($element.get(frameIndex));

            $element.html(self.pendingUpdates.join("") + $element.html());
            $element.children(".alert").slideDown("fast", function() {
                $(this).css("height", "").css("padding", "").css("margin", "");
            });
            self.timerId = -1;
            self.pendingUpdates = [];
        },
        init: function() {
            $(".eventLogPanel").find(".clearbtn").on("click", function() {
                $(this).parent().find(".card-body").html("");
            });
        },

        escapeHtml: function(str) {
            return str.replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/'/g, '&#39;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
        }
    };
    dxbsDemo.eventMonitor = eventMonitor;

    var codeEditor = {
        view: null,
        codeSampleElement: null,

        init: function() {
            var host = $(".code-sample-panel .code-editor")[0];
            if(host && window.CodeMirror && typeof CodeMirror.createEditor === "function") {
                this.view = CodeMirror.createEditor(host, {
                    placeholder: "Type code in this editor or select a predefined code sample from the list.",
                    doc: ""
                });

                $(".code-sample-panel").find(".runcodebtn").on("click", function() {
                    try {
                        codeEditor.clearErrorWidgets();
                        // eslint-disable-next-line no-new-func, no-eval -- Interactive demo code runner, intentional dynamic evaluation.
                        (new Function("", "eval(" + codeEditor.getCurrentCode() + ")")).call();
                    }
                    catch(e) {
                        codeEditor.setErrorWidgetText(e.toString());
                    }
                });

                this.correctSize();
            }
        },

        correctSize: function() {
            if(this.view) {
                $(".code-sample-panel .code-editor")
                    .height($(".code-sample-panel .list-group").outerHeight());
            }
        },

        applyCodeSample: function(codeSampleElement, codeSnippet) {
            if(codeSampleElement) {
                if(this.codeSampleElement)
                    $(this.codeSampleElement).removeClass("active");
                $(codeSampleElement).addClass("active");
                this.codeSampleElement = codeSampleElement;
            }
            this.setCodeSnippet(codeSnippet);
        },

        setFocus: function(pos) {
            if(!this.view) return;

            if(pos) {
                var offset = this._posToOffset(pos);
                this.view.dispatch({
                    selection: { anchor: offset },
                    scrollIntoView: true
                });
            }
            this.view.focus();
        },

        setCodeSnippet: function(codeSnippet) {
            if(!this.view) return;

            this.clearErrorWidgets();

            var text = codeSnippet || "";
            this.view.dispatch({
                changes: { from: 0, to: this.view.state.doc.length, insert: text }
            });

            this.setFocus({ line: this.view.state.doc.lines - 1, ch: 0 });
        },

        getCurrentCode: function() {
            return this.view ? this.view.state.doc.toString() : "";
        },

        setErrorWidgetText: function(message) {
            if(!this.view) return;

            if(CodeMirror.setErrorEffect) {
                this.view.dispatch({ effects: CodeMirror.setErrorEffect.of(message) });
                this.setFocus();
                return;
            }
        },

        clearErrorWidgets: function() {
            if(!this.view) return;

            if(CodeMirror.clearErrorEffect) {
                this.view.dispatch({ effects: CodeMirror.clearErrorEffect.of(null) });
            }
        },

        expandCode: function(element) {
            element.parentNode.outerHTML = element.nextSibling.innerHTML;
        },

        _posToOffset: function(pos) {
            var lineNumber1Based = Math.max(1, (pos.line | 0) + 1);
            var line = this.view.state.doc.line(lineNumber1Based);
            var ch = Math.max(0, pos.ch | 0);
            return Math.min(line.from + ch, line.to);
        }
    };
    dxbsDemo.codeEditor = codeEditor;

    $(window).on("load", function() {
        eventMonitor.init();
        codeEditor.init();
    });

    var uploadedFilesContainer = {
        uploadControl: null,
        addFile: function(sender, fileName, fileUrl, fileSize) {
            var self = uploadedFilesContainer;
            if(!sender || sender != self.uploadControl) {
                self.clear();
                self.getMainElement().hide();
                self.getMainElement().insertAfter(sender.GetMainElement());
            }
            if(self.getMainElement().is(":hidden"))
                self.getMainElement().show("slow");
            self.uploadControl = sender;
            var html = self.buildHtml(fileName, fileUrl, fileSize);
            self.update(html);
        },

        buildHtml: function(fileName, fileUrl, fileSize) {
            var html = ["<div><span class=\"fileName\"><a href=\""];
            html.push(fileUrl);
            html.push("\" class=\"alert-link\">");
            html.push(fileName);
            html.push("</a></span><span class=\"fileSize\">");
            html.push(fileSize);
            html.push("</span></div>");
            return html.join("");
        },

        getMainElement: function() {
            return $(".uploadFileContainer");
        },

        getInnerElement: function() {
            return $(".uploadFileContainer .panel-body, .uploadFileContainer .card-body");
        },

        update: function(html) {
            var self = uploadedFilesContainer;
            var $element = self.getInnerElement();
            $element.html($element.html() + html);
        },

        clear: function() {
            var $element = uploadedFilesContainer.getInnerElement();
            $element.html("");
        },

        hide: function() {
            uploadedFilesContainer.clear();
            var $element = uploadedFilesContainer.getMainElement();
            $element.hide();
        }
    };
    dxbsDemo.uploadedFilesContainer = uploadedFilesContainer;

    var iFrameViewer = {
        onLoad: function(evt) {
            var $iframe = $(evt.target);
            $iframe.parent().find(".demo-load-panel").hide();
            $iframe.removeClass("loading");
        },
        changeOrientation: function(srcElement, isHorizontal) {
            var $container = $(srcElement).parents(".demo-device-container");
            var $iFrame = $container.find("iframe.demo-frame");
            var $hBtn = $container.find("button.horizontal");
            var $vBtn = $container.find("button.vertical");
            if(isHorizontal){
                $hBtn.addClass("active");
                $vBtn.removeClass("active");
                $container.addClass("horizontal");
            }
            else{
                $hBtn.removeClass("active");
                $vBtn.addClass("active");
                $container.removeClass("horizontal");
            }
        }
    };
    dxbsDemo.iFrameViewer = iFrameViewer;

    $(window).on("load", function() {
        initScrollPlugin();
        initNavButtons();
        initHistoryApi();
        initExamplesCode();
        initScrollSpy();
        initQrCode();
        initTransitionEndListener();
    });
    function initTransitionEndListener() {
        var $sidebar= $("#sidebar");
        $sidebar.on("transitionend", function (e) {
            if (e.target === $sidebar[0]) {
                ASPx.GetControlCollection().AdjustControls();
            }
        });
    }
    function hidePanels() {
        $(document.body).removeClass("show-nav");
        $(document.body).removeClass("show-settings");
    }

    function setTheme(theme) {
        hidePanels();
        $(window.top.document.body).fadeOut(200, function() {
            var $themeLink = $("#themeLink");
            var path = "../Content/";
            if(theme.toLowerCase() !== DEFAULT_THEME.toLowerCase())
                path += theme + "/";
            var bootstrapCssFilePath = path + "bootstrap.min.css";

            $themeLink.attr("href", bootstrapCssFilePath);

            var $iframeViewer = $(".demo-frame");
            var $iframeViewerLink = $("#themeLink", $iframeViewer.contents());
            $iframeViewerLink.attr("href", bootstrapCssFilePath);

            changeThemeClass(window, removeThemeClass, theme);
            if(window.top.document != document)
                changeThemeClass(window.top, removeThemeClass, theme);
            $(window.top.document.body).fadeIn(300, function() {
                updateControlsDefaultStyles(window);
                dxbsDemo.codeEditor.correctSize();
                adjustControlsInWindow(window);
                $iframeViewer.each(function(i, e) {
                    changeThemeClass(e.contentWindow, removeThemeClass, theme);
                    updateControlsDefaultStyles(e.contentWindow);
                    adjustControlsInWindow(e.contentWindow);
                });
            });
        });
        ASPxClientUtils.SetCookie(THEME_COOKIE_KEY, theme);
    }
    function updateControlsDefaultStyles(windowRef) {
        windowRef.BootstrapClientUtils.UpdateDefaultStyles();
    }
    function adjustControlsInWindow(windowRef) {
        windowRef.ASPxClientControl.AdjustControls(windowRef.document.body);
    }
    function changeThemeClass(windowRef, removeThemeClass, theme) {
        var bodyElement = windowRef.document.body;
        $(bodyElement).removeClass(removeThemeClass);
        $(bodyElement).addClass("theme-" + theme.toLowerCase().replace("/", "-"));
    }
    function removeThemeClass(index, className) {
        return (className.match(/(^|\s)theme-\S+/g) || []).join(' ');
    }

    function initScrollPlugin() {
        var $activeNode = $("#navTreeView .active");
        if(!$activeNode.is(":mcsInSight"))
            $("#sidebar > .sidebar-body").mCustomScrollbar("scrollTo", $activeNode, {
                scrollInertia: 0
            });
    }

    function initNavButtons() {
        var $sidebar = $("#sidebar");
        $("#collapse-button").click(function() {
            if($(window).width() >= MIDDLE_SIZE) {
                $(document.body).toggleClass("collapse-nav");
                if(!$(document.body).hasClass("collapse-nav"))
                    ASPxClientUtils.DeleteCookie("collapse-nav");
                else
                    ASPxClientUtils.SetCookie("collapse-nav", "true");
            }
            else
                $(document.body).toggleClass("show-nav");
        });

        $("#settingsButton").click(function() {
            $(document.body).removeClass("show-nav");
            $(document.body).toggleClass("show-settings");
        });

        $(window).resize(hidePanels);

        $("#subMenu a[href]").click(function() {
            var $a = $(this);
            $('html, body').animate({
                scrollTop: $($a.attr('href')).offset().top - 80
            }, 300);
        });
    }

    function initHistoryApi() {
        if(window.top !== window)
            ASPxClientUtils.AttachEventToElement(window.top, 'popstate', dxbsDemo.onHistoryPopState);
    }

    function initExamplesCode() {
        $(".code").each(function() {
            $code = $(this);
            var $buttons = $code.find("a[data-code]");
            var $pres = $code.find("code[data-code]");
            $buttons.each(function() {
                var codeType = $(this).attr("data-code");
                $(this).click(function() {
                    $buttons.each(function() {
                        $(this).toggleClass("active", $(this).attr("data-code") === codeType);
                    });
                    $pres.each(function() {
                        $(this).toggleClass("d-none", $(this).attr("data-code") !== codeType);
                    });
                });
            });
            new ClipboardJS($code.find(".nav-copy").get(0), {
                text: function() {
                    return $pres.filter(function() { return !$(this).hasClass("d-none") }).text();
                }
            });
        });
    }

    function initScrollSpy() {
        var targetSelectorExpr = "#subMenu";
        if ($(targetSelectorExpr).length)
            new bootstrap.ScrollSpy(document.body, { target: targetSelectorExpr, offset: 90 });
    }

    function initQrCode() {
        var link = URI(document.location.href)
            .removeQuery("resolution")
            .removeQuery("frame")
            .toString();
        $("#qrLink")
            .qrcode({
                width: 128,
                height: 128,
                text: link
            });
    }
})(jQuery, window.dxbsDemo || (window.dxbsDemo = {}));