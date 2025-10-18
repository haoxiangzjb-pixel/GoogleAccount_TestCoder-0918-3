using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomController : ControllerBase
    {
        private readonly ILogger<RandomController> _logger;

        public RandomController(ILogger<RandomController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomValue = new { 
                Id = new Random().Next(1, 100), 
                Name = "Random Item",
                Timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object value)
        {
            _logger.LogInformation("POST endpoint called with value: {@Value}", value);
            return Ok(new { message = "Data received successfully", timestamp = DateTime.UtcNow });
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object value)
        {
            _logger.LogInformation("PUT endpoint called for ID: {Id} with value: {@Value}", id, value);
            return Ok(new { message = $"Data updated for ID {id}", id = id });
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            _logger.LogInformation("DELETE endpoint called for ID: {Id}", id);
            return Ok(new { message = $"Data with ID {id} has been deleted", id = id });
        }
    }
}