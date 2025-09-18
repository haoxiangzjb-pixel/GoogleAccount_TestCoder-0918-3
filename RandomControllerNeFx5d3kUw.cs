using Microsoft.AspNetCore.Mvc;
using System.Collections.Generic;
using System.Linq;

namespace MyWebApi.Controllers
{
    [ApiController]
    [Route("api/[controller]")]
    public class RandomControllerNeFx5d3kUw : ControllerBase
    {
        private static List<string> items = new List<string>
        {
            "Item 1",
            "Item 2",
            "Item 3"
        };

        // GET: api/RandomControllerNeFx5d3kUw
        [HttpGet]
        public ActionResult<IEnumerable<string>> Get()
        {
            return Ok(items);
        }

        // GET: api/RandomControllerNeFx5d3kUw/5
        [HttpGet("{id}")]
        public ActionResult<string> Get(int id)
        {
            if (id < 0 || id >= items.Count)
            {
                return NotFound();
            }
            return Ok(items[id]);
        }

        // POST: api/RandomControllerNeFx5d3kUw
        [HttpPost]
        public ActionResult<string> Post([FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            items.Add(value);
            return CreatedAtAction(nameof(Get), new { id = items.Count - 1 }, value);
        }

        // PUT: api/RandomControllerNeFx5d3kUw/5
        [HttpPut("{id}")]
        public IActionResult Put(int id, [FromBody] string value)
        {
            if (string.IsNullOrEmpty(value))
            {
                return BadRequest("Value cannot be null or empty");
            }

            if (id < 0 || id >= items.Count)
            {
                return NotFound();
            }

            items[id] = value;
            return NoContent();
        }

        // DELETE: api/RandomControllerNeFx5d3kUw/5
        [HttpDelete("{id}")]
        public IActionResult Delete(int id)
        {
            if (id < 0 || id >= items.Count)
            {
                return NotFound();
            }

            items.RemoveAt(id);
            return NoContent();
        }
    }
}