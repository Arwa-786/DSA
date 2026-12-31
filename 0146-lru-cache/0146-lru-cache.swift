class Node {
    var value: Int
    var key: Int
    weak var prev: Node?
    var next: Node?
    init(_ key: Int, _ value: Int){
        self.key = key
        self.value = value
        self.prev = nil
        self.next = nil
    }
}
class LRUCache {
    let capacity: Int
    var size: Int
    var cache: [Int : Node] = [:]
    var head: Node?
    var tail: Node?

    init(_ capacity: Int) {
        self.capacity = capacity
        self.size = 0
    }
    
    func get(_ key: Int) -> Int {
        if let node = cache[key] {
            removeNode(node)
            addToTail(node)
            return node.value
        } else {
            return -1
        }
    }
    
    func put(_ key: Int, _ value: Int) {
        if let node = cache[key] {
            node.value = value
            removeNode(node)
            addToTail(node)
            return
        }

        if size == capacity {
            if let node = head {
                cache.removeValue(forKey: node.key)
                removeNode(node)
                size -= 1
            }
        }

        let node = Node(key, value)
        cache[key] = node
        addToTail(node)
        size += 1
    }

    func removeNode(_ node: Node) {
            node.prev?.next = node.next
            node.next?.prev = node.prev
            if node === head {
                head = node.next
            }
            if node === tail {
                tail = node.prev
            }
            node.prev = nil
            node.next = nil
    }

    func addToTail(_ node: Node) {
        if head == nil {
            head = node
        }

        tail?.next = node
        node.prev = tail
        tail = node

    }
}

/**
 * Your LRUCache object will be instantiated and called as such:
 * let obj = LRUCache(capacity)
 * let ret_1: Int = obj.get(key)
 * obj.put(key, value)
 */