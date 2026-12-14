---
title: hardware
---

# Hardware

- PH1 3mm, PH0 2.5mm, PH00 2 mm, PH000 1.5 mm, PH0000 1 mm

## USB

- USB 3.2 Gen 1: 5Gbps ~ 625 MB/s => 2.5GbE (USB 3.0)
- USB 3.2 Gen 2: 10Gbps ~ 1.25 GB/s => 5GbE
- USB 3.2 Gen 2x2: 20Gbps ~ 2.5 GB/s => 10GbE

## Laptop

ThinkPad w/o notch: T14g4, T14Sg4, X1Cg9, X13g3

P1 Gen 4 benefits:

- The first to have
  - PCIe 4.0 x4
  - 16:10 screen, especially with 600nits and glossy
  - 2x3200 slots for ram
  - av1 decoding
- The last to still have
  - ddr4 ram

## Phone

As of 2026, BBK Electronics includes Oppo, OnePlus (Oppo sub), Realme, Vivo and IQOO (Vivo sub).

9a 23w 5100mah
9 pro xl 37w 5060mah
9/9 pro 27w 4700mah
8a 18w 4492mah
8 pro 30w 5050mah
8 27w 4575mah
6 pro 30w 5003mah

## Network

- https://www.wiisfi.com/
- https://github.com/quytttb/immortalwrt-mt798x-rebase/tree/main
- MediaTek MT7981B (Filogic 820):
  - GL.iNet GL-MT3000 (Beryl AX): RAM D4 512, ROM 256.
  - Xiaomi AX3000T: RAM D3 256, ROM 128.
  - Viettel SDMC NR3053: RAM D3 512, ROM 256.

- Realtek PCIe: https://www.realtek.com/Download/List?cate_id=584
  - RTL8125(B(G)) 2.5Gbps, RTL8126 5GbE, RTL8127 10GbE
- Realtek USB: https://www.realtek.com/download/List?cate_id=585
  - RTL8156(B(G)) 2.5Gbps, RTL8157 5GbE, RTL8159 10GbE

## Display

| Version  | Max Bandwidth | Resolutions / Refresh Rates    |
| -------- | ------------- | ------------------------------ |
| DP 1.0-1 | 10.8 Gbps     | fhd144, 2k85, 4K30             |
| DP 1.2   | 21.6 Gbps     | fhd240, 2k165, 4K60, 5k30      |
| DP 1.3   | 32.4 Gbps     | 4K120, 5k60, 8K30              |
| DP 1.4   | 32.4 Gbps     | 4K120, 5k60, 8K60/DSC          |
| DP 2.0   | 77.4 Gbps     | 4K240, 8K85, 10K60, dual 4K144 |
| DP 2.1   | 77.4 Gbps     | Add cable alignment w/ USB4    |

| Version    | Max Bandwidth | Resolutions / Refresh Rates    |
| ---------- | ------------- | ------------------------------ |
| HDMI 1.0-1 | 4.9 Gbps      | fhd60                          |
| HDMI 1.2   | 4.9 Gbps      | fhd60, 2k30                    |
| HDMI 1.3   | 10.2 Gbps     | fhd120, 2k75                   |
| HDMI 1.4   | 10.2 Gbps     | fhd120, 2k75, 4K30             |
| HDMI 2.0   | 18 Gbps       | 4K60, fhd240, 2k144            |
| HDMI 2.1   | 48 Gbps       | 4K144, 8K60, 10K120, 4K240/DSC |

4K60 needs HDMI 2.0 or DP 1.2
4K120Hz needs HDMI 2.1 or DP 1.4

- Asus B75M-A: HDMI 1.1
- HDMI 1.4, DP 1.2:
  - ThinkPad T480s, X280
  - AMD B450
  - Intel B460
- HDMI 2.0, DP 1.2
  - GTX 9xx
  - Asrock X300
- WX 2100: DP 1.4
- HDMI 2.0, DP 1.4:
  - ThinkStation P350 Tiny, ThinkPad X1C g9, T14s g2
  - GT 1030, GTX 10x0, GTX 16x0, RTX 20x0, RX 4x0, RX 5x0
  - Intel B560
- HDMI 2.1, DP 1.4:
  - RX 6xx0
  - RTX 30x0, RTX 40x0
  - Some AMD B550
- HDMI 2.1, DP 2.1:
  - RX 7xx0, RX 9xx0
  - RTX 50x0

Monitor calculation: 2*100*14.5/sqrt(3072^2+1920^2) = 0.8

Monitor calibration: 27UP600:50,50,50. 27UP850:46,46,50

- Tilt Angle: -5° to 21°
- Swivel Angle: -45° to 45°
- Pivot Angle: -90° to 90°

| Certificate                | Partial    | Full     |
| -------------------------- | ---------- | -------- |
| DisplayHDR True Black 400  | 400 nits   | 250 nits |
| DisplayHDR True Black 500  | 500 nits   | 300 nits |
| DisplayHDR True Black 600  | 600 nits   | 350 nits |
| DisplayHDR True Black 1000 | 1,000 nits | 500 nits |
| DisplayHDR True Black 1400 | 1,400 nits | 700 nits |

## GPU

| Model                 | VP9 decode | AV1 decode | AV1 encode |
| --------------------- | ---------- | ---------- | ---------- |
| RX 5000 series        | v          |            |            |
| RX 6400/RX 6500 XT\*  | v          |            |            |
| RX 6000 series        | v          | v          |            |
| RX 7000 series        | v          | v          | v          |
| \_                    |
| 2/3/5000G (VEGA)      | v          |            |            |
| 6000U/H (600M)        | v          | v          |            |
| 7000U/H, 8000G (700M) | v          | v          | v          |
| \_                    |
| 7th                   | v          |            |            |
| 11th                  | v          | v          |            |
| 15th (Core Ultra 2nd) | v          | v          | v          |
| \_                    |
| 7th mobile            | v          |            |            |
| 11th mobile           | v          | v          |            |
| 14th (Core Ultra 1st) | v          | v          | v          |
| \_                    |
| Arc dGPU              | v          | v          | v          |
| \_                    |
| GTX 900 series        | v          |            |            |
| RTX 3000 series       | v          | v          |            |
| RTX 4000 series       | v          | v          | v          |
| \_                    |
| M1                    | v          |            |            |
| M3                    | v          | v          |            |
| M5 Pro                | v          | v          | v          |

- \*RX 6400/RX 6500 XT doesn't have hardware encoder.
- RX 550 record better in HEVC than in H.264.

- Radeon HD 7000 series - first to support PCI-Express 3.0.
  - High-End: 7970, 7950. Mid-Range: 7870, 7850. Entry-Level: 7770, 7750
- Radeon 200 series: same gen with FirePro W2100. Some rebranded cards:
  - R9 280X 250W: HD 7970 250W \*\*, %<= GTX 1050 Ti, %>=GTX 960 120W \*\*
  - R9 280 200W: HD 7950 200W \*\*, %= GTX 1050 75W
  - R9 270X 180W \*\* : HD 7870 175W \*\*, %= GTX 950 90W \*\*
  - R9 270 150W \*\* : HD 7870 175W \*\*, %= RX 560 75W
  - R7 265 150W, R7 370 110W: HD 7850 130W %>= GTX 750 Ti 60W \*\*
  - R7 260X 115W \*\*: HD 7790 85W \*\* %>= GTX 650 Ti 110W \*\* %= RX 550 50W
  - R7 250X 80W \*\*: HD 7770 80W \*\* %= GT 1030
  - R7 250 65W \*\*, R5 240: HD 7750 \*\*

- PCIe x4 cards:
  - PCIe 4.0 x4: AMD Radeon RX 6400, AMD Radeon RX 6500 XT
  - PCIe 3.0 x4: NVIDIA GeForce GT 1030

- Youtube codec used:
  - 2k or 4k: vp09
  - 1080 or below: av01
  - h264ify: avc01 mp4a, Youtube support 1080 or below only

```
GCN 4th Gen — "Arctic Islands / Polaris"
Linux Kernel Code: GFX8 (shares the base ISA profile with GCN 3)

Key Upgrade: Shipped on a much smaller 14nm processing node. This generation brought massive energy efficiency, native DisplayPort 1.4 and HDMI 2.0 outputs across almost all tiers, and native out-of-the-box hardware decoding for 4K HEVC streams.

Popular Workplace/Budget Cards:

Radeon Pro WX 2100 / WX 3100 / WX 4100 (Modern, sleek, single-slot workstation standards)

Radeon RX 460 / RX 550 / RX 560 (Budget desktop media kings)

Radeon RX 470 / 480 / 570 / 580 (Hugely popular mid-range gaming cards)
```

## Mini PC

ThinkCentre M Series Tiny:

- ThinkCentre M91/M91p (no Tiny): Intel 2nd
- ThinkCentre M92/M92p/M72e Tiny: Intel 3rd, no slot.
- M93/M93p Tiny: Intel 4th, no slot.
- M900x/M900/M700 Tiny: Intel 6th, no slot.
- M910x/M910/M710 Tiny: Intel 7th, no slot.
- M920x Tiny/M920 Tiny (M920q)/ M720 Tiny (M720q): Intel 8th/9th.
  - M920x has a slot with Radeon RX 560 4GB pre-installed.
  - M920q has a slot.
  - M720q has a slot.
- M70q, M80q, M90q (PCIe slot): Intel 10th and later, x8 slot.
- M75q: AMD, no slot.

| ThinkCentre M75q Tiny    | CPU        | RAM  | Storage    |
| ------------------------ | ---------- | ---- | ---------- |
| M75q (2020)              | Ryzen 3000 | DDR4 | M.2 + 2.5" |
| M75q Gen 2 (2021)        | Ryzen 4000 | DDR4 | M.2 + 2.5" |
| M75q "Ryzen 5000" (2022) | Ryzen 5000 | DDR4 | M.2 + 2.5" |
| M75q Gen 5 (2024-2026)   | Ryzen 8000 | DDR5 | M.2 + 2.5" |

ThinkStation P Series Tiny:

- ThinkStation P320 Tiny: 7th, d4-2400, HD630
- ThinkStation P330 Tiny: 8/9th, UHD630
  - i3 d4-2400, i5/i7/i9 d4-2666
- ThinkStation P340 Tiny: 10th, UHD630
  - i3/i5 d4-2666, i7/i9 d4-2933
- ThinkStation P350 Tiny: 11th
  - i3 10th d4-2666 UHD630, i5/i7/i9 11th d4-3200 UHD750
- ThinkStation P360 Tiny: 12th, d5-4800
  - i3 UHD730, i5/i7/i9 UHD770
- ThinkStation P3 Tiny: 13th/14th
  - i3 UHD730, i5/i7/i9 UHD770.
  - i3 13th/14th, i5 13th d5-4800. i7 13th, i5 14th d5-5600
- ThinkStation P3 Tiny Gen 2 (Intel): Intel Core Ultra Series 2

## Windows XP

- Radeon HD 7000 series.
- Radeon 200 series: up to midrange R9 270, R9 270X.
- Lenovo ThinkCentre M92/M92p/M72e Tiny.
- Lenovo ThinkPad X230/T430/T430s

## CPU

Intel® Core™ i7-3770T 65W
Intel® Core™ i7-3770T 45W
Intel® Core™ i5-3470T 35W
Intel® Xeon® E3-1265L v2 45W
Intel® Xeon® E3-1220L v2 17W

- i3-3220 2c/4t 55W HD2500 PCIe2.0 no AES-NI no VT-d
- i5-3470 4c/4t 77W HD2500 PCIe3.0
- i7-3770 4c/8t 77W HD4000 PCIe3.0
- H61 SATA 3.0Gbps, USB2.0
- B75 SATA 6.0Gbps, USB.0

- Ryzen 7 5700X: 3.4, 4.6, 65W, 4MB, 32MB
- Ryzen 7 5700G: 3.8, 4.6, 65W, 4MB, 16MB
- Ryzen 7 5700D: 3.0, 4.1,105W, 4MB, 96MB
- Ryzen 5 5600X: 3.7, 4.6, 65W, 3MB, 32MB
- Ryzen 5 5600G: 3.9, 4.4, 65W, 3MB, 16MB
- Ryzen 5 5600 : 3.5, 4.4, 65W, 3MB, 32MB

## RAM insert

Slot: 1-2-3-4 or A1-A2-B1-B2
1 stick: 2 or A2
2 stick: 2-4 or A2-B2
3 stick: 2-4 then 1 or A2-B2 then A1
4 stick: 2-4 then 1-3 or A2-B2 then A1-B1
Single rank (1Rx) goes with single rank.
Dual rank (2Rx) goes with dual rank.
Single rank first then dual rank.

- Single-rank RAM has memory chips on one side of the module
- Dual-rank RAM has chips on both sides.
- Dual-rank RAM can offer higher performance for data-intensive tasks by allowing the memory controller to access data from two "layers" or ranks, but it may have slightly looser timings and lower overclocking potential than single-rank.
- Single-rank is often preferred for higher speeds and overclocking, while dual-rank is better for multi-tasking and applications that can benefit from higher bandwidth.
- See this table: https://www.asrock.com/mb/Memory/2xRR_2933-2400.png

- Linux tool to see ram bus speed, mobo model:
  `sudo dmidecode -t memory`,
  `sudo dmidecode -t system`.

## Case

https://vsp.vn/vo-case-may-tinh-vsp-v200-trang.html
https://vsp.vn/vo-case-may-tinh-vsp-v200-plus-trang
https://vsp.vn/case-van-phong-vsp-matx-iatx-v2897.html

# Others

- usb3.0 speed:
  - Copy: 440MB/s read, 300 MB/s write.
  - Crystal 8GB: 460MB/s read, 460MB/s write.
- usb3.2 speed:
  - Copy: 1GB/s read 600 MB/s write.
  - Crystal 8GB: 1050MB/s read, 1050MB/s write.

## Raspberry Pi

- Raspberry Pi 3 Model B+ was released on March 14, 2018.
- Raspberry Pi OS uses LXDE.

## Logitech

```sh
sudo dnf install logiops

sudo tee /etc/logid.cfg << 'EOF'
devices: (
  {
    name: "M720 Triathlon Multi-Device Mouse";
    hiresscroll: {
      hires: true;
    };
    buttons: (
      {
        cid: 0xd0;
        action = {
          type: "Keypress";
          keys: ["KEY_LEFTMETA", "KEY_W"];
        };
      }
    );
  }
);
EOF

# sudo logid -v # or
sudo systemctl enable --now logid
sudo journalctl -u logid -f

# UNDO
sudo rm /etc/logid.cfg
sudo dnf remove logiops
```

```

5600G iGPU
3/30/2023 31.0.12027.9001
185 to 170 practice
165 1816 mid
150 home
162 1776

WX 2100
4/29/2022 30.0.21002.46
88 to 82 1521 practice 79C
74 1918 mid
75 home


RX 550
8/2/2022 31.0.12020.1
145 to 134 1619 practice 82C
117 1954 mid
120 home
130 2019 sumon

2200g igpu
3/30/2023 31.0.12027.9001
125 to 100 practice



P16vg1 amd 7th 4k800nits ok-key old-pow
P16vg1 intel 13th 4k800nits ok-key old-pow
P16vg2 intel 155h 4k800nits old-key old-pow

P16g1 12th 4k600 ok key old-pow
P16g2 13th 14th 4k800 ok key old-pow

P1g5 12th 4k600 ok key old-pow
p1g8 255h 4k800/tandem oled 3.3kx2k600n120hz tb5

T1200 Laptop
RTX 2070, 3080 Laptop
RTX A2000, A3000, A4000, A5000 Laptop
```

## OLED

QD-OLED

- Gen 1 (2022)
  - Key FF & res: 34-inch Ultrawide 3440x1440
  - Max RR: 175 Hz
  - Key monitor: Dell Alienware AW3423DW
- Gen 2 (2024)
  - Key FF & res: 49-inch Super-Ultrawide (5120×1440)
  - Max RR: 240 Hz
  - Key monitor: Samsung Odyssey OLED G9
- Gen 3 (2024-2025)
  - Key FF & res: 27-inch (2560×1440) and 31.5-inch (3840×2160/4K)
  - Max RR: Up to 240 Hz to 360 Hz
  - Key Monitors: Dell Alienware AW3225QF, Asus ROG Swift PG32UCDM
  - Up to 1000 nits peak.
- Gen 4 (2025)
  - Key FF & res:27-inch (4K & 2k variants) and 32-inch (4K)
  - Max RR: Up to 240 Hz to 320 Hz
  - Penta-Tandem 5-stacked layouts
  - up to 500+ nits full-field brightness
- Gen 5 (2026 and Beyond)
  - 34-inch Ultrawide (3440 × 1440) and 32-inch 4K

WOLED

- Gen 1: 2023, RWBG, 240Hz, DHDR-TB400, matte only.
- Gen 2 and Gen 3: 2024-2025, 32" 4k240-1k480, 4k165-1k330 dual mode, 1.5%1300, RGWB,
  DHDR-TB400, matte and glossy.
- Gen 4: 2025, Primary RGB Tandem, Tandem WOLED, 1500, RGWB, DHDR-TB500,
  matte and glossy
- 2026: Primary RGB Tandem 2.0, RGB stripe
  27" 4k RGB stripe

- Gen 3 (2024)
- MLA

PG27UCWM HDR 400, RGB, True Black. $1200 best of the best

FO32U24G HDR 500, RGWB, Real Black Glossy, 1500cdm, 4th-Gen Tandem WOLED 4k $900 better but not available
XG32UQWMS HDR 500, RGWB, TrueBlack Glossy, 1500cdm, 4th-Gen Tandem WOLED 4k $900 ~ 28tr
XG32UCWMG HDR 400, RGWB, TrueBlack Glossy, 1300cdm, 3rd-Gen Single WOLED 4k older 30tr

MO32U24 HDR 500, black glossy, Tandem QD-OLED, $800 ~ 25tr
PG32UCDM3 HDR 500, black glossy, Tandem QD-OLED $1300 ~ 41tr too expensive

MO27Q28GR HDR 500, RGWB, TrueBlack Glossy, 1500cdm, 4th-Gen Tandem WOLED 2k 280Hz better but not available 11tr
XG27AQWMG HDR 500, RGWB, TrueBlack Glossy, 1500cdm, 4th-Gen Tandem WOLED 2k 280Hz 14tr
Gigabyte AORUS ELITE FO27Q28G 16tr worse
