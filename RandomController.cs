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
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            var randomValue = new { 
                Id = id, 
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() 
            };
            return Ok(randomValue);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomItem item)
        {
            if (item == null)
            {
                return BadRequest("Item cannot be null");
            }

            item.Id = new Random().Next(1, 1000);
            _logger.LogInformation($"Created new random item with ID: {item.Id}");
            
            return CreatedAtAction(nameof(Get), new { id = item.Id }, item);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] RandomItem item)
        {
            if (item == null || id <= 0)
            {
                return BadRequest("Invalid input");
            }

            _logger.LogInformation($"Updated random item with ID: {id}");
            
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            _logger.LogInformation($"Deleted random item with ID: {id}");
            
            return NoContent();
        }
    }

    public class RandomItem
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public double Value { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    }
}