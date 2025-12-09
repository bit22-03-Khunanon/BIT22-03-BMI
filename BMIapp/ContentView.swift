//
//  ContentView.swift
//  BMIapp
//
//  Created by USER922-03 on 22/11/2568 BE.
//

import SwiftUI

struct ContentView: View {
    
    @State var weight = ""
    @State var height = ""
    @State var result:Double = 0
    @State var resultText = ""
    
    func CalBMI(){
        let w = Double(weight) ?? 0
        let h = Double(height) ?? 0
        var hm:Double = 0
        hm = h/100
        
        result = w/(hm*hm)
        if(result < 18.5){
            resultText = "ผอม"
        }else if(result <= 22.99){
            resultText = "ปกติ"
        }else if(result <= 24.99){
            resultText = "ท้วม"
        }else if(result <= 29.99){
            resultText = "อ้วน"
        }else if(result <= 39.99){
            resultText = "อ้วนมาก"
        }else if(result <= 40){
            resultText = "อ้วนมากๆๆ"
        }
        
        
    }
    
    var body: some View {
        ZStack{
            LinearGradient(colors: [.blue,.yellow], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack{
                Text("BMI Calculator")
                    .foregroundStyle(.white)
                    .font(.largeTitle)
                    .fontWeight(.bold)
                Text("คำนวณดัชนีมวลกาย")
                    .foregroundStyle(.white)
                    .font(.title2)
                    .fontWeight(.semibold)
                HStack{
                    Text("น้ำหนัก(kg)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกน้ำหนัก",text : $weight)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                    }
                HStack{
                    Text("ส่วนสูง(cm)")
                        .foregroundStyle(.white)
                    TextField("กรุณากรอกส่วนสูง",text : $height)
                        .padding()
                        .background(.white)
                        .cornerRadius(12)
                    }
                Button(action: {
                    CalBMI()
                }, label: {
                    Text("คำนวณ BMI")
                        .padding()
                        .frame(maxWidth: .infinity)
                }).buttonStyle(.borderedProminent)
                    .padding()
                VStack{
                    Text("ผลลัพธ์")
                        .foregroundStyle(.white)
                    Text("\(result)")
                        .foregroundStyle(.white)
                        .font(.title)
                    Text("\(resultText)")
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                }
                .padding()
                .background(.blue)
                .cornerRadius(20)
                
                VStack{
                    Text("เกณฑ์การแปรผล")
                        .font(.title2)
                        .foregroundStyle(.white)
                        .bold()
                    HStack{
                        VStack (alignment: .leading){
                            Text("<18.5")
                                .foregroundStyle(.white)
                                .bold()
                            Text("18.5-22.99")
                                .foregroundStyle(.white)
                                .bold()
                            Text("23-24.99")
                                .foregroundStyle(.white)
                                .bold()
                            Text("25-29.99")
                                .foregroundStyle(.white)
                                .bold()
                            Text("30-39.99")
                                .foregroundStyle(.white)
                                .bold()
                            Text(">40")
                                .foregroundStyle(.white)
                                .bold()
                        }
                        VStack (alignment: .leading){
                            Text("ผอม")
                                .foregroundStyle(.white)
                                .bold()
                            Text("ปกติ")
                                .foregroundStyle(.white)
                                .bold()
                            Text("ท้วม")
                                .foregroundStyle(.white)
                                .bold()
                            Text("อ้วน")
                                .foregroundStyle(.white)
                                .bold()
                            Text("อ้วนมาก")
                                .foregroundStyle(.white)
                                .bold()
                            Text("อ้วนมากๆๆ")
                                .foregroundStyle(.white)
                                .bold()
                        }
                        VStack (alignment: .leading){
                            Text("+")
                                .foregroundStyle(.white)
                                .bold()
                            Text("น้อย")
                                .foregroundStyle(.white)
                                .bold()
                            Text("+")
                                .foregroundStyle(.white)
                                .bold()
                            Text("++")
                                .foregroundStyle(.white)
                                .bold()
                            Text("+++")
                                .foregroundStyle(.white)
                                .bold()
                            Text("++++")
                                .foregroundStyle(.white)
                                .bold()
                        }
                    }
                    
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(.white .opacity(0.5).gradient)
                .cornerRadius(20)
                }.padding()
            }
        }
    }
#Preview {
    ContentView()
}
