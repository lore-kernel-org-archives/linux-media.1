Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795975664;
	b=eDYueu7YLZUu5qFptbYKcrjTtKWAndA4+NwLeZOne/r0OFQujEa6yYzw1MqjnpE9g4Jx
	 RQA68aeUfD2JUlQH3Ws8xvmuDEHRG0fhsY9XtSN3soM9oKQF5LY0qJZpvIqeDUO5EpkA0
	 p1qlx5afF4HJcPBvycyRKKl6772vqJKxWYOyBBEMSPTrhoFhA9aKK/7FES4oCao+Mx1io
	 //G1q9LsLBFf/125m1mouhTEPzbA+PRCSx5i69ILe8gEWKJ3+/1T8LzUF8Jow44S4W1Hz
	 SntxXqBP5diULI15EET42RROGzG8td+jJ6qLzXlZJ5IwWvvM/NyT7UOWIQoyv3kBgaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795975664;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
	b=Mo/yxThAoQT16x7dZNx6nKGTPLPkpmdwpZlpq+qf2e9wQCSJu1hTGTzNb2J6FXvhatHS
	 I/T0J8/B2RWw+mVa5h2sTug5SLB3blbJJLJfWXEUTAhCnRRprzVUiWyjo3cI2jOXgg+I1
	 xnJjlUF16yCK+PmU+gZdmy1Ufhy5aycEMMSbuGb3uEH+6+k/DLdlqLyqSRLTh1ayfKeNZ
	 /McPeTP95tFSr/ADifTRkbR8PdXg7y/CCchDv8JBKmiJy1vTKh5okG74SS10phVUOFhz1
	 t8Hkmelb2ZtEyMR1jOxitUabai7uPQfBBl4SkwkUrqEvHfZVvqnJdoqp6Y1rIHJgl/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opDmFnjO;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D672B606A333
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 18:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D672B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opDmFnjO
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50d3ac6b51so1813703666b.1
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795975662; x=1796580462; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
        b=opDmFnjOS4ycS4c/vBiasIv3BD9vVMqcv0j5LOrg/hJ0w0JmTklE8wY6kMm2Oi2Jl2
         KTcWu8WZkL4ZIIh2VbgQSL4cqpEI3vFntBWvuAV7sstBXf7EvsftM19QT6+z3lvZkyWv
         lpnAbShzgsXMvUIoaK+WzXlzAnXLzNrdZ0yCI52mxvsbSwaFtzGw8auAEP7/o7ve3gWF
         faWEoU3igN+5QG4e3vyYixtQyaQ6Do4xcUqr3XfVqFrjKyPcLmCROHm0r1YBBE2dW877
         bfUQ1ci8gVOgpzSN9yRskDQmSQQ0RoWRH49BVTllgUbVS9h/wRArGVZTxQHSbm4Tug8p
         FR9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795975662; x=1796580462;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jigba1Hy7laigbgp/1/C28m2QNou8LeBmX6YoWUMjLA=;
        b=2W6EiBrXqEvdLfL4zMKnOUwE5n0HRTDbV4f2O0h/qbpa6LLVK83rwA5d9ib5N0ViTR
         C33tfohgEGSmCDX8enhZ133arkyqk4UHM/02R+mZoczPomSWmZ8VcP+HIpzioKoPi3Nc
         fcoP8E1uH4LWyy9+nyV8/jWyAsyOPtLkTBkrsiujNIMORUMxelDyVOxJXyyrEljEDIN4
         v31U9XGLavnQKnoj3CwSHv/5vs1dd109ILfvJ2gbr4Z/49AqgxV9kDAAdyhDrmGXH2hD
         OiqWWKSiXHS74j54vx4Pd7Q5cHoDqNNFiEFxnTzA3as1mKbln3v5k5Jwsm+qVX5maDT9
         +6lw==
X-Forwarded-Encrypted: i=1; AL+hErHmzef0gmA6VjopX5g/xbX6J0EDh7fjssV8ZTTuZR6U8oIT/+7qln86NFPW3/M8SdtnSSlfJWLWAcVHVQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9zR5xsy6EtljgRpyD2n3zvIBdQUC5FwkIWbibiAt9dqHjp9jk4
	qPyoV75OGiLFGohm3hfqGkCa2F39GQPJpk/uBCZWoSmjcyXIJhId3t7p
X-Gm-Gg: AZFdTZcJWhvwl/sOBTM6IovhMuLt0g9dHZTtDM9IzOIhNBFivU77FhWaKYE9Fm900/P
	ztBX+qgMGi1rPsjgbrwlsO/weivwNW8iEtz+r6yaL60j3vKTPcBlvSwjayuS/IKxuS3JG6rGmTU
	k7IT3jIz88e7QO/3LqUhwN8tkDeiOV2dSqK2S68Z5Z23ta0hrV6N0nDVHJOhJx/7Guqs98ozVPL
	VYQT+H5ey2gjE+vLP+qm4dS2K4HjC2OAn4zx31Le19/QcvFe3co0FWLw1EDev7LHY5IGd/EqklB
	0t7ai1XsFMW1myy62o10XboghSREqn1IJu6JPuZedsrNG69WuL+0SF8cLm9cmvouOKiUlfxzeWb
	TqM6Dh+PHA8UltjbIeYTv5pNb6qCdADCy99rgbNveW7MZzpBQ8ZWhwrw3OAgKUDklC+bE2HUFJ5
	cHjvfoQxofOXBvrk7m5SMzi8L+PV2gDHChtV4d97g+RH2wzjSmE/DxAWBHPEgvcahDmpfMisI2J
	qFIKttrfK4d666jgmJTBz6w87GCWRbcWEd3pOYUWOt+vFbM6cwEMhg0TYdHsS+effmpFfIfCdsY
	DmJUWmi/ezMky0nRTkvSzlaqRPeoBPHRNTs0IPnCjnaR6wa9SGgsU32BN2oRDJdXITgZeAyU6VP
	sLCXg9zve7ak=
X-Received: by 2002:a17:906:f358:b0:c50:8612:d441 with SMTP id a640c23a62f3a-c513aaad604mr1633174766b.21.1795975662112;
        Sun, 29 Nov 2026 10:07:42 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1061518266b.37.2026.11.29.10.07.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 10:07:41 -0800 (PST)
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
Subject: [PATCH v2 01/15] staging: media: tegra-video: Move driver to media/platform/nvidia
Date: Sun, 29 Nov 2026 20:07:08 +0200
Message-ID: <20261129180722.142186-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129180722.142186-1-clamor95@gmail.com>
References: <20261129180722.142186-1-clamor95@gmail.com>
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

The Tegra Video Input drivers are mature and developed enough to be moved
from staging into the media subsystem. TODO file removed. Path in
MAINTAINERS updated. No other functional changes are introduced.

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 MAINTAINERS                                                  | 2 +-
 drivers/media/platform/nvidia/Kconfig                        | 2 ++
 drivers/media/platform/nvidia/Makefile                       | 1 +
 .../media => media/platform/nvidia}/tegra-video/Kconfig      | 0
 .../media => media/platform/nvidia}/tegra-video/Makefile     | 0
 .../media => media/platform/nvidia}/tegra-video/csi.c        | 0
 .../media => media/platform/nvidia}/tegra-video/csi.h        | 0
 .../media => media/platform/nvidia}/tegra-video/tegra20.c    | 0
 .../media => media/platform/nvidia}/tegra-video/tegra210.c   | 0
 .../media => media/platform/nvidia}/tegra-video/vi.c         | 0
 .../media => media/platform/nvidia}/tegra-video/vi.h         | 0
 .../media => media/platform/nvidia}/tegra-video/video.c      | 0
 .../media => media/platform/nvidia}/tegra-video/video.h      | 0
 .../media => media/platform/nvidia}/tegra-video/vip.c        | 0
 .../media => media/platform/nvidia}/tegra-video/vip.h        | 0
 drivers/staging/media/Kconfig                                | 2 --
 drivers/staging/media/Makefile                               | 1 -
 drivers/staging/media/tegra-video/TODO                       | 5 -----
 18 files changed, 4 insertions(+), 9 deletions(-)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Kconfig (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/Makefile (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/csi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra20.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/tegra210.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vi.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/video.h (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.c (100%)
 rename drivers/{staging/media => media/platform/nvidia}/tegra-video/vip.h (100%)
 delete mode 100644 drivers/staging/media/tegra-video/TODO

diff --git a/MAINTAINERS b/MAINTAINERS
index 68811a0b7916b..a79059f2d77fb 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -27916,7 +27916,7 @@ F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-host1x.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vi.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-vip.yaml
 F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra210-csi.yaml
-F:	drivers/staging/media/tegra-video/
+F:	drivers/media/platform/nvidia/tegra-video/
 
 TEGRA XUSB PADCTL DRIVER
 M:	JC Kuo <jckuo@nvidia.com>
diff --git a/drivers/media/platform/nvidia/Kconfig b/drivers/media/platform/nvidia/Kconfig
index b211b46877f63..53f34308f5aff 100644
--- a/drivers/media/platform/nvidia/Kconfig
+++ b/drivers/media/platform/nvidia/Kconfig
@@ -3,3 +3,5 @@
 comment "NVidia media platform drivers"
 
 source "drivers/media/platform/nvidia/tegra-vde/Kconfig"
+
+source "drivers/media/platform/nvidia/tegra-video/Kconfig"
diff --git a/drivers/media/platform/nvidia/Makefile b/drivers/media/platform/nvidia/Makefile
index 428415ff83de1..97a94b60fee93 100644
--- a/drivers/media/platform/nvidia/Makefile
+++ b/drivers/media/platform/nvidia/Makefile
@@ -1,3 +1,4 @@
 # SPDX-License-Identifier: GPL-2.0
 
 obj-y += tegra-vde/
+obj-y += tegra-video/
diff --git a/drivers/staging/media/tegra-video/Kconfig b/drivers/media/platform/nvidia/tegra-video/Kconfig
similarity index 100%
rename from drivers/staging/media/tegra-video/Kconfig
rename to drivers/media/platform/nvidia/tegra-video/Kconfig
diff --git a/drivers/staging/media/tegra-video/Makefile b/drivers/media/platform/nvidia/tegra-video/Makefile
similarity index 100%
rename from drivers/staging/media/tegra-video/Makefile
rename to drivers/media/platform/nvidia/tegra-video/Makefile
diff --git a/drivers/staging/media/tegra-video/csi.c b/drivers/media/platform/nvidia/tegra-video/csi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.c
rename to drivers/media/platform/nvidia/tegra-video/csi.c
diff --git a/drivers/staging/media/tegra-video/csi.h b/drivers/media/platform/nvidia/tegra-video/csi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/csi.h
rename to drivers/media/platform/nvidia/tegra-video/csi.h
diff --git a/drivers/staging/media/tegra-video/tegra20.c b/drivers/media/platform/nvidia/tegra-video/tegra20.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra20.c
rename to drivers/media/platform/nvidia/tegra-video/tegra20.c
diff --git a/drivers/staging/media/tegra-video/tegra210.c b/drivers/media/platform/nvidia/tegra-video/tegra210.c
similarity index 100%
rename from drivers/staging/media/tegra-video/tegra210.c
rename to drivers/media/platform/nvidia/tegra-video/tegra210.c
diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/media/platform/nvidia/tegra-video/vi.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.c
rename to drivers/media/platform/nvidia/tegra-video/vi.c
diff --git a/drivers/staging/media/tegra-video/vi.h b/drivers/media/platform/nvidia/tegra-video/vi.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vi.h
rename to drivers/media/platform/nvidia/tegra-video/vi.h
diff --git a/drivers/staging/media/tegra-video/video.c b/drivers/media/platform/nvidia/tegra-video/video.c
similarity index 100%
rename from drivers/staging/media/tegra-video/video.c
rename to drivers/media/platform/nvidia/tegra-video/video.c
diff --git a/drivers/staging/media/tegra-video/video.h b/drivers/media/platform/nvidia/tegra-video/video.h
similarity index 100%
rename from drivers/staging/media/tegra-video/video.h
rename to drivers/media/platform/nvidia/tegra-video/video.h
diff --git a/drivers/staging/media/tegra-video/vip.c b/drivers/media/platform/nvidia/tegra-video/vip.c
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.c
rename to drivers/media/platform/nvidia/tegra-video/vip.c
diff --git a/drivers/staging/media/tegra-video/vip.h b/drivers/media/platform/nvidia/tegra-video/vip.h
similarity index 100%
rename from drivers/staging/media/tegra-video/vip.h
rename to drivers/media/platform/nvidia/tegra-video/vip.h
diff --git a/drivers/staging/media/Kconfig b/drivers/staging/media/Kconfig
index 644aefdb9d41e..8a5f6dcc49adf 100644
--- a/drivers/staging/media/Kconfig
+++ b/drivers/staging/media/Kconfig
@@ -34,8 +34,6 @@ source "drivers/staging/media/meson/vdec/Kconfig"
 
 source "drivers/staging/media/sunxi/Kconfig"
 
-source "drivers/staging/media/tegra-video/Kconfig"
-
 menuconfig STAGING_MEDIA_DEPRECATED
 	bool "Media staging drivers (DEPRECATED)"
 	default n
diff --git a/drivers/staging/media/Makefile b/drivers/staging/media/Makefile
index 584720e91327c..b8d874766371e 100644
--- a/drivers/staging/media/Makefile
+++ b/drivers/staging/media/Makefile
@@ -3,7 +3,6 @@ obj-$(CONFIG_INTEL_ATOMISP)     += atomisp/
 obj-$(CONFIG_VIDEO_IMX_MEDIA)	+= imx/
 obj-$(CONFIG_VIDEO_MESON_VDEC)	+= meson/vdec/
 obj-$(CONFIG_VIDEO_SUNXI)	+= sunxi/
-obj-$(CONFIG_VIDEO_TEGRA)	+= tegra-video/
 obj-$(CONFIG_VIDEO_IPU3_IMGU)	+= ipu3/
 obj-$(CONFIG_VIDEO_INTEL_IPU7)	+= ipu7/
 obj-$(CONFIG_DVB_AV7110)	+= av7110/
diff --git a/drivers/staging/media/tegra-video/TODO b/drivers/staging/media/tegra-video/TODO
deleted file mode 100644
index c821081668942..0000000000000
--- a/drivers/staging/media/tegra-video/TODO
+++ /dev/null
@@ -1,5 +0,0 @@
-TODO list
-* Add support for Ganged mode.
-* Add RAW10 packed video format support to Tegra210 video formats.
-* Add support for suspend and resume.
-* Make sure v4l2-compliance tests pass with all of the above implementations.
-- 
2.53.0

