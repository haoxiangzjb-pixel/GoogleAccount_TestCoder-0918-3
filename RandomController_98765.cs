using Microsoft.AspNetCore.Mvc;

namespace WebApplication1.Controllers
{
    [ApiController]
    [Route("[controller]")]
    public class RandomController_98765 : ControllerBase
    {
        private static readonly string[] Summaries = new[]
        {
            "Freezing", "Bracing", "Chilly", "Cool", "Mild", "Warm", "Balmy", "Hot", "Sweltering", "Scorching"
        };

        private readonly ILogger<RandomController_98765> _logger;

        public RandomController_98765(ILogger<RandomController_98765> logger)
        {
            _logger = logger;
        }

        [HttpGet(Name = "GetRandomItem")]
        public string Get()
        {
            return Summaries[Random.Shared.Next(Summaries.Length)];
        }
    }
}