import SwiftUI
import UniformTypeIdentifiers

struct Patch: Identifiable {
    let id = UUID()
    let name: String
    var isOn = false
}

struct ContentView: View {
    @State private var tab = 1
    @State private var showImporter = false
    @State private var patches: [Patch] = [
        Patch(name: "AIMBOT ANTENA FAZCHIK"),
        Patch(name: "AIM LOCK FAZCHIK"),
        Patch(name: "BODY ANTENA FAZCHIK"),
        Patch(name: "AIM NECK FAZCHIK"),
        Patch(name: "AIMHEAD FAZCHIK"),
        Patch(name: "AIMBODY FAZCHIK")
    ]

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.black.ignoresSafeArea()
            VStack(spacing: 12) {
                HStack {
                    Image(systemName: "arrow.triangle.2.circlepath")
                    Spacer()
                    Text("Сервер подключён • 1.0.0")
                        .font(.caption.bold())
                        .padding(.horizontal, 12).padding(.vertical, 7)
                        .background(.white.opacity(0.12), in: Capsule())
                    Spacer()
                    Button { showImporter = true } label: {
                        Image(systemName: "plus").font(.title3.bold())
                    }
                }
                .foregroundStyle(.white)
                .padding(.horizontal)

                if tab == 0 { home }
                else if tab == 1 { aim }
                else if tab == 2 { simple("MOD SKIN", ["ALOK COLLECTION", "OTHER SKINS"]) }
                else if tab == 3 { simple("FPS", ["144 FPS FAZCHIK"]) }
                else { simple("More", ["Account", "Settings"]) }
            }
            .padding(.top, 8)
            .padding(.bottom, 86)
            tabBar
        }
        .fileImporter(isPresented: $showImporter,
                      allowedContentTypes: [.data],
                      allowsMultipleSelection: true) { result in
            guard case .success(let urls) = result else { return }
            for url in urls {
                let name = url.deletingPathExtension()
                    .lastPathComponent.uppercased()
                patches.insert(Patch(name: name), at: 0)
            }
            tab = 1
        }
    }

    var aim: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                Label("AIM", systemImage: "scope").font(.headline)
                Text("Select an available patch")
                    .font(.caption).foregroundStyle(.gray)
                HStack {
                    Text("Free Fire - Normal")
                        .frame(maxWidth: .infinity).padding(8)
                        .background(.white.opacity(0.18),
                                    in: RoundedRectangle(cornerRadius: 10))
                    Text("Free Fire Max").frame(maxWidth: .infinity)
                }
                .font(.caption.bold())
            }
            .foregroundStyle(.white)
            .padding()
            .background(.white.opacity(0.07),
                        in: RoundedRectangle(cornerRadius: 18))
            .padding(.horizontal)

            ScrollView {
                VStack(spacing: 10) {
                    ForEach($patches) { $patch in
                        HStack(spacing: 12) {
                            Image(systemName: "bolt.fill")
                                .foregroundStyle(patch.isOn ? .green : .white)
                            VStack(alignment: .leading, spacing: 3) {
                                Text(patch.name).font(.subheadline.bold())
                                Text(patch.isOn ? "Yoqilgan" : "O'chirilgan")
                                    .font(.caption)
                                    .foregroundStyle(patch.isOn ? .green : .gray)
                            }
                            Spacer()
                            Button(patch.isOn ? "O'CHIRISH" : "YOQISH") {
                                patch.isOn.toggle()
                            }
                            .font(.caption2.bold())
                            .foregroundStyle(patch.isOn ? .red : .green)
                            .padding(.horizontal, 10).padding(.vertical, 7)
                            .overlay(RoundedRectangle(cornerRadius: 8)
                                .stroke(patch.isOn ? .red : .green))
                        }
                        .foregroundStyle(.white)
                        .padding()
                        .background(.white.opacity(0.07),
                                    in: RoundedRectangle(cornerRadius: 18))
                    }
                }
                .padding(.horizontal)
            }
        }
    }

    var home: some View {
        VStack(spacing: 12) {
            VStack(alignment: .leading) {
                Text("WINTER EDITION").font(.caption2).foregroundStyle(.gray)
                Text("FazchikLite").font(.largeTitle.bold())
            }
            .foregroundStyle(.white)
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding()
            .background(.white.opacity(0.1),
                        in: RoundedRectangle(cornerRadius: 22))
            .padding(.horizontal)
            simpleRows(["Cleaner", "Reset Guest"])
            Text("Access verified   License Active")
                .font(.caption).foregroundStyle(.green)
            Spacer()
        }
    }

    func simple(_ title: String, _ rows: [String]) -> some View {
        VStack(spacing: 12) {
            Text(title).font(.headline).foregroundStyle(.white)
            simpleRows(rows)
            Spacer()
        }
    }

    func simpleRows(_ rows: [String]) -> some View {
        VStack(spacing: 10) {
            ForEach(rows, id: \.self) { row in
                HStack {
                    Text(row).bold()
                    Spacer()
                    Image(systemName: "chevron.right").foregroundStyle(.gray)
                }
                .foregroundStyle(.white)
                .padding()
                .background(.white.opacity(0.07),
                            in: RoundedRectangle(cornerRadius: 18))
            }
        }
        .padding(.horizontal)
    }

    var tabBar: some View {
        HStack {
            tabButton(0, "house.fill", "Home")
            tabButton(1, "scope", "Aim")
            tabButton(2, "tshirt.fill", "Skin")
            tabButton(3, "square.grid.2x2.fill", "Misc")
            tabButton(4, "ellipsis", "More")
        }
        .padding(10)
        .background(.white.opacity(0.1),
                    in: RoundedRectangle(cornerRadius: 26))
        .padding(.horizontal, 14)
        .padding(.bottom, 10)
    }

    func tabButton(_ index: Int, _ icon: String, _ title: String) -> some View {
        Button { tab = index } label: {
            VStack(spacing: 3) {
                Image(systemName: icon)
                Text(title).font(.caption2)
            }
            .foregroundStyle(tab == index ? .white : .gray)
            .frame(maxWidth: .infinity)
            .padding(.vertical, 7)
            .background(tab == index ? .white.opacity(0.14) : .clear,
                        in: RoundedRectangle(cornerRadius: 18))
        }
    }
}
