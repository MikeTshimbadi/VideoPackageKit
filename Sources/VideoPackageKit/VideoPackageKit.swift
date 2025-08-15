// The Swift Programming Language
// https://docs.swift.org/swift-book

import SwiftUI
import AVKit

public struct VideoPlayerView: View {
    private let videoURL: URL

    public init(videoURL: URL) {
        self.videoURL = videoURL
    }

    public var body: some View {
        VideoPlayer(player: AVPlayer(url: videoURL))
            .onAppear {
                // Auto-play when the view appears
                AVPlayer(url: videoURL).play()
            }
            .ignoresSafeArea()
    }
}
