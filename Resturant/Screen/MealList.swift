import SwiftUI

struct MealList: View {
    
    @State private var viewModel = AppetizerListViewModel()
    
    @State private var isShowingDetails = false
    @State private var selectedMeal: Appetizer?
   
    var body: some View {
        NavigationStack {
            ZStack {
                Group {
                    if viewModel.isLoading {
                        LoadingView()
                    } else {
                        List(viewModel.appetizers) { meal in
                            Meal(meal: meal)
                                .onTapGesture {
                                    selectedMeal = meal
                                    isShowingDetails = true
                                }
                        } // List
                    } // else
                } // Group
                .navigationTitle("🍟 Appetizers")
                .task {
                    await viewModel.getAppetizers()
                }
                .blur(radius: isShowingDetails ? 10 : 0)
                
                .alert(item: $viewModel.error) { error in
                    Alert(
                        title: Text("Error"),
                        message: Text(error.errorDescription ?? "Unknown error"),
                        dismissButton: .default(Text("OK"))
                    )
                }
              
                if isShowingDetails, let meal = selectedMeal {
                    ZStack {
                        Color.black.opacity(0.5)
                            .ignoresSafeArea()
                            .onTapGesture {
                                isShowingDetails = false
                            }
                        
                        mealDetailView(meal: meal, isPresented: $isShowingDetails)
                    }
                }
                
            } // ZStack
        } // NavigationStack
    } // body
} // view
