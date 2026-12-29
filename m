Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.210
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516901;
	b=QSBJIsovTPw/ecwilLdeM8wvaHKSbRDsy6n0a0dqG/AizPE68OUqtJxleZKZdyPIRYnP
	 yamsFy7oE8x2BVbAuX4rNq4I09Tk2aSIiXNgEGdk5wBmLftqFWVvlOAPApv78zbCWF8Do
	 M3Addww3fkvY5S+gCFgWFO+A7Vs04b25aGVaoONqhL+dl3cbp0rvBoY6JVmGDQplv7ujP
	 dOXYKurR00RYD7fieVRB+Ap6uXyDH6cYVSV23V7QylDAYUmV01yAfn/Lz6bxApfKv7sF6
	 eKYAncYP36PJPE+Hn8j4E/woQYT2PvrSOcaTuq7mtEGzpt0qkh6x/2ST+D/6J9JQtcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516901;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7wncdOreSJIe/HB9Wf9z1k8mhi2ZZeaTHx2PY4ccbjw=;
	b=YdaknN7ZqfHy9WKzTsGWpgTxfwuGPYKJhe8Q7vYgU1sBPu4svvuY7AvXgE+1MT9TCGLD
	 GrIqxHeZg3St1r4S9Y/CYcqZYLHA53y4YhCul4an10mKGz7X9m7+o21zPJIaObKzAEvhh
	 LrJg/ffXegZpBIUe5AxgLxAHmAC+X4YLIcxYvfB+6BQfUVSV85kYLTLUIRV2NtudPq0Zp
	 nLh+F+hM9SwbqoR1x2rVz42LgAUbYozUuOH1Fvq45xv59wKHmElWMrMLhByUMt0RrhmE6
	 dEpHHTfgt3IAYVR2U+eP2ao6OlHQXSNNlL3xgcML1DOJE7gMPYa/b6SJo2jywg4mvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MoWl0ADt;
	arc=none smtp.remote-ip=162.62.57.210
Received: from out162-62-57-210.mail.qq.com (out162-62-57-210.mail.qq.com [162.62.57.210])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88030606A31F;
	Tue, 29 Dec 2026 04:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88030606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=MoWl0ADt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798516895; bh=7wncdOreSJIe/HB9Wf9z1k8mhi2ZZeaTHx2PY4ccbjw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MoWl0ADtvGE252KrkHrpRohc3K16NGpA/GtNbz+NYJgcZlBpy/RY5etbyow2tSAuI
	 Z6yQTmqj/McchL4AKJqAtpaBCw/7jZo7ziSNuU9a1I11B9EAKCV6MVz2FItIyw/y/J
	 rX0p0ZNtGLBrf1dVDUXG740dLcl4jLkR6y9btDyo=
Received: from GuYanjiao-PC ([120.227.56.236])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id EF589CFF; Tue, 29 Dec 2026 11:59:53 +0800
X-QQ-mid: xmsmtpt1798516876tq7gygv4r
Message-ID: <tencent_6C3B37E12AF91841903C9FAB224DFBD67809@qq.com>
X-QQ-XMAILINFO: NnYhxYSyuBnLv6Sku/ATWnfJ476Yc24tsHmpBQfAho/RvN0ANhVJ83N8WXZbct
	 SSu9CUO/6BWQr2NHeuzgHsyqAy5k5xMDXXCAvZ3hWB7JQNALYSj8eiObLrUTwKpHYIgoQv2MvCvB
	 t6fvah7KdxcbBBMgfE+HM9CSOP4Gf08XLmsV5l7olosGI+oPBnMQINBdglD3UZyTheF1r+EIudTn
	 OZdAbyilmuDwGffDjYXdruQD9hxfBDO3tPBLdidWiznVCGvzSnlNoIYp7/3gD37GRU0BYSqgyxik
	 BKcHwVifBcYsnW4eniZ970CY9rOiUW31oCHbBOAKXuMb8gtp5qYnsMEwUMG0rjjsShn5AHM71SBK
	 7f7kB58hsg5+niMSm0/DXb08m7RER8vEMIOMoNJ3q0Yj6aMJjkGRISRRuED3KD8yMJDwHR+tNWE5
	 dS1uJzElWZxvXL4CQ2JKZjzfdlf1ePvt5zCcewIovcRWtyPC3QRTmMU+x/QwhAAdn3NqmNbkw82n
	 CcwzSJgpq9BvN8lUKY40KpctxDYOjqRtI3xt+SxyUc2ZZsedVo2/0xMFzXMIThEfxntfoUro1RPq
	 5m3jwcwLJwc5FpS+XcqUe8VuCBV1dI/2nP9DgZwcxJPRIajWozyOfuMMT3P2rhMZRJd/5REuK2fZ
	 uTmz6wpYarhhXc38olqnC2iVFVsUCfkBohHSPOJfMvGMWTk03V5teQoFVsZ/0fGfwRteU/Y5UGiC
	 ajGsaeHqj0XccH4iLhoKsCGxX1X5FaAiM9vtcsyeUr9ZP7YtGpMFs+zHEKfq2MG24tnGPcDTD7cn
	 dgHTcO1aPZwTECUtvvYHpWFvO1c3eJ2IWUSqKM2JDCdCK0nnHVeYyfWyJRaTjafN1ay+Cvb55lhu
	 1NbSejyjjg0hMcgVBVKy6sUWHqBUBMqwNC1SHo13OB0jYxxmZ5rU2MkbMmWvYmMIN9i86/0WzkAo
	 j1WH5WlVW/IKwGpkr1RqCtnKrVFe438JBGXyLR6wxyoqHkxUSS4Efxt7RpHTVLT8E9v9u5MC68Yi
	 FqO+mURmf7W361Cu85iDmJFs/sIJGEO7Of0eMKleqxvBK6grhT4jD4700X+U0/r7bEx7/mLfI8Gj
	 n8gvJnryR2Syz9VWo=
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: GuXin <2980440969@qq.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	GuXin <2980440969@qq.com>
Subject: [PATCH 2/2] media: i2c: ov8856: Parse and register fwnode properties
Date: Tue, 29 Dec 2026 11:59:51 +0800
X-OQ-MSGID: <20261229035951.1587-2-2980440969@qq.com>
X-Mailer: git-send-email 2.56.0.windows.3
In-Reply-To: <20261229035951.1587-1-2980440969@qq.com>
References: <20261229035951.1587-1-2980440969@qq.com>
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

Parse device orientation and rotation properties from firmware nodes via
v4l2_fwnode_device_parse() and register the corresponding read-only V4L2
controls (V4L2_CID_CAMERA_ORIENTATION and V4L2_CID_CAMERA_SENSOR_ROTATION)
in ov8856_init_controls(). Increase the initial control handler hint
from 8 to 12 to accommodate all existing controls plus the two fwnode
properties.

This allows userspace frameworks such as libcamera to properly identify
camera location (front/back) and mounting rotation from Device Tree / ACPI.

Tested on Xiaomi Pad 5 Pro (sm8250-xiaomi-elish) with libcamera v0.7.0.

Signed-off-by: GuXin <2980440969@qq.com>
---
 drivers/media/i2c/ov8856.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 7a4c2d91f..1a101a66e 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -1887,12 +1887,13 @@ static const struct v4l2_ctrl_ops ov8856_ctrl_ops = {
 
 static int ov8856_init_controls(struct ov8856 *ov8856)
 {
+	struct v4l2_fwnode_device_properties props;
 	struct v4l2_ctrl_handler *ctrl_hdlr;
 	s64 exposure_max, h_blank;
 	int ret;
 
 	ctrl_hdlr = &ov8856->ctrl_handler;
-	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 8);
+	ret = v4l2_ctrl_handler_init(ctrl_hdlr, 12);
 	if (ret)
 		return ret;
 
@@ -1951,6 +1952,13 @@ static int ov8856_init_controls(struct ov8856 *ov8856)
 			  V4L2_CID_HFLIP, 0, 1, 1, 0);
 	v4l2_ctrl_new_std(ctrl_hdlr, &ov8856_ctrl_ops,
 			  V4L2_CID_VFLIP, 0, 1, 1, 0);
+
+	ret = v4l2_fwnode_device_parse(ov8856->dev, &props);
+	if (ret)
+		return ret;
+
+	v4l2_ctrl_new_fwnode_properties(ctrl_hdlr, &ov8856_ctrl_ops, &props);
+
 	if (ctrl_hdlr->error)
 		return ctrl_hdlr->error;
 
-- 
2.43.0

