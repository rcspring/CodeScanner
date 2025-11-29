//
//  ContentView.swift
//  CodeScannerDemo
//
//  Created by Ryan Spring on 11/8/25.
//

import CodeScanner
import SwiftUI

struct ContentView: View {
    @State var showScanner: Bool = false
    @State var code: String? = nil
    
    var body: some View {
        NavigationStack {
            VStack {
                Image(systemName: "globe")
                    .imageScale(.large)
                    .foregroundStyle(.tint)
                if let code = code {
                    Text("Code \(code)")
                }
            }
            .padding()
            .toolbar {
                Button("Scan") {
                    self.showScanner.toggle()
                }
            }
            .sheet(isPresented: $showScanner) {
                CodeScannerView($code)
            }
        }
    }
}

#Preview {
    ContentView()
}
