graph = {
  "A" => ["B", "C"],
  "B" => ["A", "D", "E"],
  "C" => ["A", "F"],
  "D" => ["B"],
  "E" => ["B", "F"],
  "F" => ["C", "E"]
}

def bfs(graph,start)
  queue=[start]
  visited=[start]
  until queue.empty?
    current = queue.shift
    graph[current].each do |neighbour|
      unless visited.include?(neighbour)
        visited.push(neighbour)
        queue.push(neighbour)
      end
    end
  end
  visited
end

def dfs(graph,current,visited=nil)
  visited ||=[]
  return if visited.include?(current)

  visited.push(current)

  graph[current].each do |neighbour|
    dfs(graph,neighbour,visited)
  end

  visited
end

puts dfs(graph,"A")