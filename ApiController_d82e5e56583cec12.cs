using Microsoft.AspNetCore.Mvc;

namespace WebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class ApiController_d82e5e56583cec12 : ControllerBase
    {
        private readonly ILogger<ApiController_d82e5e56583cec12> _logger;

        public ApiController_d82e5e56583cec12(ILogger<ApiController_d82e5e56583cec12> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var result = new { 
                message = "Hello from the random API controller!",
                id = Guid.NewGuid().ToString(),
                timestamp = DateTime.UtcNow 
            };
            return Ok(result);
        }

        [HttpGet("{id}")]
        public IActionResult Get(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }
            
            var result = new { 
                id = id, 
                name = $"Item {id}",
                description = "This is a randomly generated item",
                created = DateTime.UtcNow 
            };
            return Ok(result);
        }

        [HttpPost]
        public IActionResult Post([FromBody] InputModel model)
        {
            if (model == null)
            {
                return BadRequest("Model cannot be null");
            }

            var createdModel = new OutputModel
            {
                Id = new Random().Next(1, 10000),
                Name = model.Name,
                Description = model.Description,
                CreatedAt = DateTime.UtcNow
            };
            
            _logger.LogInformation($"Created new item with ID: {createdModel.Id}");
            
            return CreatedAtAction(nameof(Get), new { id = createdModel.Id }, createdModel);
        }

        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] InputModel model)
        {
            if (model == null || id <= 0)
            {
                return BadRequest("Invalid input");
            }

            _logger.LogInformation($"Updated item with ID: {id}");
            
            return NoContent();
        }

        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id <= 0)
            {
                return BadRequest("ID must be a positive integer");
            }

            _logger.LogInformation($"Deleted item with ID: {id}");
            
            return NoContent();
        }
    }

    public class InputModel
    {
        public string? Name { get; set; }
        public string? Description { get; set; }
    }

    public class OutputModel
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public string? Description { get; set; }
        public DateTime CreatedAt { get; set; }
    }
}