using System;
using System.ClientModel;
using System.IO;
using System.Text.Json;

using OpenAI;

using Microsoft.AspNetCore.Builder;
using Microsoft.AspNetCore.Hosting;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Routing;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using Microsoft.Extensions.Hosting;
using Microsoft.Extensions.Options;

using AspNetCoreDemos.DemoShell;

using DevExtreme.NETCore.Demos.Configuration;
using DevExtreme.NETCore.Demos.DataProviders;
using DevExtreme.NETCore.Demos.Hubs;
using DevExtreme.NETCore.Demos.Models.FileManagement;
using DevExtreme.NETCore.Demos.Models.Northwind;
using DevExtreme.NETCore.Demos.Models.SignalR;
using DevExtreme.NETCore.Demos.Models.SignalRTickData;
using DevExtreme.NETCore.Demos.Services;

namespace DevExtreme.NETCore.Demos {
    public class Program {
        public static void Main(string[] args) {
            var builder = WebApplication.CreateBuilder(args);
#if DAILY
            builder.Configuration.AddJsonFile("appsettings.Daily.json");
#endif
#if PUBLISH
            builder.Configuration.AddJsonFile("appsettings.Publish.json");
#endif

            // Add services to the container.
            builder.Services
                .AddMvc()
                .AddJsonOptions(options => options.JsonSerializerOptions.PropertyNamingPolicy = null);

            builder.Services.Configure<RouteOptions>(options => options.AppendTrailingSlash = true);

            builder.Services
                .AddMemoryCache()
                .AddSession(s => {
                    ConfigureCookie(s.Cookie, "DevExtreme.NETCore.Demos", builder.Environment);
                });

            builder.Services
                .AddOptions<AzureOpenAIOptions>()
                .Bind(builder.Configuration.GetSection(AzureOpenAIOptions.SectionName))
                .ValidateOnStart();

            builder.Services.AddSingleton(sp => {
                var opts = sp.GetRequiredService<IOptions<AzureOpenAIOptions>>().Value;
                var azureOpenAIV1Endpoint = new Uri($"{opts.Endpoint.TrimEnd('/')}/openai/v1");
                return new OpenAIClient(
                    new ApiKeyCredential(opts.ApiKey),
                    new OpenAIClientOptions() { Endpoint = azureOpenAIV1Endpoint }
                );
            });

            builder.Services.AddSingleton<SmartFilterProvider>();

            builder.Services.AddHostedService<EmbeddingsInitializerService>();

            builder.Services.AddSingleton<IHttpContextAccessor, HttpContextAccessor>();

            builder.Services.AddDbContext<NorthwindContext>(ConfigureNorthwindContext);

            builder.Services.AddDbContext<FileManagementDbContext>(ConfigureFileManagementContext);
            builder.Services.AddTransient<DbFileProvider>();

            builder.Services.AddCors(options => options.AddPolicy("CorsPolicy", corsBuilder => {
                corsBuilder
                    .AllowAnyMethod()
                    .AllowAnyHeader()
                    .AllowCredentials()
                    .SetIsOriginAllowed(_ => true);
            }));

            builder.Services.AddSignalR()
                .AddJsonProtocol(options => options.PayloadSerializerOptions.PropertyNamingPolicy = JsonNamingPolicy.CamelCase);
            builder.Services.AddScoped<LiveUpdateSignalRHub>();
            builder.Services.AddScoped<StockTickDataHub>();
            builder.Services.AddScoped<DataGridCollaborativeEditingHub>();
            builder.Services.AddScoped<SchedulerSignalRHub>();
            builder.Services.AddSingleton<StockTicker>();
            builder.Services.AddSingleton<TickDataService>();

            builder.Services.AddAntiforgery(options => {
                options.SuppressXFrameOptionsHeader = true;
                ConfigureCookie(options.Cookie, null, builder.Environment);
            });

#if DEBUG
            builder.Services.AddScoped<DemoMenuMeta>();
#else
            builder.Services.AddSingleton<DemoMenuMeta>();
#endif

#if DB_LOCALDB
            builder.Services.AddEntityFrameworkSqlServer();
#endif

#if DB_SQLITE
            builder.Services.AddEntityFrameworkSqlite();
#endif

            var app = builder.Build();

            // Configure the HTTP request pipeline.
            if(app.Environment.IsDevelopment()) {
                app.UseDeveloperExceptionPage();
            } else {
                app.UseExceptionHandler("/Home/Error");
            }

            app.UseStaticFiles();
            app.UseRouting();
            app.UseSession();
            app.UseCors("CorsPolicy");

            app.MapControllerRoute(
                name: "Default",
                pattern: "{controller}/{action}/{id?}",
                defaults: new { controller = "Default", action = "Index" }
            );

            app.MapHub<LiveUpdateSignalRHub>("/liveUpdateSignalRHub");
            app.MapHub<StockTickDataHub>("/stockTickDataHub");
            app.MapHub<DataGridCollaborativeEditingHub>("/dataGridCollaborativeEditingHub");
            app.MapHub<SchedulerSignalRHub>("/schedulerSignalRHub");

            Models.SampleData.SampleData.RootPath = app.Environment.WebRootPath;

            app.Run();
        }

        static void ConfigureCookie(CookieBuilder cookie, string name, IWebHostEnvironment environment) {
            if(!string.IsNullOrEmpty(name))
                cookie.Name = name;
            cookie.SameSite = SameSiteMode.Strict;
            cookie.SecurePolicy = environment.IsDevelopment()
                ? CookieSecurePolicy.SameAsRequest
                : CookieSecurePolicy.Always;
        }

        static void ConfigureNorthwindContext(IServiceProvider serviceProvider, DbContextOptionsBuilder options) {
            var env = serviceProvider.GetRequiredService<IWebHostEnvironment>();
#if DB_LOCALDB
            var dbPath = Path.Combine(env.ContentRootPath, "NWind.mdf");
            var connectionString = $@"Data Source=(localdb)\devextreme; AttachDbFileName={dbPath}; Integrated Security=True; MultipleActiveResultSets=True; App=EntityFramework";
            options.UseSqlServer(connectionString);
#endif

#if DB_SQLITE
            var dbPath = Path.Combine(env.ContentRootPath, "nwind.db");
            options.UseSqlite("Data Source=" + dbPath);
#endif
        }

        static void ConfigureFileManagementContext(IServiceProvider serviceProvider, DbContextOptionsBuilder options) {
            var env = serviceProvider.GetRequiredService<IWebHostEnvironment>();
            var dbPath = Path.Combine(env.ContentRootPath, "FileManagement.db");
            options.UseSqlite("Data Source=" + dbPath);
        }
    }
}
