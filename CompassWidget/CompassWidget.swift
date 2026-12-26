import WidgetKit
import SwiftUI
import ActivityKit

@available(iOS 16.1, *)
struct CompassAttributes: ActivityAttributes {
    struct ContentState: Codable, Hashable {
        var heading: Double
        var direction: String
        var level: String = "牛眼"
        var tilt: Double = 0
        var altitude: Double = 0
        var pressure: Double = 0
        var place: String = ""
        var latitude: Double = 0
        var longitude: Double = 0
        var tiltX: Double = 0
        var tiltY: Double = 0
        var speed: Double = 0
        var bigSpeed: Double = 0
        var smallMode: Int = 0
        var weather: String = ""
        var weatherIcon: String = "cloud.sun.fill"
        var aqi: Double = -1
        var humidity: Double = -1
        var windDir: Double = -1
        var windText: String = ""
        var feelsLike: Double = -999
        var quake: String = ""
        var quakeCountdown: Int = -1
        var quakeEnd: Double = 0
        var islandLevel: Bool = false
        var lockCompass: Bool = true
        var lockLevel: Bool = true
        var lockSpeed: Bool = true
        var lockAltitude: Bool = true
        var lockPressure: Bool = true
        var lockCoords: Bool = true
        var lockPlace: Bool = true
        var lockWeather: Bool = true
        var navActive: Bool = false
        var navInstruction: String = ""
        var navTurnDistance: String = ""
        var navRemaining: String = ""
        var navArrival: String = ""
        var navDestination: String = ""
        var navSpeed: Double = 0
        var navIcon: String = "arrow.up"
    }
}

@main
struct CompassWidgetBundle: WidgetBundle {
    var body: some Widget {
        CompassLiveActivity()
    }
}

@available(iOS 16.1, *)
struct CompassLiveActivity: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: CompassAttributes.self) { context in
            VStack(alignment: .center, spacing: 6) {
                if !context.state.quake.isEmpty { TimelineView(.periodic(from: .now, by: 1)) { _ in VStack(alignment: .center, spacing: 2) { Text("地震预警").font(.system(size: 22, weight: .bold)).foregroundColor(.red); Text(context.state.quake).foregroundColor(.white); if context.state.quakeCountdown > 1 && context.state.quakeEnd > Date().timeIntervalSince1970 { Text(timerInterval: Date()...Date(timeIntervalSince1970: context.state.quakeEnd), countsDown: true).font(.system(size: 30, weight: .bold)).foregroundColor(.yellow).monospacedDigit().multilineTextAlignment(.center).frame(maxWidth: .infinity, alignment: .center) }; Text(context.state.quakeCountdown > 1 && context.state.quakeEnd > Date().timeIntervalSince1970 ? "秒后到达" : "地震波已到达").font(.system(size: 24, weight: .bold)).foregroundColor(.yellow); Text("地震避险要点：勿慌乱、先躲避、后撤离、找空间、保护头、忌电梯").font(.system(size: 10)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.5) }.padding(.horizontal, 16) } }
                if context.state.quake.isEmpty && context.state.navActive { VStack(spacing: 3) { HStack(spacing: 10) { Image(systemName: context.state.navIcon).font(.system(size: 32, weight: .bold)).foregroundColor(.green); Text(context.state.navTurnDistance).font(.system(size: 27, weight: .bold)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.7) }; Text(context.state.navInstruction).font(.system(size: 17, weight: .semibold)).foregroundColor(.white).lineLimit(2).multilineTextAlignment(.center).minimumScaleFactor(0.75); Text("\(context.state.navArrival) · \(context.state.navRemaining)").font(.system(size: 14)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.55); if !context.state.navDestination.isEmpty { Text(context.state.navDestination).font(.system(size: 13)).foregroundColor(.gray).lineLimit(1).minimumScaleFactor(0.7) } }.padding(.leading, 64).padding(.trailing, 118) }
                if context.state.quake.isEmpty && !context.state.navActive && (context.state.lockCompass || context.state.lockLevel) { HStack(spacing: 8) { if context.state.lockCompass { Text("\(context.state.direction) \(Int(context.state.heading))°").font(.system(size: 24, weight: .bold)).foregroundColor(.white) }; if context.state.lockLevel { Text("\(context.state.level.isEmpty ? "水平仪" : context.state.level) \(String(format: "%.1f", context.state.tilt))°").font(.system(size: 18, weight: .semibold)).foregroundColor(.white) } } }
                if context.state.quake.isEmpty && !context.state.navActive && context.state.lockSpeed { Text("速度 \(Int(max(0, context.state.speed))) km/h").font(.system(size: 24, weight: .semibold)).foregroundColor(.white) }
                if context.state.quake.isEmpty && !context.state.navActive && (context.state.lockAltitude || context.state.lockPressure) { Text("\(context.state.lockAltitude ? "海拔 \(Int(context.state.altitude))m " : "")\(context.state.lockPressure && context.state.pressure >= 0 ? "气压 \(String(format: "%.1f", context.state.pressure))hPa" : "")").foregroundColor(.white) }
                if context.state.quake.isEmpty && !context.state.navActive && context.state.lockCoords { Text(String(format: "%.5f°, %.5f°", context.state.latitude, context.state.longitude)).foregroundColor(.white) }
                if context.state.quake.isEmpty && !context.state.navActive && context.state.lockPlace && !context.state.place.isEmpty { Text(context.state.place).foregroundColor(.white) }
            }.frame(maxWidth: .infinity).overlay(alignment: .leading) { if !context.state.quake.isEmpty { Image(systemName: "exclamationmark.triangle.fill").font(.system(size: 44)).foregroundColor(.yellow).padding(.leading, 16) } else if context.state.quake.isEmpty && context.state.navActive { VStack(spacing: 2) { Image(systemName: context.state.navIcon).font(.system(size: 44, weight: .bold)).foregroundColor(.green); Text("导航").font(.system(size: 12)).foregroundColor(.white) }.padding(.leading, 16) } else if context.state.quake.isEmpty && context.state.lockCompass { VStack(spacing: 2) { Image(systemName: "location.north.fill").font(.system(size: 44)).foregroundColor(.blue); Text("指南针").font(.system(size: 12)).foregroundColor(.white) }.padding(.leading, 16) } else if context.state.quake.isEmpty && !context.state.lockCompass && context.state.lockLevel == false { VStack(spacing: 2) { Image(systemName: "location.north.fill").font(.system(size: 44)).foregroundColor(.blue); Text("指南针").font(.system(size: 12)).foregroundColor(.white) }.padding(.leading, 16) } else if context.state.quake.isEmpty && context.state.lockLevel { VStack(spacing: 2) { ZStack { Circle().stroke(Color.white, lineWidth: 1.5).frame(width: 56, height: 56); Circle().stroke(Color.white.opacity(0.7), lineWidth: 1).frame(width: 30, height: 30); Circle().fill(abs(context.state.tilt) < 0.5 ? Color.green : Color.white).frame(width: 20, height: 20).offset(x: CGFloat(max(-14, min(14, context.state.tiltX * 40))), y: CGFloat(max(-14, min(14, context.state.tiltY * 40)))) }; Text("牛眼水平仪").font(.system(size: 12)).foregroundColor(.white) } } }.overlay(alignment: .trailing) { if context.state.quake.isEmpty && context.state.navActive { VStack(spacing: 2) { Image(systemName: "location.north.fill").font(.system(size: 34)).foregroundColor(.blue).rotationEffect(.degrees(context.state.heading)).animation(nil, value: context.state.heading); Text("\(context.state.direction) \(Int(context.state.heading))°").font(.system(size: 16, weight: .bold)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.8); Text("速度 \(Int(max(0, context.state.navSpeed).rounded())) km/h").font(.system(size: 15, weight: .semibold)).foregroundColor(.green).lineLimit(1) }.padding(.trailing, 14) } else if context.state.quake.isEmpty && !context.state.navActive && context.state.lockWeather && !context.state.weather.isEmpty { VStack(spacing: 2) { Image(systemName: context.state.weatherIcon).font(.system(size: 36)).foregroundColor(.white); Text(context.state.weather).font(.system(size: 16)).foregroundColor(.white); if context.state.humidity >= 0 { Text("湿度 \(Int(context.state.humidity))%").font(.system(size: 14)).foregroundColor(.white) }; if !context.state.windText.isEmpty { Text(context.state.windText).font(.system(size: 14)).foregroundColor(.white) }; if context.state.aqi >= 0 { Text("空气质量 \(Int(context.state.aqi.rounded()))").font(.system(size: 14)).foregroundColor(.white) }; if context.state.feelsLike > -900 { Text("体感温度 \(Int(context.state.feelsLike.rounded()))°").font(.system(size: 14)).foregroundColor(.white) } } } }.padding().activityBackgroundTint(Color.black)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    if !context.state.quake.isEmpty { VStack(spacing: 2) { Image(systemName: "exclamationmark.triangle.fill").font(.system(size: 44)).foregroundColor(.yellow); Text("").font(.system(size: 12, weight: .bold)).foregroundColor(.red) }.offset(y: 32) } else if context.state.navActive { VStack(spacing: 2) { Image(systemName: context.state.navIcon).font(.system(size: 36, weight: .bold)).foregroundColor(.green); Text(context.state.navTurnDistance).font(.system(size: 13, weight: .bold)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.65) }.offset(x: 8, y: 18) } else if context.state.lockLevel && context.state.level == "牛眼" {
                        VStack(spacing: 2) { ZStack {
                            Circle().stroke(Color.white, lineWidth: 1.5).frame(width: 56, height: 56)
                            Circle().stroke(Color.white.opacity(0.7), lineWidth: 1).frame(width: 30, height: 30)
                            Circle().fill(abs(context.state.tilt) < 0.5 ? Color.green : Color.white).frame(width: 20, height: 20).offset(x: CGFloat(max(-14, min(14, context.state.tiltX * 40))), y: CGFloat(max(-14, min(14, -context.state.tiltY * 40))))
                        }; Text("牛眼水平仪").font(.system(size: 12)).foregroundColor(.white) }.offset(y: 20)
                    } else if context.state.lockCompass {
                        VStack(spacing: 2) { Image(systemName: "location.north.fill").font(.system(size: 36)).foregroundColor(.blue); Text("指南针").font(.system(size: 12)).foregroundColor(.white) }.offset(x: 14, y: 28)
                    }
                }
                DynamicIslandExpandedRegion(.center) {
                    if !context.state.quake.isEmpty { TimelineView(.periodic(from: .now, by: 1)) { _ in VStack(alignment: .center, spacing: 1) { Text("地震预警").font(.system(size: 18, weight: .bold)).foregroundColor(.red); Text(context.state.quake).font(.system(size: 13, weight: .bold)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.65); if context.state.quakeCountdown > 1 && context.state.quakeEnd > Date().timeIntervalSince1970 { Text(timerInterval: Date()...Date(timeIntervalSince1970: context.state.quakeEnd), countsDown: true).font(.system(size: 26, weight: .bold)).foregroundColor(.yellow).monospacedDigit().multilineTextAlignment(.center).frame(maxWidth: .infinity, alignment: .center) }; Text(context.state.quakeCountdown > 1 && context.state.quakeEnd > Date().timeIntervalSince1970 ? "秒后到达" : "地震波已到达").font(.system(size: 17, weight: .bold)).foregroundColor(.yellow); Text("地震避险要点：勿慌乱、先躲避、后撤离、找空间、保护头、忌电梯").font(.system(size: 9)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.5) }.offset(y: 4) } } else if context.state.navActive { VStack(spacing: 2) { Text(context.state.navInstruction).font(.system(size: 18, weight: .bold)).foregroundColor(.white).lineLimit(2).multilineTextAlignment(.center).minimumScaleFactor(0.7); if !context.state.navDestination.isEmpty { Text(context.state.navDestination).font(.system(size: 12)).foregroundColor(.gray).lineLimit(1).minimumScaleFactor(0.7) }; Text("\(context.state.navArrival) · \(context.state.navRemaining)").font(.system(size: 14, weight: .semibold)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.6) }.offset(y: 8) } else { VStack(spacing: 1) { HStack(spacing: 6) { if context.state.lockCompass { Text("\(context.state.direction) \(Int(context.state.heading))°").foregroundColor(.white) }; HStack(spacing: 4) { if context.state.lockLevel && !context.state.level.isEmpty { Text("\(context.state.level) \(String(format: "%.1f", context.state.tilt))°"); if abs(context.state.tilt) < 0.5 { Text("已水平") } } }.foregroundColor(abs(context.state.tilt) < 0.5 ? .green : .white) }.font(.system(size: 20, weight: .semibold)).lineLimit(1).minimumScaleFactor(0.7); if context.state.lockSpeed && context.state.bigSpeed >= 0 { Text("速度 \(Int(context.state.bigSpeed.rounded())) km/h").font(.system(size: 19, weight: .semibold)).foregroundColor(.white).lineLimit(1) }; if (context.state.lockAltitude && context.state.altitude > -9999) || (context.state.lockPressure && context.state.pressure >= 0) { Text("\(!context.state.lockAltitude || context.state.altitude < -9999 ? "" : "海拔 \(Int(context.state.altitude))m  ")\(!context.state.lockPressure || context.state.pressure < 0 ? "" : "气压 \(String(format: "%.1f", context.state.pressure))hPa")").font(.system(size: 13)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.6) }; if context.state.lockCoords && (context.state.latitude != 0 || context.state.longitude != 0) { Text("经纬度：\(String(format: "%.5f", context.state.latitude)), \(String(format: "%.5f", context.state.longitude))").font(.system(size: 12)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.55) }; if context.state.lockPlace && !context.state.place.isEmpty { Text(context.state.place).font(.system(size: 12)).foregroundColor(.white).lineLimit(1).minimumScaleFactor(0.65) } }.offset(y: 6) }
                }
                DynamicIslandExpandedRegion(.trailing) { if context.state.quake.isEmpty && context.state.navActive { VStack(spacing: 2) { Text("\(Int(max(0, context.state.navSpeed).rounded()))").font(.system(size: 30, weight: .bold)).foregroundColor(.white); Text("km/h").font(.system(size: 12)).foregroundColor(.gray) }.offset(x: -6, y: 14) } else if context.state.quake.isEmpty { VStack(spacing: 2) { Image(systemName: context.state.weatherIcon).font(.system(size: 36)).foregroundColor(.white); Text(context.state.weather).font(.system(size: 16, weight: .semibold)).foregroundColor(.white); if context.state.humidity >= 0 { Text("湿度 \(Int(context.state.humidity))%").font(.system(size: 12)).foregroundColor(.white) }; if !context.state.windText.isEmpty { Text(context.state.windText).font(.system(size: 12)).foregroundColor(.white) }; if context.state.aqi >= 0 { Text("空气质量 \(Int(context.state.aqi.rounded()))").font(.system(size: 12)).foregroundColor(.white) }; if context.state.feelsLike > -900 { Text("体感温度 \(Int(context.state.feelsLike.rounded()))°").font(.system(size: 12)).foregroundColor(.white) } }.offset(y: -6) } }
                DynamicIslandExpandedRegion(.bottom) {
                    if !context.state.quake.isEmpty { EmptyView() } else if context.state.quake.isEmpty && context.state.navActive { EmptyView() } else if context.state.quake.isEmpty { EmptyView() }
                }
            } compactLeading: {
                if !context.state.quake.isEmpty { Image(systemName: "exclamationmark.triangle.fill").font(.system(size: 18, weight: .bold)).foregroundColor(.yellow) } else if context.state.navActive { Image(systemName: context.state.navIcon).font(.system(size: 18, weight: .bold)).foregroundColor(.green) } else if context.state.smallMode == 1 { Image(systemName: "gauge.with.dots.needle.33percent").font(.system(size: 18)).foregroundColor(.green) } else if context.state.smallMode == 2 { HStack(spacing: 2) { Image(systemName: "location.north.fill").font(.system(size: 12)).foregroundColor(.blue); Text("\(Int(context.state.heading))°").font(.system(size: 14, weight: .semibold)).foregroundColor(.white) } } else { Image(systemName: "location.north.fill").font(.system(size: 18)).foregroundColor(.blue) }
            } compactTrailing: {
                if !context.state.quake.isEmpty { if context.state.quakeCountdown > 1 && context.state.quakeEnd > Date().timeIntervalSince1970 { Text(timerInterval: Date()...Date(timeIntervalSince1970: context.state.quakeEnd), countsDown: true).font(.system(size: 14, weight: .bold)).foregroundColor(.yellow).monospacedDigit().frame(width: 42, alignment: .trailing) } else { Text("已到达").font(.system(size: 15, weight: .bold)).foregroundColor(.yellow) } } else if context.state.navActive { Text(context.state.navTurnDistance).font(.system(size: 15, weight: .semibold)).foregroundColor(.white) } else if context.state.smallMode == 1 { Text("\(Int(max(0, context.state.speed).rounded())) km/h").font(.system(size: 15, weight: .semibold)).foregroundColor(.white) } else if context.state.smallMode == 2 { Text("\(Int(max(0, context.state.speed).rounded())) km/h").font(.system(size: 14, weight: .semibold)).foregroundColor(.white) } else { Text("\(context.state.direction) \(Int(context.state.heading))°").font(.system(size: 15, weight: .semibold)).foregroundColor(.white) }
            } minimal: {
                Image(systemName: !context.state.quake.isEmpty ? "exclamationmark.triangle.fill" : (context.state.navActive ? context.state.navIcon : "location.north.fill")).foregroundColor(!context.state.quake.isEmpty ? .yellow : (context.state.navActive ? .green : .blue))
            }
        }
    }
}
