using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.DependencyInjection;
using YemenBooking.Infrastructure.DependencyInjection;

namespace YemenBooking.Tests;

internal static class TestDatabase
{
    public static string ConnectionString =>
        Environment.GetEnvironmentVariable("HGGZK_TEST_DATABASE") ??
        throw new InvalidOperationException("Set HGGZK_TEST_DATABASE to a disposable PostgreSQL database.");

    public static void AddSearchServices(IServiceCollection services)
    {
        var configuration = new ConfigurationBuilder().Build();
        services.AddSingleton<IConfiguration>(configuration);
        services.AddInfrastructure(configuration);
    }
}
