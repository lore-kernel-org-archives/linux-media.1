Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647577;
	b=NVHm4p8Ztmc9zZ8sC8Vg9ggf529AwJABIAPwaA1lnzz/4VuNpyFapMsK2qeThYuSYp5S
	 c+6F488UDXgfddHm7D2yS09mmMutNWLK/jcm6+cwSYLhQoWd4TbIhu0dCo2IZ1h1cnwXa
	 oZ8mvlWW0ozZOMmeJ+Wp8prF88QZ3P3hIlb8PJ920ctaiO98DUnal97efVzjNC3XElgE3
	 FCGAPJ5ob8GD4cuN5VrcOal5OAufeSVhVIumv/gF7zLSDgkBxmKHYj5NGzyaD2mPOGCLn
	 ZAagF1zr6ZwbInW/AHdO3aqTgNiWQ4+eKCA3fhcIQX8tbQwbcIQ6qspWMMn2hRX4l6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/+Afm0ZtyFuVwKvvUTL7RKEqKuC26mME2WMc6BQ387E=;
	b=jva154rhw32p272hmqrBTsku5tki0g+oKnOw+WTXX9uQO5DBtG4Uaim298SG6B85DiFt
	 3aSu2q2JK+xvHbg5YKPPa96Bus6ov7b5ggcBLdSCbrCEXdCRL13KnGpzawpqqrwpA/agN
	 EwL1frRkam+3BSnqgxlL/1J6Fe8Wt9+bxi0gN988AAV3C0CPfh83GxAX5Rxq+DVlzY+mc
	 uOu/Z+4UPKgivyD7cgDNl7Od0SubikGIEpgHzTPsyHmcHCm3UcgAorMG/LOvr8Xd3cH74
	 OfPGrTtvOG3CimptK1GsmHc9gy8s66zRKDxr2qfXdR/+Y8e1BG541KTf5S/B+ghl3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqKOrpO6;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4399F606A31D
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 12:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4399F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqKOrpO6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647576; x=1828183576;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=/+Afm0ZtyFuVwKvvUTL7RKEqKuC26mME2WMc6BQ387E=;
  b=YqKOrpO6BsOQIby8fOb5GCYF7pE8iST/uM22usQWEodmYC7rB/la8u89
   fATpbCSIMK86wVDLJCS1XYHQ9ol3ZAjPVuDCfhgYLtD6Cyi4hAb5w1+fZ
   u8qLeYtvjEWzXnjZnQFiX17VMw2rdlatdW0z0LsfnwKI4yON9tp2zEd6E
   +qz6ILViaiHGSVP8QA4zryB8I8LsNruDfuPoDWV8YrIhliBp33pn0hnVo
   TvUkI/1/azORMuwMIyurZX3rHVNDd5pYzzOPlUShrPwfaNhmg//IFJZ88
   U8wpLx+LvNsUybky6qeRpocHAvkNxvh32ajz1mpqY9AszTlOVl32cRZk4
   Q==;
X-CSE-ConnectionGUID: snq0bHy/SxSUrdX+aq0a/w==
X-CSE-MsgGUID: pAqpwJcIQOSuTq6bCPSWdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5599533"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5599533"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:15 -0800
X-CSE-ConnectionGUID: 8fT6HP0vQU2lC5C1qlzgJA==
X-CSE-MsgGUID: Lvx1m0sJRaqzQaV0/dkPSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14485540"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.228])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:46:09 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 8A2B8121B40;
	Mon, 07 Dec 2026 14:46:07 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xaY6Z-00000001HI9-0Mzo;
	Mon, 07 Dec 2026 14:46:07 +0200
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
Subject: [PATCH v14 51/67] media: ov2740: Add metadata layout control
Date: Mon,  7 Dec 2026 14:45:50 +0200
Message-ID: <20261207124606.304453-52-sakari.ailus@linux.intel.com>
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

Add the V4L2_CID_METADATA_LAYOUT control to the sub-device's control
handler, to convey the metadata layout for the sensor-generated embedded
data.

Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/i2c/ov2740.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index bb43ba63c8bb..f4269e355d5d 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -804,7 +804,7 @@ static int ov2740_init_controls(struct ov2740 *ov2740)
 	int ret;
 
 	ctrl_hdlr = &ov2740->ctrl_handler;
-	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 12);
+	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 13);
 	if (ret)
 		return ret;
 
@@ -859,6 +859,9 @@ static int ov2740_init_controls(struct ov2740 *ov2740)
 			  V4L2_CID_CFA_PATTERN_FLIP,
 			  0, V4L2_CFA_PATTERN_FLIP_BOTH,
 			  0, V4L2_CFA_PATTERN_FLIP_BOTH);
+	v4l2_ctrl_new_std(ctrl_hdlr, NULL, V4L2_CID_METADATA_LAYOUT,
+			  0, V4L2_METADATA_LAYOUT_OV2740,
+			  1, V4L2_METADATA_LAYOUT_OV2740);
 
 	ret = v4l2_fwnode_device_parse(ov2740->dev, &props);
 	if (ret) {
-- 
2.47.3

