var Site = Site || {};

Site.Switcher = function() {
    var self = this;
    var $iframe = $("#deviceFrame");

    var getParameterByName = function(name) {
        name = name.replace(/[\[]/, "\\[").replace(/[\]]/, "\\]");
        var regex = new RegExp("[\\?&]" + name + "=([^&#]*)"),
            results = regex.exec(location.search);
        return results == null ? "" : decodeURIComponent(results[1].replace(/\+/g, " "));
    };

    var updateQueryString = function(value) {
        function replaceUrlParam(url, paramName, paramValue) {
            var pattern = new RegExp('(' + paramName + '=).*?(&|$)')
            var newUrl = url;
            if(newUrl.indexOf(paramName) == -1) {
                newUrl = newUrl + (newUrl.indexOf('?') > 0 ? '&' : '?') + paramName + '=' + paramValue
            } else {
                newUrl = url.replace(pattern, '$1' + paramValue + '$2');
            }
            return newUrl
        }
        window.history.pushState('deviceMode', value, replaceUrlParam(location.href, "deviceMode", value));
    };

    var getQrCodeLink = function(link) {
        return 'https://chart.googleapis.com/chart?chs=88x88&cht=qr&chld=L|0&chl=' + decodeURI(link);
    };

    var deviceMode = getParameterByName("deviceMode");

    if(!deviceMode) {
        deviceMode = "Desktop";
        updateQueryString(deviceMode);
    }

    deviceMode = deviceMode.toLowerCase();
    var switcherData = [
        {
            title: "Phone",
            props: {
                device: "iPhone5",
                orientation: "p",
                scale: 1
            }
        },
        {
            title: "Tablet",
            props: {
                device: "iPadMini",
                orientation: "l",
                scale: 1
            }
        },
        {
            title: "Desktop",
            props: {
                device: "desktop",
                orientation: "p",
                scale: 1
            }
        }
    ];

    var simulator;
    var switchPlatform = function(theme, props) {
        if(theme === "Tablet") {
            $(".site-content").addClass("tablet");
        } else {
            $(".site-content").removeClass("tablet");
        }

        if(theme === "Desktop") {
            $(document.documentElement).addClass("desktop");
            $('.rotate').hide();
        } else {
            $(document.documentElement).removeClass("desktop");
            $('.rotate').show(true);
        }

        props.returnInstance = true;
        simulator = $iframe.dxSimulator(props);

        if(window.sessionStorage)
            window.sessionStorage.setItem("dxapp-hash", "");
    };

    var currentPlatform = $.grep(switcherData, function(item) {
        return item.title.toLowerCase() === deviceMode.replace("only", "");
    })[0] || switcherData[0];

    switchPlatform(currentPlatform.title, currentPlatform.props);

    var createButton = function(item) {
        function onClick(e) {
            $(".device-button").removeClass("active");
            $(this).addClass("active");

            try {
                trackGAEvent("Simulator", "Change demo device", item.props.device);
            } catch(e) { }

            if(deviceMode != "mobiles") {
                updateQueryString(item.title);
            }

            switchPlatform(item.title, item.props);
        }

        var button = $("<div><span>" + item.title + "</span></div>")
            .addClass("device-button")
            .addClass(item.title.replace(" ", ""))
            .attr("title", item.title)
            .click(onClick);

        if(currentPlatform.title == item.title)
            button.addClass("active");

        $("#deviceSwitcher").append(button);
    };

    var populateSwitcher = function() {
        if(switcherData.length > 1) {
            $.each(switcherData, function(index, item) {
                createButton(item);
            });
        }
    }

    $(".rotate")
        .click(function(e) {
            var orientation = simulator.options("orientation");
            orientation = orientation === "l" ? "p" : "l";
            simulator.options("orientation", orientation);
        });

    if(deviceMode.indexOf("only") == -1)
        populateSwitcher();

    $qrImage = $('.qr-container img');
    $qrLink = $('.qr-container a');

    $iframe.on("load", function() {
        $('a', $iframe.contents()).filter(function() {
            var l = $(this);
            return !(l.parent().hasClass("buy") || l.parent().hasClass("trial"));
        }).attr('target', '_self');
        var currentHref = $iframe[0].contentWindow.location.href;
        var qrCodeLink = getQrCodeLink(currentHref);
        $qrImage.attr('src', qrCodeLink);
        $qrLink.attr('href', currentHref);
    });
};