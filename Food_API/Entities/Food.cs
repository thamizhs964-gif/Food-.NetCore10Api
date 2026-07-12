using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Food_API.Entities
{
    public class Food
    {
        [Table("FoodMaster")]
        public class FoodMaster
        {
            [Key]
            public int FoodId { get; set; }

            [Required]
            [StringLength(20)]
            public string FoodCode { get; set; }

            [Required]
            [StringLength(100)]
            public string FoodName { get; set; }

            [Required]
            [StringLength(50)]
            public string Category { get; set; }

            [StringLength(250)]
            public string? Description { get; set; }

            [Column(TypeName = "decimal(18,2)")]
            public decimal Price { get; set; }

            public int Quantity { get; set; }

            [Required]
            [StringLength(20)]
            public string UOM { get; set; }

            public bool IsAvailable { get; set; }

            public bool IsActive { get; set; }

            [StringLength(100)]
            public string? CreatedBy { get; set; }

            public DateTime? CreatedDate { get; set; }

            [StringLength(100)]
            public string? UpdatedBy { get; set; }

            public DateTime? UpdatedDate { get; set; }
        }
    }
}

