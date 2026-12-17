Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543712;
	b=h1JsqAEBJx7MEoslZVfY8+ZMftr9w3FefNgBkbtFupPDoUCJhYddOn/OE4Yz6J3wXn0c
	 p2k5IgTbgEb3OZ/qNfqT5wqriPYbTbOC1jkOmw84zfpG0H+buyA3Kpj6OfYGRTyqQs1Ts
	 bRcBSF9+mE+8wQplpTbE57d7desKEcBbCnHacXpPiUszzz+LfqDmCL9nwpZAzkN0IZcBK
	 exSgPCqAVp1WDJcn+RpJBK7KyfyfzrixaQ8o2jfKR3qgXh1eG+M01ingSJQhK1gNdRI8V
	 omCn3AEFI0kuVx0QvccotKR/gQHLkGnCChdgfNVEBpkPrb42ARK77PD5sTESfNh6NUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543712;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=NmRgsFXyG8fzToKKF19jfnjLLndBg+vz3aLps0UZZtU=;
	b=LDW9DkC+fIKBMQTEn6JXEf23cG+iVoyZsrpt7FipggZUffDCDJXQYT2c44y8U+GB1lWA
	 MB3ibW1BmN1uqt4hobeEbErPCk3g1TcXftl8HOMmUGQHiQ7Lpf14aPpR0Vw44qmOlF3cK
	 DHa2lsJPmq96zI+cVlf0k9AqcD54gu+OCHZaQJXOlpGq7o9AOsSp50i2hIHqfvGB2znCo
	 y70phnRx0bHQ558St5SDkqBi2tTzTL4FF1Qa23MtLY8KkPwWrCX5HC+d1Iqhf0+vLWbKQ
	 aGHDM7Tdc+xTWzuxywK5r+U8vl71Ky0XxYzNlgRUzRx6ABP4F3gfq2E6ek8sUsKRKNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=VfTs6i7N;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C83B606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C83B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=VfTs6i7N
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id AC5872072;
	Thu, 17 Dec 2026 22:38:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543535;
	bh=XZBnUPRe8RkmF/gqwCrPIPqwoqjaDqKgBfrBUBZcZIk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=VfTs6i7NAsjLVWnDqMN1cNs6FHMuHSyu+dpDRi+jEXRYnreiA1DNTBqNgtoBBrtWi
	 TNEbeIGt6Ah42WUiWwEOZ5DY7rbemuPmSpA6LQTiPwPltwjFJxnr4WnPM1Ouhf49vM
	 mp0U5kVj1XrmcRWqL80mpUQN5zCd4ntMw0e/2d3c=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:33 +0000
Subject: [PATCH v2 09/16] media: rkisp1: Switch to calling
 .enable/disable_streams() in ISP subdev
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-9-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4129;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=XZBnUPRe8RkmF/gqwCrPIPqwoqjaDqKgBfrBUBZcZIk=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcR+vQbNgcmUh2EgYJ5o/jmXHDvAbOW74J3J
 pN5ZPgfDayJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEQAKCRDISVd6bEV1
 MvfREACs3zuRaFrk8Q5XIZlPfUbaHFIMlMxlG+6gQJGuW1OT3qUiAErhBnoa8JxOaQmkEIwgQDS
 esYpk30CNXgX7ePGFCKQ2uqjmDbrn7CiCR3VIXv7rRtkdewjlcgOUTTLJtaDGWeC4g4PzvqYNDz
 7DCeOnnKhfGy45DF8i+JJl8Ozi7CNVofMkhGAYVDQ42rSwsS2+hF9MlgGhMYqjApFS9ogkHGuF6
 Xh4FyGSQZC0WeZgA1mIkNI2I5HmInruqutb0ZCKHA2LklQOlVPgy82hw8Z2q6Eedf9OXqCjpxlC
 wAxwn/yaSGGNb4s2FtDzK9x56i2CgweTKP6grG9y4k1vt6Y6EHiZ8520Kq8RNFt5T4XwJw0RFBy
 gzENP1feVF8IfK/aKibgDqscx5cY6IGAb1V2Ob/8VSgkU3C6RqB4ESWcGQ5e6JigMLIe2PyVoe+
 MQ2xIY0ImNvurAipCSxfzpeGxDgyt0DFW/s8/5AuWcSRJD6BuilL0N0NO//ogpOZdaDjCgHDMxz
 RZVIxUae3ZzGugTGgxT4JSLed/vMf6OqkQeK8tGATS5HuqR/gUGOF2pd3S0fgrqr07kllTCaMp7
 mUBmvN6HmvBMhRkqoLx1AP+uzK8tZ08SOzhfOUJZJ8yPEQ0keY7oaXGfexY44ch0WddMr7RAOuD
 kLL/vpwHI4oV2BQ==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

Switch to calling .enable_streams() and .disable_streams() for the
downstream subdevice in the rkisp1 ISP subdevice's .s_stream()
operation.

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../media/platform/rockchip/rkisp1/rkisp1-common.h |  4 ++--
 .../media/platform/rockchip/rkisp1/rkisp1-isp.c    | 28 ++++++++++++----------
 2 files changed, 18 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
index 357a6bd8db7da4c881e4cba5b5f54e40fd21c38c..90942b22df313d83d9722cc550f01758cda9fa27 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-common.h
@@ -501,7 +501,7 @@ struct rkisp1_debug {
  * @v4l2_dev:	   v4l2_device variable
  * @media_dev:	   media_device variable
  * @notifier:	   a notifier to register on the v4l2-async API to be notified on the sensor
- * @source:        source subdev in-use, set when starting streaming
+ * @source:        source media pad in-use, set when starting streaming
  * @csi:	   internal CSI-2 receiver
  * @isp:	   ISP sub-device
  * @resizer_devs:  resizer sub-devices
@@ -526,7 +526,7 @@ struct rkisp1_device {
 	struct v4l2_device v4l2_dev;
 	struct media_device media_dev;
 	struct v4l2_async_notifier notifier;
-	struct v4l2_subdev *source;
+	struct media_pad *source;
 	struct rkisp1_csi csi;
 	struct rkisp1_isp isp;
 	struct rkisp1_resizer resizer_devs[2];
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c
index 4043a75ca3f0c5e0373b7fb01468cf2ad350de6b..95e9cdccd650b7bcf89dd6cdd42bdf8af2113ced 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c
@@ -924,40 +924,44 @@ static int rkisp1_isp_s_stream(struct v4l2_subdev *sd, int enable)
 	struct rkisp1_isp *isp = to_rkisp1_isp(sd);
 	struct rkisp1_device *rkisp1 = isp->rkisp1;
 	struct v4l2_subdev_state *sd_state;
-	struct media_pad *source_pad;
-	struct media_pad *sink_pad;
 	enum v4l2_mbus_type mbus_type;
+	struct media_pad *sink_pad;
+	struct v4l2_subdev *src_sd;
 	u32 mbus_flags;
 	int ret;
 
 	if (!enable) {
-		v4l2_subdev_call(rkisp1->source, video, s_stream, false);
+		src_sd = media_entity_to_v4l2_subdev(rkisp1->source->entity);
+		if (!src_sd)
+			return -EPIPE;
+
+		v4l2_subdev_disable_streams(src_sd, rkisp1->source->index, BIT(0));
 		rkisp1_isp_stop(isp);
 		return 0;
 	}
 
 	sink_pad = &isp->pads[RKISP1_ISP_PAD_SINK_VIDEO];
-	source_pad = media_pad_remote_pad_unique(sink_pad);
-	if (IS_ERR(source_pad)) {
+	rkisp1->source = media_pad_remote_pad_unique(sink_pad);
+	if (IS_ERR(rkisp1->source)) {
 		dev_dbg(rkisp1->dev, "Failed to get source for ISP: %pe\n",
-			source_pad);
+			rkisp1->source);
 		return -EPIPE;
 	}
 
-	rkisp1->source = media_entity_to_v4l2_subdev(source_pad->entity);
-	if (!rkisp1->source) {
+	src_sd = media_entity_to_v4l2_subdev(rkisp1->source->entity);
+	if (!src_sd) {
 		/* This should really not happen, so is not worth a message. */
 		return -EPIPE;
 	}
 
-	if (rkisp1->source == &rkisp1->csi.sd) {
+	if (src_sd == &rkisp1->csi.sd) {
 		mbus_type = V4L2_MBUS_CSI2_DPHY;
 		mbus_flags = 0;
 	} else {
 		const struct rkisp1_sensor_async *asd;
 		struct v4l2_async_connection *asc;
 
-		asc = v4l2_async_connection_unique(rkisp1->source);
+		asc = v4l2_async_connection_unique(src_sd);
 		if (!asc)
 			return -EPIPE;
 
@@ -976,11 +980,11 @@ static int rkisp1_isp_s_stream(struct v4l2_subdev *sd, int enable)
 	if (ret)
 		goto out_unlock;
 
-	ret = rkisp1_isp_start(isp, sd_state, source_pad);
+	ret = rkisp1_isp_start(isp, sd_state, rkisp1->source);
 	if (ret)
 		goto out_unlock;
 
-	ret = v4l2_subdev_call(rkisp1->source, video, s_stream, true);
+	ret = v4l2_subdev_enable_streams(src_sd, rkisp1->source->index, BIT(0));
 	if (ret) {
 		rkisp1_isp_stop(isp);
 		goto out_unlock;

-- 
2.43.0

