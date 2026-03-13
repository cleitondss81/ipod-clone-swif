//
//  ContentView.swift
//  IpodClone
//
//  Created by Cleiton dos Santos on 06/03/26.
//

import SwiftUI

extension Color {
    static let darkStart = Color(red: 50/255, green: 60/255, blue: 65/255)
    static let darkEnd = Color(red: 25/255, green: 25/255, blue: 30/255)
}

extension LinearGradient {
    init(_ colors: Color...) {
        self.init(gradient: Gradient(colors: colors), startPoint: .topTrailing, endPoint: . bottomTrailing)
    }
}

struct ContentView: View {
    @State private var menutap = false
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()
            VStack{
                ZStack{
                    DisplayView()
                    DisplayContent()
                        .offset(x:0, y:50)
                    
                    ZStack {
                        if menutap {
                            Text("MENU")
                                .font(.title)
                                .fontWeight(.regular)
                                .foregroundColor(.white)
                                .offset(y: 290)
                        }
                        
                        Text("MENU")
                            .font(.title)
                            .fontWeight(.regular)
                            .foregroundColor(.white)
                            .offset(y: 290)
                            .opacity(0.6)
                            .gesture(
                                TapGesture()
                                    .onEnded({
                                        self.menutap.toggle()
                                    })
                            )
                        
                        if menutap {
                            ZStack {
                                CustomMenu()
                                    .mask(AnimatedMask())
                            }
                        }
                        
                    }
                    
                }
                
                Spacer()
                
                WheelView()
                
            }
        }
    }
}

#Preview {
    ContentView()
}

struct DisplayView: View{
    var body: some View{
        ZStack{
            RoundedRectangle(cornerRadius: 25)
                .foregroundColor(.gray)
                .frame(width: 400, height: 400)
                .opacity(0.1)
        }
    }
}

//MARK: IPOD WHELL
struct WheelView: View {
    @State private var backwardtap = false
    @State private var forwardtap = false
    @State private var menutap = false
    @State private var pauseplay = false
    var body: some View {
        ZStack {
            ZStack {
                Circle()
                    .fill(LinearGradient(Color.darkEnd, Color.darkStart))
                    .frame(width: 350, height: 350)
                    .opacity(0.5)
                
                ZStack {
                    Circle()
                        .fill(LinearGradient(Color.darkEnd, Color.darkStart))
                        .frame(width: 130, height: 130,)
                        .overlay(
                            Circle()
                                .stroke(.black, lineWidth: 2)
                        )
                    
                    ZStack {
                        if pauseplay {
                            Image(systemName: "playpause.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .offset(y: 130)
                        }
                        
                        Image(systemName: "playpause.fill")
                            .font(.title)
                            .foregroundColor(.white)
                            .offset(y: 130)
                            .opacity(0.2)
                            .gesture(
                                TapGesture()
                                    .onEnded({
                                        self.pauseplay.toggle()
                                    })
                            )
                    }
                    
                    ZStack {
                        if forwardtap {
                            Image(systemName: "forward.end.alt.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .offset(x: 130)
                        }
                        Image(systemName: "forward.end.alt.fill")
                            .font(.title)
                            .foregroundColor(.white)
                            .offset(x: 130)
                            .opacity(0.2)
                            .gesture(
                                TapGesture()
                                    .onEnded({
                                        self.forwardtap.toggle()
                                    })
                            )
                    }
                    
                    ZStack {
                        if backwardtap {
                            Image(systemName: "backward.end.alt.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .offset(x: 130)
                        }
                        Image(systemName: "backward.end.alt.fill")
                            .font(.title)
                            .foregroundColor(.white)
                            .offset(x: -130)
                            .opacity(0.2)
                            .gesture(
                                TapGesture()
                                    .onEnded({
                                        self.backwardtap.toggle()
                                    })
                            )
                    }
                    
                    ZStack {
                        if forwardtap {
                            Image(systemName: "forward.end.alt.fill")
                                .font(.title)
                                .foregroundColor(.white)
                                .offset(x: 130)
                        }
                        Image(systemName: "forward.end.alt.fill")
                            .font(.title)
                            .foregroundColor(.white)
                            .offset(x: 130)
                            .opacity(0.2)
                            .gesture(
                                TapGesture()
                                    .onEnded({
                                        self.forwardtap.toggle()
                                    })
                            )
                    }
                    
                    
                }
            }
        }
        
    }
}

//MARK: ALBUM VIEW
struct DisplayContent: View {
    var images: [UIImage]! = [
        UIImage(named:"album1")!,
        UIImage(named:"album2")!,
        UIImage(named:"album3")!,
        UIImage(named:"album4")!,
        UIImage(named:"album5")!,
        UIImage(named:"album6")!,
        UIImage(named:"album7")!,
    ]
    
    let albumName: [String] = [
        "T.N.T",
        "WALK",
        "PUPETS MASTER",
        "STAY TO HERE",
        "MOCKINBIRD",
        "GIVE UP",
        "WAR PIGS",
    ]
    
    let albumArtist: [String] = [
        "AC/DC",
        "FOO FIGHTERS",
        "METALLICA",
        "KORN",
        "EMINEM",
        "LINKIN PARK",
        "BLACK SABBATH",
    ]
    
    var body: some View {
        ZStack {
            GeometryReader { proxy in
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 100) {
                        ForEach(0 ..< 20) { index in
                            GeometryReader { geo in
                                VStack {
                                    Image(uiImage: self.images[index % 7])
                                        .resizable()
                                        .frame(width: 260, height: 260)
                                        .cornerRadius(15)
                                        .rotation3DEffect(.degrees(-Double(geo.frame(in: .global).midX - proxy.size.width / 2) / 10), axis: (x: 0, y: 1, z: 0))
                                    
                                    Text(self.albumArtist[index % 7])
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                        .rotation3DEffect(.degrees(-Double(geo.frame(in: .global).midX - proxy.size.width / 2) / 10), axis: (x: 0, y: 1, z: 0))
                                    
                                    Text(self.albumName[index % 7])
                                        .font(.title3)
                                        .fontWeight(.bold)
                                        .foregroundStyle(.white)
                                        .rotation3DEffect(.degrees(-Double(geo.frame(in: .global).midX - proxy.size.width / 2) / 10), axis: (x: 0, y: 1, z: 0))
                                    
                                }
                            }
                            .frame(width: 150)
                        }
                    }
                    .padding(.horizontal, (proxy.size.width - 150) / 2)
                }
            }
            .ignoresSafeArea()
        }
    }
}

//MARK: FOOTER
struct PlayerFooter: View {
    @State private var backward = false
    var body: some View {
        HStack {
            Image(systemName: "plus")
                .resizable()
                .frame(width: 27, height: 30)
                .foregroundColor(.white)
                .opacity(0.1)
            
            Spacer()
            
            Image(systemName: "back.end.alt")
                .resizable()
                .frame(width: 35, height: 28)
                .foregroundColor(.white)
                .opacity(0.1)
                .gesture(
                    TapGesture()
                        .onEnded({
                            self.backward.toggle()
                        })
                )
            Spacer()
            
            Image(systemName: "play")
                .resizable()
                .frame(width: 27, height: 30)
                .foregroundColor(.white)
                .opacity(0.1)
            
            Spacer()
            
            Image(systemName: "shuffle")
                .resizable()
                .frame(width: 30, height: 28)
                .foregroundColor(.white)
                .opacity(0.1)
            
        }
    }
}

//MARK: CUSTOM MENU
struct CustomMenu: View {
    @State private var Music = false
    @State private var Photos = false
    @State private var Videos = false
    @State private var Extras = false
    @State private var Settings = false
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .foregroundColor(.white)
                .frame(width: 400, height: 400)
                .opacity(1)
            
            VStack {
                HStack {
                    Image(systemName: "applelogo")
                        .foregroundColor(.black.opacity(0.8))
                    Text("IPod")
                        .font(.title2)
                }
                
                
                ZStack {
                    MenuContent(textinput:"Music", bgColor: Color.black.opacity(0.8))
                        .gesture(
                            TapGesture()
                                .onEnded({
                                    self.Music.toggle()
                                })
                        )
                }
                
                Divider()
                
                ZStack {
                    MenuContent(textinput:"Photos", bgColor: Color.black.opacity(0.8))
                        .gesture(
                            TapGesture()
                                .onEnded({
                                    self.Photos.toggle()
                                })
                        )
                }
                
                Divider()
                
                ZStack {
                    MenuContent(textinput:"Videos", bgColor: Color.black.opacity(0.8))
                        .gesture(
                            TapGesture()
                                .onEnded({
                                    self.Videos.toggle()
                                })
                        )
                    
                }
                
                Divider()
                
                ZStack {
                    MenuContent(textinput:"Extras", bgColor: Color.black.opacity(0.8))
                        .gesture(
                            TapGesture()
                                .onEnded({
                                    self.Extras.toggle()
                                })
                        )
                    
                }
                
                Divider()
                
                ZStack {
                    MenuContent(textinput:"Settings", bgColor: Color.black.opacity(0.8))
                        .gesture(
                            TapGesture()
                                .onEnded({
                                    self.Settings.toggle()
                                })
                        )
                    
                }
                
            }.padding(.horizontal, 10)
        }
    }
}

//MARK: MENU CONTENT
struct MenuContent: View {
    @State var textinput: String = ""
    @State var bgColor: Color = .blue
    @State private var animatemask = false
    var body: some View {
        HStack {
            Text(textinput)
                .font(.title)
            Spacer()
            Image(systemName: "chevron.forward")
        }.foregroundColor(bgColor)
            .padding(10)
    }
}

//MARK: ANIMATE MASK

struct AnimatedMask: View {
    @State private var animatemask = false
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 25)
                .foregroundColor(.white)
                .offset(x: -400, y: 0)
                .rotationEffect(.degrees(45))
                .frame(width: animatemask ? 1500 : 0, height: 1200)
                .animation(Animation.easeInOut(duration: 1), value: animatemask)
                .onAppear{
                    self.animatemask.toggle()
                }
            
        }
    }
}
