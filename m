Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756829;
	b=jOD+pVBA3COaM+2CO3yvtvGVhpLo846g4HPlkuGS6u9jgB+d73XIgtyykGM/IAPy/08i
	 VwRU9MHI4X4Bg9xmRRE97DpLZy24OI92k7KchJI49dwxSw3mBXBEogAYD4AS1IsUE7bc6
	 LRvBg+k7LklwYFlNKKICz91Xh1/rrqhnmkzrat89j5UGTRPPgzj5YDQy/xJWqLKcmPBFy
	 gpUMqx05BLGCMYj2cwydN3CJu86hYJ8NWxYXbNHsI/TfbF+g8P4ccF0UJUmZQyhUEK4nl
	 ah+sU1eJytp+dy8Rw459Xp5Zh6XgWyQwHzWlLB4o666QLEQmwpTCVdyfNWQ5aCR4Hjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756829;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
	b=teA9zVid17O9L+JOXWLT9EIhtGG/NPX0NpTUWuqOqJMwZEuoiTe5FDMPN0kQzoNV4iNs
	 EVxlCvbAdVCsPmgkzpvBH7bHyI7zOGg6/IMxBKARjh5pt65a0D6jQeW4agomJ8AzQYOMI
	 /kTb+7/cWVieQ28A/FiNWjsHuI4rJ/w+0ab3Y8FItUUW+GItUa0CCiKo7/T4dSHVHEBu5
	 zbgmPeBzVjexDfvla7wygO6IiG0qktp6qD+nahI+saFKbwdMDfCsC4aE3+CulPkz2tnZg
	 RZDmyznILLeP5uI2M+xkbKPwvPypJdJ+pUNxVOsQIe9d0WP3a+bBmX6p/rBKjZR3rGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKUVA+VU;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67CBB606A33B
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67CBB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fKUVA+VU
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c525b413cceso9613066b.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756828; x=1797361628; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
        b=fKUVA+VUnLMVvjj2MMkpMAXkXNd+7TmZrqRKU/sVOkYBcQ6unLkazNQbAuYtHw/RnW
         Key/gmJfzWbLizr8MbkLNk+AmBPnBjZWegvDKDxDEP36T94iYYdLO0b/qLiRCgoFoNuf
         4k7XsulnHbOeGns5yqT1ZnI9RYF79rjSPT+kO5xVhSSKvY3LNQWMxmw0UIjxWkadsaHt
         9prsy6Pf5z5HBVHEp6gVtPT5pPgsVnlJo4mvxejYSthds9kq7oXa9Bxn3RH9pX0lRS0d
         fUQbSuD6wI4TJOhEf0c6sDOgo4/VuJkNicpHx/YGps7vh87r7oM6/ExBLViwxQ09w1qH
         y98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756828; x=1797361628;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0UamCacUWILtBmaTGkFJtQ4UXdbe74M4oXOMNyfg3UI=;
        b=irs7wvD/rGIz7yHxbvWd8JKygZ8Jb6L4VMmEo9dpTY9t6gR5PA7Vv2R+fR6RrxI0lA
         ikEBrkzoaxiiUgeSg+0SogO+HScUGrhoc3rLJw+7tKMf1pE48A9AOxNj7hNuhl0b9rET
         Gzls/EcorF0V7dwY/5CnTjEI1fP9OILD3uHNvFPPmgxkzHAsMh66xIBsXMzgbbPMkbvc
         RDXF9QX19Wwpr+92tyc0KjOAKdDBaHDI8LfIXVkwDF4nsJQSlM1mrFaGGUUZr/CmWHEs
         W4x9kHUlF+Su2KH/QX5UcutB/7ky4KJXB8QCbCPEQzDgaJZ85WjzKIuofqy84oQoKQas
         Z5rA==
X-Forwarded-Encrypted: i=1; AL+hErH5ZlYBv7hEhScn8bT7IXvn4xNy5bRp2mmbFkkX62rOr1lVaVA1YrxKqJ8nfPdNTbLg5f0RouURoD4L2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uH5yrDEbMNTVBj6wyygxTvEY3SWadV3xQ9WcxumVlWpL/avX96t
	7ZvfRRptuDwqsKNbn3THWdASau886rkgQOCwUXl2ULj3kBg1k+cIu4Sx
X-Gm-Gg: AZFdTZdmvnA+Ut27m6xJJfttV0aiM/xrC437wocOlFX1rQTubHlquX43J1gNkI4D9d4
	pY+TieCeHR3jKrm6rHh2CsKNywMZD4pZyMADrknVyWFO3A/n9nnq8Ohn/O+OaIxxuAYqP2kATH6
	McomTENNwkpgu7Ej9qjWGHRKxobALNdj7030dxLQbSR9gyrldczIYCeoIj63jw7LKcnXu5kBwVX
	rAvc9Ukp5I6PH0uHJIPn/tFiyn65q4raiZU3jDy+fdB+p1nxl4xt8Czs12BM42Tv7KI8APIcHvO
	jjPgeTxqSil3j/9FTtwHKMjoUE2fBBreGxQs6wGLZSw662yFJYKnF/R8NvKXy7oQhYpawOn/whq
	0RlJ21YImcojMm6T6ivMwFAyh53W9JulBJ8bQL2rcjOcJS9LEtXGEtEWJKLhqr+VDPjjFMkodYF
	tGBNG1ExGFCV252UYqGx8jDlKLeZvcUFAJzpD/XUdYJke3IFBYGHDKabH938HbP6ql1Y9tLW+xr
	sb3IAZmucpka06Qc6LFQopJ4hiAD1LF0qu3kWa8Rk+czRDjEowD4ksrIt1PxFeb6nBSUXTh8Mh0
	xxXuBcz0MUsnaODxTVLbZUjYwyDhcJ+lKBOVNAXSIHlm6MNT68zpWQIn+GRCazv1W/Wyj5KQMC1
	MdLmoa8fDu699ER+AHGkNBMRiVK2r5FA=
X-Received: by 2002:a17:907:d27:b0:c2e:2252:6ddb with SMTP id a640c23a62f3a-c559644a38fmr34982366b.10.1796756827626;
        Tue, 08 Dec 2026 11:07:07 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:06 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Sowjanya Komatineni <skomatineni@nvidia.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Mikko Perttunen <mperttunen@nvidia.com>
Cc: linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: [PATCH v3 00/16] tegra-video: Convert to media-centric pipe
Date: Tue,  8 Dec 2026 21:06:29 +0200
Message-ID: <20261208190645.69219-1-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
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

A minimal set of changes required to convert video-centric pipe into
media-centric. I know that moving to /media should be last commit,
but it may be beneficial to keep this history in the /media subsystem,
instead of leaving it in staging.

All changes were tested on:

LG Optimus Vu (P895) Tegra30 device:
 - MT9M114 front sensor with complex topology and irregular pad mapping
 - IMX111 rear sensor which has simple pixel array and a single pad

ASUS Transformer TF701T Tegra114 device:
 - same MT9M114 front sensor
 - OV5693 rear sensor which has simple pixel array and a single pad

Nvidia Tegra Note 7 (P1988) Tegra114 device:
 - OV5693 rear sensor

They all work and produce images.

---
Changes in v2:

- added VIDEO_V4L2_SUBDEV_API selection
- fixed video device and tpg channels remaining if
  v4l2_device_register_subdev_nodes() fails
- restore vidioc_enum_input(), vidioc_g_input(), vidioc_s_input()
- dropping bitmap entirely was switched to using it to sync
  VI and CSI/VIP bridge formats
- tegra_channel_update_gangports() moved from
  tegra_channel_set_subdev_active_fmt() into tegra_channel_init()
- switch to defining v4l2_frmsize_stepwise as part of VI SoC
  instead of filling it via vi_fmt_align()
- restored and fixed tegra_get_format_by_fourcc() logic, it
  matched only first instance of pixelformat, though it may not be
  supported
- updated tegra_channel_enum_framesizes() to use v4l2_frmsize_stepwise
  from VI SoC
- upgraded __tegra_channel_try_format() to accept and fill
  tegra_video_format struct
- changed to tegra_channel_enum_format() dropped
- updated tegra_channel_link_validate() logic to use active format from
  tegra_vi_channel struct
- in tegra_v4l2_dev_notify() use parsing of media tree to get video
  device instead of blindly v4l2_get_subdev_hostdata() from subdev
- in tegra_channel_get_remote_csi_subdev() added tegra_csi_tpg_ops check
- updated tegra_csi_enum_bus_code() and tegra_vip_enum_bus_code() logic

Changes in v3:
- tegra_channel_update_gangports() moved after channel_host1x_syncpt_init()
- added a fallback to the first supported format in case if default fails
- fixed returning error and deffering if
  media_entity_remote_source_pad_unique() fails
- added check if tegra_vi_channel is available in CSI and VI
- added v4l2_subdev_init_finalize() and v4l2_subdev_cleanup() to VIP
  since now it has pad ops 
- adjusted commit titles
---

Jonas Schwöbel (1):
  media: tegra-video: vi: Match fourcc against channel format bitmap

Svyatoslav Ryhel (15):
  staging: media: tegra-video: Move driver to media/platform/nvidia
  media: tegra-video: vi: Drop controls consolidation into VI device
  media: tegra-video: vi: Expose all sub-devices in the pipeline
  media: tegra-video: vi: Drop subdevice passthrough ioctls
  media: tegra-video: vi: Build bitmap of formats compatible with
    CSI/VIP instead of source
  media: tegra-video: Expose SoC stepwise frame size limits
  media: tegra-video: vi: Fallback to first supported format in
    try_format
  media: tegra-video: vi: Report stepwise frame sizes instead of
    querying subdev
  media: tegra-video: vi: Configure capture format locally without
    subdev calls
  media: tegra-video: vi: Implement link_validate for video entity
  media: tegra-video: video: Resolve video device via media graph on
    notifications
  media: tegra-video: Remove remote source subdev helper
  media: tegra-video: csi: Scope pad and state ops to TPG mode
  media: tegra-video: csi: Add pad and media operations for own CSI
    channels
  media: tegra-video: vip: Add pad and media operations for VIP

 MAINTAINERS                                   |   2 +-
 drivers/media/platform/nvidia/Kconfig         |   2 +
 drivers/media/platform/nvidia/Makefile        |   1 +
 .../platform/nvidia}/tegra-video/Kconfig      |   1 +
 .../platform/nvidia}/tegra-video/Makefile     |   0
 .../platform/nvidia}/tegra-video/csi.c        | 309 +++++++---
 .../platform/nvidia}/tegra-video/csi.h        |   0
 .../platform/nvidia}/tegra-video/tegra20.c    |  10 +
 .../platform/nvidia}/tegra-video/tegra210.c   |  10 +
 .../platform/nvidia}/tegra-video/vi.c         | 562 ++++--------------
 .../platform/nvidia}/tegra-video/vi.h         |   4 +-
 .../platform/nvidia}/tegra-video/video.c      |  74 ++-
 .../platform/nvidia}/tegra-video/video.h      |   0
 .../platform/nvidia}/tegra-video/vip.c        | 106 +++-
 .../platform/nvidia}/tegra-video/vip.h        |   0
 drivers/staging/media/Kconfig                 |   2 -
 drivers/staging/media/Makefile                |   1 -
 drivers/staging/media/tegra-video/TODO        |   5 -
 18 files changed, 529 insertions(+), 560 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (94%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (75%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (74%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (99%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (78%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (70%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

-- 
2.53.0

