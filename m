Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647598;
	b=fZWMpWO8Li7t5OETNqzwwq7lyACz+eogw3s5qw5StgDo2G11A2U6oDJkrbTld5j6zWit
	 nLPX4/Qxg7Lvdm/WTWSTGINR9TsM9HCqZiRgNdtLLWGLqOMicd/Y16VZ6iV0qfj8G7WTu
	 pcYFlZQXkAGlJSTIpzbEG3nD1RcvEnpwZM0DbrILOxRgThvjtA5VdHOdmWelnOhW9uxSK
	 0KOBNbxJK2xTrxyvxkivHvwTvARPh9IqiiThZXq7qwoyhWHJIXmu12xtfxFn51tBj2sE7
	 N3GL9FAb0pf99ZHYtnds2FVUVZSJQOaTWYYR3O28/EUG6G5IlYRItyen+TbLtFbISYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=F7Fv9pFPabZOORt+0nGt0k30LGBSyPsO9TXzAZxjN+4=;
	b=Lw3HpNqvanhC95oCeMXl1ANZXmXaZOCiJGJ22kGzrjQbHuc+4Hq+zIcr+YY/3K911/N9
	 IyhV8+YtdZlkdQRatCSLNDDee71wFDygcofNYmK2L2nypOuXI6x5cvB50CIhQk3A83D56
	 +LFe9tg6+Z5Yld9Zs1LcgGy6YCgmHtc4RB6cyi+Lpb+YYOYgU6vX/Gr87CqMauc0GE3lf
	 mLZDK4aj94QMdTWcgTHI5e0jPUvQ1jNwlpOwuRcn0hmZsWx06HzU8XT+A86qAy7+TDKjk
	 8kL4wa8dKetCF/cPFe2Mky9Pf+Y5kFXZbJKKakzl6Q2131WZCS1IY5ikd7XpakfRu9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=drIrUK+0;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AE0606A6A6
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87AE0606A6A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=drIrUK+0
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647598; x=1828183598;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=F7Fv9pFPabZOORt+0nGt0k30LGBSyPsO9TXzAZxjN+4=;
  b=drIrUK+02YuE/BHaVJBibnK1dAiwnXaKEiYsVkcZyjzIMjPoK4RU5D3q
   U064V/noqeXF3WGBKV8FjJwXF5LTMdJQr2scUw9r8tf+zEyRKVS2+3/TM
   wFtojsiPG2oB+Nqs4uHDYYMktz0HAkOYbrD/g/dm9/mtwIGB+p8dNRQdE
   3t2a7DA0oOFb71N9I/+9RVcwaj11FIgphcY8GNpWc/v1DtXFwCUjCgFTu
   gNOxJXBkQybXnI2GXFRJwqOFiPj2DjlDMIgX/id5ETrcZ72dfy1XxwNQL
   OdV1PTjHB/9IOgQ4mjZpf0qCy3soGnqrbGSjeHAyirFN2Fi1+Yh6/1WbC
   Q==;
X-CSE-ConnectionGUID: CKEq7Qx0SxeNJ4RDsbt3gw==
X-CSE-MsgGUID: 0IplTKRoRHKu0AhvqHcgnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659097"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659097"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:35 -0800
X-CSE-ConnectionGUID: 5rozv2ooRXGO3pK8IQuhDw==
X-CSE-MsgGUID: ribA2fmwTvyDCsLooXIKcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495405"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id CFED11229B1;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HFJ-1VkZ;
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
Subject: [PATCH v14 07/67] media: uapi: Correct generic CSI-2 metadata format 4cc
Date: Mon,  7 Dec 2026 14:45:06 +0200
Message-ID: <20261207124606.304453-8-sakari.ailus@linux.intel.com>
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

Rework the pixelformat 4cc for CSI-2 generic metadata, the 16- and 24-bit
variants are not specific to CSI-2. This can be done as no driver uses
this yet and the interface is disabled.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
---
 Documentation/userspace-api/media/v4l/metafmt-generic.rst | 2 +-
 include/uapi/linux/videodev2.h                            | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/Documentation/userspace-api/media/v4l/metafmt-generic.rst b/Documentation/userspace-api/media/v4l/metafmt-generic.rst
index e9a7b1cca6a8..22853ef1ef93 100644
--- a/Documentation/userspace-api/media/v4l/metafmt-generic.rst
+++ b/Documentation/userspace-api/media/v4l/metafmt-generic.rst
@@ -2,7 +2,7 @@
 .. c:namespace:: V4L
 
 ********************************************************************************************************************************************************************************************************************************************************************************
-V4L2_META_FMT_GENERIC_8 ('MET8'), V4L2_META_FMT_GENERIC_CSI2_10 ('MC1A'), V4L2_META_FMT_GENERIC_CSI2_12 ('MC1C'), V4L2_META_FMT_GENERIC_CSI2_14 ('MC1E')
+V4L2_META_FMT_GENERIC_8 ('MET8'), V4L2_META_FMT_GENERIC_CSI2_10 ('MECA'), V4L2_META_FMT_GENERIC_CSI2_12 ('MECC'), V4L2_META_FMT_GENERIC_CSI2_14 ('MECE')
 ********************************************************************************************************************************************************************************************************************************************************************************
 
 
diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index 0f0f19364ec1..b52dfe349052 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -905,9 +905,9 @@ struct v4l2_pix_format {
  * adding new ones!
  */
 #define V4L2_META_FMT_GENERIC_8		v4l2_fourcc('M', 'E', 'T', '8') /* Generic 8-bit metadata */
-#define V4L2_META_FMT_GENERIC_CSI2_10	v4l2_fourcc('M', 'C', '1', 'A') /* 10-bit CSI-2 packed 8-bit metadata */
-#define V4L2_META_FMT_GENERIC_CSI2_12	v4l2_fourcc('M', 'C', '1', 'C') /* 12-bit CSI-2 packed 8-bit metadata */
-#define V4L2_META_FMT_GENERIC_CSI2_14	v4l2_fourcc('M', 'C', '1', 'E') /* 14-bit CSI-2 packed 8-bit metadata */
+#define V4L2_META_FMT_GENERIC_CSI2_10	v4l2_fourcc('M', 'E', 'C', 'A') /* 10-bit CSI-2 packed 8-bit metadata */
+#define V4L2_META_FMT_GENERIC_CSI2_12	v4l2_fourcc('M', 'E', 'C', 'C') /* 12-bit CSI-2 packed 8-bit metadata */
+#define V4L2_META_FMT_GENERIC_CSI2_14	v4l2_fourcc('M', 'E', 'C', 'E') /* 14-bit CSI-2 packed 8-bit metadata */
 #endif
 
 /* priv field value to indicates that subsequent fields are valid. */
-- 
2.47.3

