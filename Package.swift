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

let nsVersion = "9.2.0-next.2026-12-11-48877744192"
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
            checksum: "403b660d78e0aa0bcd4c6ceb6c2026de60d10665cdac05e24433ab4541244c5d"
        ),
        .binaryTarget(
            name: "TKLiveSync",
            url: "\(releaseBase)/TKLiveSync.xcframework.zip",
            checksum: "d670d190218439df2cd9681eb87921413897c54f6805d3563bd3ca772e89c500"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbe",
            url: "\(releaseBase)/NativeScriptLeakProbe.xcframework.zip",
            checksum: "21cdafbeb8b1514cb0992bf6b044ba501e700e96ffbcd1c811559df637bd8cc4"
        ),
        .binaryTarget(
            name: "NativeScriptDefaultMetadata",
            url: "\(releaseBase)/NativeScriptDefaultMetadata.xcframework.zip",
            checksum: "9cbcaf04d172879e2ab1a3741e8d7f70c50076aa24aef4d3ad14722b3657e6d4"
        ),
        .binaryTarget(
            name: "NativeScriptVisionOS",
            url: "\(releaseBase)/NativeScript.visionos.xcframework.zip",
            checksum: "7efe78212920158a7528555e63a8fb8a107dce46fbd470160ef76a785cda7eef"
        ),
        .binaryTarget(
            name: "TKLiveSyncVisionOS",
            url: "\(releaseBase)/TKLiveSync.visionos.xcframework.zip",
            checksum: "2d01cb2257b0855ef94cbd5bf0a56cba46f4fec4cee9df64518bea3877fed6f9"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbeVisionOS",
            url: "\(releaseBase)/NativeScriptLeakProbe.visionos.xcframework.zip",
            checksum: "2fa26079f068110c68eea412ae3674658ec673005334a3b8d931326f2175eaab"
        ),
        .binaryTarget(
            name: "NativeScriptTvOS",
            url: "\(releaseBase)/NativeScript.tvos.xcframework.zip",
            checksum: "e8386886c6a7f6171ee2d5b9ab393eee183dc4923f063a7c4125e6715bcac144"
        ),
        .binaryTarget(
            name: "TKLiveSyncTvOS",
            url: "\(releaseBase)/TKLiveSync.tvos.xcframework.zip",
            checksum: "b163100c21c1fe1c7299fe2b72d3a440d5363e5b2a9d5d832f9a39833c592596"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbeTvOS",
            url: "\(releaseBase)/NativeScriptLeakProbe.tvos.xcframework.zip",
            checksum: "1a346f2d351399095547c12872f8004d45c46e096949a5e0d38770813cfa1223"
        ),
    ]
)
