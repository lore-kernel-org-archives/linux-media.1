Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647610;
	b=UqNJJ3ozI8KR4KA1dGyWwWHruoEtNZIkbKseVFqiHHDRd0HgbbNPfSMG+WTzrC8kgSub
	 JQjmkFSJQgsctxf3oV1dJoPOX5L7Y4BrjUQaw2ezlko0pslpD8OrdORyh/hHy/Gg/+tHq
	 VFMLy/ZEZWbLRL/FbX7qIpU5TtG9ZUonzcHR1NuDJUMae+OqjfDNBf+GGTWElBXTT4mFw
	 8DwJpmXKnG6widYve8XzU/w1+ExZploVZlv9htTREuwUpsBW3vE0funA7cCSUNFBCC+FP
	 GYX525T8L6WeWfHL2krv4sYkkjhxaHRKX4n3JpwBf566oz8nQs/kHsF1rjfgjyhbGBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647610;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=g3rV/YBdWwYOSoGeI9JHrwKjuvbKAFjs8aqVYsdk3v0=;
	b=RHDnhXbe2jqlQzkdJybkRtgBAldfIYFroDa6YDHDlKyIeui3QZT3o4GKBLtrSTrEXmsz
	 FeWzlCO9YB9fWkmkMeYKw/Zgu0ODp8eXTlqi+8HNj+urfCdaMYTeZOdql7Fs5o44yrPRl
	 gsz0WlU9w+011SSkkKktpm22YqBe1+TMli6oa+U7K/H046FHRckNWlcZ37ljbyHPJAbM2
	 FXzN5NjQctWTAE7My2GvDS6B9pZdMlS1enZvWP8Zf5JE5JGIEIntUyr6uwHd9u5sMog2q
	 gEEbKPcj5XRwk4JR+TC5cvavWxuatXHzJ+o6mZxtfJz+7riG2kss0uij3j2Z+WtXZ1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=frXOe+4F;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8842A60A6F6B
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8842A60A6F6B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=frXOe+4F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647609; x=1828183609;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=g3rV/YBdWwYOSoGeI9JHrwKjuvbKAFjs8aqVYsdk3v0=;
  b=frXOe+4FmtH/Sc3/Mfl6A3KTVqRE6PDrSzvEzvfB8H4uU9Tzy96UE1KR
   y9X1L7/4TNdJxmrTerteqvNYjs22Pakq8d0cRnoZvccM9umkq9WDJ5kjC
   kD481vVpqPcmJqXCczqif7RehGcgmXjb1ARWjSRRaZBdyLeqy8ipQnkae
   YBRRksTqGZ1IcSHDMVvlPl8k0j3R0UK612Z/5CuSCt/c5rVJXgF/iH196
   XfbGNwEnTHRx+g0QWjNzC6XG2q45LhQmEQmaBBjEpFsZJLAXsR5ugAdp4
   MeSZe5ODe2Mc7o2/QM+dhbaz68U84BOdIFU6B22T+qZaGTL/eJOnIyH8Z
   g==;
X-CSE-ConnectionGUID: sBuYUu4fQgyXIGupa8gBnw==
X-CSE-MsgGUID: 7vvgPghJT8OzqVm73D+31A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5659370"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5659370"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:44 -0800
X-CSE-ConnectionGUID: DUC1ur0kRGqPlY7CTgXd/w==
X-CSE-MsgGUID: j9+Y/k2eQvetF9hAURf1YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14495517"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:36 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 3CB071231D5;
	Mon, 07 Dec 2026 14:46:18 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Y-00000001HGr-3BPw;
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
Subject: [PATCH v14 31/67] media: v4l2-common: Add v4l2_sensor_fll_llp_set()
Date: Mon,  7 Dec 2026 14:45:30 +0200
Message-ID: <20261207124606.304453-32-sakari.ailus@linux.intel.com>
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

Add v4l2_sensor_fll_llp_set() to facilitate driver implementation of both
blanking and line and frame length controls.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/v4l2-core/v4l2-common.c | 66 +++++++++++++++++++++++++++
 include/media/v4l2-common.h           | 28 ++++++++++++
 include/media/v4l2-mc.h               |  1 +
 3 files changed, 95 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
index 8d5020e3d5e2..402978059790 100644
--- a/drivers/media/v4l2-core/v4l2-common.c
+++ b/drivers/media/v4l2-core/v4l2-common.c
@@ -863,3 +863,69 @@ struct clk *__devm_v4l2_sensor_clk_get(struct device *dev, const char *id,
 	return clk_hw->clk;
 }
 EXPORT_SYMBOL_GPL(__devm_v4l2_sensor_clk_get);
+
+int v4l2_sensor_fll_llp_set(struct v4l2_ctrl *fll, struct v4l2_ctrl *vblank,
+			    struct v4l2_ctrl *llp, struct v4l2_ctrl *hblank,
+			    struct v4l2_ctrl *exposure,
+			    const struct v4l2_mbus_framefmt *format,
+			    struct v4l2_ctrl *src, bool *setting_ctrl,
+			    int exposure_margin)
+{
+	struct v4l2_ctrl *dest;
+	s32 val;
+	int ret;
+
+	/* Was setting the control user-initiated or were we called again? */
+	if (*setting_ctrl) {
+		*setting_ctrl = false;
+		return 0;
+	}
+
+	/* Are we being called for writing a value to a register? */
+	if (src->val == src->cur.val)
+		return 0;
+
+	switch (src->id) {
+	case V4L2_CID_FRAME_LENGTH_LINES:
+		dest = vblank;
+		val = src->val - format->height;
+		break;
+	case V4L2_CID_VBLANK:
+		dest = fll;
+		val = src->val + format->height;
+		break;
+	case V4L2_CID_LINE_LENGTH_PIXELS:
+		dest = hblank;
+		val = src->val - format->width;
+		break;
+	case V4L2_CID_HBLANK:
+		dest = llp;
+		val = src->val + format->width;
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	if (val == dest->val)
+		return 0;
+
+	*setting_ctrl = true;
+
+	ret = __v4l2_ctrl_s_ctrl(dest, val);
+	if (ret)
+		return ret;
+
+	/*
+	 * Only modify exposure range when setting fll, directly or via vblank.
+	 */
+	if (src->id != V4L2_CID_FRAME_LENGTH_LINES &&
+	    dest->id != V4L2_CID_FRAME_LENGTH_LINES)
+		return 0;
+
+	int exposure_max = fll->val - exposure_margin;
+
+	return __v4l2_ctrl_modify_range(exposure, exposure->minimum,
+					exposure_max, exposure->step,
+					exposure_max);
+}
+EXPORT_SYMBOL_GPL(v4l2_sensor_fll_llp_set);
diff --git a/include/media/v4l2-common.h b/include/media/v4l2-common.h
index 33f5713734cb..9d445785506b 100644
--- a/include/media/v4l2-common.h
+++ b/include/media/v4l2-common.h
@@ -98,7 +98,9 @@ int v4l2_ctrl_query_fill(struct v4l2_queryctrl *qctrl,
 /* ------------------------------------------------------------------------- */
 
 struct clk;
+struct v4l2_ctrl;
 struct v4l2_device;
+struct v4l2_mbus_framefmt;
 struct v4l2_subdev;
 struct v4l2_subdev_ops;
 
@@ -825,4 +827,30 @@ static inline bool v4l2_is_quant_valid(__u8 quantization)
 	       quantization == V4L2_QUANTIZATION_LIM_RANGE;
 }
 
+/**
+ * v4l2_sensor_fll_llp_set - Compatibility support for hblank and vblank
+ *			     controls
+ *
+ * @fll: Frame length in lines control
+ * @vblank: Vertical blanking control
+ * @llp: Line length in pixels control
+ * @hblank: Horizontal blanking control
+ * @exposure: Exposure control
+ * @format: Source pad format
+ * @src: The control being set -- one of the other four controls
+ * @setting_ctrl: Pointer to the sensor's setting_ctrl variable; false in
+ *		  initialisation
+ * @exposure_margin: The exposure margin of the sensor
+ *
+ * Compatibility helper for handling frame time related controls for sensor
+ * drivers that support both the Common Raw Sensor Model and the legacy
+ * interface.
+ */
+int v4l2_sensor_fll_llp_set(struct v4l2_ctrl *fll, struct v4l2_ctrl *vblank,
+			    struct v4l2_ctrl *llp, struct v4l2_ctrl *hblank,
+			    struct v4l2_ctrl *exposure,
+			    const struct v4l2_mbus_framefmt *format,
+			    struct v4l2_ctrl *src, bool *setting_ctrl,
+			    int exposure_margin);
+
 #endif /* V4L2_COMMON_H_ */
diff --git a/include/media/v4l2-mc.h b/include/media/v4l2-mc.h
index 1837c9fd78cf..63030baee819 100644
--- a/include/media/v4l2-mc.h
+++ b/include/media/v4l2-mc.h
@@ -18,6 +18,7 @@
 /* We don't need to include pci.h or usb.h here */
 struct pci_dev;
 struct usb_device;
+struct v4l2_ctrl;
 
 #ifdef CONFIG_MEDIA_CONTROLLER
 /**
-- 
2.47.3

