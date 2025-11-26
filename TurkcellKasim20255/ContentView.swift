//
//  ContentView.swift
//  TurkcellKasim20255
//
//  Created by Sefa Aycicek on 25.11.2025.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        Text("Merhaba Dünya")
            .font(.largeTitle)
            .foregroundColor(Color.blue)
            .padding()
            .frame(width: 200, height: 200, alignment: .center)
            .background {
                Circle().fill(Color.red)
            }
            .frame(width: 220, height: 220)
            .background {
                Circle().fill(Color.yellow)
            }
            .frame(width: 240, height: 240)
            .background {
                Circle().fill(Color.green)
                    .shadow(color: Color.black, radius: 20, x : 10, y : 10)
            }
        
        //VStack
        //HStack
        /*VStack {
            //Spacer().frame(width : 10, height: 100).background(Color.red)
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            Spacer()
        }*/
        /*VStack {
           
            Spacer()
        HStack {
            Spacer().frame(height: 10).background(Color.red)
            Text("Hello, World!")
            Spacer().frame(height: 10).background(Color.red)
            Text("Hello, World!")
            Spacer().frame(height: 10).background(Color.red)
            Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            Spacer().frame(height: 10).background(Color.red)
        }
            
            //Spacer().frame(width : 10, height: 100).background(Color.red)
            Spacer()
            Text("Hello, World Vertical!")
            Spacer()
            
        }*/
        
    }
}

struct ButtonAndTextField : View {
    @State var text : String = ""
    @State var text2 : String = ""
    @State var sliderValue : Double = 0
    @State var isAlertShown : Bool = false
    @State var isActionShown : Bool = false
    
    var body: some View {
        VStack {
            Text("Deneme \(sliderValue)")
            
            Slider(value: $sliderValue,
                   in: 0...100,
                   step: 2.0,
            onEditingChanged: { item in
                
            },
            minimumValueLabel: Text("0"),
            maximumValueLabel: Text("Son")) {
                
            }.padding(.horizontal, 20)
            
            TextField("Enter your name-2", text: $text2)
                .padding(EdgeInsets(top: 10, leading: 10, bottom: 10, trailing: 10))
                .padding(.horizontal, 20)
                .border(.quinary)
            
            Text("Girilen Metin : \(text)")
            
            TextField("Enter your name", text: $text)
                .padding(EdgeInsets(top: 10, leading: 10, bottom: 10, trailing: 10))
                .padding(.horizontal, 20)
                .border(.quinary)
            
            Button {
                text = "Hello World!"
            } label: {
                VStack {
                    HStack {
                        Image(systemName: "heart.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                        Image(systemName: "heart.fill")
                            .resizable()
                            .scaledToFit()
                            .frame(width: 40, height: 40)
                    }
                    Image(systemName: "heart.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 40, height: 40)
                    Text("Press me")
                }
            }
            
            
            Spacer().frame(height: 20)
            Button("Click me") {
                isAlertShown.toggle()
            }.alert("Tıkla", isPresented: $isAlertShown) {
                
            }
            
            Spacer().frame(height: 20)
            
            Button("Action") {
                isActionShown.toggle()
            }.actionSheet(isPresented: $isActionShown) {
                getActionSheet(title: "Seçimi yap", message: "Bir şeyler seç") { selectedItem in
                    
                }
            }
        }
    }
}

func getActionSheet(title : String, message : String, callback: @escaping (Int)->()) -> ActionSheet {
    let button1 : ActionSheet.Button = .default(Text("Seçenek 1")) {
        callback(0)
    }
    
    let button2 : ActionSheet.Button = .default(Text("Seçenek 2")) {
        callback(1)
    }
    
    return ActionSheet(title: Text(title),
    message: Text(message),
    buttons: [button1, button2])
}

#Preview {
    ButtonAndTextField()
}
