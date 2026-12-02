<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Factories\HasFactory;
use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Relations\BelongsTo;

class Rental extends Model
{
    use HasFactory;

    public const STATUS_ESCROW_HELD = 'escrow_held';
    public const STATUS_REFUNDED = 'refunded';
    public const STATUS_PENALTY_DEDUCTED = 'penalty_deducted';

    /**
     * @var list<string>
     */
    protected $fillable = [
        'invoice_number',
        'customer_id',
        'product_id',
        'start_date',
        'end_date',
        'duration_days',
        'payment_method',
        'rental_fee',
        'deposit_amount',
        'penalty_fee',
        'total_received',
        'financial_status',
        'order_status',
        'notes',
        'paid_at',
        'returned_at',
    ];

    /**
     * @return array<string, string>
     */
    protected function casts(): array
    {
        return [
            'start_date' => 'date',
            'end_date' => 'date',
            'duration_days' => 'integer',
            'rental_fee' => 'integer',
            'deposit_amount' => 'integer',
            'penalty_fee' => 'integer',
            'total_received' => 'integer',
            'paid_at' => 'datetime',
            'returned_at' => 'datetime',
        ];
    }

    /**
     * Get the customer who placed this rental.
     */
    public function customer(): BelongsTo
    {
        return $this->belongsTo(Customer::class);
    }

    /**
     * Get the rented product.
     */
    public function product(): BelongsTo
    {
        return $this->belongsTo(Product::class);
    }

    /**
     * Format an integer Rupiah amount.
     */
    public static function formatRupiah(int $amount): string
    {
        return number_format($amount, 0, ',', '.');
    }

    /**
     * Get the Indonesian status label for the financial status badge.
     */
    public function getFinancialStatusLabelAttribute(): string
    {
        return match ($this->financial_status) {
            self::STATUS_ESCROW_HELD => 'Sewa Masuk • Deposit Ditahan',
            self::STATUS_REFUNDED => 'Selesai • Deposit Direfund',
            self::STATUS_PENALTY_DEDUCTED => 'Selesai • Potong Denda',
            default => 'Menunggu Verifikasi',
        };
    }
}
