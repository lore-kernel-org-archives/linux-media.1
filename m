Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613104;
	b=urYaqwGCzhdRs8pb9O6czfKvglFTO9TE0CaCWi+BuAPK7IGnRtUZOYVok5lT186V1AG/
	 XGyfvaJ/jOA7DEN8ZUmI2BUaEVQxZLFgD7PevlQEpj0LwEsCisi/cFD85F4bBSCdNP2pJ
	 QCBmiK97gCjwwiNgJyvHBfPtX7wiQ6TWcaNvihPh9s3JlQrUsD9akGQwj3L15jpA93XDC
	 /ZQwXF/s/egX8R8117bTsvoohxOP2wbw8F70HXsXjysa4/vttHY7tB9H2Hkx363jTVxqj
	 bcqSNVrKwv/LAkuWfqRVcPoZdoQ7OkFpAgHESwJ8pSIF32pxJb2tHjEIsDx9ucCgyng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SoGpAhHCMeblp4JIa98ceoaO86YZoKWbDXGkM2yJwfs=;
	b=x6qua7NJMnady1x/U7NgOlUIVSIWNbB/1ZS5zyWQe8PEpcu3DfLUYEwmpBBeEQGV4XaG
	 THoH4OCsPaiElzUgKONEGRmUNbvGlR/js2BwHQ3ZtWMNsSyTsSSmNmYBpl/8U831t4yAE
	 5ImJhnJ5ksq5vv3zifZ1URjgbooI3VK2mbl3FvDMBhyz+ntaukYK/mp7EA2hcjj9Zr+Xw
	 UuMLmfWQHffCiskHqNuzl0i2uetYQRyHXXrmF04HD+wRU8yeQAIJ0bN9mYMJ3pUDR06xV
	 jSfhWwXevDK71WCQxsGwpJLus3kkuaxcoUlz0TjhaW/0VdWeOSg3LH3UjBPTCd4rVwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ha4HUqmD;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4663606A31F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 03:11:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4663606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ha4HUqmD
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so1896272eec.0
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 19:11:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613103; x=1797217903; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SoGpAhHCMeblp4JIa98ceoaO86YZoKWbDXGkM2yJwfs=;
        b=ha4HUqmDVQ+drY8AuF1e1cJYovYikIrOHyieaO9V913JqefWwApcZNjJP/6qdBFUrJ
         WZLnM583g0RjLalzxPWbg2l/f7CRr258Hushuy/zSCJzPlzOn8XDnp9IpBaSQlXuMy4k
         QU0cPF1lucpyBxaXhHggOsv4fLuu52mvHThPrZWodl531+zh1pTwKW6AeIJvkrrEQxWZ
         WMfZBD7ZUsFKiv2PTTe7eydxaNGHXsl6c/hnE+gA0lxfv3DxMl6guxRF7WDqb3jj+IcK
         dib3yFd7dDj3VxWLHFJghOIBwTcn3Hy53Kzg4/1Ft8mK73jB8HeoI/VC0pZOijr8u86y
         p4Yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613103; x=1797217903;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoGpAhHCMeblp4JIa98ceoaO86YZoKWbDXGkM2yJwfs=;
        b=Tf57z1sQa8R9+28qvg+6meQ347vzAP3wKsbKp86rK2Y/5IRmUnepDeUU14sLsFR7Ie
         vv3kEtAOBv+9vYKHQ7MMcUMWKx/q86ymX6hjiaeRzNI4X9tnXBQXcAs65nlxyrilIEf6
         U7Q8g7t1oK4XBgOlB7OXoUUBN0UJCbCez/FTvNSHZ4EUaKSdG5JK/SIqhjsK8B1b7yql
         zGW/Ihz1xSHrk149Ggumwmo1bhPZTXF/auMFqsuAs/CGra2cORNeg8rUpvb93Kq7IeKE
         LyJiOXdiTperi/RVnl+Qhdv49KCay5WFBF7s69W9bDWuMhDuhNjTlE3/rHMdJDr1scCi
         x4eA==
X-Gm-Message-State: AB4q+uGVymzUXyHREK4YuvjVbbCVl7pIDdatEQSrkZoyI4APJ1FidlU6
	AsLvfd4YdyQFEUWmfzy+OGITIUoKatfBHxXAFPyvuv7juWfvNcD2T+oDi0DR3vBN
X-Gm-Gg: AZFdTZe0UnxwWQDM4+Un5HYzKR08QxdoJdTxC9p7bHDJ2w2C824vmrS5f3yM79aC4xf
	5E4MMKQjzO7qX9HrCeoLEtiWaPHeETmOdeVTt9i3X4kn1mUzN0flqmYFVIG0rkM1xEZM2a1kAJ5
	VRf8CKDSVmnbfxptCZnvLRmsVhxxpWEs3ZlQ42SSLFi8jzR+SSNPyFPa7iW+ewXNsLC9jfIwOTn
	vMgf2nmQGaOfu/ZjwGBeYuTWwit/ze2J5ix6wfhEH16RI7zVQbfdpXGDJC3zd7V8kEn4861okEf
	JF+VUz8X8w9yaOl+n6/w3DeXQ6dr2MzmKjoKQo97At/H4HznohuvluQM08d0JF0U0/EwIDaRabu
	D7VCzws1Z3GxIdAhQ7spmGGkMSExBDEE6tTvFnNdb1VsMdshX3I8VDG+8ClCAoTrucfdQdGdNdC
	8e05HbCA6h7qvgj8l6ivl9DAcCktn72L0Bwt9LXC4tYWUFD6D6Szt7gv2D2+fI0AzWr/Uw0tqEt
	QrEEfZIe611D5YITSC43crZ3rwb/dGMLGNAW+oQ9Ob6WqQj6KcVVwmDpZjoEKF678WkgLiCq1bM
	XTURx30vcbwEfOVKHlVHGoGg+/QOGh3kDQ/gv2KMcJwHCum52BxuCgkYwJqVsgy8pj/KTksi4qp
	GoMDuTYO/vgrO8ij8x0Y6TDZZT16RPETxVmGXQDDH3LkEP3ZfcCIvmX4NvrQGuSvBQgo0rB/PoE
	tZMl6y6TrTeNICbM2dFag=
X-Received: by 2002:a05:7301:907:b0:369:f291:49da with SMTP id 5a478bee46e88-3875219bfc0mr9883596eec.40.1796613102828;
        Sun, 06 Dec 2026 19:11:42 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb368sm56543387eec.10.2026.12.06.19.11.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:11:42 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-media@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: [PATCH] media: ti/omap: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:11:00 -0800
Message-ID: <20261207031123.10455-1-enelsonmoore@gmail.com>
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
Content-Transfer-Encoding: 8bit

Several files in drivers/media/platform/ti/omap contain GPLv2
boilerplate text in their header comments. Replace this text with
SPDX-License-Identifier comments. Also take the opportunity to fix a
couple formatting issues noticed while reviewing these changes, and
remove the file name from the header of the files, which is bad form.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/media/platform/ti/omap/omap_vout.c      | 8 +-------
 drivers/media/platform/ti/omap/omap_vout_vrfb.c | 8 +-------
 drivers/media/platform/ti/omap/omap_vout_vrfb.h | 8 +-------
 drivers/media/platform/ti/omap/omap_voutdef.h   | 7 +------
 drivers/media/platform/ti/omap/omap_voutlib.c   | 8 +-------
 drivers/media/platform/ti/omap/omap_voutlib.h   | 8 +-------
 6 files changed, 6 insertions(+), 41 deletions(-)

diff --git a/drivers/media/platform/ti/omap/omap_vout.c b/drivers/media/platform/ti/omap/omap_vout.c
index 8d0319a37ba8..5e1beeae316e 100644
--- a/drivers/media/platform/ti/omap/omap_vout.c
+++ b/drivers/media/platform/ti/omap/omap_vout.c
@@ -1,12 +1,7 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * omap_vout.c
- *
  * Copyright (C) 2005-2010 Texas Instruments.
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * Leveraged code from the OMAP2 camera driver
  * Video-for-Linux (Version 2) camera capture driver for
  * the OMAP24xx camera controller.
@@ -26,7 +21,6 @@
  * 17-Nov-2008 Hardik		Changed driver to use video_ioctl2
  *
  * 23-Feb-2010 Vaibhav H	Modified to use new DSS2 interface
- *
  */
 
 #include <linux/init.h>
diff --git a/drivers/media/platform/ti/omap/omap_vout_vrfb.c b/drivers/media/platform/ti/omap/omap_vout_vrfb.c
index 0cfa0169875f..a137868ddf94 100644
--- a/drivers/media/platform/ti/omap/omap_vout_vrfb.c
+++ b/drivers/media/platform/ti/omap/omap_vout_vrfb.c
@@ -1,12 +1,6 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * omap_vout_vrfb.c
- *
  * Copyright (C) 2010 Texas Instruments.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #include <linux/sched.h>
diff --git a/drivers/media/platform/ti/omap/omap_vout_vrfb.h b/drivers/media/platform/ti/omap/omap_vout_vrfb.h
index 40bc9e54ecc6..41dee8654b5c 100644
--- a/drivers/media/platform/ti/omap/omap_vout_vrfb.h
+++ b/drivers/media/platform/ti/omap/omap_vout_vrfb.h
@@ -1,12 +1,6 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * omap_vout_vrfb.h
- *
  * Copyright (C) 2010 Texas Instruments.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #ifndef OMAP_VOUT_VRFB_H
diff --git a/drivers/media/platform/ti/omap/omap_voutdef.h b/drivers/media/platform/ti/omap/omap_voutdef.h
index 159e5e670d91..26588e0fa39a 100644
--- a/drivers/media/platform/ti/omap/omap_voutdef.h
+++ b/drivers/media/platform/ti/omap/omap_voutdef.h
@@ -1,11 +1,6 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * omap_voutdef.h
- *
  * Copyright (C) 2010 Texas Instruments.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
  */
 
 #ifndef OMAP_VOUTDEF_H
diff --git a/drivers/media/platform/ti/omap/omap_voutlib.c b/drivers/media/platform/ti/omap/omap_voutlib.c
index 0ac46458e41c..8e33c2a0df25 100644
--- a/drivers/media/platform/ti/omap/omap_voutlib.c
+++ b/drivers/media/platform/ti/omap/omap_voutlib.c
@@ -1,12 +1,7 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
- * omap_voutlib.c
- *
  * Copyright (C) 2005-2010 Texas Instruments.
  *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  * Based on the OMAP2 camera driver
  * Video-for-Linux (Version 2) camera capture driver for
  * the OMAP24xx camera controller.
@@ -15,7 +10,6 @@
  *
  * Copyright (C) 2004 MontaVista Software, Inc.
  * Copyright (C) 2010 Texas Instruments.
- *
  */
 
 #include <linux/module.h>
diff --git a/drivers/media/platform/ti/omap/omap_voutlib.h b/drivers/media/platform/ti/omap/omap_voutlib.h
index f9d1c0779f33..fa08c6c166ea 100644
--- a/drivers/media/platform/ti/omap/omap_voutlib.h
+++ b/drivers/media/platform/ti/omap/omap_voutlib.h
@@ -1,12 +1,6 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * omap_voutlib.h
- *
  * Copyright (C) 2010 Texas Instruments.
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #ifndef OMAP_VOUTLIB_H
-- 
2.43.0

