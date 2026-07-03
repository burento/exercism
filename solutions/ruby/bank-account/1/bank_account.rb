class BankAccount
	attr_reader	:balance, :status

	def initialize
		@status = :close
	end

	def open
		with_closed_account do
			@status = :open
			@balance = 0
		end
	end

	def close
		with_open_account do
			@status = :close
		end
	end

	def deposit(val)
		with_open_account do
			raise ArgumentError, "You can't deposit a negative amount" if val.negative?
			@balance += val
		end
	end

	def withdraw(val)
		with_open_account do
			raise ArgumentError, "You can't withdraw more than you have" if val > @balance
			raise ArgumentError, "You can't withdraw a negative amount" if val.negative?
			@balance -= val
		end
	end

	def balance
		with_open_account do
			@balance
		end
	end

	def with_open_account
		raise ArgumentError, "Account must be open." unless @status == :open
		yield
	end

	def with_closed_account
		raise ArgumentError, "Account must be closed." unless @status == :close
		yield
	end

end
