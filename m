Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810996;
	b=lpOKQywJCZM9D7qSLUvjcWS647pVNzmPogyD7Vxz5HUvd11mc+SI9rTHt27jAvcarvlS
	 7DMqUAQ/om7EysnqhRRb9WHhkshlriz+SwICtRwWPfI7444i2bkvpwcZzSlJ/fy4CgBLp
	 7poYurni+kjsbU3wKSYbie0SOUNOPKF6F+TvSDpxo+72xDsNTmc/GektqL2UaW6KsEuwL
	 Cw0/VhQym+4K0Uyc3+3ny3NyPy8ILE9EbyNzToiX6f/VCwgQNi4Ld7jup03f2jn1YvOp1
	 5H2JC2UbjRAs/YtoAbdZBuDEhy4BzaHGFMYA09f9tEqdkV2Kct05FM/1ttvDf3k8jvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810996;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hMdwdoSMbkE3zFEZPdBBFrJUn2ee325UQYAs9i8OsUg=;
	b=OXbWijcN/sMg5XsNzxiznD2zLZXfswmSrThueBqRbrE9gVUIFdG3MjuTDFWMrWw5d0Tj
	 1/yEmasJG0Dcev8y0jVlXfK6HBgCRDNa4SXJUCMMBjxBEyM3VKeZYLPFXKwLXirazK0JD
	 NflINbGGzPngbWffJdbaJJswSsMnFvNap3BYQQdj3GC4PpTTJRBavoSx5aUuktoHW8dua
	 tYLkw2pMQO4873dI8kCTrZTYDm9WyyfNIUiPvQYeSbrwo3NVmBMiQBJqc2b/CY528Gsgy
	 PVLGjQUeVSsQfqhPCwNdK4iNLr0TOxp3H40/PUbqzV8QZ00cC9o8Y73MAbdsVqTUtTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vErzt76y;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1269D606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 13:43:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1269D606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vErzt76y
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso2584439eec.0
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 05:43:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798810995; x=1799415795; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMdwdoSMbkE3zFEZPdBBFrJUn2ee325UQYAs9i8OsUg=;
        b=vErzt76ye7Oui35SUSADtjSyjpzvT/MuimEhdlaQ5UFsJ6hxr/78I11IBigUc4WhYW
         GMLLWU6u8CalSrZYrgRoiiQp1hNZ2QzLIEdktqRxPYKdhP6slaiWTPJ/6RPcjgA6+6Zi
         aVCfPqpShHyoMkRmP/gl31tpm2XpQxwmxKlvc8Bicz2RjZmYw2Ofti0WCHDUAUI5lorg
         PdTFn9ffpJayRZ/EGXE8nHhaIRgdf2+qQr0CtzHvHJyrariKJUC12yNyNxqWmwCnldCT
         cKMzsg3hkoemHT+uhHUA66Ot+jq3vvJRY9MDKVkty0DNtZPHWlvPAUeZ40G5ypcTDzwJ
         /POA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798810995; x=1799415795;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMdwdoSMbkE3zFEZPdBBFrJUn2ee325UQYAs9i8OsUg=;
        b=VhklYiPEao0lkwLS/KHwHOQ01TxhJH3OlF5cK3+NlQ66u/jlNb1kpf8kRPw2a7WOf3
         e7Eu36yJTHQPUPpLKe97RPENRa+NA1skFIH07uqOfVquGpBgyR3LLNm3vDWLZfzW5zrJ
         0VcUu58RB3vUZ2LsI06p30nlrb3vGTYu61mnCfKUZqni8R0GA9yUNEv3hZbmxBum/bB1
         ueUfRQt++/USnb2pwLQIkR1rFJ0xjL1OiU/O4TvkPksYaHptvBLKKVYOts9Z0JaN5USN
         Ufw8UWGHc/Xt07eFYP2AXt2O8dfxJ0uRtwV0s4uNp0ElmSDUNMyqB7HaDyBUGAzwQ0mh
         731Q==
X-Gm-Message-State: AB4q+uFUIvUXDG0OoMrzZNOn8YDtFhPawEO5dFVIt+DnLc3dE8TNM4Pm
	Z/p1s+9480DVkfOrTg8twdiI4gdTin3Mu7nv16KTKgFdPmx9+7LpiYB71iCOQ5qN
X-Gm-Gg: AZFdTZdXu1j32FKrS+7JjpdibflgHIDObmm61Xs5MCqFVI/dz027tryVaxghMXwdARt
	GqvXewsJ+yEOjaNbQfymnhXM/XamfK2R1RAuTjYwTSBlKRBjimkzeWtwhifSqgvnbUGfkyzhjxI
	K4JtF1+g3Gs4D47xyffBsjI08jG/uAfSctO0mVENdDdrfINCnJh+35UBR3cxx7jr7zPK/EC6typ
	X1ruaTfGBpm0gFMOcZANUh/YXc/NuR9IAHjRoVmdFYBAOwkaLyntBwIyXZdhXaeni8KPTNjzv0i
	ADt+kxTP1LsvW6uiNt/M/rRKXbZnpZPeVcjXTNBkuKKLrDNTGDpyn0VAP8DEUv5DDbJBCtLva3/
	pM2xGOJXLljNLWgEO9ZdsrkDyRGJCaPoQX+tV7zbxR21Yl5HbT5lXkG2XfWiLAZVjbb0PqIXgA6
	GDVrO38/itSFWscyysurhaLgx3f/YOfR2SfJ9lfQbbw18zRZ9tA/tbo72/z+GdalbxXUhwQOXol
	t8TnpTayYuPYDJWxnutyD/ZN7GvqqllP96S5Kk1eJzFwq2kil8MXy2QpAHb+VQBlCA15RYWRicv
	8QYdPXmXRPlXdKcwlL7XmL6byoQxZZZZx/bb2lffGyx+SG4A02ILAM6e8ExwxAsUWn4SNuaZLMH
	0eg95g5iy44hJnSrL01RWepe9mHyJs5h0s0/uZOJEQoZIoEc4gi81Lzg01WUGMYaQgfT/zMTjeP
	0k9OLlcjakEVoUu+8QXDBnSrVmUYLjJGLMDQ9Deyudo+BjfGE=
X-Received: by 2002:a05:693c:a8cd:10b0:38d:3b1c:2c61 with SMTP id 5a478bee46e88-38d3b1c36b9mr21602183eec.32.1798810995060;
        Fri, 01 Jan 2027 05:43:15 -0800 (PST)
Received: from suraj-HP-Laptop-15s-fq2xxx.tailee6f87.ts.net ([2402:a00:163:2ce9:a125:ebdb:8813:f044])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d372e570esm67957928eec.21.2027.01.01.05.43.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 05:43:14 -0800 (PST)
From: Suraj Sonawane <surajsonawane0215@gmail.com>
To: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	surajsonawane0215@gmail.com
Subject: [PATCH v2 0/3] media: i2c: Add SmartSens SC2336 image sensor driver
Date: Fri,  1 Jan 2027 19:12:34 +0530
Message-Id: <20270101134237.167203-1-surajsonawane0215@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds support for the SmartSens SC2336, a 2 megapixel CMOS
image sensor with a 10-bit RAW Bayer output over a 2-lane MIPI CSI-2
interface.

Patch 1 adds the SmartSens vendor prefix, patch 2 the devicetree
binding and patch 3 the driver.

The driver is based on the Rockchip BSP sc2336 driver. It supports
1920x1080 at 30 fps with 2 lanes at 405 Mbps per lane, and exposes
exposure, analogue and digital gain, vertical blanking, flip and test
pattern controls.

Changes in v2:
- binding: describe reset and powerdown as active low, drop redundant
  link-frequencies property (Krzysztof)
- MAINTAINERS: drop the git tree (Krzysztof)
- driver: fix double power off in the probe error path (Sashiko)
- driver: don't return an error from disable_streams (Sashiko)
- driver: return -EBUSY from set_fmt while streaming (Sashiko)
- driver: remove unused SC2336_REG_DIG_GAIN (Sashiko)

v1: https://lore.kernel.org/linux-media/20261228191001.19030-1-surajsonawane0215@gmail.com/

Testing:

The driver was tested on an i.MX8MM custom board with an SC2336
module, using the imx-mipi-csis and imx7-media-csi capture drivers.
The test ran on a 6.18.2 kernel, with the driver adapted only for
the older set_fmt signature and the devm_kzalloc() allocation call.

Tests performed for v2:
- Frame capture in BG10 format with v4l2-ctl at 30 fps
- 3 repeated stream start/stop cycles with 2 s idle gaps between
  captures to exercise runtime PM autosuspend and resume
- VIDIOC_SUBDEV_S_FMT while streaming, verified to return -EBUSY
  without interrupting the active 30 fps stream
- v4l2-compliance -u /dev/v4l-subdev2 (45/45 passed, full log below)
- dt_binding_check, arm64 W=1 build, and checkpatch.pl --strict
  against media/next

v4l2-compliance -u /dev/v4l-subdev2
v4l2-compliance 1.28.1-5233, 64 bits, 64-bit time_t
v4l2-compliance SHA: fc15e229d9d3 2024-07-23 19:22:15

Compliance test for device /dev/v4l-subdev2:

Driver Info:
	Driver version   : 6.18.2
	Capabilities     : 0x00000000
	Client Capabilities: 0x0000000000000003
streams interval-uses-which 
Required ioctls:
	test VIDIOC_SUDBEV_QUERYCAP: OK
	test invalid ioctls: OK

Allow for multiple opens:
	test second /dev/v4l-subdev2 open: OK
	test VIDIOC_SUBDEV_QUERYCAP: OK
	test for unlimited opens: OK

Debug ioctls:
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
	Standard Controls: 13 Private Controls: 0

Format ioctls:
	test VIDIOC_ENUM_FMT/FRAMESIZES/FRAMEINTERVALS: OK (Not Supported)
	test VIDIOC_G/S_PARM: OK (Not Supported)
	test VIDIOC_G_FBUF: OK (Not Supported)
	test VIDIOC_G_FMT: OK (Not Supported)
	test VIDIOC_TRY_FMT: OK (Not Supported)
	test VIDIOC_S_FMT: OK (Not Supported)
	test VIDIOC_G_SLICED_VBI_CAP: OK (Not Supported)
	test Cropping: OK (Not Supported)
	test Composing: OK (Not Supported)
	test Scaling: OK (Not Supported)

Codec ioctls:
	test VIDIOC_(TRY_)ENCODER_CMD: OK (Not Supported)
	test VIDIOC_G_ENC_INDEX: OK (Not Supported)
	test VIDIOC_(TRY_)DECODER_CMD: OK (Not Supported)

Buffer ioctls:
	test VIDIOC_REQBUFS/CREATE_BUFS/QUERYBUF: OK (Not Supported)
	test CREATE_BUFS maximum buffers: OK
	test VIDIOC_REMOVE_BUFS: OK
	test VIDIOC_EXPBUF: OK (Not Supported)
	test Requests: OK (Not Supported)

Total for device /dev/v4l-subdev2: 45, Succeeded: 45, Failed: 0, Warnings: 0

Suraj Sonawane (3):
  dt-bindings: vendor-prefixes: Add SmartSens Technology
  dt-bindings: media: i2c: Add SmartSens SC2336 image sensor
  media: i2c: Add SmartSens SC2336 image sensor driver

 .../bindings/media/i2c/smartsens,sc2336.yaml  | 106 ++
 .../devicetree/bindings/vendor-prefixes.yaml  |   2 +
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/sc2336.c                    | 908 ++++++++++++++++++
 6 files changed, 1034 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/smartsens,sc2336.yaml
 create mode 100644 drivers/media/i2c/sc2336.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

