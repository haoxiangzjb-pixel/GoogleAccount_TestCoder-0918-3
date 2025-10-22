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
                id = new Random().Next(1, 100), 
                name = "Random Item",
                timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            var randomValue = new { 
                id = id, 
                name = $"Random Item {id}",
                value = new Random().NextDouble() * 100,
                timestamp = DateTime.UtcNow 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            _logger.LogInformation("POST endpoint called with data: {@Data}", data);
            
            // Simulate creating a new item with a random ID
            var result = new { 
                id = new Random().Next(1, 1000), 
                message = "Item created successfully",
                timestamp = DateTime.UtcNow 
            };
            return CreatedAtAction(nameof(Get), new { id = result.id }, result);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] object data)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            _logger.LogInformation("PUT endpoint called for ID {Id} with data: {@Data}", id, data);
            
            var result = new { 
                id = id, 
                message = "Item updated successfully",
                timestamp = DateTime.UtcNow 
            };
            return Ok(result);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive number");
            }

            _logger.LogInformation("DELETE endpoint called for ID {Id}", id);
            
            return NoContent();
        }
    }
}