Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647598;
	b=Pf/NehkBjngFO/7KMHIo0b3j3Bei6+e04PHHFMcAJ40dyCSS2cpr/lDUbbHhSkJisJWy
	 c6lGRqwlaFRrJF8F6CFDrcCjUvJA88MVdAOHbY52e1vqgalpBGYFbL2ZEWJdoNt2+T456
	 SokMx/fWag3IGZAL1FbfCyI8hpzNibFFRicW+xkNtjO1XkWIc6MrZU4AH6UembhHRwDdM
	 fKTpOyhoq1q2wrTTCb+TSIb+GmDEMq3R2KtNa5PSANwKr624hJUz6zvGYOvL2CQwQc0p0
	 MxjBBMjnNjJyRV7QN/k3tpdglBJYx6UmWsHB72g0TQroITfMHcaj003/VeveKrhYi7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647598;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=E3e6o8+3VNqO50C7Gj+6TVGDkEvqg1INOXdmM854Vl4=;
	b=46Igwz0ApcQmXxOYGFmgWIqGxo1U0hhy5dA4VCSpKMZcFgLfd5HbcNX+G6DYeyQJN8bU
	 e6/sy5+ptB3aaxYSKEMc4Atq7Z5E/gldOPBAO9RupGgDdzpptwl/x78aQKevDcUwHDKKO
	 e+d2fSmXYhdkt0fsj2iF/Zn3XSVlSN5Y3misqa8QOujVSLx6kVVjYE1S5Ef4LTpNaJv0n
	 U2C9nAjoBt/nwRjYpp4wscP3JOQxrgn+iAqF452kdnHPIiIWhB66VzMZ9B13EYf6yQOfQ
	 Mb0eLgwHvZmetkqRNHuuJJJjP9zUI9LAW1SPhTr73TxNRRJ0fCtT2kc9BI4vSoZe1vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z4F9W4dH;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1407D606A69C
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1407D606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z4F9W4dH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647598; x=1828183598;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=E3e6o8+3VNqO50C7Gj+6TVGDkEvqg1INOXdmM854Vl4=;
  b=Z4F9W4dHeRyIMa8BRyHYiLHdtFWU+E+w+ZDul+KY2w4effwGI9ucTnoA
   jJieVv00nBUe+wJTSDPu+dWPSppYH2KSZmeJIxVYKa3pqs5ZVJ0giUHyJ
   J30YOx2pCmnKEBxAZ8PsMPLk2n2dmBNR7RWH0mSZEZ4ii9P3ToGFtp/F+
   6bM//p72ELLupahujGYk83bxPzPGKaPVCvcG2bue7otHEgf7DAudOA/JD
   gT8lQA/zgoHbg0VLngyrXXh/4ErKnWQ4ymEeE/xHVFGsMRJXCU15/Zk9O
   e+UQJy0OfK7odZtZD4EIdtjhgILwtF8cMNWYL6S+Ooq+DcKLGCHbSAvEf
   Q==;
X-CSE-ConnectionGUID: dQYnTZGbQHC2hDVq1B8xAg==
X-CSE-MsgGUID: /4x97tBfRjOl8CRWNAHTyw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659053"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659053"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:34 -0800
X-CSE-ConnectionGUID: K/RTuoD9SriAKv02fULTKQ==
X-CSE-MsgGUID: 5tR0i9bdRqKESZOa8SWFIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495397"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id D13821229B4;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HFN-1ZiY;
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
Subject: [PATCH v14 08/67] Revert "media: uapi: v4l: Don't expose generic metadata formats to userspace"
Date: Mon,  7 Dec 2026 14:45:07 +0200
Message-ID: <20261207124606.304453-9-sakari.ailus@linux.intel.com>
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

This reverts commit d69c8429ea80af02e89e5b3eecb78e417ad049c8.

Now that the API has stabilised, make the generic metadata formats visible
for the userspace again.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
---
 include/uapi/linux/videodev2.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/include/uapi/linux/videodev2.h b/include/uapi/linux/videodev2.h
index b52dfe349052..69547497df82 100644
--- a/include/uapi/linux/videodev2.h
+++ b/include/uapi/linux/videodev2.h
@@ -899,7 +899,6 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_RPPX1_PARAMS	v4l2_fourcc('D', 'R', '1', 'P') /* Dreamchip RPP-X1 Parameters */
 #define V4L2_META_FMT_RPPX1_STATS	v4l2_fourcc('D', 'R', '1', 'S') /* Dreamchip RPP-X1 Statistics */
 
-#ifdef __KERNEL__
 /*
  * Line-based metadata formats. Remember to update v4l_fill_fmtdesc() when
  * adding new ones!
@@ -908,7 +907,6 @@ struct v4l2_pix_format {
 #define V4L2_META_FMT_GENERIC_CSI2_10	v4l2_fourcc('M', 'E', 'C', 'A') /* 10-bit CSI-2 packed 8-bit metadata */
 #define V4L2_META_FMT_GENERIC_CSI2_12	v4l2_fourcc('M', 'E', 'C', 'C') /* 12-bit CSI-2 packed 8-bit metadata */
 #define V4L2_META_FMT_GENERIC_CSI2_14	v4l2_fourcc('M', 'E', 'C', 'E') /* 14-bit CSI-2 packed 8-bit metadata */
-#endif
 
 /* priv field value to indicates that subsequent fields are valid. */
 #define V4L2_PIX_FMT_PRIV_MAGIC		0xfeedcafe
-- 
2.47.3

