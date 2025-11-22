import SwiftUI
import MapKit

struct TaskDetailView: View {
    @Binding var task: Task
    
    @State private var showingPhotoPicker = false
    @State private var selectedImage: UIImage?
    
    @State private var region: MKCoordinateRegion
    
    init(task: Binding<Task>) {
        _task = task
        _region = State(initialValue: MKCoordinateRegion(
            center: task.wrappedValue.coordinate,
            span: MKCoordinateSpan(latitudeDelta: 0.005, longitudeDelta: 0.005)
        ))
    }
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                
                HStack {
                    Text(task.title)
                        .font(.largeTitle)
                        .bold()
                    
                    Spacer()
                    
                    if task.isCompleted {
                        Label("Completed", systemImage: "checkmark.circle.fill")
                            .foregroundColor(.green)
                            .font(.headline)
                    }
                }
                
                Text(task.description)
                    .font(.body)
                
                if let imageData = task.imageData,
                   let uiImage = UIImage(data: imageData) {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Attached Photo")
                            .font(.headline)
                        
                        Image(uiImage: uiImage)
                            .resizable()
                            .scaledToFit()
                            .frame(maxHeight: 250)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                            .shadow(radius: 4)
                    }
                }
                
                Button {
                    showingPhotoPicker = true
                } label: {
                    HStack {
                        Image(systemName: "photo.badge.plus")
                        Text(task.isCompleted ? "Replace Photo" : "Attach Photo")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue.opacity(0.1))
                    .cornerRadius(12)
                }
                
                if task.isCompleted {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Photo Location")
                            .font(.headline)
                        
                        Map(coordinateRegion: $region, annotationItems: [task]) { item in
                            MapMarker(coordinate: item.coordinate)
                        }
                        .frame(height: 250)
                        .clipShape(RoundedRectangle(cornerRadius: 12))
                    }
                }
            }
            .padding()
        }
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingPhotoPicker) {
            PhotoPickerView(selectedImage: $selectedImage)
        }
        .onChange(of: selectedImage) { _, newImage in
            guard let newImage else { return }
            if let data = newImage.jpegData(compressionQuality: 0.8) {
                task.imageData = data
            }
        }
    }
}

#Preview {
    NavigationStack {
        TaskDetailView(task: .constant(
            Task(
                title: "Preview Task",
                description: "This is a preview task for the detail screen.",
                coordinate: CLLocationCoordinate2D(latitude: 25.7560, longitude: -80.3730)
            )
        ))
    }
}
