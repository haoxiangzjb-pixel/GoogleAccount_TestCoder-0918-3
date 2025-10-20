using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class Controller_5689ae3146fc5c4b : ControllerBase
    {
        private readonly ILogger<Controller_5689ae3146fc5c4b> _logger;

        public Controller_5689ae3146fc5c4b(ILogger<Controller_5689ae3146fc5c4b> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var randomData = new
            {
                Id = Guid.NewGuid(),
                Name = "Random Item",
                Timestamp = DateTime.UtcNow
            };
            
            return Ok(randomData);
        }

        [HttpGet("{id}")]
        public IActionResult Get(Guid id)
        {
            if (id == Guid.Empty)
            {
                return BadRequest("ID cannot be empty");
            }

            var randomData = new
            {
                Id = id,
                Name = $"Random Item {id}",
                Value = new Random().NextDouble() * 100
            };

            return Ok(randomData);
        }

        [HttpPost]
        public IActionResult Post([FromBody] RandomItem item)
        {
            if (item == null)
            {
                return BadRequest("Item cannot be null");
            }

            item.Id = Guid.NewGuid(); // Assign a random GUID
            
            return CreatedAtAction(nameof(Get), new { id = item.Id }, item);
        }

        [HttpPut("{id}")]
        public IActionResult Put(Guid id, [FromBody] RandomItem item)
        {
            if (item == null || id != item.Id)
            {
                return BadRequest("Invalid item data");
            }

            // In a real application, you would update the item in a database
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(Guid id)
        {
            // In a real application, you would delete the item from a database
            return NoContent();
        }
    }

    public class RandomItem
    {
        public Guid Id { get; set; } = Guid.NewGuid();
        public string? Name { get; set; }
        public double Value { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.UtcNow;
    }
}