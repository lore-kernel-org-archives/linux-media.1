Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647595;
	b=bu7b/OEhleKYIc+uL8Cwfi7ttB+65AvAouVu6AYvMeWubUygGfrFgTBNzHji0g30XQxg
	 2yr1E8xT56H739I/aglnrlFqIBWNHucKeo44L5PLu7+IKZFKex6U8jdUIsis5SvrzKlR7
	 BISDAP6CDH13kEJODpWFvfhLv6XNkGZ2JXmM3tO6zTQ61PorzA+ERFJSVeO44PrUQBG9V
	 sJGOFtQn68alNwWiSz2mw/Qq9BBLme25cXWHjsGhajuLm6Xb8D6pGEq8K7byFXgT0Ze1O
	 gONHSity6h3XCGE2zsXENc0x76gjaelXOaeLLgSihQm68k3H+Em/Q0kRHSj48vO5LNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647595;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=We2EsoMw6tGK7TUw5u5m8UKt59AUKg8FzI2Jb7dL+vI=;
	b=bCVBff/QOgTafGpk1+3gk0OSevmL/wAFN4fZ56vppz0AXKWNn3GRoMHMRPnDx3KI60LS
	 ZZOx+wr32VxLf649/ld4BmrIq6yS504i9xruNj2tcvOa4iv1lX1OkWpjW+Ou8mHCgiINk
	 xxv0hIwAJV+1E4YVjb8BnElN2cKILBDsi4g7tji+LE3w1Ib8irzw1MnZ+LADnjptwGPJ1
	 YCsbV1zDRQ5TFYAgphWVWAFH0BEx1jdboHZZbQWUot8eUflRNOfID8QIVR9YknsXk+y5n
	 sC1KZDlty5E439AamHCzAUub2HE/4nClIPTiVHI/vNd/Bn+CB211ttxefmOE6chNBYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flz2qRDY;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E2B8606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E2B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=flz2qRDY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647594; x=1828183594;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=We2EsoMw6tGK7TUw5u5m8UKt59AUKg8FzI2Jb7dL+vI=;
  b=flz2qRDYh4X56NjpHziDbJOfTdYQuzeh/h4f0hff0k8S2tIyUzuyo0CG
   GlbO6EoRjhV3O64kcW6ZcBuOww9f45uOXsPhfFrN/Eq9+sRyiHLIc6vRl
   3m13ByB6jBLadly/HPayRJwk7SCrpVaK1GBbXq74YHQqdl42KxRg8prOF
   eLFag0DKVTcJ28LYAoIA3W0R/wXH1hfSq8FyOjTQpVP3M+C9cZAzRtgLQ
   nPsqMylJVoF8dNpYuAkdarTZkHcZ1EC0/etUrksKHn0XseRwyWQ9DEY19
   XCdPMPNRKZMZcUDQ2h1dnKXavbHuPhN0hQs5fLahWXF0JRZahdbhx1pEl
   Q==;
X-CSE-ConnectionGUID: kkGlPxcTR762U82een51Ow==
X-CSE-MsgGUID: G+G389aVSbabdbSdXFN+ow==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5658943"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5658943"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:33 -0800
X-CSE-ConnectionGUID: i7h/PLZMT9K38D18FBmDjw==
X-CSE-MsgGUID: oBD+q+R2QiqF++5X2LC7Fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495374"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:27 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id B7BB3121B40;
	Mon, 07 Dec 2026 14:46:17 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HEv-13v1;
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
Subject: [PATCH v14 01/67] media: uapi: Bump the STREAMS bit a little
Date: Mon,  7 Dec 2026 14:45:00 +0200
Message-ID: <20261207124606.304453-2-sakari.ailus@linux.intel.com>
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

Bump the V4L2_SUBDEV_CAP_STREAMS by one bit up, in order to avoid
confusing libcamera with streams that has moved forward from the original
libcamera implementation. The bit can presumably be taken into use but
only after the other free bits.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Reviewed-by: Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>
---
 include/uapi/linux/v4l2-subdev.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/v4l2-subdev.h b/include/uapi/linux/v4l2-subdev.h
index 2347e266cf75..6160c3e21436 100644
--- a/include/uapi/linux/v4l2-subdev.h
+++ b/include/uapi/linux/v4l2-subdev.h
@@ -196,8 +196,11 @@ struct v4l2_subdev_capability {
 /* The v4l2 sub-device video device node is registered in read-only mode. */
 #define V4L2_SUBDEV_CAP_RO_SUBDEV		0x00000001
 
+/* Reserved, old STREAMS bit libcamera used before API stabilisation. */
+/* #define V4L2_SUBDEV_CAP_STREAMS_PRELIMINARY	0x00000002 */
+
 /* The v4l2 sub-device supports routing and multiplexed streams. */
-#define V4L2_SUBDEV_CAP_STREAMS			0x00000002
+#define V4L2_SUBDEV_CAP_STREAMS			0x00000004
 
 /*
  * Is the route active? An active route will start when streaming is enabled
-- 
2.47.3

