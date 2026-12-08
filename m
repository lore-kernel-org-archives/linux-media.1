Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752690;
	b=nrwT9VnZD15JXfm0dxj9SBdufGD5aIq927Dm6vwNUoODKGR4Z8/G0VnwSJovDtkYqcI4
	 iNwfsZiH7RMavX8C1q3mEBPq1rhU1w7+PJgXEK6F5JMHsdA5RGxXhjav13TuklsHlH3xb
	 nKadPMWmT4XuSiQ4f4AL2r6Pde87LA8tnXq+ZczjADpZwKzpY/L5aKBuYryXk+b9UzZAA
	 u0ufhDPvAYQp+E6Bf7ri+vwSS5EemFSQ7TVDSIPHrs2MFOLhOdA5W006VaJXfP3ztXKV7
	 4tGG7td/PgjNF86hvVZPge8M3hWmyTLJQ5X4o3w7DSTP3UUi34vR7UsnFG1Rizjs+SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752690;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Wu/ZgQsM4b70cArvRGQNsV4nJV5LQmK/krZ/TYpt7gk=;
	b=ZYsQ4vlEesyYf3Ty4+iaQhO0XZYix/iBUDK6/RMh8nvAnvZcE7dmCwNj+d92XHnDOpgE
	 33W1kgsznsz0BT+U4h98nDYajmWJs1WpAcpLwB4VBwOh/1nlExia15Jz/JxLBfVdMnLHp
	 Ss2gx5muCi6ERuaBJPjRqRyYM9mExI8sZdxa42jTV2Md/wuxBPLZaxmvV5N9kZD8SD8nr
	 Lz8P/g8Tig/R774oiV3XHAdx15x5H5gyqAjcvWQuiucdUOQ/YHdEnqVWzzf35i3HQ8nNE
	 mnGH0Mw0DW6tJJQIiM7DHFioxqcOin6zPWC0zMO+OTpN6YcCCe9liiKo+ZHwMZN0waw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="UaC/Nrw0";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A5B1D606A31D;
	Tue,  8 Dec 2026 17:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=UaC/Nrw0
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B1A4C1476;
	Tue,  8 Dec 2026 09:58:05 -0800 (PST)
Received: from e140322.cambridge.arm.com (e140322.arm.com [10.2.201.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9B6F03F86F;
	Tue,  8 Dec 2026 09:58:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796752688; bh=0ovohFto24b6gTzyJZ3kvT53N6rNBDmTV6b2RFRZVe8=;
	h=From:To:Cc:Subject:Date:From;
	b=UaC/Nrw0jyamREs9H8UHjHITOkmPbshgi2h2pd9TvhOhI0JV8yQNKe6GyZhmxWzZN
	 D9q0TWtDGVP536Y4wmMWyTrP6mGoJLrbpc5nagefWbkoquCVaNURU1XXZo7sq0aRPB
	 vgWoQbTgqKVDsBxmuDJKOQw9FiPk5tPuywPijDvg=
From: Charvi Mehta <charvi.mehta@arm.com>
To: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>,
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: [PATCH v2 00/27] media: add arm Mali-V76 video decoder driver
Date: Tue,  8 Dec 2026 17:57:13 +0000
Message-ID: <20261208175752.2626037-1-charvi.mehta@arm.com>
X-Mailer: git-send-email 2.43.0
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
Content-Transfer-Encoding: 8bit

This series introduces support for the Arm Mali-V76 Video Processing Unit
(VPU), providing H.264 video stream decoding through the V4L2 stateful
memory-to-memory interface.

The Mali-V76 offloads video decoding from the application processor. The
host driver loads and manages the codec firmware, communicating with it
through asynchronous message queues, interrupts and RPC requests. It also
manages the firmware address space using the V76 internal MMU and controls
hardware resources through the LSID and job-queue interfaces.

The driver currently supports:

- H.264 decoding through the V4L2 stateful memory-to-memory interface.
- Multi-planar capture using V4L2_PIX_FMT_YUV420M, V4L2_PIX_FMT_NV12M
  and V4L2_PIX_FMT_NV21M, with MMAP and DMA-BUF buffer support.
- Variant-specific definitions of supported formats, frame sizes,
  controls and hardware resources.
- Explicit management of decoder and firmware states throughout
  stream setup, decoding and teardown.
- Asynchronous firmware loading and caching, with interrupt-driven
  communication for commands, buffer completion and firmware events.
- Separate control of OUTPUT and CAPTURE streaming, allowing CAPTURE
  buffers to be reconfigured during dynamic resolution changes.
- Decoder drain, end-of-stream and dynamic resolution change handling,
  including source-change events and LAST buffer signalling.
- Timestamp propagation and buffer metadata handling.
- Firmware error and unsupported-stream reporting.

The initial implementation supports a single active decoding session, with
hardware resource management handled through the V76 LSID and job-queue
interfaces. Support for additional codecs and concurrent sessions is
outside the scope of this series.

The series is based on media-committers/next.

To simplify the testing a tree with the new patches on top has been made
available at [1].

[1] https://gitlab.arm.com/media/vpu/charvi/linux.git mali/v76/v2

The driver requires arm/mali-vpu/V76/h264dec.fwb. The firmware has been
published on linux-firmware:
https://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git/commit/?id=4cd12df0116763d9f852451202c7f4623c0937b9

The current validation targets are FPGA platforms and software simulation
models. The hardware results below are from a pre-silicon Mali-V76
implementation on proFPGA with an Arm Juno R2 host.

SoC integration of a related IP variant is under evaluation. This series
provides the common driver infrastructure intended for reuse by future
SoC integrations, with variant-specific changes where needed.

Changes
=======
v2:
- Remove the private decoder controls, their UAPI header and firmware
  option handling. Retain V4L2_CID_MIN_BUFFERS_FOR_CAPTURE.
- Enable interlaced H.264 decoding on Mali-V76 and report the field order
  on CAPTURE buffers.
- Use firmware-parsed CAPTURE dimensions in TRY_FMT and S_FMT. Return
  OUTPUT colorimetry on CAPTURE and reject OUTPUT S_FMT while CAPTURE
  buffers are allocated.
- Snapshot the CAPTURE format and minimum buffer count for REQBUFS, and
  snapshot the format for CREATE_BUFS plane-size validation.
- Keep the VB2 queue lock held across firmware-response waits while
  releasing the session lock so the IRQ worker can process replies.
- Preserve a pending drain across CAPTURE reconfiguration and suppress
  EOS for the resolution-change LAST buffer during that drain.
- Use vb2 DMA-SG cache maintenance, validate the full buffer mapping
  against the firmware VA bounds and flush the active LSID after
  unmapping buffers.
- Correct L1 page-table permissions, handle absent L2 tables during
  unmap and allocate MMU page metadata with kvzalloc().
- Return failed deferred buffers with an error, reject missing firmware
  buffer-ring records and destroy the in-flight XArray directly at
  teardown without walking its buffer entries.
- Fix the firmware-cache teardown race with asynchronous loads. Reject
  new lookups during shutdown, wait for outstanding callbacks and
  keep IRQ processing available until those callbacks finish.
- Select firmware by hardware variant and load the V76 decoder firmware
  from arm/mali-vpu/V76/h264dec.fwb.
- Map only the 4 KiB VPU pages occupied by firmware text to avoid
  overlapping BSS on kernels with 16 KiB or 64 KiB pages.
- Validate firmware RPC payload sizes and allocation bounds, and
  return the correct response size for each RPC.
- Fix the ARM32 build warning by matching the firmware BSS bitmap
  limit argument to its %zu format specifier.
- Use device-based register helpers and direct bulk clock calls, rename
  mali-vpu-vidioc to mali-vpu-v4l2 and clean up port and format naming.

Cc: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Rob Herring <robh@kernel.org>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Conor Dooley <conor+dt@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>
Cc: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
Signed-off-by: Vincenzo Frascino <vincenzo.frascino@arm.com>
Signed-off-by: Rathinavel Sankaralingam <rath.sankaralingam@arm.com>
Signed-off-by: Shobhit Pandey <shobhit.pandey@arm.com>

Testing
=======
The driver has been tested on Mali-V76 pre-silicon FPGA.

Static tools like checkpatch, smatch, dt_binding_check, sparse, checkstack
and Coccinelle run successfully with this driver.

The driver has been tested with v4l2-ctl[2] and Gstreamer[3],
v4l2-compliance [4] and Fluster [5].

[2] v4l2-ctl -d /dev/video0 --verbose \
--set-fmt-video-out=width=1920,height=1080,pixelformat=H264 \
--set-fmt-video=width=1920,height=1080,pixelformat=NM12 \
--stream-mmap=4 --stream-out-mmap=1 \
--stream-from /media/CrowdRun_1080p.264 --stream-to decoded.yuv

[3] gst-launch-1.0 -v filesrc location=/media/CrowdRun_720p.264 ! h264parse \
! v4l2h264dec ! filesink location=decoded.yuv sync=false

[4] V4l2 compliance was tested using v4l2-compliance 1.33.0:

v4l2-compliance -d /dev/video0 --stream-from /media/CrowdRun_1080p.264 -s 200

v4l2-compliance 1.33.0, 64 bits, 64-bit time_t

Compliance test for mali-vpu device /dev/video0:

Driver Info:
        Driver name      : mali-vpu
        Card type        : mali-vpu-decoder
        Bus info         : platform:6f030000.video-codec
        Driver version   : 7.4.0
        Capabilities     : 0x84204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x04204000
                Video Memory-to-Memory Multiplanar
                Streaming
                Extended Pix Format
        Detected Stateful Decoder

Required ioctls:
        test VIDIOC_QUERYCAP: OK
        test invalid ioctls: OK

Allow for multiple opens:
        test second /dev/video0 open: OK
        test VIDIOC_QUERYCAP: OK
        test VIDIOC_G/S_PRIORITY: OK
        test for unlimited opens: OK

Debug ioctls:
        test VIDIOC_DBG_G/S_REGISTER: OK (Not Supported)
        test VIDIOC_LOG_STATUS: OK (Not Supported)

Input ioctls:
        test VIDIOC_G/S_TUNER/ENUM_FREQ_BANDS: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_S_HW_FREQ_SEEK: OK (Not Supported)
        test VIDIOC_ENUMAUDIO: OK (Not Supported)
        test VIDIOC_G/S/ENUMINPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 0 Audio Inputs: 0 Tuners: 0

Output ioctls:
        test VIDIOC_G/S_MODULATOR: OK (Not Supported)
        test VIDIOC_G/S_FREQUENCY: OK (Not Supported)
        test VIDIOC_ENUMAUDOUT: OK (Not Supported)
        test VIDIOC_G/S/ENUMOUTPUT: OK (Not Supported)
        test VIDIOC_G/S_AUDOUT: OK (Not Supported)
        Outputs: 0 Audio Outputs: 0 Modulators: 0

Input/Output configuration ioctls:
        test VIDIOC_ENUM/G/S/QUERY_STD: OK (Not Supported)
        test VIDIOC_ENUM/G/S/QUERY_DV_TIMINGS: OK (Not Supported)
        test VIDIOC_DV_TIMINGS_CAP: OK (Not Supported)
        test VIDIOC_G/S_EDID: OK (Not Supported)

Control ioctls:
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK
        test VIDIOC_QUERYCTRL: OK
        test VIDIOC_G/S_CTRL: OK
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 2 Private Controls: 0

Format ioctls:
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK (Not Supported)
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK (Not Supported)
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls:
        test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK

Buffer ioctls:
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Test input 0:

Streaming ioctls:
        test read/write: OK (Not Supported)
        Video Capture Multiplanar: Captured 826 buffers
        test MMAP (select, REQBUFS): OK
        Video Capture Multiplanar: Captured 826 buffers
        test MMAP (epoll, REQBUFS): OK
        Video Capture Multiplanar: Captured 826 buffers
        test MMAP (select, CREATE_BUFS): OK
        Video Capture Multiplanar: Captured 826 buffers
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (select): OK (Not Supported)
                warn: v4l2-test-buffers.cpp(2227): Cannot test DMABUF, specify --expbuf-device
        test DMABUF (select): OK (Not Supported)

Total for mali-vpu device /dev/video0: 55, Succeeded: 55, Failed: 0, Warnings: 1

[5] Fluster was run with

GStreamer-H.264-V4L2 decoder:

Running test suite JVT-AVC_V1 with decoder GStreamer-H.264-V4L2
Ran 130/135 tests successfully.

The failing tests:

- 2 test vectors failed because FMO is unsupported.
  Test vectors: FM1_BT_B FM1_FT_E
- 2 test vectors failed because SP_SLICE type is unsupported.
  Test vectors: SP1_BT_A sp2_bt_b
- 1 additional test vector, CVFC1_Sony_C completes decoding but fails checksum
  verification due to a stride-handling issue in GStreamer 1.28.9. GStreamer
  replaces the driver-reported 150-byte planar chroma stride with 152 bytes,
  causing the decoded chroma planes to be read incorrectly.

Running test suite JVT-FR-EXT with decoder GStreamer-H.264-V4L2
Ran 46/69 tests successfully.

The failing tests:

2 test vectors fail due to 10bit bitstream. 10 bit decoding support to be
enabled in subequent patches.
Test vectors: FREH10-1 FREH10-2

21 test vectors failed because 4:2:2 is not supported in this driver.
Test vectors:
- FREXT1_TANDBERG_A
- FREXT2_TANDBERG_A
- FREXT3_TANDBERG_A
- Hi422FR10_SONY_A
- Hi422FR11_SONY_A
- Hi422FR12_SONY_A
- Hi422FR1_SONY_A
- Hi422FR2_SONY_A
- Hi422FR3_SONY_A
- Hi422FR4_SONY_A
- Hi422FR13_SONY_A
- Hi422FR14_SONY_A
- Hi422FR15_SONY_A
- Hi422FR6_SONY_A
- Hi422FR7_SONY_A
- Hi422FR8_SONY_A
- Hi422FR9_SONY_A
- Hi422FREXT16_SONY_A
- Hi422FREXT17_SONY_A
- Hi422FREXT18_SONY_A
- Hi422FREXT19_SONY_A

Charvi Mehta (20):
  dt-bindings: media: add Arm Mali-V76 VPU
  media: mali-vpu: add Mali VPU platform driver
  media: mali-vpu: register V4L2 decoder device and add querycap ioctl
  media: mali-vpu: initialize decoder format state
  media: mali-vpu: add V4L2 mem2mem and VB2 queue support
  media: mali-vpu: implement format query ioctls
  media: mali-vpu: implement TRY_FMT and S_FMT ioctls
  media: mali-vpu: register decoder minimum-buffer control
  media: mali-vpu: add firmware cache infrastructure
  media: mali-vpu: load firmware for decoder sessions
  media: mali-vpu: prepare firmware address space
  media: mali-vpu: add firmware message transport
  media: mali-vpu: handle firmware RPC requests
  media: mali-vpu: add LSID hardware support
  media: mali-vpu: add single session scheduler
  media: mali-vpu: handle firmware interrupts
  media: mali-vpu: start decoder firmware through LSID scheduling
  media: mali-vpu: propagate buffer metadata
  media: mali-vpu: handle firmware event responses
  media: MAINTAINERS: add Arm Mali-V76 VPU driver

Rath Sankaralingam (4):
  media: mali-vpu: add MMU software page table manager
  media: mali-vpu: implement vb2 buffer queue handling
  media: mali-vpu: handle firmware buffer exchange
  media: mali-vpu: handle fatal firmware error

Shobhit Pandey (3):
  media: mali-vpu: add decoder EOS and DRC handling
  media: mali-vpu: handle firmware buffer parameters
  media: mali-vpu: add stateful decoder state machine

 .../bindings/media/arm,mali-v76.yaml          |   70 +
 MAINTAINERS                                   |   10 +
 drivers/media/platform/arm/Kconfig            |    1 +
 drivers/media/platform/arm/Makefile           |    1 +
 drivers/media/platform/arm/mali-vpu/Kconfig   |   17 +
 drivers/media/platform/arm/mali-vpu/Makefile  |   18 +
 .../platform/arm/mali-vpu/mali-vpu-buffer.c   |  428 +++++
 .../platform/arm/mali-vpu/mali-vpu-buffer.h   |  110 ++
 .../platform/arm/mali-vpu/mali-vpu-controls.c |   67 +
 .../platform/arm/mali-vpu/mali-vpu-controls.h |   14 +
 .../platform/arm/mali-vpu/mali-vpu-dec.c      |  219 +++
 .../platform/arm/mali-vpu/mali-vpu-dec.h      |   26 +
 .../platform/arm/mali-vpu/mali-vpu-device.h   |   72 +
 .../arm/mali-vpu/mali-vpu-firmware-cache.c    |  563 ++++++
 .../arm/mali-vpu/mali-vpu-firmware-cache.h    |  193 +++
 .../platform/arm/mali-vpu/mali-vpu-firmware.c | 1532 +++++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-firmware.h |  278 +++
 .../platform/arm/mali-vpu/mali-vpu-formats.c  |   86 +
 .../platform/arm/mali-vpu/mali-vpu-formats.h  |   39 +
 .../platform/arm/mali-vpu/mali-vpu-lsid.c     |  275 +++
 .../platform/arm/mali-vpu/mali-vpu-lsid.h     |   58 +
 .../platform/arm/mali-vpu/mali-vpu-mmu.c      |  645 +++++++
 .../platform/arm/mali-vpu/mali-vpu-mmu.h      |  152 ++
 .../platform/arm/mali-vpu/mali-vpu-probe.c    |  376 ++++
 .../arm/mali-vpu/mali-vpu-protocol-def-v3.h   |  648 +++++++
 .../arm/mali-vpu/mali-vpu-registers.h         |   84 +
 .../arm/mali-vpu/mali-vpu-scheduler.c         |  248 +++
 .../arm/mali-vpu/mali-vpu-scheduler.h         |   58 +
 .../platform/arm/mali-vpu/mali-vpu-session.c  | 1291 ++++++++++++++
 .../platform/arm/mali-vpu/mali-vpu-session.h  |  182 ++
 .../platform/arm/mali-vpu/mali-vpu-state.h    |  164 ++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.c     |  420 +++++
 .../platform/arm/mali-vpu/mali-vpu-v4l2.h     |   17 +
 .../arm/mali-vpu/mali-vpu-variant-v76.c       |   90 +
 .../platform/arm/mali-vpu/mali-vpu-variant.h  |   63 +
 .../platform/arm/mali-vpu/mali-vpu-vb2.c      |  202 +++
 .../platform/arm/mali-vpu/mali-vpu-vb2.h      |   13 +
 37 files changed, 8730 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/arm,mali-v76.yaml
 create mode 100644 drivers/media/platform/arm/mali-vpu/Kconfig
 create mode 100644 drivers/media/platform/arm/mali-vpu/Makefile
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-buffer.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-controls.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-controls.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-dec.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-dec.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-device.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware-cache.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-formats.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-formats.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-lsid.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-lsid.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-mmu.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-mmu.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-probe.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-registers.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-scheduler.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-session.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-session.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-state.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-v4l2.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-variant-v76.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-variant.h
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.c
 create mode 100644 drivers/media/platform/arm/mali-vpu/mali-vpu-vb2.h

-- 
2.43.0

