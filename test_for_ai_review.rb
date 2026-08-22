# frozen_string_literal: false

class OrderProcessor
  TAX_RATE = 0.1

  def initialize(user, items)
    @user = user
    @items = items
  end

  # Lỗi cơ bản: Style, lặp code dài dòng và dùng 'return' thừa thãi
  def calculate_total
    total = 0
    @items.each do |item|
      price = item[:price]
      quantity = item[:quantity]
      total += price * quantity
    end
    
    if total < 50
      total = total + 10
    end
    
    return total
  end

  # Lỗi trung bình: 
  # 1. Dùng biến instance @total chưa từng được khởi tạo ở đây (dễ gây ra nil error).
  # 2. Lỗ hổng bảo mật chuỗi (String interpolation trực tiếp vào câu lệnh database - SQL Injection style).
  def apply_discount(code)
    discount = Database.query("SELECT * FROM discounts WHERE code = '#{code}'")
    
    if discount
      @total = @total - discount[:amount]
    end
  end

  # Lỗi trung bình: Bắt exception quá rộng (StandardError) và nuốt lỗi âm thầm (Silent failure)
  def send_email
    begin
      EmailService.send(@user.email, "Your order is processed")
    rescue => e
      puts e.message
    end
  end
end
