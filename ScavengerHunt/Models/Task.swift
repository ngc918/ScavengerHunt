import Foundation
import CoreLocation

struct Task: Identifiable{
    let id = UUID()
    let title: String
    let description: String
    let coordinate: CLLocationCoordinate2D
    
    var imageData: Data? = nil
    
    var isCompleted: Bool {
        imageData != nil
    }
}
