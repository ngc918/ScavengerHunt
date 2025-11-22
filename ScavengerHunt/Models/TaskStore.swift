import Foundation
import CoreLocation

class TaskStore: ObservableObject {
    @Published var tasks: [Task] = [
        Task(
            title: "Campus Fountain",
            description: "Take a picture at the main campus fountain.",
            coordinate: CLLocationCoordinate2D(latitude: 25.7560, longitude: -80.3730)
        ),
        Task(
            title: "Library Entrance",
            description: "Snap a photo in front of the library doors.",
            coordinate: CLLocationCoordinate2D(latitude: 25.7570, longitude: -80.3750)
        ),
        Task(
            title: "Cafeteria",
            description: "Grab a picture of the cafeteria sign.",
            coordinate: CLLocationCoordinate2D(latitude: 25.7580, longitude: -80.3740)
        )
    ]
}
