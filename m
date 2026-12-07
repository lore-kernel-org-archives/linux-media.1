Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647599;
	b=a3rIK8zNy3kBytWLMIFBFrA+sGWDQaYxkYoeUNh+EGOpi9QA5KdVFv2vN5GNaIbPUfOS
	 /h0a6eAgaJIPEnSUQAm94xs1kDcp89n0CV/w87pkasjk9K9iklwMueBFKZtaE6HNfyl7p
	 fztxAIpZfDGjVdEU0HYaOgrIHvqzbwCKKXpC104+Wq9nvBzKmqgzYG5nF3mFZKUyCb5w8
	 fRIEk6Es8H9Gw+m/8SQNtcRn74idY0eDnLuwvUEa7nWMfWr7RAdsejTNYAkn8kyxqYV7m
	 rPlWjUdAouXHrChpFL26bDvYDwDPs4eCrr0m5sS1igDNvwNUNQgDSYpe45nDznsmXig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647599;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Fdd8rTYAXPnPQWLDqMzSJwQfd+7mLVegZnH1sjDnNqU=;
	b=SKvXkawGWMjfeNI39TmJqa9/tmQDhYrpzA4um3qn21DthDNo43RmZQBWL1cu79bVEeuy
	 JlvSnHeDpTH264jzPB6p1LZcI9FhlBziYNoOFsS0nP1k61aQyRJTe4USHbotXCDFO3PS5
	 OpIyjNUTFjqznwXAXVBkAfaG+c/sWqLYyQ3xV9fsnirTFGUJtJaTRJgP8bT++f2NW6GJT
	 vxUAxSwRAxsJayk0lQQ65hcvq0UZQNTJMH19gP/yDpDg8VrMCczadOY55AL2tv0V8T3iE
	 0lQeBNgQ8Um6kRCq06y4ohJXrT5nvoZ2t2a/Xcc/orYM8PuZUWqe2M9VwHjtCEkFh2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FAMX1sKW;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39B5D606A6B5
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39B5D606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FAMX1sKW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647599; x=1828183599;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=Fdd8rTYAXPnPQWLDqMzSJwQfd+7mLVegZnH1sjDnNqU=;
  b=FAMX1sKW9Hn3I2MvViPepYDkfGHlzLofE2SyWjP/wIC64x2fvXg6XnBf
   AVSYmEsDwofOYB5ktSi6yvnlyvMmF7wqmScRNczqpQCea5d5W2UJR2gV2
   i2JDhgR0nStLN4Jhvt9e7VWMhvFjHaSMYHWclSVXVkyTkApNmP3Npsjvp
   9qigMghRigazZaCGdWdJDO/gpdqscb/ZLXk1mu5E1vQ56ar1+2tURgCWw
   vTm9MnsMByVlMFuBoLjqWN6a3uEFMnl7pG0dSy5RtNt9fk8KOXuZNSXpy
   lcCKtRldV/xnXNQP8S/hQPoYJ1pXMu3PdRJfXXyGQ+sDQ2VpiBnycn+Us
   Q==;
X-CSE-ConnectionGUID: M3L4wOL8Q3q263Ux7FrtXg==
X-CSE-MsgGUID: Wa60uWilSQW/U3ZkjAmgHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659122"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659122"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:35 -0800
X-CSE-ConnectionGUID: OJ/AGpBgTYWXlptZCzxUjg==
X-CSE-MsgGUID: YEQCawBpT5qBCwlxKJ/D6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495411"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id CC4541229A3;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HFF-1Qz5;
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
Subject: [PATCH v14 06/67] media: v4l: Remove generic metadata format definitions higher than 16 bpp
Date: Mon,  7 Dec 2026 14:45:05 +0200
Message-ID: <20261207124606.304453-7-sakari.ailus@linux.intel.com>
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

We do not have any devices using these formats yet so postpone adding them
for now. The formats weren't exposed to userspace so this does not affect
the UAPI.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 .../media/v4l/metafmt-generic.rst             | 175 +-----------------
 .../media/pci/intel/ipu6/ipu6-isys-video.c    |   2 -
 drivers/media/v4l2-core/v4l2-ioctl.c          |   6 -
 include/uapi/linux/videodev2.h                |   3 -
 4 files changed, 1 insertion(+), 185 deletions(-)

diff --git a/Documentation/userspace-api/media/v4l/metafmt-generic.rst b/Documentation/userspace-api/media/v4l/metafmt-generic.rst
index 23f69e1a1afa..e9a7b1cca6a8 100644
--- a/Documentation/userspace-api/media/v4l/metafmt-generic.rst
+++ b/Documentation/userspace-api/media/v4l/metafmt-generic.rst
@@ -2,7 +2,7 @@
 .. c:namespace:: V4L
 
 ********************************************************************************************************************************************************************************************************************************************************************************
-V4L2_META_FMT_GENERIC_8 ('MET8'), V4L2_META_FMT_GENERIC_CSI2_10 ('MC1A'), V4L2_META_FMT_GENERIC_CSI2_12 ('MC1C'), V4L2_META_FMT_GENERIC_CSI2_14 ('MC1E'), V4L2_META_FMT_GENERIC_CSI2_16 ('MC1G'), V4L2_META_FMT_GENERIC_CSI2_20 ('MC1K'), V4L2_META_FMT_GENERIC_CSI2_24 ('MC1O')
+V4L2_META_FMT_GENERIC_8 ('MET8'), V4L2_META_FMT_GENERIC_CSI2_10 ('MC1A'), V4L2_META_FMT_GENERIC_CSI2_12 ('MC1C'), V4L2_META_FMT_GENERIC_CSI2_14 ('MC1E')
 ********************************************************************************************************************************************************************************************************************************************************************************
 
 
@@ -23,10 +23,6 @@ V4L2_META_FMT_GENERIC_8
 The V4L2_META_FMT_GENERIC_8 format is a plain 8-bit metadata format. This format
 is used on CSI-2 for 8 bits per :term:`Data Unit`.
 
-Additionally it is used for 16 bits per Data Unit when two bytes of metadata are
-packed into one 16-bit Data Unit. Otherwise the 16 bits per pixel dataformat is
-:ref:`V4L2_META_FMT_GENERIC_CSI2_16 <v4l2-meta-fmt-generic-csi2-16>`.
-
 **Byte Order Of V4L2_META_FMT_GENERIC_8.**
 Each cell is one byte. "M" denotes a byte of metadata.
 
@@ -62,11 +58,6 @@ as-is.
 The packing of the data follows the MIPI CSI-2 specification and the padding of
 the data is defined in the MIPI CCS specification.
 
-This format is also used in conjunction with 20 bits per :term:`Data Unit`
-formats that pack two bytes of metadata into one Data Unit. Otherwise the
-20 bits per pixel dataformat is :ref:`V4L2_META_FMT_GENERIC_CSI2_20
-<v4l2-meta-fmt-generic-csi2-20>`.
-
 This format is little endian.
 
 **Byte Order Of V4L2_META_FMT_GENERIC_CSI2_10.**
@@ -106,11 +97,6 @@ as-is.
 The packing of the data follows the MIPI CSI-2 specification and the padding of
 the data is defined in the MIPI CCS specification.
 
-This format is also used in conjunction with 24 bits per :term:`Data Unit`
-formats that pack two bytes of metadata into one Data Unit. Otherwise the
-24 bits per pixel dataformat is :ref:`V4L2_META_FMT_GENERIC_CSI2_24
-<v4l2-meta-fmt-generic-csi2-24>`.
-
 This format is little endian.
 
 **Byte Order Of V4L2_META_FMT_GENERIC_CSI2_12.**
@@ -180,162 +166,3 @@ Each cell is one byte. "M" denotes a byte of metadata and "x" a byte of padding.
       - x
       - x
       - x
-
-.. _v4l2-meta-fmt-generic-csi2-16:
-
-V4L2_META_FMT_GENERIC_CSI2_16
------------------------------
-
-V4L2_META_FMT_GENERIC_CSI2_16 contains 8-bit generic metadata packed in 16-bit
-Data Units, with one padding byte after every byte of metadata. This format is
-typically used by CSI-2 receivers with a source that transmits
-MEDIA_BUS_FMT_META_16 and the CSI-2 receiver writes the received data to memory
-as-is.
-
-The packing of the data follows the MIPI CSI-2 specification and the padding of
-the data is defined in the MIPI CCS specification.
-
-Some devices support more efficient packing of metadata in conjunction with
-16-bit image data. In that case the dataformat is
-:ref:`V4L2_META_FMT_GENERIC_8 <v4l2-meta-fmt-generic-8>`.
-
-This format is little endian.
-
-**Byte Order Of V4L2_META_FMT_GENERIC_CSI2_16.**
-Each cell is one byte. "M" denotes a byte of metadata and "x" a byte of padding.
-
-.. tabularcolumns:: |p{2.4cm}|p{1.2cm}|p{.8cm}|p{1.2cm}|p{.8cm}|p{1.2cm}|p{.8cm}|p{1.2cm}|p{.8cm}|
-
-.. flat-table:: Sample 4x2 Metadata Frame
-    :header-rows:  0
-    :stub-columns: 0
-    :widths: 12 8 8 8 8 8 8 8 8
-
-    * - start + 0:
-      - M\ :sub:`00`
-      - x
-      - M\ :sub:`10`
-      - x
-      - M\ :sub:`20`
-      - x
-      - M\ :sub:`30`
-      - x
-    * - start + 8:
-      - M\ :sub:`01`
-      - x
-      - M\ :sub:`11`
-      - x
-      - M\ :sub:`21`
-      - x
-      - M\ :sub:`31`
-      - x
-
-.. _v4l2-meta-fmt-generic-csi2-20:
-
-V4L2_META_FMT_GENERIC_CSI2_20
------------------------------
-
-V4L2_META_FMT_GENERIC_CSI2_20 contains 8-bit generic metadata packed in 20-bit
-Data Units, with alternating one or two padding bytes after every byte of
-metadata. This format is typically used by CSI-2 receivers with a source that
-transmits MEDIA_BUS_FMT_META_20 and the CSI-2 receiver writes the received data
-to memory as-is.
-
-The packing of the data follows the MIPI CSI-2 specification and the padding of
-the data is defined in the MIPI CCS specification.
-
-Some devices support more efficient packing of metadata in conjunction with
-16-bit image data. In that case the dataformat is
-:ref:`V4L2_META_FMT_GENERIC_CSI2_10 <v4l2-meta-fmt-generic-csi2-10>`.
-
-This format is little endian.
-
-**Byte Order Of V4L2_META_FMT_GENERIC_CSI2_20.**
-Each cell is one byte. "M" denotes a byte of metadata and "x" a byte of padding.
-
-.. tabularcolumns:: |p{2.4cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.8cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.2cm}|p{1.8cm}
-
-.. flat-table:: Sample 4x2 Metadata Frame
-    :header-rows:  0
-    :stub-columns: 0
-    :widths: 12 8 8 8 8 8 8 8 8 8 8
-
-    * - start + 0:
-      - M\ :sub:`00`
-      - x
-      - M\ :sub:`10`
-      - x
-      - x
-      - M\ :sub:`20`
-      - x
-      - M\ :sub:`30`
-      - x
-      - x
-    * - start + 10:
-      - M\ :sub:`01`
-      - x
-      - M\ :sub:`11`
-      - x
-      - x
-      - M\ :sub:`21`
-      - x
-      - M\ :sub:`31`
-      - x
-      - x
-
-.. _v4l2-meta-fmt-generic-csi2-24:
-
-V4L2_META_FMT_GENERIC_CSI2_24
------------------------------
-
-V4L2_META_FMT_GENERIC_CSI2_24 contains 8-bit generic metadata packed in 24-bit
-Data Units, with two padding bytes after every byte of metadata. This format is
-typically used by CSI-2 receivers with a source that transmits
-MEDIA_BUS_FMT_META_24 and the CSI-2 receiver writes the received data to memory
-as-is.
-
-The packing of the data follows the MIPI CSI-2 specification and the padding of
-the data is defined in the MIPI CCS specification.
-
-Some devices support more efficient packing of metadata in conjunction with
-16-bit image data. In that case the dataformat is
-:ref:`V4L2_META_FMT_GENERIC_CSI2_12 <v4l2-meta-fmt-generic-csi2-12>`.
-
-This format is little endian.
-
-**Byte Order Of V4L2_META_FMT_GENERIC_CSI2_24.**
-Each cell is one byte. "M" denotes a byte of metadata and "x" a byte of padding.
-
-.. tabularcolumns:: |p{2.4cm}|p{1.2cm}|p{.8cm}|p{.8cm}|p{1.2cm}|p{.8cm}|p{.8cm}|p{1.2cm}|p{.8cm}|p{.8cm}|p{1.2cm}|p{.8cm}|p{.8cm}|
-
-.. flat-table:: Sample 4x2 Metadata Frame
-    :header-rows:  0
-    :stub-columns: 0
-    :widths: 12 8 8 8 8 8 8 8 8 8 8 8 8
-
-    * - start + 0:
-      - M\ :sub:`00`
-      - x
-      - x
-      - M\ :sub:`10`
-      - x
-      - x
-      - M\ :sub:`20`
-      - x
-      - x
-      - M\ :sub:`30`
-      - x
-      - x
-    * - start + 12:
-      - M\ :sub:`01`
-      - x
-      - x
-      - M\ :sub:`11`
-      - x
-      - x
-      - M\ :sub:`21`
-      - x
-      - x
-      - M\ :sub:`31`
-      - x
-      - x
diff --git a/drivers/media/pci/intel/ipu6/ipu6-isys-video.c b/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
index 655728e16500..4c16f739c5a4 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-isys-video.c
@@ -105,8 +105,6 @@ const struct ipu6_isys_pixelformat ipu6_isys_pfmts[] = {
 	  IPU6_FW_ISYS_FRAME_FORMAT_RAW10, true },
 	{ V4L2_META_FMT_GENERIC_CSI2_12, 12, 12, MEDIA_BUS_FMT_META_12,
 	  IPU6_FW_ISYS_FRAME_FORMAT_RAW12, true },
-	{ V4L2_META_FMT_GENERIC_CSI2_16, 16, 16, MEDIA_BUS_FMT_META_16,
-	  IPU6_FW_ISYS_FRAME_FORMAT_RAW16, true },
 };
 
 const struct ipu6_isys_pixelformat *
diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 3cc0e57b5744..f8fafcc01923 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1491,9 +1491,6 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 	case V4L2_META_FMT_GENERIC_CSI2_10:	descr = "8-bit Generic Meta, 10b CSI-2"; break;
 	case V4L2_META_FMT_GENERIC_CSI2_12:	descr = "8-bit Generic Meta, 12b CSI-2"; break;
 	case V4L2_META_FMT_GENERIC_CSI2_14:	descr = "8-bit Generic Meta, 14b CSI-2"; break;
-	case V4L2_META_FMT_GENERIC_CSI2_16:	descr = "8-bit Generic Meta, 16b CSI-2"; break;
-	case V4L2_META_FMT_GENERIC_CSI2_20:	descr = "8-bit Generic Meta, 20b CSI-2"; break;
-	case V4L2_META_FMT_GENERIC_CSI2_24:	descr = "8-bit Generic Meta, 24b CSI-2"; break;
 
 	default:
 		/* Compressed formats */
@@ -1581,9 +1578,6 @@ static void v4l_fill_fmtdesc(struct v4l2_fmtdesc *fmt)
 		case V4L2_META_FMT_GENERIC_CSI2_10:
 		case V4L2_META_FMT_GENERIC_CSI2_12:
 		case V4L2_META_FMT_GENERIC_CSI2_14:
-		case V4L2_META_FMT_GENERIC_CSI2_16:
-		case V4L2_META_FMT_GENERIC_CSI2_20:
-		case V4L2_META_FMT_GENERIC_CSI2_24:
 			fmt->flags |= V4L2_FMT_FLAG_META_LINE_BASED;
 			break;
 		default:
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index c9aa21e1a870..0f0f19364ec1 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -908,9 +908,6 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_GENERIC_CSI2_10	v4l2_fourcc('M', 'C', '1', 'A') /* 10-bit CSI-2 packed 8-bit metadata */
 #define V4L2_META_FMT_GENERIC_CSI2_12	v4l2_fourcc('M', 'C', '1', 'C') /* 12-bit CSI-2 packed 8-bit metadata */
 #define V4L2_META_FMT_GENERIC_CSI2_14	v4l2_fourcc('M', 'C', '1', 'E') /* 14-bit CSI-2 packed 8-bit metadata */
-#define V4L2_META_FMT_GENERIC_CSI2_16	v4l2_fourcc('M', 'C', '1', 'G') /* 16-bit CSI-2 packed 8-bit metadata */
-#define V4L2_META_FMT_GENERIC_CSI2_20	v4l2_fourcc('M', 'C', '1', 'K') /* 20-bit CSI-2 packed 8-bit metadata */
-#define V4L2_META_FMT_GENERIC_CSI2_24	v4l2_fourcc('M', 'C', '1', 'O') /* 24-bit CSI-2 packed 8-bit metadata */
 #endif
 
 /* priv field value to indicates that subsequent fields are valid. */
-- 
2.47.3

