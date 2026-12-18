Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797575312;
	b=XpHknZbrRmQFaLftCTJJ7748A5+1mwImQqGlAMUvJ7oS+vR4yMdAQTiWIJgA5txNhErL
	 GpPNmvWBRG1SmsdP40t/eVe4xbd3az/aiG//hqht2hyHNQNu8vSiwD6bE4OPPgUQ/LOpy
	 9IU7KnrhyVu9W0uGne/0hpgKso2OEFf4fd1DDJom21rQEQwlS7i9CnXzn/RLRnZ3g11vP
	 6iWBPdt+vXcuqpSATqDMZixme/keBe1WKJp9cx7PG9PGveiqLeL4htAFs7+0/EvrqKiMu
	 /oz8gte4t3JCxAWfZdP89Hlx6apmxtxs9n+Qp2xcD/1WXjTiRq6XEteZCVvZ6cua0vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797575312;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Fr/N3CJmSggfi27UoK+2cc50Gc9SC1IP+XpsR9OZO1Y=;
	b=YtJCzW4S98J8v0zHyJ0yF1ftFJY9PixYL+f7ei5TQ9aXMWTtT9+Bjfs5U8sEbjbD8f0P
	 0h/UyY/h/EhhQTi13xWIs6tC6SMgzy6bO55HeU5zZ31w1XYWtqptFhk8kq9FIh8ZvP+3Q
	 svxZTRKXAnHTxrF/EV/29683k+81UwNO3V8vnOdedKCp+EwhM3eHjDHQsK8KZcrtZUNtX
	 U/6XKDHNy498SZEA19WIPVwE2IjasPHMBGX/6Cf3I//qwSj8awGjOnrh5cax1hxzHHSXc
	 FEw2Vo/jV0CidXYMkaaWfvzX0yy6H82KDyx0VpbBKrLKoGVxDB7Oz/pN6a/hoHEdxNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Ig0TlYti;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E2EA606A33E;
	Fri, 18 Dec 2026 06:28:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E2EA606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Ig0TlYti
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c31:3f3e:cf6e:7423:f24d:a1ef])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 338DAB2D;
	Fri, 18 Dec 2026 07:25:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797575139;
	bh=9a8pPzGG05xI3lERChV1AIshdibI5fPmNXrH3Z08/5o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ig0TlYtiL/+GmF10rXqMQNydYJWn8gzNVkZSEWiTMcghXmHWGMBHhzGs2eYUo/M4x
	 LQhfBesJdr5AnRXfvS56021NaSn3b0u9QI8do1pQgge2nDXXyFdyJtcgm0kmKwYbq7
	 mjyrTpTQ7owfW0LmMGcW9OWkik5pWWPlQWw9Ymos=
From: Jai Luthra <jai.luthra@ideasonboard.com>
Date: Fri, 18 Dec 2026 11:56:24 +0530
Subject: [PATCH v8 3/5] media: platform: broadcom: Move unicam driver to
 subdir
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-b4-vchiq-isp-v8-3-0d3c6d1cefc5@ideasonboard.com>
References: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
In-Reply-To: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
To: Florian Fainelli <florian.fainelli@broadcom.com>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans Verkuil <hans@jjverkuil.nl>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Kieran Bingham <kieran.bingham@ideasonboard.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 Naushir Patuck <naush@raspberrypi.com>, Stefan Wahren <wahrenst@gmx.net>, 
 Paul Elder <paul.elder@ideasonboard.com>, 
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-media@vger.kernel.org, 
 linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jai Luthra <jai.luthra@ideasonboard.com>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=4966;
 i=jai.luthra@ideasonboard.com; h=from:subject:message-id;
 bh=9a8pPzGG05xI3lERChV1AIshdibI5fPmNXrH3Z08/5o=;
 b=owEBbQKS/ZANAwAKAUPekfkkmnFFAcsmYgBrJNJ0XEBx3CEbiXqEAXrxhPPPBgGtJCQLXR7YM
 u1mtOrUK46JAjMEAAEKAB0WIQRN4NgY5dV16NRar8VD3pH5JJpxRQUCayTSdAAKCRBD3pH5JJpx
 RVfSD/9WE859kE7XghsdT5qL3RfE8ulHdjCWgj2AOOp1PqfLG9iLFYDfZ55ckTtseRVEJ4Kd6YZ
 YeBB1Finr1pEgaaVPPriQiSVYt1geG708vlzWBjc/nSV/SXG2EMiQoSvcIwFu/DczSjU8qF/4ao
 Rb5cDZ6XleZFzUC08G5JxSDcp2mxuJLI3SNzEPka5AvNp3cVw5NwFqrcp0U8mKSR1j/s8MzyHaK
 1oiPjahwUh3yEuS9txbhv4tiJ9wS7goa+aHIHclnp+Dc0QeZibT5nHMp+kIFc1KBs3HulQYN+jj
 saKG3p9wrNtII5cmfO3KVce9HLjdfWQYurHQejKLnMUJMrAlY0HWAy/LFkj0MOf4fpNC+uUdmhB
 frQ3uVTCq6dHD569cAmnMLYJl8aHVB2IeK1S5BXIAEo0zjF4BtaYvhJGd49tgVjjT3Zl9EL6eVT
 kJmZTQF7XRj213N3Ru/UJPuotiJN1uPZgkhVQFwLCfEYbSsFK8Sa+nwMnTYnjnrGC9OTWz2XC0p
 hP22NUi1xN7kfnbzRqY2qm0tJqFy8+z+fWap+Y4UC1qQ1ImdMZgMWRuvX5qvdRYaTpmyQ0HrfRJ
 D9XohXSVJ4VEwDF0E+Nlo6xhMwfEcm4ZHxLfNzklVu1j4xTeJy7nhkxNafi8xD83FXcgH89cpUV
 vq58VEPkhv+oRFQ==
X-Developer-Key: i=jai.luthra@ideasonboard.com; a=openpgp;
 fpr=4DE0D818E5D575E8D45AAFC543DE91F9249A7145

The BCM283x/BCM2711x SoCs capture camera frames using CSI-2, and
optionally process the raw frames using a VC4 firmware-based ISP block.

As the ISP driver will be added subsequently, move the files related to
the unicam driver to a separate subdirectory to ease distinction between
the two drivers' files.

Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
Tested-by: Paul Elder <paul.elder@ideasonboard.com>
Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
---
 MAINTAINERS                                            |  2 +-
 drivers/media/platform/broadcom/Kconfig                | 17 ++---------------
 drivers/media/platform/broadcom/Makefile               |  2 +-
 drivers/media/platform/broadcom/bcm2835-unicam/Kconfig | 18 ++++++++++++++++++
 .../media/platform/broadcom/bcm2835-unicam/Makefile    |  3 +++
 .../{ => bcm2835-unicam}/bcm2835-unicam-regs.h         |  0
 .../broadcom/{ => bcm2835-unicam}/bcm2835-unicam.c     |  0
 7 files changed, 25 insertions(+), 17 deletions(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 94740f66baa4..1393e8ce9065 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -5344,7 +5344,7 @@ M:	Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
 L:	linux-media@vger.kernel.org
 S:	Maintained
 F:	Documentation/devicetree/bindings/media/brcm,bcm2835-unicam.yaml
-F:	drivers/media/platform/broadcom/bcm2835-unicam*
+F:	drivers/media/platform/broadcom/bcm2835-unicam/*
 
 BROADCOM BCM47XX MIPS ARCHITECTURE
 M:	Hauke Mehrtens <hauke@hauke-m.de>
diff --git a/drivers/media/platform/broadcom/Kconfig b/drivers/media/platform/broadcom/Kconfig
index 93ba565d9a02..cab44885182c 100644
--- a/drivers/media/platform/broadcom/Kconfig
+++ b/drivers/media/platform/broadcom/Kconfig
@@ -1,18 +1,5 @@
 # SPDX-License-Identifier: GPL-2.0
 
-config VIDEO_BCM2835_UNICAM
-	tristate "Broadcom BCM283x/BCM271x Unicam video capture driver"
-	depends on ARCH_BCM2835 || COMPILE_TEST
-	depends on COMMON_CLK && PM
-	depends on VIDEO_DEV
-	select MEDIA_CONTROLLER
-	select V4L2_FWNODE
-	select VIDEO_V4L2_SUBDEV_API
-	select VIDEOBUF2_DMA_CONTIG
-	help
-	  Say Y here to enable support for the BCM283x/BCM271x CSI-2 receiver.
-	  This is a V4L2 driver that controls the CSI-2 receiver directly,
-	  independently from the VC4 firmware.
+comment "Broadcom BCM283x/BCM271x media platform drivers"
 
-	  To compile this driver as a module, choose M here. The module will be
-	  called bcm2835-unicam.
+source "drivers/media/platform/broadcom/bcm2835-unicam/Kconfig"
diff --git a/drivers/media/platform/broadcom/Makefile b/drivers/media/platform/broadcom/Makefile
index 03d2045aba2e..33a89bdb0029 100644
--- a/drivers/media/platform/broadcom/Makefile
+++ b/drivers/media/platform/broadcom/Makefile
@@ -1,3 +1,3 @@
 # SPDX-License-Identifier: GPL-2.0
 
-obj-$(CONFIG_VIDEO_BCM2835_UNICAM) += bcm2835-unicam.o
+obj-y += bcm2835-unicam/
diff --git a/drivers/media/platform/broadcom/bcm2835-unicam/Kconfig b/drivers/media/platform/broadcom/bcm2835-unicam/Kconfig
new file mode 100644
index 000000000000..93ba565d9a02
--- /dev/null
+++ b/drivers/media/platform/broadcom/bcm2835-unicam/Kconfig
@@ -0,0 +1,18 @@
+# SPDX-License-Identifier: GPL-2.0
+
+config VIDEO_BCM2835_UNICAM
+	tristate "Broadcom BCM283x/BCM271x Unicam video capture driver"
+	depends on ARCH_BCM2835 || COMPILE_TEST
+	depends on COMMON_CLK && PM
+	depends on VIDEO_DEV
+	select MEDIA_CONTROLLER
+	select V4L2_FWNODE
+	select VIDEO_V4L2_SUBDEV_API
+	select VIDEOBUF2_DMA_CONTIG
+	help
+	  Say Y here to enable support for the BCM283x/BCM271x CSI-2 receiver.
+	  This is a V4L2 driver that controls the CSI-2 receiver directly,
+	  independently from the VC4 firmware.
+
+	  To compile this driver as a module, choose M here. The module will be
+	  called bcm2835-unicam.
diff --git a/drivers/media/platform/broadcom/bcm2835-unicam/Makefile b/drivers/media/platform/broadcom/bcm2835-unicam/Makefile
new file mode 100644
index 000000000000..03d2045aba2e
--- /dev/null
+++ b/drivers/media/platform/broadcom/bcm2835-unicam/Makefile
@@ -0,0 +1,3 @@
+# SPDX-License-Identifier: GPL-2.0
+
+obj-$(CONFIG_VIDEO_BCM2835_UNICAM) += bcm2835-unicam.o
diff --git a/drivers/media/platform/broadcom/bcm2835-unicam-regs.h b/drivers/media/platform/broadcom/bcm2835-unicam/bcm2835-unicam-regs.h
similarity index 100%
rename from drivers/media/platform/broadcom/bcm2835-unicam-regs.h
rename to drivers/media/platform/broadcom/bcm2835-unicam/bcm2835-unicam-regs.h
diff --git a/drivers/media/platform/broadcom/bcm2835-unicam.c b/drivers/media/platform/broadcom/bcm2835-unicam/bcm2835-unicam.c
similarity index 100%
rename from drivers/media/platform/broadcom/bcm2835-unicam.c
rename to drivers/media/platform/broadcom/bcm2835-unicam/bcm2835-unicam.c

-- 
2.56.1

