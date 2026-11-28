using System;
using AspNetCoreDemos.DemoShell;
using DevExpress.AspNetCore;
using DevExpress.Web.Office;
using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Http;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;

namespace AspNetCoreDemos.Spreadsheet {
    public class Startup {
         public Startup(IConfiguration configuration, IWebHostEnvironment env) {
            Configuration = configuration;
            Env = env;
        }

        public IConfiguration Configuration { get; }
        public IWebHostEnvironment Env { get; }

        public void ConfigureServices(IServiceCollection services) {
            services.AddSession();

            services
                .AddControllersWithViews()
                .AddJsonOptions(options =>
                    options.JsonSerializerOptions.PropertyNamingPolicy = null);

            services.AddSingleton<IHttpContextAccessor, HttpContextAccessor>();

            services.AddDevExpressControls(options => {
                options.AddSpreadsheet(
                    spreadsheetOptions => {
                        spreadsheetOptions
                            .AddHibernation( hibernationOptions => {
                                hibernationOptions.StoragePath = System.IO.Path.Combine(Env.ContentRootPath, "App_Data", "HibernationStorage");
                                hibernationOptions.Timeout = TimeSpan.FromMinutes(20);
                                hibernationOptions.DocumentsDisposeTimeout = TimeSpan.FromDays(1);
                                hibernationOptions.AllDocumentsOnApplicationEnd = true;
                            })
                            .AddAutoSaving(
                                (IDocumentInfo documentInfo, DocumentSavingEventArgs e) => {
                                    e.Handled = true;
                                }
                            );
                    }
                );
            });

#if DEBUG
            services.AddScoped<DemoMenuMeta>();
#else
            services.AddSingleton<DemoMenuMeta>();
#endif

        }

        public void Configure(IApplicationBuilder app, IWebHostEnvironment env) {
            if(env.IsDevelopment()) {
                app.UseDeveloperExceptionPage();
            }

            app.UseStaticFiles();
            app.UseSession();
            app.UseRouting();
            app.UseEndpoints(endpoints => {
                endpoints.MapControllerRoute(
                    name: "default",
                    pattern: "{controller}/{action=Index}/{id?}",
                    defaults: new { controller = "Default", action = "Index" });
            });

            DemoUtils.SIMULATOR_NO_BORDER = true;
            DemoUtils.PRODUCT_CSS_BUNDLE_NAME = "spreadsheet";
        }
    }
}
