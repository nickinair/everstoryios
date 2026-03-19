//
//  ContentView.swift
//  everstory
//
//  Created by nickni on 2026/3/11.
//

import SwiftUI

private struct Post: Identifiable {
    let id = UUID()
    let title: String
    let authorName: String
    let likes: Int
    let imageSymbol: String
}

private struct PostCardView: View {
    let post: Post

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ZStack {
                LinearGradient(
                    colors: [
                        Color.orange.opacity(0.25),
                        Color.purple.opacity(0.25),
                        Color.blue.opacity(0.25),
                    ],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                VStack(spacing: 10) {
                    Image(systemName: post.imageSymbol)
                        .font(.system(size: 44, weight: .semibold))
                        .foregroundStyle(.tint)
                    Text(" ")
                        .font(.caption)
                        .foregroundColor(.clear)
                }
            }
            .frame(height: 158)
            .clipped()

            VStack(alignment: .leading, spacing: 10) {
                Text(post.title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                    .lineLimit(2)

                HStack(alignment: .center, spacing: 10) {
                    HStack(spacing: 8) {
                        Image(systemName: "person.crop.circle.fill")
                            .font(.system(size: 20))
                            .foregroundStyle(.orange)
                        Text(post.authorName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    Spacer(minLength: 0)

                    HStack(spacing: 4) {
                        Image(systemName: "heart")
                            .font(.system(size: 12))
                            .foregroundStyle(.secondary)
                        Text("\(post.likes)")
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }
            }
            .padding(12)
        }
        .background(Color(.systemBackground))
        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
        .shadow(color: Color.black.opacity(0.06), radius: 10, x: 0, y: 6)
    }
}

private struct EverstoryHomeView: View {
    private let columns: [GridItem] = [
        GridItem(.flexible(), spacing: 12),
        GridItem(.flexible(), spacing: 12),
    ]

    private let tabBarHeight: CGFloat = 90

    private var posts: [Post] = [
        .init(title: "凭据供给的日子：外婆的藏身处", authorName: "李四", likes: 89, imageSymbol: "books.vertical"),
        .init(title: "那个夏天的故事：从半导体听到的世界", authorName: "王五", likes: 256, imageSymbol: "radio"),
        .init(title: "文学的黄金时刻：诗歌与远方", authorName: "陈七", likes: 19, imageSymbol: "book.closed"),
        .init(title: "零零零的年货：大家伙奶奶的眼睛", authorName: "周八", likes: 312, imageSymbol: "gift"),
        .init(title: "把日子折成纸：一段温柔的远行", authorName: "赵九", likes: 42, imageSymbol: "map"),
        .init(title: "旧照片里的光：我们一起长大", authorName: "孙十", likes: 73, imageSymbol: "photo"),
    ]

    var body: some View {
        VStack(spacing: 0) {
            header

            ScrollView(showsIndicators: false) {
                LazyVGrid(columns: columns, spacing: 12) {
                    ForEach(posts) { post in
                        PostCardView(post: post)
                    }
                }
                .padding(.horizontal, 16)
                .padding(.bottom, tabBarHeight)
            }
            .background(Color(.systemGroupedBackground))
        }
        .background(Color(.systemGroupedBackground))
    }

    private var header: some View {
        HStack(spacing: 12) {
            HStack(spacing: 14) {
                Text("关注")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.primary)
                Text("发现")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Text("北京")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Image(systemName: "camera.fill")
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(.orange)
        }
        .padding(.horizontal, 16)
        .padding(.top, 8)
        .padding(.bottom, 10)
        .background(Color(.systemBackground).opacity(0.9))
    }
}

private enum AppTab: CaseIterable, Hashable {
    case home
    case messages
    case bookmarks
    case profile

    var icon: String {
        switch self {
        case .home: "house.fill"
        case .messages: "book.closed.fill"
        case .bookmarks: "tray.full.fill"
        case .profile: "person.crop.circle.fill"
        }
    }

    var title: String {
        switch self {
        case .home: "首页"
        case .messages: "广场"
        case .bookmarks: "收藏"
        case .profile: "我的"
        }
    }
}

private struct CustomTabBar: View {
    let selected: AppTab
    let onSelect: (AppTab) -> Void
    let onCompose: () -> Void

    private let fabSize: CGFloat = 64

    var body: some View {
        ZStack(alignment: .top) {
            Rectangle()
                .fill(Color(.systemBackground))
                .shadow(color: Color.black.opacity(0.10), radius: 18, x: 0, y: -8)
                .frame(height: 90)

            HStack(spacing: 0) {
                tabButton(for: .home)
                tabButton(for: .messages)

                Spacer(minLength: 0)
                    .frame(width: fabSize)

                tabButton(for: .bookmarks)
                tabButton(for: .profile)
            }
            .padding(.horizontal, 22)
            .padding(.bottom, 14)

            Button(action: onCompose) {
                ZStack {
                    Circle()
                        .fill(Color.orange)
                        .shadow(color: Color.orange.opacity(0.35), radius: 10, x: 0, y: 8)
                    Image(systemName: "plus")
                        .font(.system(size: 22, weight: .bold))
                        .foregroundStyle(.white)
                }
            }
            .frame(width: fabSize, height: fabSize)
            .offset(y: -26)
            .accessibilityLabel("新建")
        }
        .frame(height: 90)
    }

    @ViewBuilder
    private func tabButton(for tab: AppTab) -> some View {
        Button {
            onSelect(tab)
        } label: {
            VStack(spacing: 4) {
                Image(systemName: tab.icon)
                    .font(.system(size: 18, weight: .semibold))
                    .foregroundStyle(selected == tab ? Color.orange : Color.secondary)
                Text(tab.title)
                    .font(.caption2)
                    .foregroundStyle(selected == tab ? Color.orange : Color.secondary)
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.plain)
    }
}

private struct PlaceholderView: View {
    let title: String

    var body: some View {
        VStack(spacing: 12) {
            Image(systemName: "sparkles")
                .font(.system(size: 28, weight: .semibold))
                .foregroundStyle(.orange)
            Text(title)
                .font(.title3.weight(.semibold))
                .foregroundStyle(.primary)
            Text("这里先用占位 UI。")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }
}

private struct ComposeView: View {
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationStack {
            VStack(alignment: .leading, spacing: 16) {
                Text("新建内容")
                    .font(.title2.weight(.semibold))

                Text("把这里换成你的发布表单即可。")
                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Spacer()
            }
            .padding(16)
            .navigationTitle("发布")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button("完成") { dismiss() }
                }
            }
        }
    }
}

struct ContentView: View {
    @State private var selectedTab: AppTab = .home
    @State private var isShowingCompose = false

    var body: some View {
        ZStack(alignment: .bottom) {
            Group {
                switch selectedTab {
                case .home:
                    EverstoryHomeView()
                case .messages:
                    PlaceholderView(title: "广场")
                case .bookmarks:
                    PlaceholderView(title: "收藏")
                case .profile:
                    PlaceholderView(title: "我的")
                }
            }
            .ignoresSafeArea(edges: .bottom)

            CustomTabBar(
                selected: selectedTab,
                onSelect: { selectedTab = $0 },
                onCompose: { isShowingCompose = true }
            )
        }
        .sheet(isPresented: $isShowingCompose) {
            ComposeView()
        }
    }
}

#Preview {
    ContentView()
}
