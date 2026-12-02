Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249343;
	b=NdHorzn3eTgI8skWSlA+C2Zpj9T/jSGr6JGdsutjsRsCIaexCMFoI5Ph/9ReCudVDTMi
	 eIkW+0fgnwroYPPyAQG8COJS/PjDuYbxNs1QHRd6aQnSSBmcZ8X5yjYYfO17acuKSe6Kv
	 FfZ1dPj6/d+m3Cn6Q2KDBQUJpadS39xwahbSEfWomM44d3d/vBoTyg0DVXrnqUP28HaYm
	 gwnhQ/j4KS4zcdvYshADeYHq/CI22mZEWbu+3x5wDa/rHwWERqKD8tYEKCZ6jsqcpSWpD
	 AVcgqeGv0YgvWX9kgiekw0H3CoOCUmuJHnhsCQms/kr27KXqLOkXGsJsQU3YiR0tbHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
	b=oM2lMIb9sw5+/j+ECRplUZk1HUzTcwN4obX8T9NZXFUczmG6tpgT8gEA2IiWCIp+vE+v
	 SmMcl+CIXVVls6c2+He50/8dmzZEYrgpqQkMW39GmDXOBB4sFhDfSyjtMeTok2EZ1ejdv
	 jAJjV8hvxMdEW3Irh+ALj7OVRpWyZEiEz3G0N8OSeH0sAth6XLhUsO7fazeGhPZqJtEBD
	 bij5uMuk7aE5Mrr4/WL24WFQ2v5vJ0ykuF7cYvdgXa1SOXvrkdv33nmJ4NmceQQQcu6HR
	 msDXx/I7C5lu8jnW9exWViu03m+HmSt6YEvNjh6pQx4uP7+Nu/KIy9cmd8xt8CGdHOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7SBo7vH;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 967FF606A32F
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 22:09:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 967FF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i7SBo7vH
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b4d07494b0so3941777b3.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 14:09:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796249341; x=1796854141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
        b=i7SBo7vHknxiMyJRTAR66XDAS7FgVvP1K/+grP7rUCgBipbiZGjS9CDGeZBsIJTPTR
         6l7FerK7fFf/6UXdgOIqYdIKuMt7PSc8MrRkQOFEOSPrMrPU7uzudGGkN9rDwQsUKtxp
         1xADHhCr+AdytC4IVE4MOTXLPQSdgjaeFGfM8+XiehjCKjBZ5eAmgq/r2r2CKQ4C8vIu
         sKeQp2hFplawCbenB/1XNwDpNM93J/M7ptXdLsNDOMC7qb4BRsGyfKKhslS7cNeU76m9
         GOJNFWUlYc6yfSzoHevf5kzAcVSsSxH2JJqLxBG9kdzh9awGZlFzqQ9kv0BXBWGNCFS5
         90Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796249341; x=1796854141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bJXqcOy14U1kKLB6YZUVJyaOt0NjPjfwbJv2Hd7NCqg=;
        b=eYUcta8KGIpcPoqh1TjIsKi6qL4ua9IJ47V4j+9B6B/J62DA7GnPfyVwEU4pDFN09t
         knuedKInc+rsvHDkMAe0HVEKVpu+QthxbYGUfyOu1Zw4hgbrwirBOh7br6qC1oxmcseh
         itD/DVixyF8NL67yPojWz2zmoqceTVcyJjyX+PcXQS7kdRF+2uBypLx2hvo99i5E+8kE
         u6SSAHWnDcU7OqQQgm9nrfzw/XtG5zBfWuKBqlG8m0fL9NlYMY998CbZBtUNVIWLEOHj
         BVwhrq5N0kcz8qrKqkiqj2I/bsLLeMLDaWvX8Vq6qXCt12X1ECGlPv0B2FX+AvsETywW
         v/4A==
X-Forwarded-Encrypted: i=1; AL+hErF+BdwzcUWFwwIwMCzVZ579jCypsQWsQJi1r1Af/M7wY6PWBEJ14XSiAD6csaMWH9S8Z9syEqrrDOKbXQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+I0wLTD8GOU+rMbQrjlq6c1sEK2Sk9599JG9rRXwdTHjDbVKl2
	ueXlrxRRDrWJc3Gfg73h25y6E/3UTX2QsnGUFQqEXjv0yvzPt50iiFq8
X-Gm-Gg: AZFdTZev0S6ObUjwVmPzM/JuSwlxoNGB7JKMU5F5F26d6VmW9y4UIpMlBkuqED38c5U
	rmuGKYKPgnjwDpOH4Zyzf2pXt0RjD0IX9y6SE3fe/CWO0PEWI95RyxMXn9SGs/I0HMw46x9ZRxC
	80twSdH8JcdRGsoiuUW3TFYyTWxijDWxFqdi1MCaN6svnWFel78wshkD4rYxLnbN8M3UkqtRoMO
	PuDAIapiGQW6EYnP1eK+t/lx27Ja+nhYyqDW+shqjHdxztP0BQgVut6cvkc1PbAn62G3dFFfrj5
	71cfYmTJuS7Bi/1es07Prho5sWg0Y1LyCSjvM9Jqzgw+yMU8Z5j8K4LbRYxza4VOr/DRxk1Idbe
	QwO2Yz+KTPMP+YoPVKNrq1Meb60C6J4bQalc27VZYkMlCKCQnsIrp4XAPCVek3fgeZZ3tIKMwJ9
	xZp9bd7v5x6LUw2qHDvFJbyy/LnCt6+GL0u4mFfINI3WbdnSB0P3dwhOkF4IIthCDqPqelOt1MZ
	yll901YH9hT7UD77yOlSgzQKkFEx83EuY7EunLA9fk74lcoCAEoTqbnl7BcpIXxN/jKWH5QcmuO
	k/+3a7POBku8X0piuFdv3tl/hJkj3nS+HuhUoC8rbDJzfqT5MkLE5b2Eh26I6RlJFOahOEubB1H
	xKin7la3Go+wG5uS1IuCGJDvzg3KK3yGAaeSr3jMzDCeZmRc=
X-Received: by 2002:a05:690c:c4f9:b0:8b1:533a:e19 with SMTP id 00721157ae682-8b5f636af91mr874687b3.35.1796249341409;
        Wed, 02 Dec 2026 14:09:01 -0800 (PST)
Received: from DESKTOP-CCCBR7P.localdomain (99-107-70-189.lightspeed.miamfl.sbcglobal.net. [99.107.70.189])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b520c5b6f7sm164826497b3.9.2026.12.02.14.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 14:09:01 -0800 (PST)
From: Liam Georgiou <epikman20@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Liam Georgiou <epikman20@gmail.com>
Subject: [PATCH] media: atomisp: Removed unused custom V4L2 control IDs
Date: Wed,  2 Dec 2026 17:08:48 -0500
Message-ID: <20261202220848.76736-1-epikman20@gmail.com>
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
Content-Transfer-Encoding: 8bit

Removed IDs:

  V4L2_CID_ENABLE_VFPP
  V4L2_CID_ATOMISP_CONTINUOUS_MODE
  V4L2_CID_START_ZSL_CAPTURE
  V4L2_CID_EXPOSURE_ZONE_NUM
  V4L2_CID_ATOMISP_SELECT_ISP_VERSION

This works towards the "Remove/disable custom v412-ctrls" TODO Items
"
* Remove/disable custom v4l2-ctrls
"

Nothing was using the IDs so I removed them.
So they are currently missing
if it is perferred I can come back and re-add
them and just comment them out.

Signed-off-by: Liam Georgiou <epikman20@gmail.com>

Date:      Wed Dec 2 16:47:12 2026 -0500
---
 drivers/staging/media/atomisp/include/linux/atomisp.h | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/staging/media/atomisp/include/linux/atomisp.h b/drivers/staging/media/atomisp/include/linux/atomisp.h
index 7d7f57c2d..18a0c9684 100644
--- a/drivers/staging/media/atomisp/include/linux/atomisp.h
+++ b/drivers/staging/media/atomisp/include/linux/atomisp.h
@@ -855,8 +855,6 @@ enum atomisp_burst_capture_options {
 #define ATOMISP_RUN_MODE_MIN			1
 #define ATOMISP_RUN_MODE_MAX			3
 
-#define V4L2_CID_ENABLE_VFPP			(V4L2_CID_CAMERA_LASTP1 + 21)
-#define V4L2_CID_ATOMISP_CONTINUOUS_MODE	(V4L2_CID_CAMERA_LASTP1 + 22)
 #define V4L2_CID_ATOMISP_CONTINUOUS_RAW_BUFFER_SIZE \
 						(V4L2_CID_CAMERA_LASTP1 + 23)
 #define V4L2_CID_ATOMISP_CONTINUOUS_VIEWFINDER \
@@ -867,16 +865,12 @@ enum atomisp_burst_capture_options {
 #define ATOMISP_VFPP_DISABLE_SCALER		1
 #define ATOMISP_VFPP_DISABLE_LOWLAT		2
 
-#define V4L2_CID_START_ZSL_CAPTURE	(V4L2_CID_CAMERA_LASTP1 + 28)
 /* Lock and unlock raw buffer */
 #define V4L2_CID_ENABLE_RAW_BUFFER_LOCK (V4L2_CID_CAMERA_LASTP1 + 29)
 
-#define V4L2_CID_EXPOSURE_ZONE_NUM	(V4L2_CID_CAMERA_LASTP1 + 31)
 /* Disable digital zoom */
 #define V4L2_CID_DISABLE_DZ		(V4L2_CID_CAMERA_LASTP1 + 32)
 
-#define V4L2_CID_ATOMISP_SELECT_ISP_VERSION	(V4L2_CID_CAMERA_LASTP1 + 38)
-
 #define V4L2_BUF_FLAG_BUFFER_INVALID       0x0400
 #define V4L2_BUF_FLAG_BUFFER_VALID         0x0800
 
-- 
2.53.0

