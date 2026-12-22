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

let nsVersion = "9.2.0"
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
            checksum: "8213795169894ddc1c2b7addf5a8d70f8fc705d32aa4ec817d9693a1c493bbca"
        ),
        .binaryTarget(
            name: "TKLiveSync",
            url: "\(releaseBase)/TKLiveSync.xcframework.zip",
            checksum: "10ecd28138698144c03f79d5dc0d77cc0bbbfa6a7daef9b60642db67ab7aa2f7"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbe",
            url: "\(releaseBase)/NativeScriptLeakProbe.xcframework.zip",
            checksum: "d2b2e7db20ad797ade6a70b2228a6e72254d527f5f9fe25e4226c35e1f3795e7"
        ),
        .binaryTarget(
            name: "NativeScriptDefaultMetadata",
            url: "\(releaseBase)/NativeScriptDefaultMetadata.xcframework.zip",
            checksum: "bf0b15d563fe332949fc1232ae2eaa76afa482d03aea678b08fc36139427414a"
        ),

        .binaryTarget(
            name: "NativeScriptVisionOS",
            url: "\(releaseBase)/NativeScript.visionos.xcframework.zip",
            checksum: "125497756b373cd8fb9d4f9a2a4dcb9ffbf1324018b2ba9ab72c3c6679ea833b"
        ),
        .binaryTarget(
            name: "TKLiveSyncVisionOS",
            url: "\(releaseBase)/TKLiveSync.visionos.xcframework.zip",
            checksum: "fe653bbada37f0931b0048a4200991b827f1b60c41d131a25da13ac93c50431c"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbeVisionOS",
            url: "\(releaseBase)/NativeScriptLeakProbe.visionos.xcframework.zip",
            checksum: "93dfde1e6253ef9209681f377784c15c3f9c6942e7d4bcb00b223bf16eb0e766"
        ),
        .binaryTarget(
            name: "NativeScriptTvOS",
            url: "\(releaseBase)/NativeScript.tvos.xcframework.zip",
            checksum: "726afdca91572e818c96d003384ab19deb49ff43fd8e1f00b22fc4a10c0ab86f"
        ),
        .binaryTarget(
            name: "TKLiveSyncTvOS",
            url: "\(releaseBase)/TKLiveSync.tvos.xcframework.zip",
            checksum: "4cd99a42413cf329c61db4a8e95fb2657d368b257ab6e1ba2d38deb90a3be696"
        ),
        .binaryTarget(
            name: "NativeScriptLeakProbeTvOS",
            url: "\(releaseBase)/NativeScriptLeakProbe.tvos.xcframework.zip",
            checksum: "bb5e17b9f4869719d67a1798f7e138c4414bfd4ea8c3de11a9dc182b2a51b7ff"
        ),
    ]
)
