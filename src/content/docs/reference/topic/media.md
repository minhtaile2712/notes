---
title: media
---

# media

- VOD: Video on Demand
- LL-HLS: Low-Latency HTTP Live Streaming (HLS)
- NVR: Network Video Recorder
- RTSP: Real-Time Streaming Protocol
- RTP: Real-time Transport Protocol
- ONVIF: Open Network Video Interface Forum. See https://www.onvif.org/profiles/
- PTZ: Pan (horizontal) Tilt (vertical) Zoom

https://ndi.video/
https://developer.apple.com/documentation/http-live-streaming/enabling-low-latency-http-live-streaming-hls

https://jetkvm.com/
https://pikvm.org/
https://github.com/sipeed/NanoKVM

Codec Comparison

| Codec | Compression | Latency   | HW Encode | HW Decode  | Royalties               |
| ----- | ----------- | --------- | --------- | ---------- | ----------------------- |
| H.264 | Good        | Excellent | Universal | Universal  | Yes (free for most use) |
| H.265 | Better      | Good      | Common    | Common     | Yes                     |
| AV1   | Best        | Poor (SW) | New GPUs  | Widespread | No                      |
| VP9   | Better      | Good      | Limited   | Common     | No                      |

Containers

| Container    | Streams          | Random Seek    | Streaming            | Notes                  |
| ------------ | ---------------- | -------------- | -------------------- | ---------------------- |
| MP4          | Video+Audio+Subs | ✅ (moov atom) | ⚠️ (needs faststart) | Most compatible        |
| MKV          | Everything       | ✅             | ⚠️                   | Flexible, open         |
| TS (MPEG-TS) | Video+Audio      | ❌             | ✅                   | Designed for streaming |
| WebM         | Video+Audio      | ✅             | ✅                   | Browser-native         |
| MOV          | Video+Audio      | ✅             | ⚠️                   | Apple ecosystem        |

## WebM

- WebM is a file format, is the container, the box.
- WebM is based on the Matroska (.mkv) file structure, but optimized specifically for web browsers.
- WebM is an open-source, royalty-free.
- Video Codecs allowed inside WebM: VP8, VP9, or AV1.
- Audio Codecs allowed inside WebM: Vorbis or Opus.

## FFmpeg

## Others

```
RTSP
Container: RTP (Real-time Transport Protocol) wraps H.264/H.265 NAL units
Control: RTCP (monitors quality, sync), RTSP (play/pause/seek commands)
Transport: UDP (preferred, low latency) or TCP fallback
P2P Tunneling: STUN/TURN/ICE for NAT traversal (same tech as WebRTC)

Imou => Dahua Technology
EZVIZ => Hikvision
Tapo => TP-Link

https://www.home-assistant.io/

https://frigate.video/
https://github.com/blakeblackshear/frigate

https://shinobi.video/

```

```sh
ffmpeg -f v4l2 -i /dev/video4 \
       -vcodec libx264 \
       -tune zerolatency \
       -preset ultrafast \
       -b:v 2M \
       -f rtsp rtsp://localhost:8554/cam
```
