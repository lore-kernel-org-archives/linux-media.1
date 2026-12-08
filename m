Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756832;
	b=qEAe9YA6RMQunyTnp5pbfjYR0Iar3dQfW2oI4eviSd7iSWRssiomYmTo22+YPBbVwAJs
	 9keKohG5L4KS6BArMQrHYgxrfFKNv1BvUiJWolp1zMKttFR8UZrYpmPn0WMXfhZK7T+3C
	 nqxtc+rL07Rxd/PjNhiIARYTxALNjut6lM2dIxQddxUfFopJp1uHVu3qxYGJlsDdNS4Rq
	 RkRDQEvpOQXA8GeMg2Xnbm4ik+78axyTG8AAmAC+JIBKs+yAlqWnxQD6+qDEL6/PzqDqK
	 m4Ak6ZA2CHZxCQ9RasfbWcrzBdXhiKLiMqsyW7jCB9LI6j/G4pfbRmwbxg5CTMS4c2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756832;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
	b=kjwl02x/1YWdL8hEreTunZiMsmX2ov8Wo4WIh93bIL7ghRs2vjlZx4QexKwAZJOLohn4
	 gagQg0YPANpyv4Ak3w/2V1Mkt3+9RRxyIL9NejZwxXz1UAjTf06LOHE5U+GyOCXeeZJHu
	 CkQkX/EowgAtwOIHqSPcCsjx6qK9FwMtHJQqkJt9vY9R7WeAYuA26+EBxMTk3SsxGAEqi
	 g1ZOAtiLb59ddT9HBrEh801EarbHWYJ6eCUjAQnlKJXIsBGmha0vxoYNtmAWIpkvJmlxe
	 VcFjieoaHvnWmD6QR8pMyBcFmMeXcYXDFx48op3E9sVl9aMiYwcrdPkssxT0pcQNejQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAGjbgDN;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4DEC606A695
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4DEC606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nAGjbgDN
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5552751333so6504166b.3
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796756830; x=1797361630; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
        b=nAGjbgDNi1dUloptnFt0QomDVneOwzU2owffC9EuGMZnc4T/iNOziiXQQy0fgTa0tI
         0e3TIIjCZ4m5PACnu6CrKgtSBJf+K7rtjNW4L4dqp/XEQCAtMJWp9EAK4ZXAm/EF4P/3
         yz0UgnEMDExsuL0ohjeZ8U8wCJeXde6lthDi3WO+d7pHbz4De8JSkp0Ja4pIIttsBwlp
         MgmKqmbMSgDkTFgXgZTXOBQkIS4diSkYDf5ietsZg+4KM1L6HIuE3PsH/0nf7cBN52hR
         EJ6vVqcD9TbaH7BMOGY8qOy9geuHga0o11nVHmRVYaFV3ieQ8EW9NeRRPI3RvQr35+Ax
         wrlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796756830; x=1797361630;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T69Xxn/hLgq5EFYhT0KrGQauNJ2yPpdWQZUxYUy8wwQ=;
        b=lGZ4uwkpKsL3qHxCrqiw9MRFqD2Lnkque5gVFNv/ivnoEZ63ZpR7/or/SGnJeioAuB
         rkbtkNfwvI4QQfv0ORhN0ussIXqaRpw5oJBRTHtkyxaVFFbirYNmp6qqTtGeLcN8PKrC
         8nN2WhaE2yNwmcZxXxjwOZH06VSlDuuofQPMvhgX133ToJl3N/QlgZx1ztJ3CifV5H/1
         ChVFP/4QFnDgYkeNkRZdLnRCJPZMBeLZZpaXHwDxKRUW5Rb2riSGhW66N/GknvPMMSEN
         mpCgSRi4W3+l7Pm8EPouwpZkmKYmUlS1Z2xQAprX0euTkyz2W/Uwhz1nxHyILWxfykhV
         EwwQ==
X-Forwarded-Encrypted: i=1; AL+hErFcAy/x8ahnnda3yHE3sblhGJtXnxQF1lCIPU+OJ/c6j/G2EDrtKsxVAKQAESO4AuGHpT2mPA3iXuQG/Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z/0RFhj6RjIhluAg11zNM4JHk4cBIYhV9sVdhvHBldcrT0AJRmQ
	oN4gUkg6Ok0fu/khAQtBDYnz6TD9jOQkFMD/C/DOZcQBmACy52qbULXS
X-Gm-Gg: AZFdTZdvOyOn9yltbEQxJ1bhpD0jk3/cKBV4JoR8I/uq7LSRG90EhfINgM3PbWNZY6W
	RUTD1pcnAOemdGj5TPSKqK+71pDzE5cmCKtm0ZinAQvjvNLvgxZ3AqrtjILx/jF3rx5E8DiO2HT
	jyMU2mCfe8qFtCttl0WVR8i1o5CjAANj2Pem/oZIB93ItrX1UPFUUawcIiyq6N7prX1c+LrZMfE
	OnGhVUHOLLSWU2pwifV5CfMPf6qyJ4kpNQgSE6tEIfUrmz4qF86k6VzX5TRsk8Fhukn7e5ULB7W
	AZ7zTFKrNph9u+vda6ME5H5VQaTDgTi07K5yf/oTzHR2UCMRANzGu6Dv6cohkNXGbfD/GYuq8jV
	J6op2qX4A6ZLej+HLjCKcop/FsSX0pHXXsjFL0ZfceQTnVIj2n1+AmuxhAnP/jNLbGOwmK2Q8l0
	0Mtb1C3BlY0R9Qd5nJxWwybFNiMgGhLmSL6XF+E4LMU0Dhlv+ugGPGbo3xleK7cyBRcvreQ3ugT
	Co7D/F1AEBtlbAORF0C3CoDt8jJ2W6BFgyWjbAF5CT5crCoqXiMnLX1qz7ChK92ovqwIJlbX8bi
	VaIL41j3AvvRiD0rKvkpRog+tyONp0RPvYRA9/4f+pp3QU6UI6XWSao9IIcpd9JE/4SJ1s6mn/4
	QbASU5p+0NQ==
X-Received: by 2002:a17:906:48cd:b0:c51:249f:7331 with SMTP id a640c23a62f3a-c55960ea512mr30167466b.1.1796756830072;
        Tue, 08 Dec 2026 11:07:10 -0800 (PST)
Received: from xeon ([188.163.112.54])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c9a4edsm3514266b.87.2026.12.08.11.07.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:07:08 -0800 (PST)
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
Subject: [PATCH v3 01/16] staging: media: tegra-video: Move driver to media/platform/nvidia
Date: Tue,  8 Dec 2026 21:06:30 +0200
Message-ID: <20261208190645.69219-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208190645.69219-1-clamor95@gmail.com>
References: <20261208190645.69219-1-clamor95@gmail.com>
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
index 0b3804f6b3a56..1e0b23ccbcd95 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -28081,7 +28081,7 @@ F:	Documentation/devicetree/bindings/display/tegra/nvidia,tegra20-host1x.yaml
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

