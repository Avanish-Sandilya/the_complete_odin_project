require_relative 'node'

class HashTable
  def initialize
    @capacity=16
    @buckets=Array.new(@capacity)
    @length=0
  end

  

  def calculate_load_factor(capacity,entries)
    (entries.to_f/capacity).round(2)
  end

  def hash(key)
    hash_code = 0
    prime_number = 31

    key.each_char { |char| hash_code = prime_number * hash_code + char.ord }

    hash_code
  end

  def get_bucket_index(hash_code)
    hash_code % @capacity
  end

  def set(key,value)
    hash_number=hash(key)
    bucket_position=get_bucket_index(hash_number)
    new_node=Node.new(key,value)

    if @buckets[bucket_position].nil?
      @buckets[bucket_position]=new_node
      @length+=1
    else
      current = @buckets[bucket_position]
      until current.next_node.nil?
        if current.key==new_node.key
         current.value=new_node.value
         return
        end
        current=current.next_node
      end
      if current.key==key
        current.value=value
      else
        current.next_node=new_node
        @length+=1
      end
      
    end
  end

  def get(key)
    hash_code=hash(key)
    bucket_index=get_bucket_index(hash_code)

    if @buckets[bucket_index].nil?
      return nil
    elsif @buckets[bucket_index].key==key
      return @buckets[bucket_index].value
    else
      current=@buckets[bucket_index]
      while current!=nil
        if current.key==key
          return current.value
        end
        current = current.next_node
      end
    end
    nil
  end

  def has?(key)
    hash_value = hash(key)
    bucket_index=get_bucket_index(hash_value)

    if @buckets[bucket_index].nil?
      return false
    else
      current = @buckets[bucket_index]
      until current.nil?
        if current.key==key
          return true
        end
        current=current.next_node
      end
    end
    false
  end

  def remove(key)
    hash_value=hash(key)
    bucket_index=get_bucket_index(hash_value)

    if @buckets[bucket_index].nil?
      return nil
    else
      current=@buckets[bucket_index]
      if current.key==key
        node=current.value
        @buckets[bucket_index]=current.next_node
        @length-=1
        return node
      end
      until current.next_node.nil?
        if current.next_node.key==key
          node = current.next_node.value
          current.next_node=current.next_node.next_node
          @length-=1
          return node
        end
        current=current.next_node
      end
    end
    nil
  end

  def length
    @length
  end

  def clear
    @buckets=Array.new(@capacity)
    @length=0
  end

  def keys
    result=[]

    @buckets.each do |value|
      if value!=nil
        current = value
        until current.nil?
          result.push(current.key)
          current=current.next_node
        end
      end
    end
    result
  end

  def values
    result=[]

    @buckets.each do |value|
      if value!=nil
        current = value
        until current.nil?
          result.push(current.value)
          current=current.next_node
        end
      end
    end
    result
  end

  def entries
    result=[]
    @buckets.each do |value|
      if value!=nil
        current=value
        until current.nil?
          result.push([current.key,current.value])
          current=current.next_node
        end
      end
    end
    result
  end

end