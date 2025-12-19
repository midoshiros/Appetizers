
// enviorment viewsModel
import Foundation
import SwiftUI

@Observable
final class Order {
    var itms: [Appetizer] = []
    
    func add (_ appetizer: Appetizer) {
        itms.append(appetizer)
    }
    
    var totalPrice: Double{
        itms.reduce(0) {$0 + $1.price}
       
    }
    
}
