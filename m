Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647599;
	b=mHBMG2h0RCrfyOyclWxxvTz7r17UiuX1o4yiJAC0uGkCmxfWyREzCCukWQixgaF/74E0
	 eaQAhG8uk/FXtcJUvptXdVBzlCeNF5+Ku9hR2HHFsywW9fjbdQYQ+pS0buv1G5WY8O+uN
	 FCxc1qWk/Od91LJ8jx1S0EymuenmDVfPtBAYK9/bQPMHi4eqZaerSml701PshsfWtKP8N
	 05PHR+xbAYcjhRQGwxidpl+X8lY9cO6w9bPSOOYGh5xMYfJw0FHdt7q8Wl50xLJViY10h
	 kz0j/AwODw82XbczZ0hkhOUG2Zr+3y0cPwgxknYgmT8Uc9yNrth5ZwklBGMLyCqh2IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bQeMuqlVw8PtXATnsX7AGqyHDqpmLXsmUX9X/ee/VhM=;
	b=qDnNv0fY/kBFcxaTbFULM9w48CGciEVKOjmJkUWooM4zfGpeIPjev0bzO2A9FN83cIzE
	 4FeYMNBed1K4/8f6+SONWTV1ZHex0kuFna/q9rbtzG5E4jfPNFTLI2qWoG+DZJtzizBx5
	 0V2omLodMzpI0AaNtgUG0gTTqq905Kh/vklqRxOqb1OT01CIj8eA8RQk3UhGw5mGO3SdV
	 c3k4Vk/gUqrQy+9If9jZCkTykbU02FKBQaO1Xpz59q24L2bb3uep5bxu4FR66RfH4539E
	 5uzMSTDcWPC0+q1+CqqE+1peaam8nEFuowiRMzF4rfMk4UwDcIdjtsxC0b5yZ9SebrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+m+C4zM;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D460606A336
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D460606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+m+C4zM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647599; x=1828183599;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=bQeMuqlVw8PtXATnsX7AGqyHDqpmLXsmUX9X/ee/VhM=;
  b=K+m+C4zMyDXHfB/Fu2kWjjqYlxgf6Y6d7te+Q3g1omKU/pQKGLtgQE6j
   dU3JOAovxOEVaZ8r4q4hGlawPiGk6ALWWI+g+nUmDNyQWof8SnYVgQ4bk
   /cB/lNKNvQd78EM98uzyQn3rwSWR/E3MFGknYHAn098GD7SQHb++fjDAl
   75btDCu7pov3lELN/sKY8BJ/Ggr2z1MmSV5mvN4df71u7ARBwhOaBy0B1
   w2xKgag/p/AJm7eVmJHSx2jxHFtyrZExa5nAvYy9r/6FzMwwxCvtUVew2
   Cg4J5CmYJQpqMAHxoieddVMyeayzCUeBBRAUfnpeq1TYCCMdvaC+GcCQK
   Q==;
X-CSE-ConnectionGUID: 1iFO0ayyQEy0EdJ7eUje5w==
X-CSE-MsgGUID: ty3WxrgkTdqVwCQja/7Yvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659105"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659105"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:35 -0800
X-CSE-ConnectionGUID: Qvy6DLzORLSMoriTjas9Yw==
X-CSE-MsgGUID: u6TCMIhFRF6wTZNoVMUqWA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495408"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id D902F122BE1;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HFR-1eDZ;
	Mon, 07 Dec 2026 14:46:06 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl,
	laurent.pinchart@ideasonboard.com,
	Prabhakar <prabhakar.csengg@gmail.com>,
	Kate Hsuan <hpa@redhat.com>,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	Tommaso Merciai <tomm.merciai@gmail.com>,
	Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
	Sylvain Petinot <sylvain.petinot@foss.st.com>,
	Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
	Julien Massot <julien.massot@collabora.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	"Yan, Dongcheng" <dongcheng.yan@intel.com>,
	Stefan Klug <stefan.klug@ideasonboard.com>,
	Mirela Rabulea <mirela.rabulea@nxp.com>,
	=?UTF-8?q?Andr=C3=A9=20Apitzsch?= <git@apitzsch.eu>,
	Heimir Thor Sverrisson <heimir.sverrisson@gmail.com>,
	Kieran Bingham <kieran.bingham@ideasonboard.com>,
	Mehdi Djait <mehdi.djait@linux.intel.com>,
	Ricardo Ribalda Delgado <ribalda@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	David Plowman <david.plowman@raspberrypi.com>,
	"Yu, Ong Hock" <ong.hock.yu@intel.com>,
	"Ng, Khai Wen" <khai.wen.ng@intel.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Rishikesh Donadkar <r-donadkar@ti.com>,
	Mattijs Korpershoek <mkorpershoek@kernel.org>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	"Bajpai, Manik" <manik.bajpai@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>
Subject: [PATCH v14 09/67] media: uapi: Add generic raw pixelformats for 10, 12 and 14 bits
Date: Mon,  7 Dec 2026 14:45:08 +0200
Message-ID: <20261207124606.304453-10-sakari.ailus@linux.intel.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
References: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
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

Add generic raw pixelformats for bit depths 10, 12 and 14 unpacked to 16
bits.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 .../media/v4l/pixfmt-raw-generic.rst          | 123 +++++++++++++++++-
 drivers/media/v4l2-core/v4l2-ioctl.c          |   3 +
 include/uapi/linux/videodev2.h                |   3 +
 3 files changed, 126 insertions(+), 3 deletions(-)

diff --git a/Documentation/userspace-api/media/v4l/pixfmt-raw-generic.rst b/Documentation/userspace-api/media/v4l/pixfmt-raw-generic.rst
index 254f8f18c7c5..8901db4d700d 100644
--- a/Documentation/userspace-api/media/v4l/pixfmt-raw-generic.rst
+++ b/Documentation/userspace-api/media/v4l/pixfmt-raw-generic.rst
@@ -1,8 +1,8 @@
 .. SPDX-License-Identifier: GPL-2.0 OR GFDL-1.1-no-invariants-or-later
 
-************************************************************************************************************************************
-V4L2_PIX_FMT_RAW_8 ('RAW8'), V4L2_PIX_FMT_RAW_CSI2_10 ('RACA'), V4L2_PIX_FMT_RAW_CSI2_12 ('RACC'), V4L2_PIX_FMT_RAW_CSI2_14 ('RACE')
-************************************************************************************************************************************
+******************************************************************************************************************************************************************************************************************************
+V4L2_PIX_FMT_RAW_8 ('RAW8'), V4L2_PIX_FMT_RAW_CSI2_10 ('RACA'), V4L2_PIX_FMT_RAW_CSI2_12 ('RACC'), V4L2_PIX_FMT_RAW_CSI2_14 ('RACE'), V4L2_PIX_FMT_RAW_10 ('RAWA'), V4L2_PIX_FMT_RAW_12 ('RAWC'), V4L2_PIX_FMT_RAW_14 ('RAWE')
+******************************************************************************************************************************************************************************************************************************
 
 
 Generic line-based raw image data formats
@@ -173,3 +173,120 @@ Each cell is one byte. "P" denotes a pixel.
         P\ :sub:`11 bits 5--2` (bits 3--0)
       - P\ :sub:`31 bits 5--0` (bits 7--2),
         P\ :sub:`21 bits 5--4` (bits 1--0)
+
+.. _v4l2-pix-fmt-raw-10:
+
+V4L2_PIX_FMT_RAW_10
+-------------------
+
+V4L2_PIX_FMT_RAW_10 contains 10-bit image data, with each two consecutive
+bytes forming a pixel value. This format is typically used by CSI-2 receivers
+with a source that transmits MEDIA_BUS_FMT_RAW_10 and the CSI-2 receiver writes
+the received data to memory unpacked.
+
+**Byte Order Of V4L2_PIX_FMT_RAW_10.**
+Each cell is one byte. "P" denotes a pixel.
+
+.. tabularcolumns:: |p{2.4cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|
+
+.. flat-table:: Sample 4x2 Image Frame
+    :header-rows:  0
+    :stub-columns: 0
+    :widths: 12 8 8 8 8 8 8 8 8
+
+    * - start + 0:
+      - P\ :sub:`00 bits 7--0`
+      - P\ :sub:`00 bits 9--8` (bits 1--0)
+      - P\ :sub:`10 bits 7--0`
+      - P\ :sub:`10 bits 9--8` (bits 1--0)
+      - P\ :sub:`20 bits 7--0`
+      - P\ :sub:`20 bits 9--8` (bits 1--0)
+      - P\ :sub:`30 bits 7--0`
+      - P\ :sub:`30 bits 9--8` (bits 1--0)
+    * - start + 8:
+      - P\ :sub:`01 bits 7--0`
+      - P\ :sub:`01 bits 9--8` (bits 1--0)
+      - P\ :sub:`11 bits 7--0`
+      - P\ :sub:`11 bits 9--8` (bits 1--0)
+      - P\ :sub:`21 bits 7--0`
+      - P\ :sub:`21 bits 9--8` (bits 1--0)
+      - P\ :sub:`31 bits 7--0`
+      - P\ :sub:`31 bits 9--8` (bits 1--0)
+
+.. _v4l2-pix-fmt-raw-12:
+
+V4L2_PIX_FMT_RAW_12
+-------------------
+
+V4L2_PIX_FMT_RAW_12 contains 12-bit image data, with each two consecutive
+bytes forming a pixel value. This format is typically used by CSI-2 receivers
+with a source that transmits MEDIA_BUS_FMT_RAW_12 and the CSI-2 receiver writes
+the received data to memory unpacked.
+
+**Byte Order Of V4L2_PIX_FMT_RAW_12.**
+Each cell is one byte. "P" denotes a pixel.
+
+.. tabularcolumns:: |p{2.4cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|
+
+.. flat-table:: Sample 4x2 Image Frame
+    :header-rows:  0
+    :stub-columns: 0
+    :widths: 12 8 8 8 8 8 8 8 8
+
+    * - start + 0:
+      - P\ :sub:`00 bits 7--0`
+      - P\ :sub:`00 bits 11--8` (bits 3--0)
+      - P\ :sub:`10 bits 7--0`
+      - P\ :sub:`10 bits 11--8` (bits 3--0)
+      - P\ :sub:`20 bits 7--0`
+      - P\ :sub:`20 bits 11--8` (bits 3--0)
+      - P\ :sub:`30 bits 7--0`
+      - P\ :sub:`30 bits 11--8` (bits 3--0)
+    * - start + 8:
+      - P\ :sub:`01 bits 7--0`
+      - P\ :sub:`01 bits 11--8` (bits 3--0)
+      - P\ :sub:`11 bits 7--0`
+      - P\ :sub:`11 bits 11--8` (bits 3--0)
+      - P\ :sub:`21 bits 7--0`
+      - P\ :sub:`21 bits 11--8` (bits 3--0)
+      - P\ :sub:`31 bits 7--0`
+      - P\ :sub:`31 bits 11--8` (bits 3--0)
+
+.. _v4l2-pix-fmt-raw-14:
+
+V4L2_PIX_FMT_RAW_14
+-------------------
+
+V4L2_PIX_FMT_RAW_14 contains 14-bit image data, with each two consecutive
+bytes forming a pixel value. This format is typically used by CSI-2 receivers
+with a source that transmits MEDIA_BUS_FMT_RAW_14 and the CSI-2 receiver writes
+the received data to memory unpacked.
+
+**Byte Order Of V4L2_PIX_FMT_RAW_14.**
+Each cell is one byte. "P" denotes a pixel.
+
+.. tabularcolumns:: |p{2.4cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|
+
+.. flat-table:: Sample 4x2 Image Frame
+    :header-rows:  0
+    :stub-columns: 0
+    :widths: 12 8 8 8 8 8 8 8 8
+
+    * - start + 0:
+      - P\ :sub:`00 bits 7--0`
+      - P\ :sub:`00 bits 13--8` (bits 5--0)
+      - P\ :sub:`10 bits 7--0`
+      - P\ :sub:`10 bits 13--8` (bits 5--0)
+      - P\ :sub:`20 bits 7--0`
+      - P\ :sub:`20 bits 13--8` (bits 5--0)
+      - P\ :sub:`30 bits 7--0`
+      - P\ :sub:`30 bits 13--8` (bits 5--0)
+    * - start + 8:
+      - P\ :sub:`01 bits 7--0`
+      - P\ :sub:`01 bits 13--8` (bits 5--0)
+      - P\ :sub:`11 bits 7--0`
+      - P\ :sub:`11 bits 13--8` (bits 5--0)
+      - P\ :sub:`21 bits 7--0`
+      - P\ :sub:`21 bits 13--8` (bits 5--0)
+      - P\ :sub:`31 bits 7--0`
+      - P\ :sub:`31 bits 13--8` (bits 5--0)
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index f8fafcc01923..f25b84ec97de 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1438,6 +1438,9 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_PIX_FMT_RAW_CSI2_10:	descr = "10-bit Raw, CSI-2 Packed"; break;
 	case V4L2_PIX_FMT_RAW_CSI2_12:	descr = "12-bit Raw, CSI-2 Packed"; break;
 	case V4L2_PIX_FMT_RAW_CSI2_14:	descr = "14-bit Raw, CSI-2 Packed"; break;
+	case V4L2_PIX_FMT_RAW_10:	descr = "10-bit Raw"; break;
+	case V4L2_PIX_FMT_RAW_12:	descr = "12-bit Raw"; break;
+	case V4L2_PIX_FMT_RAW_14:	descr = "14-bit Raw"; break;
 	case V4L2_PIX_FMT_RAW_CRU20:	descr = "14-bit Raw CRU Packed"; break;
 	case V4L2_PIX_FMT_SN9C20X_I420:	descr = "GSPCA SN9C20X I420"; break;
 	case V4L2_PIX_FMT_SPCA501:	descr = "GSPCA SPCA501"; break;
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 69547497df82..39fc5544bf44 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -750,6 +750,9 @@ struct v4l2_pix_format {
 #define V4L2_PIX_FMT_RAW_CSI2_10 v4l2_fourcc('R', 'A', 'C', 'A')
 #define V4L2_PIX_FMT_RAW_CSI2_12 v4l2_fourcc('R', 'A', 'C', 'C')
 #define V4L2_PIX_FMT_RAW_CSI2_14 v4l2_fourcc('R', 'A', 'C', 'E')
+#define V4L2_PIX_FMT_RAW_10 v4l2_fourcc('R', 'A', 'W', 'A')
+#define V4L2_PIX_FMT_RAW_12 v4l2_fourcc('R', 'A', 'W', 'C')
+#define V4L2_PIX_FMT_RAW_14 v4l2_fourcc('R', 'A', 'W', 'E')
 
 /* HSV formats */
 #define V4L2_PIX_FMT_HSV24 v4l2_fourcc('H', 'S', 'V', '3')
-- 
2.47.3

