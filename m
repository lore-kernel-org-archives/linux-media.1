Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796188054;
	b=3dc34nksBmHW/8NFmA/wZzCmDTMoVki0Tn0XBHIISE3qpfT2wfI6l+3LKA4vlR8r8vMa
	 EkV9pBcliPdM+6eCpxTOlDqbPimfJzcRXRjSnUit8NXZLRlqdvk8FAF7OiGBgYf2fJKjx
	 lf436qVXAI///lfeUvwJnHg7nE8Xzxdk1vK1FmQydgl35d5y8d5vZWoHPsJ+uLG5XcQgP
	 o44YV3q6+ZddL2qkr8aUoLaF5tm7aCJQd3C4brDDRtmN9LvKoMf6VTSA+pk3RGsWuxqP1
	 P2p/30LceIG5oFzsmmlLmqNTH7OVrz/WO/7f/hydPuQbik473Ln1WRl3cwaJJZuqVPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188054;
	h=DMARC-Filter:DKIM-Signature:Date:Subject:In-Reply-To:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:From:To:Message-ID:References:
	 X-SimpleLogin-Type:X-SimpleLogin-EmailLog-ID:
	 X-SimpleLogin-Want-Signing;
	bh=Lt8rCqfa5+AgDfHHOBQgqJHiThU3k+1JR8iU0RHC40g=;
	b=jsLBtAe+nNtUxF//ez3N14XGz8OIrwmAqOtG9jQ5aAFf6fiTK9TWozfmwbezv9ALZXSo
	 8mePqkkmwIbr7E7D0Nd5Sh3YK47GCShKhF/Ede3CIc/XJ3eLRSCMT/wbWKIGSc2OO3tNI
	 gNwJgiCQgT707FqPZ3ds32NQF5SjMOTIyLcYpkQjaul1UCNuO86Wdktshr6lgF7vB+yKr
	 wVrftaTMFkpqG/snIQyUIA8ni+XXdoySjIO2/Ui14hfck8Wq59ziQdvtiZdvSsic4mG9j
	 5RdT9HGG9C/iAnQc3fA1wdo2al0PtQ4NhMc0xfHTW7/92S+Au88CYWRcyC1CTobqsfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=passmail.net;
	spf=pass smtp.mailfrom=passmail.net;
	dkim=pass header.d=passmail.net header.i=@passmail.net header.a=rsa-sha256 header.s=dkim header.b=oddDSicE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=176.119.200.170
Received: from mail-200170.simplelogin.co (mail-200170.simplelogin.co [176.119.200.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10E2B606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 05:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10E2B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=passmail.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=passmail.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=passmail.net header.i=@passmail.net header.a=rsa-sha256 header.s=dkim header.b=oddDSicE
ARC-Seal: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626; t=1796188051;
	cv=none; b=iQadtH7cDCnsmSHZ5MG4So/6/dRcMVBl/EcaLU++HK8WxXgBCXAEwZ+sNSsspSI8Zy4jJsYWXSzLaoaquM40RDtuGKQoarAx68hOqP3FADUUUQ/JPgvqHGC66fT9xlbrcElwcUDzsfT14hXTW2w/SdRSQ5NhfeD1LbbGaZk7eICBLIhqXseIEXfxKKmNMUMGZ1Pj+NFtQHZo4Uk6UWZQbnBZD71hmZQgff77s9xw9y22qkfK2aPxf2sKu3mW6Tna3VnloMCsVyAsrOXkBNMsxFPgWnTTKFIZceKPhdM1td8u252lp/UgPpjbui2F06vVEOlebXNeyovOUB8M6hjxEg==
ARC-Message-Signature: i=1; a=rsa-sha256; d=simplelogin.co; s=arc-20230626;
	t=1796188051; c=relaxed/simple;
	bh=OL52vE9uDv7YlYS7jy4mOiMi4aqutNHv4vonBSi3eRA=;
	h=Date:Subject:In-Reply-To:From:To:References; b=UmyeKrYYtW8KfTRLTbqJtKNK7chfNGC79QnTpR4Qph+nfgw3vmL1m7n0Ozg4jwwG94hfzfyGtwy6XW2IPQauxihCfjNmmfepaNuNe3Wpfxoqz9mqnJTVitnSRhClgugDnrTZSAIOxpJXMclmO4GCcfBWniFtAJejubFa/xJ7RiNGOm38xA9a8SEXAEHdJF42MDKkUs2sAT+T0LuYYFiIM6kFojfXO0mYP1LlE0XPf7ZDM9bU4ssyIeHUC2i5UC+vrgScxvDSwnrjEuObS7SEvM4EsS6uSau2Vr/CznMhsPqaNUJCmdBZFmZReAVzDDBebIWLFT8H+bR5WecBLxwp3w==
ARC-Authentication-Results: i=1; mail.protonmail.ch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=passmail.net;
	s=dkim; t=1796188051;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Lt8rCqfa5+AgDfHHOBQgqJHiThU3k+1JR8iU0RHC40g=;
	b=oddDSicEdab1bcJOVSRxk8QQB6uz3rjacnc4dciMCde/RD47+3KRYlmNTxUWLyFd7Ztk5A
	wZ/TlB5/1NEGAj77omDTPA4tr8gC8D+cwzMulh6WDyvWMKZsn19SClOdNEPtdfJ+8WhQyF
	xLebFrlz+PtsSVMFQ0tJvi/v7LK+QFU=
Date: Wed, 02 Dec 2026 05:07:24 +0000
Subject: [PATCH v2] driver/media: add 'com.useeplus.protocol' USB camera V4L2
 driver
In-Reply-To: <06834a2d-70c2-4cbd-b2ff-48c17d5f09ea@protonmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: useeplus.l4qli@passmail.net
To: mchehab@kernel.org,linux-media@vger.kernel.org
Message-ID: <179618805015.8.16768022551042552957.1825868352@passmail.net>
References: <06834a2d-70c2-4cbd-b2ff-48c17d5f09ea@protonmail.com>
X-SimpleLogin-Type: Reply
X-SimpleLogin-EmailLog-ID: 1825868361
X-SimpleLogin-Want-Signing: yes

Add a V4L2 driver for USB cameras that use the proprietary
'com.useeplus.protocol' protocol instead of UVC, such as the Geek
szitman supercamera endoscope (USB ID 2ce3:3828). These cheap
borescope/endoscope cameras are meant to be used with the UseePlus
phone app.

The camera cannot be configured: after two start commands, it streams
640x480 JPEG frames on a bulk endpoint, at a rate chosen by the camera
(about 10 to 20 frames per second). Each frame is split into packets
with a small header (UseePlus Protocol, UPP), which the driver
reassembles into vb2 buffers.

The driver builds upon the userspace proof of concept at
https://github.com/hbens/geek-szitman-supercamera (owned by one of the
authors of this driver).

Co-developed-by: Hadrien Barral <hadrien.barral@univ-eiffel.fr>
Signed-off-by: Hadrien Barral <hadrien.barral@univ-eiffel.fr>
Signed-off-by: Amaury Barral <useeplus.l4qli@passmail.net>
---
Thanks to Mehdi and Nicolas for the reviews of v1.

Changes in v2:
- Use the V4L2 and vb2 core helpers (v4l2_fh_open, vb2_fop_*,
  vb2_ioctl_*) instead of custom file operations and ioctls, and drop
  the custom buf_prepare.
- Return the buffers in the QUEUED state when start_streaming fails,
  and fix the buffer handling in start/stop streaming.
- Drop the streaming flag and rely on the vb2 state; turn the
  CLEANUP_URBS macro into a function.
- Free the device on the last close instead of on disconnect.
- Assemble the frames directly into the vb2 buffers.
- Do not send USB commands from buffers on the stack.
- Allocate the URB buffers with kmalloc and URB_FREE_BUFFER.
- Return frames that lost data with VB2_BUF_STATE_ERROR, and fix the
  resync on a corrupted packet header.
- Drop the first, incomplete frame after the stream starts, and clear
  the halt on the command endpoint before starting, so the first stream
  after loading the module works.
- Implement VIDIOC_ENUM_FRAMESIZES and VIDIOC_ENUM_FRAMEINTERVALS, and
  advertise 15 fps (the camera chooses its rate, about 10 to 20 fps).
- Fix the v4l2-compliance failures (REQBUFS EBUSY, CREATE_BUFS buffer
  count) and the S_PARM warning.
- Match the video interface in the USB device table.
- Use a fixed card name in VIDIOC_QUERYCAP, as reading the USB string
  descriptors sometimes fails on this camera.
- Do not use bitfields to describe the packet header.
- Use guard(spinlock_irqsave), remove unused definitions, redundant
  checks, comments and error messages pointed out in the review.
- Rename the module, Kconfig symbol and directory to supercamera, drop
  the device list from the Kconfig help, and hook the driver into
  drivers/media/usb/Kconfig and Makefile.
- Add a MAINTAINERS entry.
- Send the patch with proper formatting.

Answers to the v1 review questions:
- UPP stands for UseePlus Protocol.
- The two start commands were reused from prior open source projects;
  their meaning is unknown.
- The NULL check of the URB context, the streaming flag and the
  dev_err() calls are gone.

v4l2-compliance -s:

v4l2-compliance 1.32.0, 64 bits, 64-bit time_t

Compliance test for supercamera device /dev/video0:

Driver Info:
        Driver name      : supercamera
        Card type        : Geek szitman supercamera
        Bus info         : usb-0000:04:00.4-2
        Driver version   : 7.0.14
        Capabilities     : 0x85200001
                Video Capture
                Read/Write
                Streaming
                Extended Pix Format
                Device Capabilities
        Device Caps      : 0x05200001
                Video Capture
                Read/Write
                Streaming
                Extended Pix Format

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
        test VIDIOC_G/S/ENUMINPUT: OK
        test VIDIOC_G/S_AUDIO: OK (Not Supported)
        Inputs: 1 Audio Inputs: 0 Tuners: 0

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

Control ioctls (Input 0):
        test VIDIOC_QUERY_EXT_CTRL/QUERYMENU: OK (Not Supported)
        test VIDIOC_QUERYCTRL: OK (Not Supported)
        test VIDIOC_G/S_CTRL: OK (Not Supported)
        test VIDIOC_G/S/TRY_EXT_CTRLS: OK (Not Supported)
        test VIDIOC_(UN)SUBSCRIBE_EVENT/DQEVENT: OK (Not Supported)
        test VIDIOC_G/S_JPEGCOMP: OK (Not Supported)
        Standard Controls: 0 Private Controls: 0

Format ioctls (Input 0):
        test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK
        test VIDIOC_G/S_PARM: OK
        test VIDIOC_G_FBUF: OK (Not Supported)
        test VIDIOC_G_FMT: OK
        test VIDIOC_TRY_FMT: OK
        test VIDIOC_S_FMT: OK
        test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
        test Cropping: OK (Not Supported)
        test Composing: OK (Not Supported)
        test Scaling: OK (Not Supported)

Codec ioctls (Input 0):
        test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
        test VIDIOC_G_ENC_INDEX: OK (Not Supported)
        test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls (Input 0):
        test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK
        test CREATE_BUFS maximum buffers: OK
        test VIDIOC_REMOVE_BUFS: OK
        test VIDIOC_EXPBUF: OK
        test Requests: OK (Not Supported)
        test blocking wait: OK

Test input 0:

Streaming ioctls:
        test read/write: OK
        test MMAP (no poll, REQBUFS): OK
        test MMAP (select, REQBUFS): OK
        test MMAP (epoll, REQBUFS): OK
        test MMAP (no poll, CREATE_BUFS): OK
        test MMAP (select, CREATE_BUFS): OK
        test MMAP (epoll, CREATE_BUFS): OK
        test USERPTR (no poll): OK
        test USERPTR (select): OK
        test DMABUF: Cannot test, specify --expbuf-device

Total for supercamera device /dev/video0: 57, Succeeded: 57, Failed: 0, War=
nings: 0

lsusb -v -d 2ce3:3828:

Bus 003 Device 084: ID 2ce3:3828 Geek szitman supercamera
Negotiated speed: High Speed (480Mbps)
Device Descriptor:
  bLength                18
  bDescriptorType         1
  bcdUSB               2.00
  bDeviceClass          239 Miscellaneous Device
  bDeviceSubClass         2 [unknown]
  bDeviceProtocol         1 Interface Association
  bMaxPacketSize0        64
  idVendor           0x2ce3 Geek szitman
  idProduct          0x3828 supercamera
  bcdDevice            1.00
  iManufacturer           1 Geek szitman
  iProduct                2 supercamera
  iSerial                 3 022018050100030
  bNumConfigurations      1
  Configuration Descriptor:
    bLength                 9
    bDescriptorType         2
    wTotalLength       0x0040
    bNumInterfaces          2
    bConfigurationValue     1
    iConfiguration          0
    bmAttributes         0x80
      (Bus Powered)
    MaxPower              100mA
    Interface Descriptor:
      bLength                 9
      bDescriptorType         4
      bInterfaceNumber        0
      bAlternateSetting       0
      bNumEndpoints           2
      bInterfaceClass       255 Vendor Specific Class
      bInterfaceSubClass    240 [unknown]
      bInterfaceProtocol      0
      iInterface              4 iAP Interface
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x82  EP 2 IN
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0200  1x 512 bytes
        bInterval               0
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x02  EP 2 OUT
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0200  1x 512 bytes
        bInterval               0
    Interface Descriptor:
      bLength                 9
      bDescriptorType         4
      bInterfaceNumber        1
      bAlternateSetting       0
      bNumEndpoints           0
      bInterfaceClass       255 Vendor Specific Class
      bInterfaceSubClass    240 [unknown]
      bInterfaceProtocol      1
      iInterface              5 com.useeplus.protocol
    Interface Descriptor:
      bLength                 9
      bDescriptorType         4
      bInterfaceNumber        1
      bAlternateSetting       1
      bNumEndpoints           2
      bInterfaceClass       255 Vendor Specific Class
      bInterfaceSubClass    240 [unknown]
      bInterfaceProtocol      1
      iInterface              5 com.useeplus.protocol
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x81  EP 1 IN
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0200  1x 512 bytes
        bInterval               0
      Endpoint Descriptor:
        bLength                 7
        bDescriptorType         5
        bEndpointAddress     0x01  EP 1 OUT
        bmAttributes            2
          Transfer Type            Bulk
          Synch Type               None
          Usage Type               Data
        wMaxPacketSize     0x0200  1x 512 bytes
        bInterval               0
Device Qualifier (for other device speed):
  bLength                10
  bDescriptorType         6
  bcdUSB               2.00
  bDeviceClass            0 [unknown]
  bDeviceSubClass         0 [unknown]
  bDeviceProtocol         0
  bMaxPacketSize0        64
  bNumConfigurations      1
Device Status:     0x0000
  (Bus Powered)

Link to v1: https://lore.kernel.org/linux-media/175703815458.6.146983697387=
64855320.888629330@passmail.net/

 MAINTAINERS                                 |   7 +
 drivers/media/usb/Kconfig                   |   1 +
 drivers/media/usb/Makefile                  |   1 +
 drivers/media/usb/supercamera/Kconfig       |  12 +
 drivers/media/usb/supercamera/Makefile      |   2 +
 drivers/media/usb/supercamera/supercamera.c | 694 ++++++++++++++++++++
 6 files changed, 717 insertions(+)
 create mode 100644 drivers/media/usb/supercamera/Kconfig
 create mode 100644 drivers/media/usb/supercamera/Makefile
 create mode 100644 drivers/media/usb/supercamera/supercamera.c

diff --git a/MAINTAINERS b/MAINTAINERS
index c72a281a..188e156b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11189,6 +11189,13 @@ F:=09Documentation/devicetree/bindings/iio/adc/geh=
c,pmc-adc.yaml
 F:=09drivers/iio/adc/gehc-pmc-adc.c
 F:=09include/dt-bindings/iio/adc/gehc,pmc-adc.h
=20
+GEEK SZITMAN SUPERCAMERA DRIVER
+M:=09Amaury Barral <useeplus.l4qli@passmail.net>
+M:=09Hadrien Barral <hadrien.barral@univ-eiffel.fr>
+L:=09linux-media@vger.kernel.org
+S:=09Maintained
+F:=09drivers/media/usb/supercamera/
+
 GEMINI CRYPTO DRIVER
 M:=09Corentin Labbe <clabbe@baylibre.com>
 L:=09linux-crypto@vger.kernel.org
diff --git a/drivers/media/usb/Kconfig b/drivers/media/usb/Kconfig
index 813171d2..4408fe8d 100644
--- a/drivers/media/usb/Kconfig
+++ b/drivers/media/usb/Kconfig
@@ -16,6 +16,7 @@ if MEDIA_CAMERA_SUPPORT
 source "drivers/media/usb/gspca/Kconfig"
 source "drivers/media/usb/pwc/Kconfig"
 source "drivers/media/usb/s2255/Kconfig"
+source "drivers/media/usb/supercamera/Kconfig"
 source "drivers/media/usb/usbtv/Kconfig"
 source "drivers/media/usb/uvc/Kconfig"
=20
diff --git a/drivers/media/usb/Makefile b/drivers/media/usb/Makefile
index 6d171bee..11ab4ee4 100644
--- a/drivers/media/usb/Makefile
+++ b/drivers/media/usb/Makefile
@@ -29,4 +29,5 @@ obj-$(CONFIG_VIDEO_GO7007) +=3D go7007/
 obj-$(CONFIG_VIDEO_HDPVR) +=3D hdpvr/
 obj-$(CONFIG_VIDEO_PVRUSB2) +=3D pvrusb2/
 obj-$(CONFIG_VIDEO_STK1160) +=3D stk1160/
+obj-$(CONFIG_VIDEO_SUPERCAMERA) +=3D supercamera/
 obj-$(CONFIG_VIDEO_USBTV) +=3D usbtv/
diff --git a/drivers/media/usb/supercamera/Kconfig b/drivers/media/usb/supe=
rcamera/Kconfig
new file mode 100644
index 00000000..aec8b342
--- /dev/null
+++ b/drivers/media/usb/supercamera/Kconfig
@@ -0,0 +1,12 @@
+# SPDX-License-Identifier: GPL-2.0-only
+config VIDEO_SUPERCAMERA
+=09tristate "Geek szitman supercamera support"
+=09depends on VIDEO_DEV
+=09select VIDEOBUF2_VMALLOC
+=09help
+=09  This is a video4linux2 driver for USB cameras using the proprietary
+=09  'com.useeplus.protocol' protocol, such as the Geek szitman
+=09  supercamera endoscope.
+
+=09  To compile this driver as a module, choose M here: the
+=09  module will be called supercamera.
diff --git a/drivers/media/usb/supercamera/Makefile b/drivers/media/usb/sup=
ercamera/Makefile
new file mode 100644
index 00000000..2b450358
--- /dev/null
+++ b/drivers/media/usb/supercamera/Makefile
@@ -0,0 +1,2 @@
+# SPDX-License-Identifier: GPL-2.0-only
+obj-$(CONFIG_VIDEO_SUPERCAMERA) +=3D supercamera.o
diff --git a/drivers/media/usb/supercamera/supercamera.c b/drivers/media/us=
b/supercamera/supercamera.c
new file mode 100644
index 00000000..1f6ab4ea
--- /dev/null
+++ b/drivers/media/usb/supercamera/supercamera.c
@@ -0,0 +1,694 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * supercamera_v4l2.c - V4L2 driver for "Geek szitman supercamera" USB
+ *  endoscope
+ *
+ * This driver supports USB cameras that use the proprietary
+ *  "com.useeplus.protocol". The camera shows up as a standard V4L2 video
+ *  device.
+ *
+ * The camera uses a basic protocol where JPEG frames are split across
+ *  multiple USB packets.
+ * Each USB packet has a 5-byte header (magic 0xBBAA + camera ID + length)
+ *  followed by a camera frame with a 7-byte header
+ *  (frame ID + camera number + flags) and then JPEG data.
+ *  We accumulate the JPEG data until the frame ID changes, then deliver
+ *  the complete frame.
+ *
+ * Currently, the driver only supports the following hardware:
+ *   Name: Geek szitman supercamera (from USB descriptors)
+ *   USB ID: 2ce3:3828
+ *   Resolution: 640x480 JPEG only
+ *   Frame rate: chosen by the camera, about 11-14 FPS
+ *
+ * This driver is based on patterns from usbtv and gspca drivers.
+ */
+
+#include <linux/module.h>
+#include <linux/usb.h>
+#include <linux/videodev2.h>
+#include <media/v4l2-dev.h>
+#include <media/v4l2-device.h>
+#include <media/v4l2-ioctl.h>
+#include <media/videobuf2-vmalloc.h>
+
+#define DRIVER_NAME "supercamera"
+
+#define USB_VENDOR_ID_SUPERCAMERA 0x2ce3
+#define USB_PRODUCT_ID_SUPERCAMERA 0x3828
+
+#define VIDEO_INTERFACE_NUMBER 1
+#define VIDEO_INTERFACE_ALTERNATE_SETTING 1
+
+#define ENDPOINT_1_IN 0x81
+#define ENDPOINT_1_OUT 0x01
+#define ENDPOINT_2_OUT 0x02
+
+#define URB_BUFFER_SIZE 0x1000
+#define MAX_URBS 4
+#define SYNC_BOUNDARIES 3 /* first packet, then two frame boundaries */
+
+#define UPP_USB_MAGIC 0xBBAA
+#define UPP_CAMID_7 7
+
+#define CAMERA_WIDTH 640
+#define CAMERA_HEIGHT 480
+#define CAMERA_FRAME_SIZE (CAMERA_WIDTH * CAMERA_HEIGHT * 3)
+#define CAMERA_FPS 20 /* varies,can drop to ~10 w/ low-light */
+
+/* =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D D=
ATA MODELS =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D */
+
+/* USB frame header (5 bytes) */
+struct upp_usb_frame {
+=09__le16 magic;
+=09__u8 cid;      /* camera id */
+=09__le16 length; /* does not include the 5-bytes header length */
+} __packed;
+
+/* Camera frame header (7 bytes) */
+struct upp_cam_frame {
+=09__u8 fid;     /* frame id */
+=09__u8 cam_num; /* camera number */
+=09__u8 flags;   /* bit 1: button press */
+=09__le32 unused_C;
+} __packed;
+
+/* Buffer wrapper for our buffer list */
+struct supercamera_buffer {
+=09struct vb2_v4l2_buffer vb;
+=09struct list_head list;
+};
+
+struct supercamera_dev {
+=09struct usb_device *udev;
+=09struct v4l2_device v4l2_dev;
+=09struct video_device vdev;
+=09struct vb2_queue vb_queue;
+=09struct mutex vb_queue_mutex; /* Protects vb_queue */
+
+=09struct usb_interface *intf;
+=09struct urb *urbs[MAX_URBS];
+
+=09spinlock_t buffer_list_lock; /* Protects buffer list */
+=09struct list_head buffer_list;
+
+=09/* Protocol handling */
+=09struct {
+=09=09/* Buffer for accumulating JPEG data */
+=09=09struct supercamera_buffer *buf;
+=09=09size_t jpeg_data_size;
+=09=09bool overflow;
+=09=09bool data_lost;
+
+=09=09u8 current_fid;
+=09=09unsigned int boundaries; /* frame boundaries seen, up to SYNC_BOUNDA=
RIES */
+=09=09u32 sequence;
+=09} protocol;
+};
+
+/* =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D D=
EVICE INFRASTRUCTURE =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D */
+
+/*
+ * Deliver the frame being filled; drop overflowed frames, flag frames wit=
h
+ * lost data as errors
+ */
+static void supercamera_complete_frame(struct supercamera_dev *sc_dev)
+{
+=09struct supercamera_buffer *buf =3D sc_dev->protocol.buf;
+
+=09if (buf && !sc_dev->protocol.overflow) {
+=09=09vb2_set_plane_payload(&buf->vb.vb2_buf, 0, sc_dev->protocol.jpeg_dat=
a_size);
+=09=09buf->vb.vb2_buf.timestamp =3D ktime_get_ns();
+=09=09buf->vb.sequence =3D sc_dev->protocol.sequence;
+=09=09buf->vb.field =3D V4L2_FIELD_NONE;
+=09=09if (sc_dev->protocol.data_lost)
+=09=09=09dev_dbg(&sc_dev->intf->dev, "frame %u: data lost\n",
+=09=09=09=09sc_dev->protocol.sequence);
+=09=09vb2_buffer_done(&buf->vb.vb2_buf, sc_dev->protocol.data_lost ?
+=09=09=09=09VB2_BUF_STATE_ERROR : VB2_BUF_STATE_DONE);
+=09=09sc_dev->protocol.buf =3D NULL;
+=09}
+
+=09sc_dev->protocol.sequence++;
+}
+
+static void supercamera_start_frame(struct supercamera_dev *sc_dev)
+{
+=09/* The buffer of a dropped frame is reused */
+=09if (!sc_dev->protocol.buf) {
+=09=09guard(spinlock_irqsave)(&sc_dev->buffer_list_lock);
+=09=09sc_dev->protocol.buf =3D list_first_entry_or_null(&sc_dev->buffer_li=
st,
+=09=09=09=09=09=09=09=09struct supercamera_buffer, list);
+=09=09if (sc_dev->protocol.buf)
+=09=09=09list_del(&sc_dev->protocol.buf->list);
+=09}
+
+=09sc_dev->protocol.jpeg_data_size =3D 0;
+=09sc_dev->protocol.overflow =3D false;
+=09sc_dev->protocol.data_lost =3D false;
+}
+
+static void supercamera_handle_upp_frame(struct supercamera_dev *sc_dev,
+=09=09=09=09=09 const struct upp_usb_frame *frame,
+=09=09=09=09=09 const char *data, size_t length)
+{
+=09const struct upp_cam_frame *cam_frame;
+=09size_t cam_header_len =3D sizeof(struct upp_cam_frame);
+=09u8 new_fid;
+
+=09if (length < cam_header_len)
+=09=09return;
+
+=09cam_frame =3D (const struct upp_cam_frame *)data;
+=09new_fid =3D cam_frame->fid;
+
+=09/*
+=09 * The stream may start mid-frame, and data left in the device from a
+=09 * previous stream can make the first frame lose a packet: skip data
+=09 * until the second frame boundary.
+=09 */
+=09if (!sc_dev->protocol.boundaries || sc_dev->protocol.current_fid !=3D n=
ew_fid) {
+=09=09if (sc_dev->protocol.boundaries =3D=3D SYNC_BOUNDARIES)
+=09=09=09supercamera_complete_frame(sc_dev);
+=09=09else
+=09=09=09sc_dev->protocol.boundaries++;
+=09=09if (sc_dev->protocol.boundaries =3D=3D SYNC_BOUNDARIES)
+=09=09=09supercamera_start_frame(sc_dev);
+=09=09sc_dev->protocol.current_fid =3D new_fid;
+=09}
+
+=09if (sc_dev->protocol.boundaries !=3D SYNC_BOUNDARIES || !sc_dev->protoc=
ol.buf ||
+=09    sc_dev->protocol.overflow)
+=09=09return;
+
+=09if (length > cam_header_len) {
+=09=09size_t data_len =3D length - cam_header_len;
+=09=09struct vb2_buffer *vb =3D &sc_dev->protocol.buf->vb.vb2_buf;
+
+=09=09if (sc_dev->protocol.jpeg_data_size + data_len > vb2_plane_size(vb, =
0)) {
+=09=09=09sc_dev->protocol.overflow =3D true;
+=09=09=09return;
+=09=09}
+
+=09=09memcpy(vb2_plane_vaddr(vb, 0) + sc_dev->protocol.jpeg_data_size,
+=09=09       data + cam_header_len, data_len);
+=09=09sc_dev->protocol.jpeg_data_size +=3D data_len;
+=09}
+}
+
+static void supercamera_return_all_buffers(struct supercamera_dev *sc_dev,
+=09=09=09=09=09   enum vb2_buffer_state state)
+{
+=09struct supercamera_buffer *buf, *tmp;
+
+=09if (sc_dev->protocol.buf) {
+=09=09vb2_buffer_done(&sc_dev->protocol.buf->vb.vb2_buf, state);
+=09=09sc_dev->protocol.buf =3D NULL;
+=09}
+
+=09guard(spinlock_irqsave)(&sc_dev->buffer_list_lock);
+=09list_for_each_entry_safe(buf, tmp, &sc_dev->buffer_list, list) {
+=09=09list_del(&buf->list);
+=09=09vb2_buffer_done(&buf->vb.vb2_buf, state);
+=09}
+}
+
+static int supercamera_send_cmd(struct supercamera_dev *sc_dev, unsigned i=
nt ep,
+=09=09=09=09const u8 *cmd, size_t len)
+{
+=09u8 *buf;
+=09int ret;
+
+=09/*
+=09 * USB transfer buffers must be DMA-able, see "What memory is DMA'able?=
"
+=09 * in Documentation/core-api/dma-api-howto.rst
+=09 */
+=09buf =3D kmemdup(cmd, len, GFP_KERNEL);
+=09if (!buf)
+=09=09return -ENOMEM;
+
+=09ret =3D usb_bulk_msg(sc_dev->udev, usb_sndbulkpipe(sc_dev->udev, ep),
+=09=09=09   buf, len, NULL, 1000);
+=09kfree(buf);
+
+=09return ret;
+}
+
+static int supercamera_send_initial_commands(struct supercamera_dev *sc_de=
v)
+{
+=09struct device *dev =3D &sc_dev->intf->dev;
+=09int ret;
+
+=09/* Device initialization command for endpoint 2 */
+=09static const u8 ep2_cmd[] =3D {0xFF, 0x55, 0xFF, 0x55, 0xEE, 0x10};
+
+=09ret =3D supercamera_send_cmd(sc_dev, ENDPOINT_2_OUT, ep2_cmd, sizeof(ep=
2_cmd));
+=09if (ret) {
+=09=09dev_err(dev, "Failed to send EP2 command: %d\n", ret);
+=09=09return ret;
+=09}
+
+=09/* Start streaming command (same header as the data packets) */
+=09static const u8 start_stream_cmd[] =3D {0xBB, 0xAA, 5, 0, 0};
+
+=09ret =3D supercamera_send_cmd(sc_dev, ENDPOINT_1_OUT, start_stream_cmd,
+=09=09=09=09   sizeof(start_stream_cmd));
+=09if (ret)
+=09=09dev_err(dev, "Failed to send start stream command: %d\n", ret);
+
+=09return ret;
+}
+
+static void supercamera_urb_complete(struct urb *urb)
+{
+=09struct supercamera_dev *sc_dev =3D urb->context;
+=09struct device *dev =3D &sc_dev->intf->dev;
+=09const char *data =3D urb->transfer_buffer;
+=09size_t len =3D urb->actual_length;
+=09size_t offset =3D 0;
+=09int ret;
+
+=09switch (urb->status) {
+=09case 0:
+=09=09break;
+=09case -ECONNRESET:
+=09case -ENOENT:
+=09case -ESHUTDOWN:
+=09=09return;
+=09default:
+=09=09sc_dev->protocol.data_lost =3D true;
+=09=09usb_submit_urb(urb, GFP_ATOMIC);
+=09=09return;
+=09}
+
+=09while (offset + sizeof(struct upp_usb_frame) <=3D len) {
+=09=09const struct upp_usb_frame *frame =3D
+=09=09=09(const struct upp_usb_frame *)(data + offset);
+=09=09size_t frame_len =3D
+=09=09=09sizeof(struct upp_usb_frame) + le16_to_cpu(frame->length);
+
+=09=09if (le16_to_cpu(frame->magic) !=3D UPP_USB_MAGIC) {
+=09=09=09sc_dev->protocol.data_lost =3D true;
+=09=09=09offset++;
+=09=09=09continue;
+=09=09}
+
+=09=09if (offset + frame_len > len) {
+=09=09=09sc_dev->protocol.data_lost =3D true;
+=09=09=09break;
+=09=09}
+
+=09=09if (frame->cid !=3D UPP_CAMID_7) {
+=09=09=09offset +=3D frame_len;
+=09=09=09continue;
+=09=09}
+
+=09=09supercamera_handle_upp_frame(sc_dev, frame,
+=09=09=09=09=09     data + offset + sizeof(*frame),
+=09=09=09=09=09     le16_to_cpu(frame->length));
+
+=09=09offset +=3D frame_len;
+=09}
+
+=09ret =3D usb_submit_urb(urb, GFP_ATOMIC);
+=09/* -EPERM means the URB is being killed */
+=09if (ret && ret !=3D -EPERM)
+=09=09dev_err(dev, "Failed to resubmit URB: %d\n", ret);
+}
+
+static void supercamera_free_urbs(struct supercamera_dev *sc_dev)
+{
+=09unsigned int i;
+
+=09for (i =3D 0; i < MAX_URBS; i++)
+=09=09usb_kill_urb(sc_dev->urbs[i]);
+
+=09for (i =3D 0; i < MAX_URBS; i++) {
+=09=09usb_free_urb(sc_dev->urbs[i]);
+=09=09sc_dev->urbs[i] =3D NULL;
+=09}
+}
+
+static int supercamera_start_streaming(struct supercamera_dev *sc_dev)
+{
+=09struct device *dev =3D &sc_dev->intf->dev;
+=09unsigned int i;
+=09int ret;
+
+=09sc_dev->protocol.buf =3D NULL;
+=09sc_dev->protocol.boundaries =3D 0;
+=09sc_dev->protocol.sequence =3D 0;
+
+=09usb_clear_halt(sc_dev->udev, usb_sndbulkpipe(sc_dev->udev, ENDPOINT_1_O=
UT));
+
+=09ret =3D supercamera_send_initial_commands(sc_dev);
+=09if (ret)
+=09=09return ret;
+
+=09for (i =3D 0; i < MAX_URBS; i++) {
+=09=09void *buf;
+
+=09=09sc_dev->urbs[i] =3D usb_alloc_urb(0, GFP_KERNEL);
+=09=09if (!sc_dev->urbs[i]) {
+=09=09=09ret =3D -ENOMEM;
+=09=09=09goto error;
+=09=09}
+
+=09=09buf =3D kmalloc(URB_BUFFER_SIZE, GFP_KERNEL);
+=09=09if (!buf) {
+=09=09=09ret =3D -ENOMEM;
+=09=09=09goto error;
+=09=09}
+
+=09=09usb_fill_bulk_urb(sc_dev->urbs[i], sc_dev->udev,
+=09=09=09=09  usb_rcvbulkpipe(sc_dev->udev, ENDPOINT_1_IN),
+=09=09=09=09  buf, URB_BUFFER_SIZE, supercamera_urb_complete, sc_dev);
+=09=09/* The buffer is freed with the URB */
+=09=09sc_dev->urbs[i]->transfer_flags |=3D URB_FREE_BUFFER;
+=09}
+
+=09for (i =3D 0; i < MAX_URBS; i++) {
+=09=09ret =3D usb_submit_urb(sc_dev->urbs[i], GFP_KERNEL);
+=09=09if (ret) {
+=09=09=09dev_err(dev, "Failed to submit URB %d: %d\n", i, ret);
+=09=09=09goto error;
+=09=09}
+=09}
+
+=09return 0;
+
+error:
+=09supercamera_free_urbs(sc_dev);
+
+=09return ret;
+}
+
+/* VB2 operations */
+static int supercamera_vb2_queue_setup(struct vb2_queue *vq,
+=09=09=09=09       unsigned int *nbuffers, unsigned int *nplanes,
+=09=09=09=09       unsigned int sizes[], struct device *alloc_devs[])
+{
+=09if (*nplanes) {
+=09=09if (sizes[0] < CAMERA_FRAME_SIZE)
+=09=09=09return -EINVAL;
+=09} else {
+=09=09sizes[0] =3D CAMERA_FRAME_SIZE;
+=09=09*nplanes =3D 1;
+=09}
+
+=09return 0;
+}
+
+static void supercamera_vb2_buf_queue(struct vb2_buffer *vb)
+{
+=09struct supercamera_dev *sc_dev =3D vb2_get_drv_priv(vb->vb2_queue);
+=09struct vb2_v4l2_buffer *vbuf =3D to_vb2_v4l2_buffer(vb);
+=09struct supercamera_buffer *buf =3D container_of(vbuf, struct supercamer=
a_buffer, vb);
+
+=09guard(spinlock_irqsave)(&sc_dev->buffer_list_lock);
+=09list_add_tail(&buf->list, &sc_dev->buffer_list);
+}
+
+static int supercamera_vb2_start_streaming(struct vb2_queue *vq, unsigned =
int count)
+{
+=09struct supercamera_dev *sc_dev =3D vb2_get_drv_priv(vq);
+=09int ret;
+
+=09ret =3D supercamera_start_streaming(sc_dev);
+=09if (ret)
+=09=09supercamera_return_all_buffers(sc_dev, VB2_BUF_STATE_QUEUED);
+
+=09return ret;
+}
+
+static void supercamera_vb2_stop_streaming(struct vb2_queue *vq)
+{
+=09struct supercamera_dev *sc_dev =3D vb2_get_drv_priv(vq);
+
+=09supercamera_free_urbs(sc_dev);
+=09supercamera_return_all_buffers(sc_dev, VB2_BUF_STATE_ERROR);
+}
+
+static const struct vb2_ops supercamera_vb2_ops =3D {
+=09.queue_setup =3D supercamera_vb2_queue_setup,
+=09.buf_queue =3D supercamera_vb2_buf_queue,
+=09.start_streaming =3D supercamera_vb2_start_streaming,
+=09.stop_streaming =3D supercamera_vb2_stop_streaming,
+};
+
+static const struct v4l2_file_operations supercamera_fops =3D {
+=09.owner =3D THIS_MODULE,
+=09.open =3D v4l2_fh_open,
+=09.release =3D vb2_fop_release,
+=09.read =3D vb2_fop_read,
+=09.poll =3D vb2_fop_poll,
+=09.mmap =3D vb2_fop_mmap,
+=09.unlocked_ioctl =3D video_ioctl2,
+};
+
+/* V4L2 ioctl operations */
+static int supercamera_v4l2_ioctl_querycap(struct file *file, void *fh, st=
ruct v4l2_capability *cap)
+{
+=09struct supercamera_dev *sc_dev =3D video_drvdata(file);
+
+=09strscpy(cap->driver, DRIVER_NAME, sizeof(cap->driver));
+=09strscpy(cap->card, "Geek szitman supercamera", sizeof(cap->card));
+=09usb_make_path(sc_dev->udev, cap->bus_info, sizeof(cap->bus_info));
+
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_g_input(struct file *file, void *fh, uns=
igned int *i)
+{
+=09*i =3D 0;
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_s_input(struct file *file, void *fh, uns=
igned int i)
+{
+=09if (i > 0)
+=09=09return -EINVAL;
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_enum_input(struct file *file, void *fh, =
struct v4l2_input *input)
+{
+=09if (input->index > 0)
+=09=09return -EINVAL;
+
+=09strscpy(input->name, "Camera", sizeof(input->name));
+=09input->type =3D V4L2_INPUT_TYPE_CAMERA;
+
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_enum_fmt_vid_cap(struct file *file, void=
 *fh,
+=09=09=09=09=09=09   struct v4l2_fmtdesc *f)
+{
+=09if (f->index !=3D 0)
+=09=09return -EINVAL;
+
+=09f->pixelformat =3D V4L2_PIX_FMT_JPEG;
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_g_fmt_vid_cap(struct file *file, void *f=
h, struct v4l2_format *f)
+{
+=09f->fmt.pix.width =3D CAMERA_WIDTH;
+=09f->fmt.pix.height =3D CAMERA_HEIGHT;
+=09f->fmt.pix.pixelformat =3D V4L2_PIX_FMT_JPEG;
+=09f->fmt.pix.field =3D V4L2_FIELD_NONE;
+=09f->fmt.pix.bytesperline =3D 0;
+=09f->fmt.pix.sizeimage =3D CAMERA_FRAME_SIZE;
+=09f->fmt.pix.colorspace =3D V4L2_COLORSPACE_JPEG;
+=09f->fmt.pix.priv =3D 0;
+
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_enum_framesizes(struct file *file, void =
*fh,
+=09=09=09=09=09=09  struct v4l2_frmsizeenum *fsize)
+{
+=09if (fsize->index !=3D 0 || fsize->pixel_format !=3D V4L2_PIX_FMT_JPEG)
+=09=09return -EINVAL;
+
+=09fsize->type =3D V4L2_FRMSIZE_TYPE_DISCRETE;
+=09fsize->discrete.width =3D CAMERA_WIDTH;
+=09fsize->discrete.height =3D CAMERA_HEIGHT;
+
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_enum_frameintervals(struct file *file, v=
oid *fh,
+=09=09=09=09=09=09      struct v4l2_frmivalenum *fival)
+{
+=09if (fival->index !=3D 0 || fival->pixel_format !=3D V4L2_PIX_FMT_JPEG |=
|
+=09    fival->width !=3D CAMERA_WIDTH || fival->height !=3D CAMERA_HEIGHT)
+=09=09return -EINVAL;
+
+=09fival->type =3D V4L2_FRMIVAL_TYPE_DISCRETE;
+=09fival->discrete.numerator =3D 1;
+=09fival->discrete.denominator =3D CAMERA_FPS;
+
+=09return 0;
+}
+
+static int supercamera_v4l2_ioctl_g_parm(struct file *file, void *fh, stru=
ct v4l2_streamparm *a)
+{
+=09if (a->type !=3D V4L2_BUF_TYPE_VIDEO_CAPTURE)
+=09=09return -EINVAL;
+
+=09a->parm.capture.capability =3D V4L2_CAP_TIMEPERFRAME;
+=09a->parm.capture.capturemode =3D 0;
+=09a->parm.capture.timeperframe.numerator =3D 1;
+=09a->parm.capture.timeperframe.denominator =3D CAMERA_FPS;
+=09a->parm.capture.extendedmode =3D 0;
+=09a->parm.capture.readbuffers =3D 2;
+
+=09return 0;
+}
+
+static const struct v4l2_ioctl_ops supercamera_ioctl_ops =3D {
+=09.vidioc_querycap =3D supercamera_v4l2_ioctl_querycap,
+=09.vidioc_g_input =3D supercamera_v4l2_ioctl_g_input,
+=09.vidioc_s_input =3D supercamera_v4l2_ioctl_s_input,
+=09.vidioc_enum_input =3D supercamera_v4l2_ioctl_enum_input,
+=09.vidioc_enum_fmt_vid_cap =3D supercamera_v4l2_ioctl_enum_fmt_vid_cap,
+=09.vidioc_g_fmt_vid_cap =3D supercamera_v4l2_ioctl_g_fmt_vid_cap,
+=09.vidioc_s_fmt_vid_cap =3D supercamera_v4l2_ioctl_g_fmt_vid_cap,
+=09.vidioc_try_fmt_vid_cap =3D supercamera_v4l2_ioctl_g_fmt_vid_cap,
+=09.vidioc_enum_framesizes =3D supercamera_v4l2_ioctl_enum_framesizes,
+=09.vidioc_enum_frameintervals =3D supercamera_v4l2_ioctl_enum_frameinterv=
als,
+=09.vidioc_g_parm =3D supercamera_v4l2_ioctl_g_parm,
+=09.vidioc_s_parm =3D supercamera_v4l2_ioctl_g_parm,
+=09.vidioc_reqbufs =3D vb2_ioctl_reqbufs,
+=09.vidioc_create_bufs =3D vb2_ioctl_create_bufs,
+=09.vidioc_prepare_buf =3D vb2_ioctl_prepare_buf,
+=09.vidioc_querybuf =3D vb2_ioctl_querybuf,
+=09.vidioc_qbuf =3D vb2_ioctl_qbuf,
+=09.vidioc_dqbuf =3D vb2_ioctl_dqbuf,
+=09.vidioc_expbuf =3D vb2_ioctl_expbuf,
+=09.vidioc_streamon =3D vb2_ioctl_streamon,
+=09.vidioc_streamoff =3D vb2_ioctl_streamoff,
+};
+
+static void supercamera_release(struct v4l2_device *v4l2_dev)
+{
+=09struct supercamera_dev *sc_dev =3D
+=09=09container_of(v4l2_dev, struct supercamera_dev, v4l2_dev);
+
+=09v4l2_device_unregister(&sc_dev->v4l2_dev);
+=09kfree(sc_dev);
+}
+
+/* USB probe/disconnect */
+static int supercamera_probe(struct usb_interface *intf, const struct usb_=
device_id *id)
+{
+=09struct supercamera_dev *sc_dev;
+=09struct device *dev =3D &intf->dev;
+=09struct usb_device *udev;
+=09int retval;
+
+=09if (intf->cur_altsetting->desc.bAlternateSetting !=3D VIDEO_INTERFACE_A=
LTERNATE_SETTING) {
+=09=09retval =3D usb_set_interface(interface_to_usbdev(intf), VIDEO_INTERF=
ACE_NUMBER,
+=09=09=09=09=09   VIDEO_INTERFACE_ALTERNATE_SETTING);
+=09=09if (retval) {
+=09=09=09dev_err(dev, "Failed to set interface: %d\n", retval);
+=09=09=09return retval;
+=09=09}
+=09}
+
+=09sc_dev =3D kzalloc(sizeof(*sc_dev), GFP_KERNEL);
+=09if (!sc_dev)
+=09=09return -ENOMEM;
+
+=09udev =3D interface_to_usbdev(intf);
+=09sc_dev->udev =3D udev;
+=09sc_dev->intf =3D intf;
+
+=09mutex_init(&sc_dev->vb_queue_mutex);
+
+=09spin_lock_init(&sc_dev->buffer_list_lock);
+=09INIT_LIST_HEAD(&sc_dev->buffer_list);
+
+=09sc_dev->vb_queue.type =3D V4L2_BUF_TYPE_VIDEO_CAPTURE;
+=09sc_dev->vb_queue.io_modes =3D VB2_MMAP | VB2_USERPTR | VB2_DMABUF | VB2=
_READ;
+=09sc_dev->vb_queue.buf_struct_size =3D sizeof(struct supercamera_buffer);
+=09sc_dev->vb_queue.ops =3D &supercamera_vb2_ops;
+=09sc_dev->vb_queue.mem_ops =3D &vb2_vmalloc_memops;
+=09sc_dev->vb_queue.timestamp_flags =3D V4L2_BUF_FLAG_TIMESTAMP_MONOTONIC;
+=09sc_dev->vb_queue.dev =3D dev;
+=09sc_dev->vb_queue.lock =3D &sc_dev->vb_queue_mutex;
+=09sc_dev->vb_queue.drv_priv =3D sc_dev;
+=09sc_dev->vb_queue.min_reqbufs_allocation =3D 2;
+
+=09retval =3D vb2_queue_init(&sc_dev->vb_queue);
+=09if (retval) {
+=09=09dev_err(dev, "Failed to initialize VB2 queue: %d\n", retval);
+=09=09goto error_free;
+=09}
+
+=09sc_dev->v4l2_dev.release =3D supercamera_release;
+=09retval =3D v4l2_device_register(dev, &sc_dev->v4l2_dev);
+=09if (retval) {
+=09=09dev_err(dev, "Failed to register v4l2 device: %d\n", retval);
+=09=09goto error_free;
+=09}
+
+=09sc_dev->vdev =3D (struct video_device) {
+=09=09.name =3D DRIVER_NAME,
+=09=09.fops =3D &supercamera_fops,
+=09=09.ioctl_ops =3D &supercamera_ioctl_ops,
+=09=09.release =3D video_device_release_empty,
+=09=09.v4l2_dev =3D &sc_dev->v4l2_dev,
+=09=09.queue =3D &sc_dev->vb_queue,
+=09=09.lock =3D &sc_dev->vb_queue_mutex,
+=09=09.vfl_dir =3D VFL_DIR_RX,
+=09=09.device_caps =3D V4L2_CAP_VIDEO_CAPTURE | V4L2_CAP_READWRITE | V4L2_=
CAP_STREAMING,
+=09};
+
+=09video_set_drvdata(&sc_dev->vdev, sc_dev);
+=09retval =3D video_register_device(&sc_dev->vdev, VFL_TYPE_VIDEO, -1);
+=09if (retval) {
+=09=09dev_err(dev, "Failed to register video device: %d\n", retval);
+=09=09goto error_video;
+=09}
+
+=09usb_set_intfdata(intf, sc_dev);
+
+=09return 0;
+
+error_video:
+=09v4l2_device_unregister(&sc_dev->v4l2_dev);
+error_free:
+=09kfree(sc_dev);
+=09return retval;
+}
+
+static void supercamera_disconnect(struct usb_interface *intf)
+{
+=09struct supercamera_dev *sc_dev =3D usb_get_intfdata(intf);
+
+=09v4l2_device_disconnect(&sc_dev->v4l2_dev);
+=09vb2_video_unregister_device(&sc_dev->vdev);
+=09v4l2_device_put(&sc_dev->v4l2_dev);
+}
+
+static const struct usb_device_id supercamera_table[] =3D {
+=09{USB_DEVICE_INTERFACE_NUMBER(USB_VENDOR_ID_SUPERCAMERA, USB_PRODUCT_ID_=
SUPERCAMERA,
+=09=09=09=09     VIDEO_INTERFACE_NUMBER)}, {}
+};
+MODULE_DEVICE_TABLE(usb, supercamera_table);
+
+static struct usb_driver supercamera_driver =3D {
+=09.name =3D DRIVER_NAME,
+=09.id_table =3D supercamera_table,
+=09.probe =3D supercamera_probe,
+=09.disconnect =3D supercamera_disconnect,
+};
+
+module_usb_driver(supercamera_driver);
+
+MODULE_LICENSE("GPL");
+MODULE_AUTHOR("Amaury Barral <useeplus.l4qli@passmail.net>, Hadrien Barral=
 <hadrien.barral@univ-eiffel.fr>");
+MODULE_DESCRIPTION("Driver for 'Geek szitman supercamera' ('com.useeplus.p=
rotocol' protocol)");

base-commit: 9437ee8b6cf607e883b36e44bd755968daaebd48
--=20
2.53.0



