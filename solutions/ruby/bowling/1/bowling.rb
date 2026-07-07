# Role Version
class Game
  class BowlingError < StandardError; end

  def initialize
    @rolls = []
  end

  def roll(pins)
    raise BowlingError unless pins.between?(0, 10)
    raise BowlingError if complete?

    candidate = @rolls + [pins]
    raise BowlingError unless valid_rolls?(candidate)

    @rolls = candidate
  end

  def score
    raise BowlingError unless complete?

    total = 0
    roll_index = 0

    10.times do
      if strike?(roll_index)
        total += 10 + @rolls[roll_index + 1] + @rolls[roll_index + 2]
        roll_index += 1
      elsif spare?(roll_index)
        total += 10 + @rolls[roll_index + 2]
        roll_index += 2
      else
        total += @rolls[roll_index] + @rolls[roll_index + 1]
        roll_index += 2
      end
    end

    total
  end

  private

  def strike?(index)
    @rolls[index] == 10
  end

  def spare?(index)
    @rolls[index] + @rolls[index + 1] == 10
  end

  def complete?
    frame = 1
    index = 0

    while frame <= 10
      return false if @rolls[index].nil?

      if frame < 10
        index += @rolls[index] == 10 ? 1 : 2
      else
        first = @rolls[index]
        second = @rolls[index + 1]

        return false if second.nil?
        return !@rolls[index + 2].nil? if first == 10 || first + second == 10

        return true
      end

      frame += 1
    end

    false
  end

  def valid_rolls?(rolls)
    frame = 1
    index = 0

    while frame <= 10 && index < rolls.length
      first = rolls[index]

      if frame < 10
        if first == 10
          index += 1
        else
          second = rolls[index + 1]
          return false if second && first + second > 10

          index += 2
        end
      else
        return valid_tenth_frame?(rolls[index..])
      end

      frame += 1
    end

    true
  end

  def valid_tenth_frame?(rolls)
    return true if rolls.length < 2

    first, second, third = rolls

    return false if rolls.length > 3
    return false if first != 10 && first + second > 10

    if rolls.length == 3
      return false if first != 10 && first + second != 10
      return false if first == 10 && second != 10 && second + third > 10
    end

    true
  end
end

# # Frame Version
# class Game
# 	class BowlingError < StandardError; end

# 	attr_reader 	:score, :frames, :frame
# 	def initialize
# 		@score = 0
# 		@frame = 1
# 		@frames = (1..10).to_h { |n| [n, { pins: [] } ] }
# 	end

# 	def roll(pins)
# 		raise BowlingError if pins > 10 or pins < 0
# 		raise BowlingError if @frames[@frame][:pins].sum + pins > 10 and @frame < 10
# 		raise BowlingError if @frame == 10 and @frames[@frame][:pins].length == 2 and @frames[@frame][:pins].sum < 20 and ((@frames[@frame][:pins][0] == 10 and @frames[@frame][:pins][1] + pins > 10) or (@frames[@frame][:pins].sum < 10))
# 		raise BowlingError if @frame == 10 and @frames[@frame][:pins].length == 3

# 		@frames[@frame][:pins].push(pins)
# 		@frame += 1 if (@frames[@frame][:pins].sum == 10 || @frames[@frame][:pins].length == 2) and @frame < 10
# 	end

# 	def score
# 		raise BowlingError if @frames[1][:pins].empty?
# 		raise BowlingError if @frames[10][:pins].length < 2
# 		raise BowlingError if (@frames[10][:pins][0..1].member?(10) or [10,20].include?@frames[10][:pins][0..1].sum ) and @frames[10][:pins].length != 3

# 		sco = 0
# 		(1..@frame).each do |frame|
# 			if frame < 10
# 				pins = @frames[frame][:pins][0..1].sum
# 				sco += pins
# 				if pins == 10 
# 					if @frames[frame][:pins].length == 2 #spare
# 						sco += @frames[frame+1][:pins][0]
# 					else # strike
# 						pins = @frames[frame+1][:pins][0..1].sum
# 						if @frames[frame+1][:pins].length == 1
# 							if frame == 9 
# 								pins = @frames[frame+1][:pins][0..1].sum
# 							else 
# 								pins += @frames[frame+2][:pins][0]
# 							end
# 						end
# 						sco += pins
# 					end
# 				end
# 			else
# 				sco += @frames[frame][:pins].sum
# 			end
# 		end
# 		sco
# 	end

# end