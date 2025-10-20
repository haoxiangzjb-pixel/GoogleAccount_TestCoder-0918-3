using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class SampleDataController : ControllerBase
    {
        private readonly ILogger<SampleDataController> _logger;

        public SampleDataController(ILogger<SampleDataController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var sampleData = new[]
            {
                new { Id = 1, Name = "Sample Item 1", Value = 100 },
                new { Id = 2, Name = "Sample Item 2", Value = 200 },
                new { Id = 3, Name = "Sample Item 3", Value = 300 }
            };

            return Ok(sampleData);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            var item = new { Id = id, Name = $"Sample Item {id}", Value = id * 100 };
            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] dynamic data)
        {
            // Implementation for creating a new item
            var response = new { Id = 4, Message = "Item created successfully", Data = data };
            return CreatedAtAction(nameof(Get), new { id = 4 }, response);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] dynamic data)
        {
            // Implementation for updating an existing item
            var response = new { Id = id, Message = "Item updated successfully", Data = data };
            return Ok(response);
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            // Implementation for deleting an item
            return NoContent();
        }
    }
}