import SwiftUI

struct TaskListView: View {
    @StateObject private var store = TaskStore()
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(store.tasks.indices, id: \.self) { index in
                    let task = store.tasks[index]
                    
                    NavigationLink {
                        TaskDetailView(task: $store.tasks[index])
                    } label: {
                        HStack {
                            VStack(alignment: .leading, spacing: 4) {
                                Text(task.title)
                                    .font(.headline)
                                    .strikethrough(task.isCompleted, color: .green)
                                    .foregroundColor(task.isCompleted ? .secondary : .primary)
                                
                                Text(task.description)
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .lineLimit(1)
                            }
                            
                            Spacer()
                            
                            if task.isCompleted {
                                Image(systemName: "checkmark.circle.fill")
                                    .imageScale(.large)
                                    .foregroundColor(.green)
                            }
                        }
                        .padding(.vertical, 4)
                    }
                }
            }
            .navigationTitle("Scavenger Hunt")
        }
    }
}

#Preview {
    TaskListView()
}
