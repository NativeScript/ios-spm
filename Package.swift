// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.
//
// GENERATED FILE — DO NOT EDIT BY HAND.
// Emitted per release by scripts/generate-spm-manifest.mjs in
// github.com/NativeScript/ios. Every target points at an asset of the
// release's GitHub Release (SwiftPM eagerly downloads every binaryTarget in a
// resolved manifest, so a target without an uploaded asset would break
// resolution for every consumer of that version).
//
// Copyright OpenJS Foundation and other contributors, https://openjsf.org
//
// Permission is hereby granted, free of charge, to any person obtaining a copy
// of this software and associated documentation files (the "Software"), to deal
// in the Software without restriction, including without limitation the rights
// to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
// copies of the Software, and to permit persons to whom the Software is
// furnished to do so, subject to the following conditions:
//
// The above copyright notice and this permission notice shall be included in
// all copies or substantial portions of the Software.
//
// THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
// IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
// FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
// AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
// LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
// OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
// THE SOFTWARE.

import PackageDescription

let nsVersion = "9.2.1"
let releaseBase = "https://github.com/NativeScript/ios/releases/download/v\(nsVersion)"

let package = Package(
    name: "NativeScriptSDK",
    platforms: [
        .iOS(.v15),
        .macCatalyst(.v15),
        // XROS_DEPLOYMENT_TARGET of the frameworks; .v2 needs tools-version 6.0.
        .visionOS("2.0"),
        // TVOS_DEPLOYMENT_TARGET of the frameworks.
        .tvOS(.v15),
    ],
    products: [
        // iOS family (iphoneos + iphonesimulator + Mac Catalyst). Apps built by
        // the NativeScript CLI link their own metadata and use this product.
        .library(name: "NativeScript", targets: ["NativeScript", "TKLiveSync", "NativeScriptLeakProbe"]),
        // For embedding NativeScript into an existing app: also bundles default
        // iOS SDK metadata, used when the host provides none of its own.
        .library(name: "NativeScriptSDK", targets: ["NativeScript", "TKLiveSync", "NativeScriptLeakProbe", "NativeScriptDefaultMetadata"]),

        // visionOS family (xros + xrsimulator)
        .library(name: "NativeScriptVisionOS", targets: ["NativeScriptVisionOS", "TKLiveSyncVisionOS", "NativeScriptLeakProbeVisionOS"]),
        // tvOS family (appletvos + appletvsimulator)
        .library(name: "NativeScriptTvOS", targets: ["NativeScriptTvOS", "TKLiveSyncTvOS", "NativeScriptLeakProbeTvOS"]),
    ],
    dependencies: [],
    targets: [
        .binaryTarget(
            name: "NativeScript",
            url: "\(releaseBase)/NativeScript.xcframework.zip",
            checksum: "cd6d42baa683f6effb81c0483860673e5b8a4d9744adaa75a36f496f74cb1358"
        ),
        .binaryTarget(
            name: "TKLiveSync",
            url: "\(releaseBase)/TKLiveSync.xcframework.zip",
            checksum: "3b409a80e135448376c733509acda1271bc739b9f2037af6882b45e2d8c427b1"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbe",
            url: "\(releaseBase)/NativeScriptLeakProbe.xcframework.zip",
            checksum: "f984fb7597ce6889dd55edd8ea96c69eaa7085288bc6126de8ccf964aed2763d"
        ),
        .binaryTarget(
            name: "NativeScriptDefaultMetadata",
            url: "\(releaseBase)/NativeScriptDefaultMetadata.xcframework.zip",
            checksum: "f6493de663dab90ab9cb82e1e0bd9fc949055c8ab8755e39c5d0668d096f8d31"
        ),

        .binaryTarget(
            name: "NativeScriptVisionOS",
            url: "\(releaseBase)/NativeScript.visionos.xcframework.zip",
            checksum: "03836a48aec976109e3ebd12e1559ac5762c9642edf535c54f52261e51c57df3"
        ),
        .binaryTarget(
            name: "TKLiveSyncVisionOS",
            url: "\(releaseBase)/TKLiveSync.visionos.xcframework.zip",
            checksum: "e40f92658b73d3696b972c64763ba38b625cee093943aa4edef9f08acbf87a82"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbeVisionOS",
            url: "\(releaseBase)/NativeScriptLeakProbe.visionos.xcframework.zip",
            checksum: "3a4ad5cea262852c0cb7fade74eb82d1de49eaf4b8da14f571f946bd67c7da68"
        ),
        .binaryTarget(
            name: "NativeScriptTvOS",
            url: "\(releaseBase)/NativeScript.tvos.xcframework.zip",
            checksum: "2ef616747ac9d17975ee4c04e2abc0075ae3d51b29c6ff4ee26018d7504dffbb"
        ),
        .binaryTarget(
            name: "TKLiveSyncTvOS",
            url: "\(releaseBase)/TKLiveSync.tvos.xcframework.zip",
            checksum: "bd4928819a3bb255f16bf65f673b28da2841c6573b70f62771db10ae521cccfa"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbeTvOS",
            url: "\(releaseBase)/NativeScriptLeakProbe.tvos.xcframework.zip",
            checksum: "fe9afb88e33c4dbc8fdd99e2ba4dd030641189368365843b878ee51df53ba26c"
        ),
    ]
)
