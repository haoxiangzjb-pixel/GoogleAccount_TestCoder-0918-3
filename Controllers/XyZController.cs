using Microsoft.AspNetCore.Mvc;

namespace WebAPI.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class XyZController : ControllerBase
    {
        private readonly ILogger<XyZController> _logger;

        public XyZController(ILogger<XyZController> logger)
        {
            _logger = logger;
        }

        [HttpGet]
        public IActionResult Get()
        {
            var result = new
            {
                Controller = "XyZ",
                Message = "This is a randomly named controller",
                Time = DateTime.UtcNow.ToString("yyyy-MM-dd HH:mm:ss"),
                RandomValue = new Random().Next(1000, 9999)
            };
            
            return Ok(result);
        }

        [HttpGet("{id}")]
        public IActionResult GetById(int id)
        {
            if (id <= 0)
            {
                return BadRequest(new { Error = "Invalid ID provided" });
            }

            var item = new
            {
                Id = id,
                Name = $"RandomItem-{id}",
                Value = $"Value for random item {id}"
            };

            return Ok(item);
        }

        [HttpPost]
        public IActionResult Post([FromBody] object data)
        {
            var result = new
            {
                Status = "Received",
                OriginalData = data,
                ProcessedAt = DateTime.UtcNow,
                RandomId = new Random().Next(1, 1000)
            };

            return Ok(result);
        }
    }
}