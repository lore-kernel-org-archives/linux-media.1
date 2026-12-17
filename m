Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543712;
	b=0o54gLQy8vOf7846IcwyBlBe1jXHiIs8zDE0g+FFoc/B18cIDgIyJgyHmTSneAGmOMxc
	 ay8DnrOlfNe4Zpue1w5tm+LRW9LzyuYPoGEUrH346mSn4LGXuyFNSaJcUbotyrB+j1x+S
	 BAMIZmNmIyQ9G8SfU3I8ecyoN6HqVmKh2+2dgsTT/1EGZHENStk2O4sE/jwg5ybIO1u+S
	 Fdy+tJC4hppT0rczkeoeihl0KDvzToDNWAknc6eR5gmrBXR7u5Dw0WPmU2PGME5ESxIl5
	 jw43n4Mr//XYnQ2hG7RYFIFf0Gm/Z+5w3Dav78qVur+Q/OjhyWsUJgEigOsNVL7VRDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543712;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=UzuIeshvITP9bQYxFHijVInHHnkEnvrQUHfKWXz56UU=;
	b=Yt9kWResK3Nm96cxOFxM1AFzzbcQDIz363jw0THmElg21jrLw3LRKPzxO2/XLo1E6jxC
	 AAozLfb17MqFqMVqwoKemVXPdSuXTf3Gj1hdunPsWKsOl4p+PFHqWj3l7x2jMS7qP105k
	 bYZF7F+MHoWnkVX1p6610onJohxy7oVKEwru5Bb8vgIgVQBj9fNOsaI04nYFn890xMdfX
	 qfa7Gs/94e/LFcPCrwuyL28cRpT3E6EKKssnAE1JdF8/ojOiMFb6CbtgtCsSpVfwKFRBn
	 Ug1fFebuDUyt+QGK+K9g538TkfS5HM2g1V9+4O/WlZtnt7ytoMTze0JqIIhW1Y74fuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DeaUwvHG;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F016A606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F016A606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=DeaUwvHG
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 2A0AC1F36;
	Thu, 17 Dec 2026 22:38:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543534;
	bh=cQIDiLlBuP9IPKBTGZW3YKAe8QMDOVqHUw67AlG3Yd4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=DeaUwvHGu0VBf8S4rtfnpr0k3zycpUaLGQuYLNHbzv7z1LDlNl82mM6OzQhnJqcWA
	 IAuywSVn9v9YYbdSHnSQcRe22q+OFfV9f69hapluJz7BtUk7GGdi1ATMovvqdCB5CX
	 PR9spHLxba/HHJ2a5VE9xNeSXr6xcnuRrY2I5VP4=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:32 +0000
Subject: [PATCH v2 08/16] media: rkisp1: Switch to calling
 .enable/disable_streams() in CSI subdev
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-8-bcabd822c335@ideasonboard.com>
References: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
In-Reply-To: <20261217-rkisp1-suspend-and-resume-v2-0-bcabd822c335@ideasonboard.com>
To: Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Dafna Hirschfeld <dafna@fastmail.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Daniel Scally <dan.scally@ideasonboard.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=3079;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=cQIDiLlBuP9IPKBTGZW3YKAe8QMDOVqHUw67AlG3Yd4=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcRxkfSBWxIO2BdYCV1AuSusrzXje8KPsxyX
 wsVb3R5yXGJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEQAKCRDISVd6bEV1
 MrelD/9v26dpU/uQb+RPQgXlbIsVb49DwnGbtWScpJo6tPm3+vE7xGifc5qz2iE3D2WsWF6R8bQ
 Wpj9VdchIyeGeDXjpE9mEVYWXwyQaYqpePuKcwItJ25eYS+D5sDeKtlUmkfo8nT4/RUPIoKgRQr
 rNNqcKYi7s9TkLeyRWkCkoprrR7XxB+DF3+c6YBXtKbQ1Kv4BNnPMKMkgiugSfY6D9zCBjQ9Vsf
 IyJWK/JJdLc8F181AMhULr6hMu8f2LYqVvCv2hMM+e9Sq6/P6IOfzS3MErstZ0SZkgq0BmivaEB
 ro9X+0hzQhYKMx40cy8v4zDkqUjeaYDtWzwYh77pVVGpl2rhpML9gsgRKiZ7TeW5Lp5tOzE0FZm
 Lme4ICVeOZuprUAToFHF/HJKOeTlpLr1CcHWwgDC3Mt3b6S+vwYV+8+6JzczyEXBss4DP71kPJI
 qk5nsQlUVxfisb3pqhDD0byjSdoqU0XM1ernBkWc/EMZ399lda2m64LJ29Zp5rU7eW4Hf2nIxnx
 iFD09JEVREZ15oS8uG0jj7I494EDaixOLoKzOr51YVvaRODQHySWbgOHrTEM1t6FRiherm3E/IK
 5NH2DRIYCXQH+ORPOsDKpfA5UqbwePhaKMTOPZIM8REmUZF4IxTErs2g0QVZky1kyjsRTcEcZBj
 iKD1dHzt5rQ8QRw==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Switch to calling .enable_streams() and .disable_streams() for the
downstream subdevice in the rkisp1 csi subdevice's .s_stream()
operation.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../media/platform/rockchip/rkisp1/rkisp1-common.h |  2 +-
 .../media/platform/rockchip/rkisp1/rkisp1-csi.c    | 24 +++++++++++-----------
 2 files changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
index 6a017a2077f6fdef3a3fd0998f182baa19bfc5b6..357a6bd8db7da4c881e4cba5b5f54e40fd21c38c 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
@@ -209,7 +209,7 @@ struct rkisp1_csi {
 	bool is_dphy_errctrl_disabled;
 	struct v4l2_subdev sd;
 	struct media_pad pads[RKISP1_CSI_PAD_NUM];
-	struct v4l2_subdev *source;
+	struct media_pad *source;
 };
 
 /*
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-csi.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-csi.c
index 9fa8a0407c90ec5e379a78da32315a0abf406ea4..1fd122f95f8ad0d6c34384ef647da0a3a57c811b 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-csi.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-csi.c
@@ -355,32 +355,34 @@ static int rkisp1_csi_s_stream(struct v4l2_subdev *sd, int enable)
 	struct rkisp1_sensor_async *source_asd;
 	struct v4l2_async_connection *asc;
 	struct v4l2_subdev_state *sd_state;
-	struct media_pad *source_pad;
-	struct v4l2_subdev *source;
+	struct v4l2_subdev *source_sd;
 	int ret;
 
 	if (!enable) {
-		v4l2_subdev_call(csi->source, video, s_stream, false);
+		source_sd = media_entity_to_v4l2_subdev(csi->source->entity);
+		if (!source_sd)
+			return -EPIPE;
 
+		v4l2_subdev_disable_streams(source_sd, csi->source->index, BIT(0));
 		rkisp1_csi_stop(csi);
 
 		return 0;
 	}
 
-	source_pad = media_entity_remote_source_pad_unique(&sd->entity);
-	if (IS_ERR(source_pad)) {
+	csi->source = media_entity_remote_source_pad_unique(&sd->entity);
+	if (IS_ERR(csi->source)) {
 		dev_dbg(rkisp1->dev, "Failed to get source for CSI: %pe\n",
-			source_pad);
+			csi->source);
 		return -EPIPE;
 	}
 
-	source = media_entity_to_v4l2_subdev(source_pad->entity);
-	if (!source) {
+	source_sd = media_entity_to_v4l2_subdev(csi->source->entity);
+	if (!source_sd) {
 		/* This should really not happen, so is not worth a message. */
 		return -EPIPE;
 	}
 
-	asc = v4l2_async_connection_unique(source);
+	asc = v4l2_async_connection_unique(source_sd);
 	if (!asc)
 		return -EPIPE;
 
@@ -397,14 +399,12 @@ static int rkisp1_csi_s_stream(struct v4l2_subdev *sd, int enable)
 	if (ret)
 		return ret;
 
-	ret = v4l2_subdev_call(source, video, s_stream, true);
+	ret = v4l2_subdev_enable_streams(source_sd, csi->source->index, BIT(0));
 	if (ret) {
 		rkisp1_csi_stop(csi);
 		return ret;
 	}
 
-	csi->source = source;
-
 	return 0;
 }
 

-- 
2.43.0

