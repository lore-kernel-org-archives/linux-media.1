Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695940;
	b=XGcobfUdv22zm0dWCf3i6Ij/RPQc0BgE3ppufozAOpJ2cyyTtWIF13pUJymgbL5nJl1h
	 x7NQE+se8m2HH+VOtZBDk8CM05JtfjKIJHWBPqUMDRRn03KbY9hj/OeK+PdBLyks01l8t
	 UxO5T2xz5k3zizIt7LgERB2D3Vk55DuYjyl/s7N6ereAEv7LGYn0fWbua8ZDcyaWeZ0gH
	 BmDVybzi+VLkhsmXp7fMnDSEoznHhM+Seg5Cel4L6aionotfJrhBSlBPGgm38djLmeWes
	 uqjDyxqH6op1ZKM9NJ4QKCWRexSHmD2Ci0prMmOc+IxD0jxF+TBbbPOmlp/YXrgK8Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695940;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vpTshfFw/dD9e0rbP1h0QpRUWR+Mur/BKJ0BnasN7dc=;
	b=n2jvDGhiKCW7vnJew2VO3Mc4SIHXAroQ/795EOsG5z+I31r9J9Be7LH7q262Dg2fsLgi
	 hq4Bs1XfR2aybZV/bKRdb+3vsgcEjhIojx3GnIIP8CP9ZYKSQkgYthnkWiZFHpv53s5ry
	 /RJ8gRgHt1N0J+X3mBSxE+h92ArLmcctMOIbIodRnKZk9LHeLEs9xX0lmg+CfjlDzxGDi
	 JkDXJuIWSPx57HgAvDLi0xWnaD22zNXzuU9bTnjV46D6z/gSJqT/rWVRsAo+gNy7fE57H
	 SikZr7H4ypP90jtV7GA6dR8IWYeMPBbh4BPLxkNEDTtArv3Dch6LOpxQHtexhPzxPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIyy0stw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C961606A32F;
	Sat, 19 Dec 2026 15:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIyy0stw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AADE31F000D9;
	Sat, 19 Dec 2026 15:58:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695940;
	bh=vpTshfFw/dD9e0rbP1h0QpRUWR+Mur/BKJ0BnasN7dc=;
	h=Date:From:To:Cc:Subject;
	b=RIyy0stw+s9irByvTsKrmW9ZELEskesrXI7akaxZSD3LvVG5vNUvLAoQHN1ZzVO5M
	 OAM/0qtEee01fYxCEmdEqNLhLx73WysDgUjMl/JsORKdvWkkn7ioOkgQY6tPwa6KXE
	 ASbPoqQBeY4BhBXQetg2q1zOOFfuYJ0P/VSsIhmJZon6uGjJqCQA+WsZHMXueKmvUg
	 5ZwtCvggEJ/RYFmAczw7lVb+rQDwqQCVygBWnd7FGPtTBzSqVXj9Lo+gEhoGyEuVRg
	 5mjfsC3yDlTug907GOvuK13PsiBiYxv7UUW+CR665IIEXvpVUb513kGNP4HXRvXaH0
	 Ef5/VB2dxf5qg==
Date: Sat, 19 Dec 2026 16:58:55 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton
 <akpm@linux-foundation.org>, Linux Media Mailing List
 <linux-media@vger.kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>
Subject: [GIT PULL for v7.5] media updates
Message-ID: <20261219165855.4e4afaee@foz.lan>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git medi=
a/v7.5-1

For:

- v4l2-core: add standard HDMI/DisplayPort audio controls;
- cec-core: add support for reporting HPD_PRESENT;
- rc-core: hardening, meson ir wakeup and add a new keymap;
- New sensor drivers: Sony IMX908, AMS Mira016 and Mira220
- New HDMI receiver driver: Mstar MST3367;
- New USB capture driver: StarTech USB3HDCAP;
- Qualcomm CAMSS: add support for Kaanapali and X1P42100;
- Synopsys HDMI RX: add media-device capture support;
- IT6625: add I2S capture for compressed and HBR audio;
- Sony Starvis 2: add support for IMX662/675/676/832/585;
- Lots of driver fixes, cleanups and improvements.
   =20
Regards,
Mauro

---

The following changes since commit 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4:

  Linux 7.4-rc1 (2026-11-01 13:26:31 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git tag=
s/media/v7.5-1

for you to fetch changes up to fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa:

  media: rcar-fcp: Request the shared reset control (2026-12-10 16:18:08 +0=
100)

----------------------------------------------------------------
[GIT PULL for v7.5] media updates

----------------------------------------------------------------
Afonso Figuinha (1):
      media: ipu-bridge: Add OV9734 to the supported sensors list

Alex Kazinsky (2):
      media: tegra-video: Check CSI subdev before error recovery
      media: rkvdec: Handle interrupts without a current context

Alfie Varghese (1):
      staging: media: meson: vdec: propagate devm_clk_get() errors

Alice Yuan (1):
      media: imx-mipi-csis: add support for MEDIA_BUS_FMT_YUYV8_1X16

Allan Siriani (1):
      media: qcom: camss: vfe-4-1: program the RDI write master buffer size

Andrey Karelin (3):
      staging: media: av7110: check dvb_dmx_init() result in av7110_registe=
r()
      staging: media: av7110: check dvb_dmxdev_init() result in av7110_regi=
ster()
      staging: media: av7110: check dvb_net_init() result in av7110_registe=
r()

Antti Laakso (1):
      media: ipu6: Enable snooping on ipu7 isys buffers

Arbab Haider (2):
      media: em28xx: avoid dereferencing dev->intf after disconnect in em28=
xx_v4l2_close()
      media: em28xx: defer media device cleanup until final device release

Arina Kharlamova (2):
      media: i2c: ov5648: Fix runtime PM leak when s_stream fails
      media: cec: tegra: Disable the clock after unregistering the adapter

Arun Iyengar (8):
      media: v4l2-mem2mem: Don't leave the context aborted when STREAMOFF f=
ails
      media: verisilicon: Limit the i.MX8MM G1 decoder to 1920 pixel wide p=
ictures
      media: verisilicon: Support holding the CAPTURE buffer for MPEG-2
      media: verisilicon: Find the second MPEG-2 field without top_field_fi=
rst
      media: verisilicon: Don't offer VP8 above 1080p on the Rockchip VDPU2
      media: verisilicon: Check every VPU981 AV1 tile column buffer before =
reusing them
      media: verisilicon: Reject AV1 frames without tiles
      media: verisilicon: Reject AV1 frames larger than the CAPTURE format

Atanas Filipov (6):
      media: qcom: camss: sm8250: do not set VFE core clock rates from CSID
      media: qcom: camss: factor out the VFE minimum clock rate
      media: qcom: camss: clamp VFE clock rates to the highest level
      media: qcom: camss: share VFE clock sources by the highest rate
      media: qcom: camss: sm8250: set the VFE AREG clock rate from the VFE
      media: qcom: camss: sm8250: set the camera NoC AXI rate from the VFE

Avi Weiss (2):
      media: imx-jpeg: propagate encoder command errors
      media: mx2-emmaprp: return failed buffers on bus errors

Babis Danias (2):
      media: i2c: ov8856: Don't power off a suspended sensor in remove()
      media: i2c: ov8856: Enable runtime PM before registering the sub-devi=
ce

Barnab=C3=A1s P=C5=91cze (5):
      media: rppx1: lsc: Fix and use LSC_SIZE_VALUE()
      media: rppx1: wbmeas: Fix uapi documentation
      media: rppx1: hist: Adjust configured LAST_MEAS_LINE
      media: rppx1: Move register definitions to header
      media: rppx1: Update shadowed registers

Benjamin Gaignard (14):
      media: verisilicon: Remove deprecated nxp,imx8mp-vpu variant
      media: dt-bindings: media: nxp, imx8mq-vpu: Remove nxp,imx8mq-vpu
      media: verisilicon: Remove useless internal fields
      media: v4l2-ctrls: validate AV1 reference frame index
      media: verisilicon: Use V4L2_AV1_PRIMARY_REF_NONE and V4L2_AV1_REF_FR=
AME_INVALID
      media: verisilicon: AV1: Fix luma size
      media: verisilicon: Create AV1 helper library
      media: verisilicon: Add helpers to allocate and free auxiliary buffers
      media: verisilicon: AV1: Use alloc/free helpers for auxiliary buffers
      media: verisilicon: h264: Use alloc/free helpers for auxiliary buffers
      media: verisilicon: hevc: Use alloc/free helpers for auxiliary buffers
      media: verisilicon: vp8: Use alloc/free helpers for auxiliary buffers
      media: verisilicon: vp9: Use alloc/free helpers for auxiliary buffers
      media: verisilicon: mpeg2: Use alloc/free helpers for auxiliary buffe=
rs

Bingbu Cao (3):
      media: ipu6/ipu7-staging: drop Bingbu Cao's e-mail
      docs: media: drop Bingbu Cao's e-mail from ipu6 documentation
      media: i2c: update Bingbu Cao's e-mail address

Brandon Brnich (4):
      media: imagination: e5010: Fix clk never enabled without CONFIG_PM
      media: imagination: e5010: Update e5010_init_device Call Sites to Ens=
ure Proper Device State
      media: imagination: e5010: Enable autosuspend for runtime PM
      media: chips-media: wave5: Account for sizeimage 0 case

Brian Masney (1):
      media: davinci/vpif.c: convert to subsys_platform_driver()

Brian Norris (1):
      media: venus: Discard pm_runtime_put_autosuspend() return values

Bryan O'Donoghue (14):
      media: qcom: camss: Fix CSID to VFE routing for non ISPIF platforms
      media: qcom: camss: Introduce CPU latency QoS during streaming
      media: qcom: camss: Introduce SOF sequence tracking
      media: qcom: camss: Use SOF sequence tracking for vb.sequence
      media: qcom: camss: csid-gen3: Enable RDI SOF driving
      media: qcom: camss: csid-680: Enable RDI SOF tracking
      media: qcom: camss: csid-gen2: Enable RDI SOF tracking
      media: qcom: camss: Switch on frame_sync_en logic for csid-gen3.
      media: qcom: camss: Switch on frame_sync_en for x1e/x2e
      media: qcom: camss: Switch on frame_sync_en for csid-gen2
      media: qcom: camss: vfe: Eliminate ever expanding src_pad_code switch=
 logic
      media: qcom: camss: csid: Add and enumerate an id field for CSID entr=
ies
      media: qcom: camss: csid: Stop using csid->id as both index and ident=
ifier
      media: qcom: camss: x1e80100: Fix CSID2 routing to nowhere

Caio Vinicius Ferreira (1):
      media: cedrus: fix typo in comment

Chenguang Feng (12):
      media: gspca: finepix: Fix block comment trailing */ style
      media: gspca: finepix: Use __func__ instead of hardcoded function name
      media: gspca: mars: Fix coding style issues reported by checkpatch
      media: gspca: mars: Drop commented-out code
      media: gspca: spca500: Fix block comment style
      media: gspca: spca505: Fix block comment style
      media: gspca: spca506: Fix block comment style
      media: gspca: konica: Fix block comment style
      media: gspca: spca501: Fix block comment style
      media: gspca: pac207: Fix block comment style
      media: exynos4-is: Fix runtime PM usage counter leak in fimc-isp
      media: venus: vdec: Clear streamon flags on streaming errors

Chris Simpson (1):
      media: ipu6: Keep psys out of direct-complete on system suspend

Christian Stefan K=C3=B6v=C3=A9r-Draxl (2):
      dt-bindings: media: amlogic,meson6-ir: allow wakeup-source
      media: rc: meson-ir: allow the receiver to wake the system

Daniel Scally (1):
      media: i2c: Expand gain values for ov5693

Daniel West (1):
      media: radio: dsbr100: corrected comments style

Dave Stevenson (18):
      media: pwm-ir-tx: Correct timer calculation
      media: imx678: Rework into a common Starvis 2 sensor driver.
      media: sony-starvis2: Reorder link frequencies to remove lookup
      media: sony-starvis2: Always program the sensor in window mode
      media: sony-starvis2: Parameterise the configuration to allow for oth=
er models
      media: sony-starvis2: Rework 2 lane support for higher link freqs
      media: sony-starvis2: Allow runtime control of link frequency
      media: sony-starvis2: Correct the exposure range
      media: sony-starvis2: Put module into standby after identify
      media: sony-starvis2: Use pm_runtime_autosuspend
      media: dt-bindings: sony,imx678: Add other Starvis 2 family members
      media: sony-starvis2: Add support for IMX662
      media: sony-starvis2: Add support for IMX675
      media: sony-starvis2: Add support for IMX832
      media: sony-starvis2: Only update bits for window mode
      media: sony-starvis2: Parameterise exposure min and step
      media: sony-starvis2: Parameterise the mono ID register
      media: sony-starvis2: Add support for IMX585

David Carlier (5):
      media: mali-c55: Fix frame sequence numbers on dual-pipe hardware
      media: mali-c55: Disable colour space conversion for RGB outputs
      media: mali-c55: Require an enabled link to start a video node
      media: mali-c55: Serialise the ISP enable in the params and stats pat=
hs
      media: i2c: mira016: Use the 12-bit format as default

David Heidelberg (6):
      dt-bindings: media: i2c: dongwoon,dw9714: Document DW9714A and V vari=
ant
      media: qcom: camss: Don't reject sensor links faster than 4x the CSIP=
HY timer
      media: dt-bindings: dongwoon,dw9714: Fix example implying 1.8V
      media: venus: vdec: signal EOS with a real buffer
      media: venus: vdec: Start capture after a seek that streams CAPTURE f=
irst
      media: venus: core: look up static codec nodes among children only

Davide Vitturini (1):
      media: staging: ipu7: isys: close the firmware stream when enabling t=
he source fails

DelaySystem (2):
      media: staging: tegra-video: csi: use active state for frame interval
      staging: media: tegra-video: use dev_err_probe() in CSI/VI probe

Diederik de Haas (1):
      media: rkisp1: Switch to modern PM_OPS

Drif Abdelmalek Mohamed Said (1):
      media: em28xx: fix v4l2 use-after-free after failed init

Elkin Cruz (1):
      media: cx231xx: clamp bulk buffer copy length to vb2 plane size

Emfox Zhou (1):
      media: ipu-bridge: Mark the Surface Pro 8 sensors as upside down

Ethan Nelson-Moore (2):
      media: davinci: remove unused <media/davinci/vpfe_types.h> header
      media: davinci: vpif: replace GPL headers with SPDX-License-Identifier

Ext745 (6):
      media: pvrusb2: fix control enumeration with V4L2_CTRL_FLAG_NEXT_COMP=
OUND
      media: pvrusb2: don't touch the DVB frontend after leaving digital mo=
de
      media: cx25840: demodulate FM radio from a 5.5 MHz sound IF
      media: cx25840: FM stereo with an optional HVR-1950 audio firmware
      media: tda8290: report FM signal strength on the TDA8295
      media: pvrusb2: enable FM radio on the HVR-1950

Fabio Estevam (2):
      media: dt-bindings: rc: Add Ruwido Z3 RC-34 keymap
      media: rc: Add keymap for Ruwido Z3 RC-34 remote

Faizel K B (1):
      media: rockchip: rkcif: Filter enumerated formats by media bus code

Farhad Alemi (1):
      media: gspca: finepix: flush the worker before URBs are freed

Felipe Calliari (1):
      media: ipu-bridge: Add the OV02C10 26 MHz link frequency

Frank Li (11):
      media: mgb4: use dmaengine_desc_set_callback()
      media: m2m-deinterlace: use dmaengine_desc_set_callback()
      media: dt-bindings: convert ovti,ov2659.txt to yaml format
      media: m2m-deinterlace: use dmaengine_has_cap() instead of dma_has_ca=
p()
      media: omap3isp: hist: use dmaengine_submit() instead of ->tx_submit()
      media: intel: pxa_camera: use dmaengine_desc_set_callback()
      media: renesas: rcar_drif: use dmaengine_desc_set_callback()
      media: ti: j721e-csi2rx: use dmaengine_desc_set_callback()
      media: ti: omap: use dmaengine_desc_set_callback()
      media: xilinx: use dmaengine_desc_set_callback()
      media: pxa_camera: use cookie returned by dmaengine_submit() for logg=
ing

Gabriele Gamba (1):
      media: ipu-bridge: Add DMI quirk for Dell 16 Premium DA16250

George Neacsu (1):
      media: qcom: camss: tpg: Skip the unnamed test pattern menu entries

Gerald Loacker (5):
      media: synopsys: hdmirx: add media device infrastructure
      media: synopsys: hdmirx: add media entity for video capture device
      media: synopsys: hdmirx: add async subdevice support
      media: synopsys: hdmirx: give the signal lock wait a real timeout
      media: synopsys: hdmirx: skip the 5V detect interrupt without a GPIO

Greg Sikorski (1):
      media: em28xx: fix NULL pointer dereference on disconnect of dual-TS =
devices

Guangshuo Li (12):
      media: cx18: Fix potential double free on ALSA initialization failure
      media: ivtv: Fix potential double free on ALSA initialization failure
      media: i2c: tda1997x: Fix potential use-after-free on probe failure
      media: exynos4-is: fix potential DMA memory double free
      media: cxusb: Fix URB leak on start_streaming failure
      media: msi2500: Fix potential resource leaks on video registration fa=
ilure
      media: tw686x: Fix potential use-after-free on video registration fai=
lure
      media: cx231xx: Fix potential frontend leak on registration failure
      media: em28xx: Fix potential frontend leak on registration failure
      media: ti: vip: Fix potential use-after-free after stream setup failu=
re
      media: omap: vout: Fix potential video device leak on probe failure
      media: venus: guard sequence change packet size

Guo Zihao (1):
      media: i2c: adv7604: fix out-of-bounds access with a one-block EDID

Guoniu Zhou (5):
      media: synopsys: dw-mipi-csi2rx: Fix DPHY testclr reset sequence
      media: imx8-isi: Reorder mxc_imx95_data to follow mxc_imx93_data
      media: imx8-isi: Extend output format mask to 7 bits
      media: imx8-isi: Support mbus_code filtering in format enumeration
      media: imx8-isi: Reuse mxc_isi_format_enum() in capture format enumer=
ation

Hangxiang Ma (7):
      media: qcom: camss: Add addr_update hooks and guard CSID reg_update
      media: dt-bindings: Add CAMSS device for Kaanapali
      media: qcom: camss: Add Kaanapali compatible
      media: qcom: camss: Add PM clock definitions for Kaanapali
      media: qcom: camss: csid: Add support for CSID 1080
      media: qcom: camss: vfe: Add support for VFE 1080
      media: qcom: camss: tpg: Add support for v2.4.0 TPG

Hans Verkuil (10):
      media: i2c: adv7511-v4l2: call cec_s_phys_addr only if HPD is high
      media: cec: extron-da-hd-4k-plus: call cec_s_phys_addr only if HPD is=
 high
      media: cec: core: improve cec_notifier_phys_addr_invalidate
      media: uapi: cec.h: add CEC_CAP_HAS_HPD_PRESENT/CEC_LOG_ADDRS_FL_HPD_=
PRESENT
      Documentation: media: document HPD_PRESENT cap and flag.
      media: cec: core: add support for HPD_PRESENT
      media: uapi: cec.h: add CEC_EVENT_FL_STATE_HPD_PRESENT flag
      Documentation: media: cec-ioc-dqevent.rst: document STATE_HPD_PRESENT=
 flag
      media: cec: core: implement CEC_EVENT_FL_STATE_HPD_PRESENT
      Documentation: media: document cec_phys_addr_invalidate

Hans de Goede (5):
      media: ov05c10: Support full range of power rails
      platform/x86: int3472: Rename DOVDD GPIO type to AVDD
      platform/x86: int3472: Add support for DOVDD and DVDD GPIO types
      platform/x86: int3472: Rename avdd_second_sensor to power_enable_seco=
nd_sensor
      platform/x86: int3472: Properly map the AVDD GPIO type to a "avdd" re=
gulator

Hao Yao (1):
      platform/x86: int3472: Use actual clock frequency for DSM method

Haoli Zhang (1):
      media: v4l2-tpg: check bounds for SAV/EAV markers

Haoxiang Li (6):
      media: cx23885: Fix a potential leak in snd_cx23885_hw_params()
      media: cx25821: Fix a potential leak in snd_cx25821_hw_params()
      media: cx88: Fix a potential leak in snd_cx88_hw_params()
      media: cx88: Add vp3054_i2c_remove() in the error path of cx8802_dvb_=
probe()
      media: saa7146: fix a potential memory leak in mxb_attach()
      media: ivtv: Stop IRQ worker on control handler initialization failure

Hermes Wu (17):
      media: i2c: it6625: wait 1s after reset release
      media: i2c: it6625: allow 250 ms for host control requests to complete
      media: i2c: it6625: keep the configured DV timings on 5V changes
      media: i2c: it6625: reject DV timings changes while streaming
      media: i2c: it6625: report the detected sync polarities
      media: i2c: it6625: fix the second-field vertical timings
      media: i2c: it6625: lower the minimum pixel clock to 25 MHz
      dt-bindings: media: ite,it6625: fix I2C address in example
      media: v4l2-ctrls: add DV RX audio sampling rate and present controls
      media: v4l2-ctrls: add the DV RX audio type control
      media: i2c: tc358743: also report the standard audio controls
      dt-bindings: media: ite,it6625: add audio DAI properties
      media: i2c: it6625: decode audio status fields with FIELD_GET()
      media: i2c: it6625: add I2S audio capture DAI
      media: i2c: it6625: capture compressed and HBR audio, not just LPCM
      media: i2c: it6625: use the standard audio rate and present controls
      media: uapi: it6625: remove the driver-specific audio controls

Hongbing Hu (1):
      media: uvcvideo: defer cancelled buffer completion until copies finish

Hungyu Lin (1):
      media: qcom: iris: release OPP constraints on VPU power-on failure

Hyeonjun Hong (3):
      media: vivid: Remove unused overlay format declarations
      media: vivid: initialize control update work items early
      media: v4l2-ctrls: set handler error if array allocation fails

Hyunjung Ko (7):
      media: mgb4: cancel err_work before freeing the vin device
      media: cx23885: altera-ci: drain CI status work before free
      media: gspca: etoms: bound device-provided length in sd_pkt_scan
      media: gspca: tv8532: bound packet length before frame_add
      media: au0828: reject too-short isochronous packets in au0828_isoc_co=
py
      media: i2c: tda1997x: fix out-of-bounds read with a one-block EDID
      media: coda: fix out-of-bounds read when parsing H.264 SPS profile

Jacopo Mondi (2):
      dt-bindings: media: i2c: Add Mira016 image sensor
      media: i2c: mira016: Add driver for Mira016

Jai Luthra (1):
      media: sony-starvis2: Add support for IMX676

Jakob Berg Jespersen (1):
      media: i2c: ov8865: fix horizontal flip control polarity

Jernej Skrabec (12):
      media: sun8i-di: Don't sleep while waiting for coefficient access
      staging: media: cedrus: free MV-col buffers in buf_cleanup
      staging: media: cedrus: reject too large H.264/HEVC SPS
      staging: media: cedrus: h264: mark long-term references in the frame =
info
      staging: media: cedrus: mpeg2: use the field height for field pictures
      staging: media: cedrus: mpeg2: derive the field order of field pictur=
es
      staging: media: cedrus: mpeg2: fix the references of field pictures
      staging: media: cedrus: validate VP8 frame size
      staging: media: cedrus: vp8: use the vendor probability table size
      staging: media: cedrus: h616: use the 256-bit DDR mode
      staging: media: cedrus: h264: clear the DRAM buffer sizes on start
      staging: media: cedrus: vp8: support frames wider than 2048 pixels

Jesse Casco (1):
      media: qcom: camss: x1e80100: Use the lite clocks for the lite CSIDs

Jiale Yao (3):
      media: mediatek: vcodec: NUL-terminate debugfs input
      media: amphion: handle core runtime resume failures
      media: amphion: handle debug runtime resume failure

Jizhou Tong (3):
      media: qcom: camss: stop started subdevices when stream-on fails
      media: i2c: vd55g1: preserve the stream-start error
      media: i2c: vd55g1: stop streaming after an exposure read error

Johannes Schrimpf (1):
      media: uvcvideo: Release streaming interfaces at disconnect, not last=
 close

John Cronin (1):
      media: i2c: imx471: return 0 from get_selection after filling crop

John O'Callaghan (1):
      media: meson: vdec: reset the VLD before H.264 decoding

Jorge Ramirez-Ortiz (1):
      media: qcom: iris: fix PAS ID passed to set_remote_state

Kanav Gupta (1):
      media: gspca: Fix crash in sonixj driver

Karl Mehltretter (1):
      media: docs: fimc: Update module build options

Kate Hsuan (4):
      media: ipu-bridge: Add upside-down sensor quirk for Dell XPS 16 DA162=
60
      media: i2c: imx471: Configure line length PCK via hblank control
      media: i2c: imx471: Define symbolic names for PLL registers
      media: i2c: imx471: Derive pixel rate from PLL configuration

Khai Wen Ng (1):
      media: v4l2-subdev: match secondary fwnode in 1-to-1 pad lookup

Lachlan Michael (2):
      media: dt-bindings: imx908: Add Sony IMX908 sensor
      media: i2c: Add Sony IMX908 image sensor driver

Lad Prabhakar (1):
      media: rcar-fcp: Request the shared reset control

Laurent Pinchart (2):
      media: imx8-isi: Fix small memory leak at unbind time
      media: vsp1: Support full VSPB on R-Car M3-W, M3-N and E3

Lin Huiyi (1):
      media: pci: hws: Fix unlocked v->active clear racing the monitor thre=
ad

Linus Walleij (5):
      dt-bindings: media: renesas,r9a09g057-ivc: Describe additional interr=
upts
      dt-bindings: media: arm,mali-c55: Describe DMA line-tick interrupts
      dt-bindings: media: arm,mali-c55: Add power domain
      media: mali-c55: Assert the ISP core reset last
      media: mali-c55: Keep IRQ requested during suspend

Loic Poulain (5):
      media: qcom: camss: vfe: Clear active buffer pointers after flushing
      media: qcom: camss: Use contiguous DMA buffers
      media: qcom: camss: csid-340: Enable RDI SOF tracking
      media: qcom: camss: Switch on frame_sync_en for csid-340
      media: qcom: camss: vfe: Remove unused frame-skip

Lukas Splavec (1):
      media: rkvdec: Use dma_map_resource() to map RCB SRAM buffers

Manuel Herrmann (1):
      media: uvcvideo: Add support for NV21 pixel format

Marco Felsch (1):
      media: hantro: use hantro_decoded_buffer only for dst_vq

Mariia Nikitash (1):
      media: verisilicon: Replace strlcat() with scnprintf()

Martin T=C5=AFma (1):
      media: mgb4: Fix broken PM suspend/resume

Matheus Alves de Almeida (1):
      media: vidtv: free pmt_secs on allocation failure

Matthew Laux (12):
      media: tw9900: Disable regulator on runtime resume failure
      media: tw9900: release the device when stopping the stream fails
      media: tw9900: accept the TW9910 chip ID
      media: tw9900: add saturation, hue and sharpness controls
      media: tw9900: program all mode registers in the PAL table
      media: tw9900: power off the device on remove if still active
      media: tw9900: power down analog blocks in runtime suspend
      media: tw9900: use runtime PM autosuspend
      media: tw9900: allow board-specific register tables via platform data
      media: tw9900: add S-Video input and progressive source detection
      media: Add subdevice driver for the Mstar MST3367 HDMI receiver
      media: add driver for StarTech USB3HDCAP

Matthias Fend (2):
      media: i2c: ov08d10: unconditionally use the startup delay
      media: i2c: ov08d10: respect 80 char line limit

Max Bretschneider (4):
      media: i2c: ov08d10: fix NULL pointer dereference in ov08d10_get_hwcf=
g()
      media: i2c: ov08d10: use the subdev active state
      media: i2c: ov08d10: drop the cached current mode
      media: i2c: ov08d10: add get_selection support

Maximo Manriquez Lizarraga (1):
      media: ipu6: declare firmware files with MODULE_FIRMWARE

Miguel Vadillo (1):
      media: i2c: cvs: Add NVMem-based firmware update support

Ming Qian (1):
      media: amphion: Add V4L2_FMT_FLAG_DYN_RESOLUTION for VC1L

Minseo Park (3):
      media: zoran: remove always-false buffer size check
      media: zoran: do not update device state before the format is validat=
ed
      media: zoran: reject VIDIOC_S_FMT while the queue is busy

Mukesh Ojha (1):
      staging: media: cedrus: Use devm_of_reserved_mem_device_init()

Myeonghun Pak (6):
      media: aspeed: disable resolution work before removing the device
      media: s5p_cec: release IRQ before deleting the adapter
      media: radio-maxiradio: balance PCI device enable on cleanup
      media: imagination: e5010: release m2m device on probe failure
      media: venus: hfi: disable IRQ before freeing HFI device
      media: venus: disable recovery work before HFI teardown

Nguyen Duy Nhat Anh (2):
      media: em28xx: check dev->disconnected in em28xx_v4l2_open()
      media: em28xx: clear v4l2_dev.mdev on media device unregister

Nick Rogers (1):
      media: v4l2-ioctl: zero the ext control built for VIDIOC_{G,S}_CTRL

Nicola Fiorillo (2):
      media: ipu-bridge: Add GalaxyCore GC5035 and GC8034
      media: ipu-bridge: Add the GC5035 binning link frequency

Nihal Kumar Gupta (3):
      media: qcom: camss: Skip disabled PHY API devices
      dt-bindings: media: qcom,glymur-camss: Use linear CSI ports
      media: qcom: camss: Add Glymur-specific resources

Paul Elder (3):
      media: rcar-fcp: Handle resets
      media: vsp1: Add device info entries for VSPD on X5H
      media: vsp1: Complete buffers as queued in start_streaming error path

Pawel Zalewski (5):
      media: cec: seco: Use named initializers for acpi_device_id
      media: i2c: ccs: Unify list terminator for acpi_device_id
      media: i2c: cvs: Use named initializers for acpi_device_id
      media: i2c: Use named initializers for acpi_device_id
      media: pci: intel: Use named initializers for acpi_device_id

Peng Fan (1):
      media: use assign_bit() where applicable

Philippe Baetens (4):
      dt-bindings: media: i2c: Add mira220 image sensor
      media: i2c: Add driver for AMS-OSRAM Mira220
      media: mira016: Update the gain model
      media: mira016: Update 8-bit gain init sequences

Phong Hoang (1):
      media: vsp1: Fix access to reserved registers

Pierre MORVAN (1):
      media: gspca: sonixj: Add illuminator control to the webcam 06f8:3008

Praneeth Balasubramanian (1):
      media: hdpvr: Hold io_mutex when restarting streaming after a timeout

Praveen Puglia (1):
      media: i2c: cvs: Leave the privacy LED to firmware on Synaptics SVP7x=
xx

Quentin Schulz (3):
      media: v4l2-common: add V4L2_PIX_FMT_Y10 to v4l2_format_info
      media: rockchip: rkcif: add support for GREY and Y10 formats
      media: synopsys: csi2rx: add support for Y8 and Y10 bus formats

Raiden Horner (1):
      staging: media: imx: clean up line wrapping

Ricardo Ribalda (5):
      media: uvcvideo: Introduce scattered field for uvc_control_mapping
      media: uvcvideo: Do not read beyond the uvc_status_control memory
      media: uvcvideo: Use USB_DEVICE_AND_INTERFACE_INFO macro
      media: uvcvideo: Sort all the uvc_ids quirks
      media: uvcvideo: Enclose UVC_INFO_* macros in parentheses

Rob Herring (Arm) (1):
      media: dt-bindings: mediatek,vcodec-subdev-decoder: Fix child node if=
/then schemas

Robert Ijtsma (4):
      media: qcom: camss: csid-gen2: fix RDI enable bit manipulation
      media: qcom: camss: csid: release parent device on power-on failure
      media: qcom: camss: vfe: destroy mutexes after unregistering entities
      media: qcom: camss: vfe-17x: check status1 for RDI SOF interrupts

Roman Vivchar (2):
      dt-bindings: leds: irled: pwm-ir-tx: add power supply support
      media: pwm-ir-tx: add regulator support

Runyu Xiao (1):
      media: mediatek: vcodec: Initialize context lock before firmware setup

Sakari Ailus (8):
      platform/x86: int3472: Add missing MSI Prestige 13 IA+ Ukiyoe Edition
      MAINTAINERS: ipu6: Change Antti's R: line to M:
      media: ipu6: Don't mark need_reset based on returned buffers
      media: ipu6: Prevent starting streaming if ISYS needs reset
      media: ipu6: Remove need_reset check from video device open
      media: ipu6: Return errors from stream stop and close
      media: ipu6: Improve Kconfig help text
      media: v4l2-ctrl: Improve v4l2_ctrl_g_ctrl{,int64} documentation

Sang-Hoon Choi (1):
      media: coda: store context ID before error cleanup

Sascha Hauer (5):
      media: synopsys: hdmirx: free the driver data when the last user is g=
one
      media: verisilicon: Fix the cleanup when a codec ->run() fails
      media: verisilicon: Complete the request on the ->run() error paths
      media: verisilicon: Allow the EOS event to be subscribed
      dt-bindings: media: snps,dw-hdmi-rx: add a port for a bridge in front

Sean Young (5):
      media: rc: Remove pointless msleep() after request_module()
      media: rc: Prevent overflow in ir_raw_event_store_edge()
      media: rc: Do not touch rx state when unregistering a tx-only device
      media: imon: Replace pr_err() with dev_err() and friends
      media: rc: struct rc_map should have entries and capacity

Sergei Khomenkov (2):
      media: verisilicon: postproc: fix the G1 input height extension
      media: verisilicon: suspend the device before unregistering it on rem=
ove

Sergey Lebedev (4):
      media: ipu-bridge: Add Sony IMX681
      media: staging: ipu7: snoop ISYS writes to capture buffers
      media: i2c: ov13858: add regulator, clock and reset GPIO handling
      media: i2c: ov13858: cap analogue gain at 15.5x

Shigeaki Asai (7):
      media: s5p-mfc: clear the EOS flag when a buffer is queued
      media: s5p-mfc: support V4L2_DEC_CMD_START
      media: s5p-mfc: report the supported H.264 decoder profiles
      media: s5p-mfc: keep the remaining capture buffers queued after a dra=
in
      media: s5p-mfc: support VIDIOC_TRY_DECODER_CMD
      media: s5p-mfc: allow subscribing to control events
      media: s5p-mfc: do not fail V4L2_DEC_CMD_STOP when not streaming

Shirong Zhao (2):
      media: cx231xx: drop runt bulk packets to fix heap overflow
      media: venus: venc: avoid modulo by zero when computing B-frames

Shitalkumar Gandhi (1):
      media: i2c: imx214: Fail probe if no link frequency is usable

Shuai Liu (1):
      media: qcom: camss: select GENERIC_PHY_MIPI_DPHY

Sinan Turunc (1):
      media: cx231xx: Reject audio buffers smaller than two packets

Slavin Liu (2):
      media: gspca: mars: validate controls before setting flags
      media: cx23885: check MPEG video-device allocation

Sun Xiaoyi (1):
      media: i2c: imx415: Report the supported frame size in set_fmt

Svyatoslav Nikolenko (1):
      media: usbtv: fix use-after-free and lockdep panic on unbind

Tal Zussman (1):
      media: videobuf2: mark pinned pages dirty when unpinning them

Thomas Fourier (2):
      media: coda: clear m2m_dev after releasing it in coda_fw_callback()
      media: ti: vpe: fix double free after video device registration failu=
re

Thorsten Lannynd (1):
      media: chips-media: wave5: Add system suspend/resume support

Tomasz Figa (1):
      MAINTAINERS: Remove Tomasz from VIDEOBUF-2

Tomasz Unger (1):
      staging: media: av7110: remove commented-out code in av7110_hw.c

Tristan Madani (4):
      media: saa7164: cancel workcmd after disabling IRQ in saa7164_finidev
      media: cx231xx: validate minimum transfer length in video handlers
      media: cx231xx: require minimum VBI transfer length
      media: au0828: require minimum isochronous packet length

Valerii Bokov (1):
      media: rkvdec: vdpu383: configure the reference read cache

Valerii Sokolov (9):
      media: intel/ipu6: fix firmware message buffer leak on send failure
      media: intel/ipu6: check pin bounds in ipu6_isys_fw_pin_cfg()
      media: intel/ipu6: check irq_status mask before calling subdevice ISR
      media: intel/ipu6: clean up fwctx on ipu6_fw_com_open() failure
      media: intel/ipu6: return an error from ipu6_dma_map_sg() on failure
      media: intel/ipu6: unmap the dummy L2 page table in ipu6_mmu_destroy()
      media: intel/ipu6: pass the device to dev_err() in ipu6_mmu_unmap()
      media: intel/ipu6: omit sequence number from EOF debug log
      media: intel/ipu6: fix IOVA leak on first entry failure in ipu6_dma_m=
ap_sg()

Vishnu Reddy (5):
      media: iris: Fix encoder reference buffer size calculation
      media: iris: Fix runtime PM reference imbalance on failed resume
      media: iris: Retain firmware confirmed video_format across GOP restar=
ts
      Revert "media: iris: reject open() when the session limit is reached"
      media: iris: Fix out-of-bounds read in timestamp metadata fallback

Vladimir Zapolskiy (5):
      media: qcom: camss: Allow CSI2 PHY devices without CSIPHY resources
      media: qcom: camss: Skip TPG if its registers are not described
      media: qcom: camss: tpg: Support TPG hardware version 2.2.0
      media: qcom: camss: Add SM8650 TPG support
      media: qcom: camss: Change CSIPHY device name from "csiX" to "csiphyX"

Wang Haoran (1):
      media: pxa_camera: guard list_first_entry() against empty capture lis=
t in EOF bottom half

Wang Xiong (3):
      media: gspca: konica: skip button release after input disconnect
      media: gspca: konica: clear the cached data URB on stream start
      media: gspca: destroy input URB after failed stream start

Wangao Wang (3):
      media: iris: fix ltr count rc_type validity check in gen2
      media: iris: fix VPU4x encoder line buffer size for rotation
      media: iris: fix VPSS line buffer width and height order

Weidong Wang (1):
      media: pulse8-cec: Unregister the adapter if applying the config fails

Wenmeng Liu (2):
      dt-bindings: media: Add qcom,x1p42100-camss
      media: qcom: camss: Add support for X1P42100 CAMSS

Wenqiang Zhao (1):
      media: i2c: imx415: Use target vblank to calculate vmax in s_ctrl

Wentao Liang (10):
      media: cx25821: Free controls even if the video device was not regist=
ered
      media: saa7146: hexium_orion: Unwind failed attachment
      media: exynos4-is: Release clocks if enabling the bus clock fails
      media: exynos4-is: Free the control handler if fimc_ctrls_create() fa=
ils
      media: exynos4-is: Free control handler if ISP subdev init fails
      media: exynos4-is: Free control handler if fimc-lite subdev init fails
      media: radio-isa: Unregister v4l2 device on probe failure
      media: radio-sf16fmr2: Unregister v4l2 device on probe failure
      media: cx231xx: free the rc device if IR client creation fails
      media: cec: extron: release the v4l2 device on disconnect

William Bright (3):
      dt-bindings: media: qcom,sm8550-camss: Add the CSI TPG regions
      media: qcom: camss: Add the SM8550 CSI TPGs
      arm64: dts: qcom: sm8550: Add the CSI TPG regions to camss

Xinsheng Zhu (1):
      media: cx231xx: cancel module loading work on probe failure

Xu Rao (2):
      media: v4l2-event: Unblock DQEVENT after device unregister
      media: usbtv: Return zero on successful control transfers

Yaohan Li (1):
      media: tc358743: free the interrupt before tearing down the state

Yige Jiang (1):
      media: tvp5150: Free connectors on probe failure

YuanZhe Liu (11):
      media: rc: ati_remote: fix NULL input_dev when mouse=3D0
      media: rc: ati_remote: fix NULL input_dev on rc device open
      media: s2255: cancel the in-flight firmware URB before reloading
      media: usbtv: fix use-after-free on device disconnect
      media: au0828: hold the vb2 queue lock when releasing the queue on cl=
ose
      media: gspca: check return value of usb_ifnum_to_if() in gspca_init_t=
ransfer()
      media: mceusb: fix NULL dereference on disconnect during IR transmit
      media: gspca: don't set streaming before the transfers are set up
      media: go7007: return queued buffers on start_streaming() failure
      media: go7007: return pending buffers on stop_streaming()
      media: hdpvr: reject a second reader in hdpvr_read()

Ziheng Wei (3):
      media: em28xx: handle builtin decoder allocation failure
      media: cx88: guard against empty active list in cx88_wakeup()
      media: tw68: guard empty active list and serialize stop_streaming

Zixin Wang (1):
      media: i2c: cx25840: guard media_entity_cleanup() calls

zhangdaolong (2):
      media: vidtv: fix NULL pointer dereference in vidtv_s302m_encode
      media: pvrusb2: initialize workpoll before error paths in pvr2_hdw_cr=
eate

 .../ABI/testing/sysfs-bus-i2c-devices-cvs          |   53 +
 Documentation/admin-guide/media/fimc.rst           |    7 +-
 .../devicetree/bindings/leds/irled/pwm-ir-tx.yaml  |    4 +
 .../bindings/media/amlogic,meson6-ir.yaml          |    2 +
 .../devicetree/bindings/media/arm,mali-c55.yaml    |   27 +-
 .../devicetree/bindings/media/i2c/ams,mira016.yaml |   97 +
 .../devicetree/bindings/media/i2c/ams,mira220.yaml |  103 +
 .../bindings/media/i2c/dongwoon,dw9714.yaml        |   18 +-
 .../devicetree/bindings/media/i2c/ite,it6625.yaml  |   27 +-
 .../devicetree/bindings/media/i2c/ovti,ov2659.txt  |   47 -
 .../devicetree/bindings/media/i2c/ovti,ov2659.yaml |   95 +
 .../devicetree/bindings/media/i2c/sony,imx678.yaml |   44 +-
 .../devicetree/bindings/media/i2c/sony,imx908.yaml |  107 +
 .../media/mediatek,vcodec-subdev-decoder.yaml      |   77 +-
 .../devicetree/bindings/media/nxp,imx8mq-vpu.yaml  |   10 +-
 .../bindings/media/qcom,glymur-camss.yaml          |    6 +-
 .../bindings/media/qcom,kaanapali-camss.yaml       |  303 +++
 .../bindings/media/qcom,sm8550-camss.yaml          |   17 +-
 .../bindings/media/qcom,x1p42100-camss.yaml        |  263 ++
 Documentation/devicetree/bindings/media/rc.yaml    |    1 +
 .../bindings/media/renesas,r9a09g057-ivc.yaml      |   22 +-
 .../devicetree/bindings/media/snps,dw-hdmi-rx.yaml |   21 +-
 Documentation/driver-api/media/cec-core.rst        |   10 +-
 Documentation/driver-api/media/drivers/ipu6.rst    |    2 +-
 .../media/cec/cec-ioc-adap-g-caps.rst              |   11 +
 .../media/cec/cec-ioc-adap-g-log-addrs.rst         |   10 +
 .../userspace-api/media/cec/cec-ioc-dqevent.rst    |   10 +
 .../userspace-api/media/v4l/ext-ctrls-dv.rst       |   36 +
 MAINTAINERS                                        |   54 +-
 arch/arm64/boot/dts/qcom/sm8550.dtsi               |   10 +-
 drivers/media/cec/core/cec-adap.c                  |   51 +-
 drivers/media/cec/core/cec-api.c                   |   13 +-
 drivers/media/cec/core/cec-core.c                  |    4 +-
 drivers/media/cec/core/cec-notifier.c              |   26 +-
 drivers/media/cec/core/cec-priv.h                  |    3 +-
 drivers/media/cec/platform/s5p/s5p_cec.c           |   16 +-
 drivers/media/cec/platform/seco/seco-cec.c         |    4 +-
 drivers/media/cec/platform/tegra/tegra_cec.c       |    4 +-
 .../extron-da-hd-4k-plus/extron-da-hd-4k-plus.c    |   10 +-
 drivers/media/cec/usb/pulse8/pulse8-cec.c          |   12 +-
 drivers/media/common/uvc.c                         |    4 +
 drivers/media/common/v4l2-tpg/v4l2-tpg-core.c      |   46 +-
 drivers/media/common/videobuf2/frame_vector.c      |   11 +-
 .../media/common/videobuf2/videobuf2-dma-contig.c  |   15 +-
 drivers/media/common/videobuf2/videobuf2-dma-sg.c  |   10 +-
 drivers/media/common/videobuf2/videobuf2-memops.c  |   10 +-
 drivers/media/common/videobuf2/videobuf2-vmalloc.c |   14 +-
 drivers/media/dvb-frontends/rtl2830.c              |    5 +-
 drivers/media/dvb-frontends/rtl2832.c              |    5 +-
 drivers/media/i2c/Kconfig                          |   61 +-
 drivers/media/i2c/Makefile                         |    6 +-
 drivers/media/i2c/adv7511-v4l2.c                   |    2 +-
 drivers/media/i2c/adv7604.c                        |    8 +-
 drivers/media/i2c/ak7375.c                         |    2 +-
 drivers/media/i2c/ccs/ccs-core.c                   |    2 +-
 drivers/media/i2c/cvs/Kconfig                      |    1 +
 drivers/media/i2c/cvs/core.c                       |  525 +++-
 drivers/media/i2c/cvs/icvs.h                       |   34 +-
 drivers/media/i2c/cvs/v4l2.c                       |    2 +-
 drivers/media/i2c/cx25840/cx25840-core.c           |  156 +-
 drivers/media/i2c/cx25840/cx25840-core.h           |    9 +
 drivers/media/i2c/cx25840/cx25840-firmware.c       |   30 +-
 drivers/media/i2c/gc0310.c                         |    4 +-
 drivers/media/i2c/hi556.c                          |    4 +-
 drivers/media/i2c/hi847.c                          |    4 +-
 drivers/media/i2c/imx208.c                         |    4 +-
 drivers/media/i2c/imx214.c                         |    4 +-
 drivers/media/i2c/imx258.c                         |    4 +-
 drivers/media/i2c/imx319.c                         |    2 +-
 drivers/media/i2c/imx355.c                         |    2 +-
 drivers/media/i2c/imx415.c                         |    6 +-
 drivers/media/i2c/imx471.c                         |   93 +-
 drivers/media/i2c/imx678.c                         | 1447 -----------
 drivers/media/i2c/imx908.c                         | 1160 +++++++++
 drivers/media/i2c/it6625.c                         |  976 +++++++-
 drivers/media/i2c/lt6911uxe.c                      |    4 +-
 drivers/media/i2c/mira016.c                        | 2376 ++++++++++++++++=
++
 drivers/media/i2c/mira220.c                        | 2058 ++++++++++++++++
 drivers/media/i2c/mst3367.c                        | 1207 +++++++++
 drivers/media/i2c/mt9m114.c                        |    4 +-
 drivers/media/i2c/og01a1b.c                        |    4 +-
 drivers/media/i2c/ov01a10.c                        |    6 +-
 drivers/media/i2c/ov02c10.c                        |    4 +-
 drivers/media/i2c/ov02e10.c                        |    4 +-
 drivers/media/i2c/ov05c10.c                        |   32 +-
 drivers/media/i2c/ov08d10.c                        |  185 +-
 drivers/media/i2c/ov08x40.c                        |    4 +-
 drivers/media/i2c/ov13858.c                        |   98 +-
 drivers/media/i2c/ov13b10.c                        |    8 +-
 drivers/media/i2c/ov2680.c                         |    4 +-
 drivers/media/i2c/ov2740.c                         |    6 +-
 drivers/media/i2c/ov5648.c                         |    7 +-
 drivers/media/i2c/ov5670.c                         |    4 +-
 drivers/media/i2c/ov5675.c                         |    4 +-
 drivers/media/i2c/ov5693.c                         |   14 +-
 drivers/media/i2c/ov7251.c                         |    2 +-
 drivers/media/i2c/ov8856.c                         |   25 +-
 drivers/media/i2c/ov8865.c                         |    5 +-
 drivers/media/i2c/ov9734.c                         |    6 +-
 drivers/media/i2c/sony-starvis2.c                  | 2568 ++++++++++++++++=
++++
 drivers/media/i2c/t4ka3.c                          |    4 +-
 drivers/media/i2c/tc358743.c                       |   53 +-
 drivers/media/i2c/tda1997x.c                       |   19 +-
 drivers/media/i2c/tvp5150.c                        |    7 +-
 drivers/media/i2c/tw9900.c                         |  271 ++-
 drivers/media/i2c/vd55g1.c                         |   10 +-
 drivers/media/pci/cx18/cx18-alsa-main.c            |    1 -
 drivers/media/pci/cx23885/altera-ci.c              |    1 +
 drivers/media/pci/cx23885/cx23885-417.c            |    7 +-
 drivers/media/pci/cx23885/cx23885-alsa.c           |   12 +-
 drivers/media/pci/cx25821/cx25821-alsa.c           |    9 +-
 drivers/media/pci/cx25821/cx25821-video.c          |    5 +-
 drivers/media/pci/cx88/cx88-alsa.c                 |   12 +-
 drivers/media/pci/cx88/cx88-core.c                 |    3 +
 drivers/media/pci/cx88/cx88-dvb.c                  |    9 +-
 drivers/media/pci/hws/hws_irq.c                    |   13 +-
 drivers/media/pci/intel/ipu-bridge.c               |   48 +-
 drivers/media/pci/intel/ipu6/Kconfig               |   17 +-
 drivers/media/pci/intel/ipu6/ipu6-bus.c            |    8 +
 drivers/media/pci/intel/ipu6/ipu6-buttress.c       |    3 +-
 drivers/media/pci/intel/ipu6/ipu6-dma.c            |   10 +-
 drivers/media/pci/intel/ipu6/ipu6-fw-isys.c        |   13 +-
 drivers/media/pci/intel/ipu6/ipu6-isys-queue.c     |   22 +-
 drivers/media/pci/intel/ipu6/ipu6-isys-video.c     |   75 +-
 drivers/media/pci/intel/ipu6/ipu6-isys-video.h     |    4 +-
 drivers/media/pci/intel/ipu6/ipu6-isys.c           |    2 +-
 drivers/media/pci/intel/ipu6/ipu6-mmu.c            |    5 +-
 drivers/media/pci/intel/ipu6/ipu6.c                |   10 +-
 drivers/media/pci/intel/ipu6/ipu7-fw-isys.c        |    1 +
 drivers/media/pci/ivtv/ivtv-alsa-main.c            |    1 -
 drivers/media/pci/ivtv/ivtv-driver.c               |    2 +-
 drivers/media/pci/mgb4/mgb4_core.c                 |   58 +-
 drivers/media/pci/mgb4/mgb4_dma.c                  |    3 +-
 drivers/media/pci/mgb4/mgb4_i2c.c                  |   26 +-
 drivers/media/pci/mgb4/mgb4_i2c.h                  |   11 +-
 drivers/media/pci/mgb4/mgb4_sysfs_in.c             |   79 +-
 drivers/media/pci/mgb4/mgb4_vin.c                  |  139 +-
 drivers/media/pci/mgb4/mgb4_vin.h                  |   19 +
 drivers/media/pci/mgb4/mgb4_vout.c                 |   93 +-
 drivers/media/pci/mgb4/mgb4_vout.h                 |   17 +
 drivers/media/pci/saa7146/hexium_orion.c           |   15 +-
 drivers/media/pci/saa7146/mxb.c                    |    2 +
 drivers/media/pci/saa7164/saa7164-core.c           |    2 +
 drivers/media/pci/tw68/tw68-core.c                 |    6 +-
 drivers/media/pci/tw68/tw68-video.c                |   26 +-
 drivers/media/pci/tw686x/tw686x-video.c            |    1 +
 drivers/media/pci/zoran/zoran_driver.c             |   17 +-
 drivers/media/platform/amphion/vdec.c              |    2 +-
 drivers/media/platform/amphion/vpu_core.c          |   13 +-
 drivers/media/platform/amphion/vpu_dbg.c           |    6 +-
 .../media/platform/arm/mali-c55/mali-c55-capture.c |   10 +-
 .../media/platform/arm/mali-c55/mali-c55-common.h  |    4 +
 .../media/platform/arm/mali-c55/mali-c55-core.c    |   60 +-
 drivers/media/platform/arm/mali-c55/mali-c55-isp.c |    3 +-
 .../media/platform/arm/mali-c55/mali-c55-params.c  |    6 +-
 .../media/platform/arm/mali-c55/mali-c55-stats.c   |    6 +-
 drivers/media/platform/aspeed/aspeed-video.c       |    1 +
 .../media/platform/chips-media/coda/coda-common.c  |    4 +-
 .../media/platform/chips-media/coda/coda-h264.c    |   17 +-
 .../platform/chips-media/wave5/wave5-helper.c      |   12 +-
 .../media/platform/chips-media/wave5/wave5-vpu.c   |   30 +
 .../media/platform/dreamchip/rppx1/rpp_params.c    |    3 +
 drivers/media/platform/dreamchip/rppx1/rppx1.c     |   95 -
 drivers/media/platform/dreamchip/rppx1/rppx1.h     |   92 +
 .../media/platform/dreamchip/rppx1/rppx1_hist.c    |    2 +-
 drivers/media/platform/dreamchip/rppx1/rppx1_lsc.c |   34 +-
 .../media/platform/imagination/e5010-jpeg-enc.c    |   91 +-
 .../media/platform/imagination/e5010-jpeg-enc.h    |    1 +
 drivers/media/platform/intel/pxa_camera.c          |   17 +-
 drivers/media/platform/m2m-deinterlace.c           |    5 +-
 drivers/media/platform/marvell/mcam-core.c         |    5 +-
 .../mediatek/vcodec/common/mtk_vcodec_dbgfs.c      |    5 +-
 .../mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c   |    2 +-
 drivers/media/platform/nxp/imx-jpeg/mxc-jpeg.c     |    2 +-
 drivers/media/platform/nxp/imx-mipi-csis.c         |    5 +
 .../media/platform/nxp/imx8-isi/imx8-isi-core.c    |   27 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-core.h    |    2 +-
 drivers/media/platform/nxp/imx8-isi/imx8-isi-m2m.c |    2 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-regs.h    |    2 +-
 .../media/platform/nxp/imx8-isi/imx8-isi-video.c   |   36 +-
 drivers/media/platform/nxp/mx2_emmaprp.c           |    4 +
 drivers/media/platform/qcom/camss/Kconfig          |    4 +-
 drivers/media/platform/qcom/camss/Makefile         |    2 +
 .../media/platform/qcom/camss/camss-csid-1080.c    |  413 ++++
 drivers/media/platform/qcom/camss/camss-csid-340.c |   45 +-
 drivers/media/platform/qcom/camss/camss-csid-680.c |   22 +-
 .../media/platform/qcom/camss/camss-csid-gen2.c    |   23 +-
 .../media/platform/qcom/camss/camss-csid-gen3.c    |   31 +-
 drivers/media/platform/qcom/camss/camss-csid.c     |  148 +-
 drivers/media/platform/qcom/camss/camss-csid.h     |   49 +
 drivers/media/platform/qcom/camss/camss-csiphy.c   |   36 +-
 drivers/media/platform/qcom/camss/camss-tpg-gen1.c |   24 +-
 drivers/media/platform/qcom/camss/camss-tpg.c      |   14 +-
 drivers/media/platform/qcom/camss/camss-vfe-1080.c |  213 ++
 drivers/media/platform/qcom/camss/camss-vfe-17x.c  |    7 +-
 drivers/media/platform/qcom/camss/camss-vfe-4-1.c  |   34 +-
 drivers/media/platform/qcom/camss/camss-vfe-4-7.c  |    3 +-
 drivers/media/platform/qcom/camss/camss-vfe-4-8.c  |    3 +-
 drivers/media/platform/qcom/camss/camss-vfe-gen1.c |    5 +-
 drivers/media/platform/qcom/camss/camss-vfe-gen1.h |    3 +-
 drivers/media/platform/qcom/camss/camss-vfe.c      |  246 +-
 drivers/media/platform/qcom/camss/camss-vfe.h      |    5 +
 drivers/media/platform/qcom/camss/camss-video.c    |   37 +-
 drivers/media/platform/qcom/camss/camss.c          |  840 ++++++-
 drivers/media/platform/qcom/camss/camss.h          |    6 +
 drivers/media/platform/qcom/iris/iris_common.c     |    4 +-
 drivers/media/platform/qcom/iris/iris_ctrls.c      |    6 +-
 drivers/media/platform/qcom/iris/iris_firmware.c   |    2 +-
 drivers/media/platform/qcom/iris/iris_hfi_common.h |    1 +
 .../platform/qcom/iris/iris_hfi_gen2_command.c     |    3 +-
 .../platform/qcom/iris/iris_hfi_gen2_response.c    |    2 +
 drivers/media/platform/qcom/iris/iris_hfi_queue.c  |    2 +-
 drivers/media/platform/qcom/iris/iris_resources.c  |   17 +-
 drivers/media/platform/qcom/iris/iris_vidc.c       |   20 +-
 drivers/media/platform/qcom/iris/iris_vpu_buffer.c |   11 +-
 drivers/media/platform/qcom/iris/iris_vpu_common.c |   12 +-
 drivers/media/platform/qcom/venus/core.c           |    4 +-
 drivers/media/platform/qcom/venus/core.h           |    4 +
 drivers/media/platform/qcom/venus/hfi_msgs.c       |    3 +
 drivers/media/platform/qcom/venus/hfi_venus.c      |    2 +-
 drivers/media/platform/qcom/venus/vdec.c           |   72 +-
 drivers/media/platform/qcom/venus/venc.c           |   10 +-
 drivers/media/platform/qcom/venus/venc_ctrls.c     |    2 +-
 drivers/media/platform/renesas/rcar-fcp.c          |   30 +-
 drivers/media/platform/renesas/rcar_drif.c         |    3 +-
 drivers/media/platform/renesas/vsp1/vsp1_drv.c     |   74 +-
 drivers/media/platform/renesas/vsp1/vsp1_regs.h    |    4 +-
 drivers/media/platform/renesas/vsp1/vsp1_video.c   |    9 +-
 .../platform/rockchip/rkcif/rkcif-capture-mipi.c   |   26 +
 .../media/platform/rockchip/rkcif/rkcif-stream.c   |   18 +-
 .../media/platform/rockchip/rkisp1/rkisp1-dev.c    |   11 +-
 .../media/platform/rockchip/rkvdec/rkvdec-rcb.c    |   30 +-
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-h264.c |    2 +
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-hevc.c |    2 +
 .../platform/rockchip/rkvdec/rkvdec-vdpu383-regs.h |   16 +
 drivers/media/platform/rockchip/rkvdec/rkvdec.c    |   73 +-
 drivers/media/platform/rockchip/rkvdec/rkvdec.h    |    6 +-
 .../platform/samsung/exynos4-is/fimc-capture.c     |    5 +-
 .../media/platform/samsung/exynos4-is/fimc-core.c  |    7 +-
 .../media/platform/samsung/exynos4-is/fimc-is.c    |    1 +
 .../media/platform/samsung/exynos4-is/fimc-isp.c   |    6 +
 .../media/platform/samsung/exynos4-is/fimc-lite.c  |    1 +
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc.c   |   17 +-
 .../media/platform/samsung/s5p-mfc/s5p_mfc_dec.c   |   66 +-
 drivers/media/platform/sunxi/sun8i-di/sun8i-di.c   |    4 +-
 drivers/media/platform/synopsys/dw-mipi-csi2rx.c   |   20 +-
 drivers/media/platform/synopsys/hdmirx/Kconfig     |    1 +
 .../media/platform/synopsys/hdmirx/snps_hdmirx.c   |  259 +-
 drivers/media/platform/ti/davinci/vpif.c           |   22 +-
 drivers/media/platform/ti/davinci/vpif_display.c   |   10 +-
 .../media/platform/ti/j721e-csi2rx/j721e-csi2rx.c  |    6 +-
 drivers/media/platform/ti/omap/omap_vout.c         |   14 +-
 drivers/media/platform/ti/omap/omap_vout_vrfb.c    |    3 +-
 drivers/media/platform/ti/omap3isp/isphist.c       |    5 +-
 drivers/media/platform/ti/vpe/vip.c                |    1 +
 drivers/media/platform/ti/vpe/vpe.c                |    6 -
 drivers/media/platform/verisilicon/Makefile        |    7 +-
 drivers/media/platform/verisilicon/hantro.h        |   14 +-
 drivers/media/platform/verisilicon/hantro_av1.c    |  762 ++++++
 drivers/media/platform/verisilicon/hantro_av1.h    |   64 +
 ..._av1_entropymode.c =3D> hantro_av1_entropymode.c} |   18 +-
 ..._av1_entropymode.h =3D> hantro_av1_entropymode.h} |   18 +-
 ...chip_av1_filmgrain.c =3D> hantro_av1_filmgrain.c} |  125 +-
 .../platform/verisilicon/hantro_av1_filmgrain.h    |   48 +
 drivers/media/platform/verisilicon/hantro_drv.c    |   93 +-
 .../platform/verisilicon/hantro_g1_h264_dec.c      |    4 +-
 .../platform/verisilicon/hantro_g1_mpeg2_dec.c     |    8 +-
 .../media/platform/verisilicon/hantro_g1_vp8_dec.c |    4 +-
 .../platform/verisilicon/hantro_g2_hevc_dec.c      |    9 +-
 .../media/platform/verisilicon/hantro_g2_vp9_dec.c |    2 +-
 drivers/media/platform/verisilicon/hantro_h264.c   |   13 +-
 drivers/media/platform/verisilicon/hantro_hevc.c   |  133 +-
 drivers/media/platform/verisilicon/hantro_hw.h     |   17 +-
 drivers/media/platform/verisilicon/hantro_mpeg2.c  |   51 +-
 .../media/platform/verisilicon/hantro_postproc.c   |   23 +-
 drivers/media/platform/verisilicon/hantro_v4l2.c   |   52 +-
 drivers/media/platform/verisilicon/hantro_vp8.c    |   36 +-
 drivers/media/platform/verisilicon/hantro_vp9.c    |   42 +-
 drivers/media/platform/verisilicon/imx8m_vpu_hw.c  |  175 +-
 .../platform/verisilicon/rockchip_av1_filmgrain.h  |   36 -
 .../verisilicon/rockchip_vpu2_hw_h264_dec.c        |    4 +-
 .../verisilicon/rockchip_vpu2_hw_jpeg_enc.c        |    4 +-
 .../verisilicon/rockchip_vpu2_hw_mpeg2_dec.c       |    8 +-
 .../verisilicon/rockchip_vpu2_hw_vp8_dec.c         |    4 +-
 .../verisilicon/rockchip_vpu981_hw_av1_dec.c       | 1085 +--------
 .../media/platform/verisilicon/rockchip_vpu_hw.c   |   15 +-
 drivers/media/platform/xilinx/xilinx-dma.c         |    3 +-
 drivers/media/radio/dsbr100.c                      |   17 +-
 drivers/media/radio/radio-isa.c                    |    1 +
 drivers/media/radio/radio-maxiradio.c              |    5 +-
 drivers/media/radio/radio-sf16fmr2.c               |    1 +
 drivers/media/rc/ati_remote.c                      |   37 +-
 drivers/media/rc/imon.c                            |   93 +-
 drivers/media/rc/keymaps/Makefile                  |    1 +
 drivers/media/rc/keymaps/rc-adstech-dvb-t-pci.c    |    2 +-
 drivers/media/rc/keymaps/rc-alink-dtu-m.c          |    2 +-
 drivers/media/rc/keymaps/rc-anysee.c               |    2 +-
 drivers/media/rc/keymaps/rc-apac-viewcomp.c        |    2 +-
 drivers/media/rc/keymaps/rc-astrometa-t2hybrid.c   |    2 +-
 drivers/media/rc/keymaps/rc-asus-pc39.c            |    2 +-
 drivers/media/rc/keymaps/rc-asus-ps3-100.c         |    2 +-
 drivers/media/rc/keymaps/rc-ati-tv-wonder-hd-600.c |    2 +-
 drivers/media/rc/keymaps/rc-ati-x10.c              |    2 +-
 drivers/media/rc/keymaps/rc-avermedia-a16d.c       |    2 +-
 drivers/media/rc/keymaps/rc-avermedia-cardbus.c    |    2 +-
 drivers/media/rc/keymaps/rc-avermedia-dvbt.c       |    2 +-
 drivers/media/rc/keymaps/rc-avermedia-m135a.c      |    2 +-
 .../media/rc/keymaps/rc-avermedia-m733a-rm-k6.c    |    2 +-
 drivers/media/rc/keymaps/rc-avermedia-rm-ks.c      |    2 +-
 drivers/media/rc/keymaps/rc-avermedia.c            |    2 +-
 drivers/media/rc/keymaps/rc-avertv-303.c           |    2 +-
 drivers/media/rc/keymaps/rc-azurewave-ad-tu700.c   |    2 +-
 drivers/media/rc/keymaps/rc-beelink-gs1.c          |    2 +-
 drivers/media/rc/keymaps/rc-beelink-mxiii.c        |    2 +-
 drivers/media/rc/keymaps/rc-behold-columbus.c      |    2 +-
 drivers/media/rc/keymaps/rc-behold.c               |    2 +-
 drivers/media/rc/keymaps/rc-budget-ci-old.c        |    2 +-
 drivers/media/rc/keymaps/rc-cec.c                  |    2 +-
 drivers/media/rc/keymaps/rc-cinergy-1400.c         |    2 +-
 drivers/media/rc/keymaps/rc-cinergy.c              |    2 +-
 drivers/media/rc/keymaps/rc-ct-90405.c             |    2 +-
 drivers/media/rc/keymaps/rc-d680-dmb.c             |    2 +-
 drivers/media/rc/keymaps/rc-delock-61959.c         |    2 +-
 drivers/media/rc/keymaps/rc-dib0700-nec.c          |    2 +-
 drivers/media/rc/keymaps/rc-dib0700-rc5.c          |    2 +-
 drivers/media/rc/keymaps/rc-digitalnow-tinytwin.c  |    2 +-
 drivers/media/rc/keymaps/rc-digittrade.c           |    2 +-
 drivers/media/rc/keymaps/rc-dm1105-nec.c           |    2 +-
 drivers/media/rc/keymaps/rc-dntv-live-dvb-t.c      |    2 +-
 drivers/media/rc/keymaps/rc-dntv-live-dvbt-pro.c   |    2 +-
 drivers/media/rc/keymaps/rc-dreambox.c             |    2 +-
 drivers/media/rc/keymaps/rc-dtt200u.c              |    2 +-
 drivers/media/rc/keymaps/rc-dvbsky.c               |    2 +-
 drivers/media/rc/keymaps/rc-dvico-mce.c            |    2 +-
 drivers/media/rc/keymaps/rc-dvico-portable.c       |    2 +-
 drivers/media/rc/keymaps/rc-em-terratec.c          |    2 +-
 drivers/media/rc/keymaps/rc-encore-enltv-fm53.c    |    2 +-
 drivers/media/rc/keymaps/rc-encore-enltv.c         |    2 +-
 drivers/media/rc/keymaps/rc-encore-enltv2.c        |    2 +-
 drivers/media/rc/keymaps/rc-evga-indtube.c         |    2 +-
 drivers/media/rc/keymaps/rc-eztv.c                 |    2 +-
 drivers/media/rc/keymaps/rc-flydvb.c               |    2 +-
 drivers/media/rc/keymaps/rc-flyvideo.c             |    2 +-
 drivers/media/rc/keymaps/rc-fusionhdtv-mce.c       |    2 +-
 drivers/media/rc/keymaps/rc-gadmei-rm008z.c        |    2 +-
 drivers/media/rc/keymaps/rc-geekbox.c              |    2 +-
 drivers/media/rc/keymaps/rc-genius-tvgo-a11mce.c   |    2 +-
 drivers/media/rc/keymaps/rc-gotview7135.c          |    2 +-
 drivers/media/rc/keymaps/rc-hauppauge.c            |    2 +-
 drivers/media/rc/keymaps/rc-hisi-poplar.c          |    2 +-
 drivers/media/rc/keymaps/rc-hisi-tv-demo.c         |    2 +-
 drivers/media/rc/keymaps/rc-imon-mce.c             |    2 +-
 drivers/media/rc/keymaps/rc-imon-pad.c             |    2 +-
 drivers/media/rc/keymaps/rc-imon-rsc.c             |    2 +-
 drivers/media/rc/keymaps/rc-iodata-bctv7e.c        |    2 +-
 drivers/media/rc/keymaps/rc-it913x-v1.c            |    2 +-
 drivers/media/rc/keymaps/rc-it913x-v2.c            |    2 +-
 drivers/media/rc/keymaps/rc-kaiomy.c               |    2 +-
 drivers/media/rc/keymaps/rc-khadas.c               |    2 +-
 drivers/media/rc/keymaps/rc-khamsin.c              |    2 +-
 drivers/media/rc/keymaps/rc-kworld-315u.c          |    2 +-
 drivers/media/rc/keymaps/rc-kworld-pc150u.c        |    2 +-
 .../media/rc/keymaps/rc-kworld-plus-tv-analog.c    |    2 +-
 drivers/media/rc/keymaps/rc-leadtek-y04g0051.c     |    2 +-
 drivers/media/rc/keymaps/rc-lme2510.c              |    2 +-
 drivers/media/rc/keymaps/rc-manli.c                |    2 +-
 drivers/media/rc/keymaps/rc-mecool-kii-pro.c       |    2 +-
 drivers/media/rc/keymaps/rc-mecool-kiii-pro.c      |    2 +-
 .../media/rc/keymaps/rc-medion-x10-digitainer.c    |    2 +-
 drivers/media/rc/keymaps/rc-medion-x10-or2x.c      |    2 +-
 drivers/media/rc/keymaps/rc-medion-x10.c           |    2 +-
 drivers/media/rc/keymaps/rc-minix-neo.c            |    2 +-
 drivers/media/rc/keymaps/rc-msi-digivox-ii.c       |    2 +-
 drivers/media/rc/keymaps/rc-msi-digivox-iii.c      |    2 +-
 drivers/media/rc/keymaps/rc-msi-tvanywhere-plus.c  |    2 +-
 drivers/media/rc/keymaps/rc-msi-tvanywhere.c       |    2 +-
 drivers/media/rc/keymaps/rc-mygica-utv3.c          |    2 +-
 drivers/media/rc/keymaps/rc-nebula.c               |    2 +-
 drivers/media/rc/keymaps/rc-nec-ruwido-z3-rc34.c   |   80 +
 .../media/rc/keymaps/rc-nec-terratec-cinergy-xs.c  |    2 +-
 drivers/media/rc/keymaps/rc-norwood.c              |    2 +-
 drivers/media/rc/keymaps/rc-npgtech.c              |    2 +-
 drivers/media/rc/keymaps/rc-odroid.c               |    2 +-
 drivers/media/rc/keymaps/rc-pctv-sedna.c           |    2 +-
 drivers/media/rc/keymaps/rc-pine64.c               |    2 +-
 drivers/media/rc/keymaps/rc-pinnacle-color.c       |    2 +-
 drivers/media/rc/keymaps/rc-pinnacle-grey.c        |    2 +-
 drivers/media/rc/keymaps/rc-pinnacle-pctv-hd.c     |    2 +-
 drivers/media/rc/keymaps/rc-pixelview-002t.c       |    2 +-
 drivers/media/rc/keymaps/rc-pixelview-mk12.c       |    2 +-
 drivers/media/rc/keymaps/rc-pixelview-new.c        |    2 +-
 drivers/media/rc/keymaps/rc-pixelview.c            |    2 +-
 .../media/rc/keymaps/rc-powercolor-real-angel.c    |    2 +-
 drivers/media/rc/keymaps/rc-proteus-2309.c         |    2 +-
 drivers/media/rc/keymaps/rc-purpletv.c             |    2 +-
 drivers/media/rc/keymaps/rc-pv951.c                |    2 +-
 drivers/media/rc/keymaps/rc-rc6-mce.c              |    2 +-
 .../media/rc/keymaps/rc-real-audio-220-32-keys.c   |    2 +-
 drivers/media/rc/keymaps/rc-reddo.c                |    2 +-
 drivers/media/rc/keymaps/rc-siemens-gigaset-rc20.c |    2 +-
 drivers/media/rc/keymaps/rc-snapstream-firefly.c   |    2 +-
 drivers/media/rc/keymaps/rc-streamzap.c            |    2 +-
 drivers/media/rc/keymaps/rc-su3000.c               |    2 +-
 drivers/media/rc/keymaps/rc-tanix-tx3mini.c        |    2 +-
 drivers/media/rc/keymaps/rc-tanix-tx5max.c         |    2 +-
 drivers/media/rc/keymaps/rc-tbs-nec.c              |    2 +-
 drivers/media/rc/keymaps/rc-technisat-ts35.c       |    2 +-
 drivers/media/rc/keymaps/rc-technisat-usb2.c       |    2 +-
 .../media/rc/keymaps/rc-terratec-cinergy-c-pci.c   |    2 +-
 .../media/rc/keymaps/rc-terratec-cinergy-s2-hd.c   |    2 +-
 drivers/media/rc/keymaps/rc-terratec-cinergy-xs.c  |    2 +-
 drivers/media/rc/keymaps/rc-terratec-slim-2.c      |    2 +-
 drivers/media/rc/keymaps/rc-terratec-slim.c        |    2 +-
 drivers/media/rc/keymaps/rc-tevii-nec.c            |    2 +-
 drivers/media/rc/keymaps/rc-tivo.c                 |    2 +-
 .../media/rc/keymaps/rc-total-media-in-hand-02.c   |    2 +-
 drivers/media/rc/keymaps/rc-total-media-in-hand.c  |    2 +-
 drivers/media/rc/keymaps/rc-trekstor.c             |    2 +-
 drivers/media/rc/keymaps/rc-tt-1500.c              |    2 +-
 drivers/media/rc/keymaps/rc-twinhan-dtv-cab-ci.c   |    2 +-
 drivers/media/rc/keymaps/rc-twinhan1027.c          |    2 +-
 drivers/media/rc/keymaps/rc-vega-s9x.c             |    2 +-
 drivers/media/rc/keymaps/rc-videomate-k100.c       |    2 +-
 drivers/media/rc/keymaps/rc-videomate-s350.c       |    2 +-
 drivers/media/rc/keymaps/rc-videomate-tv-pvr.c     |    2 +-
 drivers/media/rc/keymaps/rc-videostrong-kii-pro.c  |    2 +-
 drivers/media/rc/keymaps/rc-wetek-hub.c            |    2 +-
 drivers/media/rc/keymaps/rc-wetek-play2.c          |    2 +-
 drivers/media/rc/keymaps/rc-winfast-usbii-deluxe.c |    2 +-
 drivers/media/rc/keymaps/rc-winfast.c              |    2 +-
 drivers/media/rc/keymaps/rc-x96max.c               |    2 +-
 drivers/media/rc/keymaps/rc-xbox-360.c             |    2 +-
 drivers/media/rc/keymaps/rc-xbox-dvd.c             |    2 +-
 drivers/media/rc/keymaps/rc-zx-irdec.c             |    2 +-
 drivers/media/rc/mceusb.c                          |    2 +-
 drivers/media/rc/meson-ir.c                        |   17 +
 drivers/media/rc/pwm-ir-tx.c                       |   39 +-
 drivers/media/rc/rc-ir-raw.c                       |    3 +-
 drivers/media/rc/rc-main.c                         |   92 +-
 drivers/media/test-drivers/vidtv/vidtv_psi.c       |    1 +
 drivers/media/test-drivers/vidtv/vidtv_s302m.c     |   16 +-
 drivers/media/test-drivers/vivid/vivid-core.c      |    4 +-
 drivers/media/test-drivers/vivid/vivid-vid-cap.h   |    4 -
 drivers/media/test-drivers/vivid/vivid-vid-out.h   |    1 -
 drivers/media/tuners/tda8290.c                     |   15 +
 drivers/media/usb/Kconfig                          |    1 +
 drivers/media/usb/Makefile                         |    1 +
 drivers/media/usb/au0828/au0828-video.c            |    7 +-
 drivers/media/usb/cx231xx/cx231xx-417.c            |   10 +-
 drivers/media/usb/cx231xx/cx231xx-audio.c          |   27 +-
 drivers/media/usb/cx231xx/cx231xx-cards.c          |   12 +-
 drivers/media/usb/cx231xx/cx231xx-dvb.c            |    2 +-
 drivers/media/usb/cx231xx/cx231xx-input.c          |    8 +
 drivers/media/usb/cx231xx/cx231xx-vbi.c            |    2 +-
 drivers/media/usb/cx231xx/cx231xx-video.c          |    6 +
 drivers/media/usb/dvb-usb/cxusb-analog.c           |    4 +-
 drivers/media/usb/em28xx/em28xx-cards.c            |   13 +-
 drivers/media/usb/em28xx/em28xx-core.c             |    4 +-
 drivers/media/usb/em28xx/em28xx-dvb.c              |    2 +-
 drivers/media/usb/em28xx/em28xx-video.c            |   26 +-
 drivers/media/usb/go7007/go7007-v4l2.c             |   24 +-
 drivers/media/usb/gspca/etoms.c                    |   25 +-
 drivers/media/usb/gspca/finepix.c                  |   41 +-
 drivers/media/usb/gspca/gspca.c                    |   15 +-
 drivers/media/usb/gspca/konica.c                   |   42 +-
 drivers/media/usb/gspca/mars.c                     |   21 +-
 drivers/media/usb/gspca/pac207.c                   |   16 +-
 drivers/media/usb/gspca/sonixj.c                   |   20 +-
 drivers/media/usb/gspca/spca500.c                  |    6 +-
 drivers/media/usb/gspca/spca501.c                  |   32 +-
 drivers/media/usb/gspca/spca505.c                  |    9 +-
 drivers/media/usb/gspca/spca506.c                  |    6 +-
 drivers/media/usb/gspca/tv8532.c                   |   10 +
 drivers/media/usb/hdpvr/hdpvr-video.c              |   17 +
 drivers/media/usb/msi2500/msi2500.c                |    2 +-
 drivers/media/usb/pvrusb2/pvrusb2-cx2584x-v4l.c    |   26 +
 drivers/media/usb/pvrusb2/pvrusb2-devattr.c        |    8 +-
 drivers/media/usb/pvrusb2/pvrusb2-devattr.h        |    4 +
 drivers/media/usb/pvrusb2/pvrusb2-dvb.c            |   94 +
 drivers/media/usb/pvrusb2/pvrusb2-dvb.h            |    6 +
 drivers/media/usb/pvrusb2/pvrusb2-hdw-internal.h   |    2 +
 drivers/media/usb/pvrusb2/pvrusb2-hdw.c            |   48 +-
 drivers/media/usb/pvrusb2/pvrusb2-hdw.h            |    3 +
 drivers/media/usb/pvrusb2/pvrusb2-v4l2.c           |    2 +-
 drivers/media/usb/s2255/s2255drv.c                 |   18 +-
 drivers/media/usb/usb3hdcap/Kconfig                |   15 +
 drivers/media/usb/usb3hdcap/Makefile               |    8 +
 drivers/media/usb/usb3hdcap/usb3hdcap-audio.c      |  323 +++
 drivers/media/usb/usb3hdcap/usb3hdcap-composite.c  |  212 ++
 drivers/media/usb/usb3hdcap/usb3hdcap-core.c       | 1148 +++++++++
 drivers/media/usb/usb3hdcap/usb3hdcap-hdmi.c       |  200 ++
 drivers/media/usb/usb3hdcap/usb3hdcap-video.c      |  499 ++++
 drivers/media/usb/usb3hdcap/usb3hdcap.h            |  238 ++
 drivers/media/usb/usbtv/usbtv-audio.c              |    4 +-
 drivers/media/usb/usbtv/usbtv-core.c               |    3 -
 drivers/media/usb/usbtv/usbtv-video.c              |    5 +-
 drivers/media/usb/uvc/uvc_ctrl.c                   |   18 +-
 drivers/media/usb/uvc/uvc_driver.c                 |  773 ++----
 drivers/media/usb/uvc/uvc_queue.c                  |   24 +-
 drivers/media/usb/uvc/uvc_status.c                 |   18 +-
 drivers/media/usb/uvc/uvc_v4l2.c                   |    1 +
 drivers/media/usb/uvc/uvcvideo.h                   |   16 +-
 drivers/media/v4l2-core/v4l2-common.c              |    1 +
 drivers/media/v4l2-core/v4l2-ctrls-core.c          |   31 +
 drivers/media/v4l2-core/v4l2-ctrls-defs.c          |   17 +
 drivers/media/v4l2-core/v4l2-event.c               |    5 +-
 drivers/media/v4l2-core/v4l2-ioctl.c               |    8 +-
 drivers/media/v4l2-core/v4l2-mem2mem.c             |   15 +-
 drivers/media/v4l2-core/v4l2-subdev.c              |    4 +
 .../platform/x86/intel/int3472/clk_and_regulator.c |   39 +-
 drivers/platform/x86/intel/int3472/discrete.c      |   16 +-
 .../platform/x86/intel/int3472/discrete_quirks.c   |    2 +-
 .../x86/intel/int3472/tps68470_board_data.c        |    8 +
 drivers/staging/media/av7110/av7110.c              |   49 +-
 drivers/staging/media/av7110/av7110_hw.c           |    9 -
 drivers/staging/media/imx/imx-ic-prpencvf.c        |   13 +-
 drivers/staging/media/imx/imx-media-csi.c          |    4 +-
 drivers/staging/media/imx/imx-media-dev-common.c   |    2 +-
 drivers/staging/media/imx/imx-media-fim.c          |    5 +-
 drivers/staging/media/imx/imx-media-utils.c        |   54 +-
 drivers/staging/media/ipu7/ipu7-isys-video.c       |    4 +-
 drivers/staging/media/ipu7/ipu7-isys.c             |    2 +-
 drivers/staging/media/ipu7/ipu7.c                  |    2 +-
 drivers/staging/media/meson/vdec/codec_h264.c      |    8 +
 drivers/staging/media/meson/vdec/vdec.c            |   10 +-
 drivers/staging/media/sunxi/cedrus/cedrus.c        |   40 +-
 drivers/staging/media/sunxi/cedrus/cedrus.h        |   49 +
 drivers/staging/media/sunxi/cedrus/cedrus_h264.c   |   66 +-
 drivers/staging/media/sunxi/cedrus/cedrus_h265.c   |   34 +-
 drivers/staging/media/sunxi/cedrus/cedrus_hw.c     |   23 +-
 drivers/staging/media/sunxi/cedrus/cedrus_mpeg2.c  |   74 +-
 drivers/staging/media/sunxi/cedrus/cedrus_regs.h   |    8 +
 drivers/staging/media/sunxi/cedrus/cedrus_video.c  |   15 +-
 drivers/staging/media/sunxi/cedrus/cedrus_video.h  |    5 +
 drivers/staging/media/sunxi/cedrus/cedrus_vp8.c    |   72 +-
 drivers/staging/media/tegra-video/csi.c            |   86 +-
 drivers/staging/media/tegra-video/csi.h            |    2 -
 drivers/staging/media/tegra-video/tegra210.c       |    3 +-
 drivers/staging/media/tegra-video/vi.c             |   16 +-
 include/linux/platform_data/x86/int3472.h          |    8 +-
 include/linux/usb/uvc.h                            |    3 +
 include/media/cec-notifier.h                       |   33 +-
 include/media/cec.h                                |   27 +-
 include/media/davinci/vpfe_types.h                 |   38 -
 include/media/drv-intf/cx25840.h                   |    8 +-
 include/media/frame_vector.h                       |    2 +-
 include/media/i2c/mst3367.h                        |   27 +
 include/media/i2c/tw9900.h                         |   38 +
 include/media/rc-map.h                             |    9 +-
 include/media/v4l2-ctrls.h                         |    4 +
 include/media/videobuf2-memops.h                   |    2 +-
 include/uapi/linux/cec.h                           |   29 +-
 include/uapi/linux/it6625.h                        |   25 -
 include/uapi/linux/media/dreamchip/rppx1-config.h  |    2 +-
 include/uapi/linux/v4l2-controls.h                 |   17 +-
 555 files changed, 22702 insertions(+ create mode 100644 Documentation/ABI=
/testing/sysfs-bus-i2c-devices-cvs
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ams,mira016=
.yaml
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ams,mira220=
.yaml
 delete mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov2659=
.txt
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov2659=
.yaml
 create mode 100644 Documentation/devicetree/bindings/media/i2c/sony,imx908=
.yaml
 create mode 100644 Documentation/devicetree/bindings/media/qcom,kaanapali-=
camss.yaml
 create mode 100644 Documentation/devicetree/bindings/media/qcom,x1p42100-c=
amss.yaml
 delete mode 100644 drivers/media/i2c/imx678.c
 create mode 100644 drivers/media/i2c/imx908.c
 create mode 100644 drivers/media/i2c/mira016.c
 create mode 100644 drivers/media/i2c/mira220.c
 create mode 100644 drivers/media/i2c/mst3367.c
 create mode 100644 drivers/media/i2c/sony-starvis2.c
 create mode 100644 drivers/media/platform/qcom/camss/camss-csid-1080.c
 create mode 100644 drivers/media/platform/qcom/camss/camss-vfe-1080.c
 create mode 100644 drivers/media/platform/verisilicon/hantro_av1.c
 create mode 100644 drivers/media/platform/verisilicon/hantro_av1.h
 rename drivers/media/platform/verisilicon/{rockchip_av1_entropymode.c =3D>=
 hantro_av1_entropymode.c} (99%)
 rename drivers/media/platform/verisilicon/{rockchip_av1_entropymode.h =3D>=
 hantro_av1_entropymode.h} (95%)
 rename drivers/media/platform/verisilicon/{rockchip_av1_filmgrain.c =3D> h=
antro_av1_filmgrain.c} (85%)
 create mode 100644 drivers/media/platform/verisilicon/hantro_av1_filmgrain=
.h
 delete mode 100644 drivers/media/platform/verisilicon/rockchip_av1_filmgra=
in.h
 create mode 100644 drivers/media/rc/keymaps/rc-nec-ruwido-z3-rc34.c
 create mode 100644 drivers/media/usb/usb3hdcap/Kconfig
 create mode 100644 drivers/media/usb/usb3hdcap/Makefile
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-audio.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-composite.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-core.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-hdmi.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-video.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap.h
 delete mode 100644 include/media/davinci/vpfe_types.h
 create mode 100644 include/media/i2c/mst3367.h
 create mode 100644 include/media/i2c/tw9900.h
 delete mode 100644 include/uapi/linux/it6625.h), 5951 deletions(-)
 create mode 100644 Documentation/ABI/testing/sysfs-bus-i2c-devices-cvs
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ams,mira016=
.yaml
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ams,mira220=
.yaml
 delete mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov2659=
.txt
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov2659=
.yaml
 create mode 100644 Documentation/devicetree/bindings/media/i2c/sony,imx908=
.yaml
 create mode 100644 Documentation/devicetree/bindings/media/qcom,kaanapali-=
camss.yaml
 create mode 100644 Documentation/devicetree/bindings/media/qcom,x1p42100-c=
amss.yaml
 delete mode 100644 drivers/media/i2c/imx678.c
 create mode 100644 drivers/media/i2c/imx908.c
 create mode 100644 drivers/media/i2c/mira016.c
 create mode 100644 drivers/media/i2c/mira220.c
 create mode 100644 drivers/media/i2c/mst3367.c
 create mode 100644 drivers/media/i2c/sony-starvis2.c
 create mode 100644 drivers/media/platform/qcom/camss/camss-csid-1080.c
 create mode 100644 drivers/media/platform/qcom/camss/camss-vfe-1080.c
 create mode 100644 drivers/media/platform/verisilicon/hantro_av1.c
 create mode 100644 drivers/media/platform/verisilicon/hantro_av1.h
 rename drivers/media/platform/verisilicon/{rockchip_av1_entropymode.c =3D>=
 hantro_av1_entropymode.c} (99%)
 rename drivers/media/platform/verisilicon/{rockchip_av1_entropymode.h =3D>=
 hantro_av1_entropymode.h} (95%)
 rename drivers/media/platform/verisilicon/{rockchip_av1_filmgrain.c =3D> h=
antro_av1_filmgrain.c} (85%)
 create mode 100644 drivers/media/platform/verisilicon/hantro_av1_filmgrain=
.h
 delete mode 100644 drivers/media/platform/verisilicon/rockchip_av1_filmgra=
in.h
 create mode 100644 drivers/media/rc/keymaps/rc-nec-ruwido-z3-rc34.c
 create mode 100644 drivers/media/usb/usb3hdcap/Kconfig
 create mode 100644 drivers/media/usb/usb3hdcap/Makefile
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-audio.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-composite.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-core.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-hdmi.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap-video.c
 create mode 100644 drivers/media/usb/usb3hdcap/usb3hdcap.h
 delete mode 100644 include/media/davinci/vpfe_types.h
 create mode 100644 include/media/i2c/mst3367.h
 create mode 100644 include/media/i2c/tw9900.h
 delete mode 100644 include/uapi/linux/it6625.h
