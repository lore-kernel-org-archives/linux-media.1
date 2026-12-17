Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543716;
	b=MXeox6LWBVTxbC7DuJ46y3IvcR6S6lu453uvVTtEk6kv9sKF1JdmJC9dBpf0A5Cmbq1g
	 YiJ+0phbbfOYxS/xf0S/hRx9cTJFke/HBsS4QP4Z3CSteM79QJpanDXpz50r/WKktJtF5
	 h+TL9/DS1E7EJ7szVV96nPSWce9MExUbryVB9FG75Z4cRfqiuK1UxOjJojlV6YMyqS5bI
	 nCe93UxKE7ZIp+JbV4yhOM4Vz7SPiBa8Y/38CEK5nusukF60+AaCy5hZNa5GdXDuLkiTc
	 3VCm7T2TNRE6TSeehbxfga8b9S3nNlPN49Yjlj/Kk45IhuYNwomJTLvNT1rZYKMxopQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543716;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=QnES0kiNlfznh4mP+bYH7Lep1f8fLkIEmBzoAfTsVho=;
	b=jm+Sr9ZP8FynJ72OdPtJStaRtR36heAZSopT4UJG1+YkxehW6x4CGzTk9/aWpUXP8ndZ
	 ODlojjgE2i4Z6+BOEqmmOVRlKZYyykbc9EYvkU9s1BoamaH18mFyeVJxB4P5XONx8zBWs
	 t9BLYwKOVZHPqO1/InnfdFCmmv4Rcxx2TqtjsPCNjLB7RFL3/lXdb+BR2WMQ1oJqqFqc9
	 qIu8WGuaIrQ3qUGG/9McXkcT5L2//Mp0ot/zEys4LhLYjAK7rFDlT5D85rkuROHf/kAn/
	 ijiCvuLWtC5U4TIQxzUNke+K0XjReKo2UQzEkPUugDZKtq0eaqo1fwegWHghzLYuy/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cB5kI2z1;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12720606A329
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12720606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=cB5kI2z1
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 53AD152E0;
	Thu, 17 Dec 2026 22:38:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543536;
	bh=kqnLg03P8FYnz8YQtudUYNCwdToM17wD0wpg043fUEE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=cB5kI2z1qPc9F3bVu7ampCD/6/Q+UuZkNx8DZ9w4KA4b7NO0VHVpIvnhIkW5nY1tf
	 mnBLx9FbenppQLdgBmG0jCFolh++pcmDZCmDwOjZ5Jl5CpU+buT6ZpRfwG2sTF+kqT
	 CTssIMX22zgFv89IZxdd+Fs+kbleuSHvwctt2I4o=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:36 +0000
Subject: [PATCH v2 12/16] media: rkisp1: Switch ISP subdevice to
 .enable/disable_streams()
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-12-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4782;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=kqnLg03P8FYnz8YQtudUYNCwdToM17wD0wpg043fUEE=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSU/g1HqNsSxLGKNa7KPRhdtrUEGpU05P8i
 D0kAfjZ6EiJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 Mk2GD/4rhe6ocjz89dfs8UlpM/pM8pK8NI2mBEEj8SbOTFc3MDZvfRyObR8FPWk2PytdwEBKGS0
 DtlMJpg9u5qOmj7vWuiMTCsCCgiTJ5ZLcUVKzx+c1Qb9aqhhW6a4GDQivCy9ZKjbbvWObXaTEKg
 NFjTMCddOB5ZRsX+fpMUUZZQHLAa6pTicu4+DQE4BMhbBKOLztGbBW/x5dJiq/X8FpEICQLmk1m
 +hDiot3n/eDywGB5l/E5iFKAhAe2pLDTkucbO/KB+mpTrD+j/pq1c+81R05cg7hagOgYDnLeL6i
 omdsFM04xvEDQQTw2i7V8OgaRK0Eza/jM0ilca8GBCPjeTaEkSDhlvu39Mkc/QjtgooKN1Pu3LS
 zRpoih2UEAPrJwRfR9BEgTsDletRFVG/LCEr7OD/YovNV9meIBgXv8sQnCil/DS7dXDJPu1bv2k
 4Td3cpIBcVlBe0v7LdZSn5QE3p8qVBOFk9ba0mA0kRJv8coGWZYdQ+NmQgjEeIQ6TnirR+aOsil
 S8o52Fbce7WzIOxMoyNFuw5uavnd89rlYH0GakHh2ijLY3TCwQ6sUAwQCQX1RxZIcqZ6q7BLU8P
 a4uOePoPvkUElgX4II64TIqknXoyWVATj3TbTY01Vs1+kqZItw51eAJ/ItbcvCXzujQOsqht9Bg
 S77YggDENuTEUmA==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

The rkisp1 driver's ISP subdevice currently uses the legacy
.s_stream() operation. Switch to the newer .enable_streams() and
.disable_streams()

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../media/platform/rockchip/rkisp1/rkisp1-isp.c    | 72 +++++++++++-----------
 1 file changed, 36 insertions(+), 36 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c
index 95e9cdccd650b7bcf89dd6cdd42bdf8af2113ced..a480fc3547b989865406380560ed57b57e0350c1 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-isp.c
@@ -905,40 +905,22 @@ static int rkisp1_subdev_link_validate(struct media_link *link)
 	return v4l2_subdev_link_validate(link);
 }
 
-static const struct v4l2_subdev_pad_ops rkisp1_isp_pad_ops = {
-	.enum_mbus_code = rkisp1_isp_enum_mbus_code,
-	.enum_frame_size = rkisp1_isp_enum_frame_size,
-	.get_selection = rkisp1_isp_get_selection,
-	.set_selection = rkisp1_isp_set_selection,
-	.get_fmt = v4l2_subdev_get_fmt,
-	.set_fmt = rkisp1_isp_set_fmt,
-	.link_validate = v4l2_subdev_link_validate_default,
-};
-
 /* ----------------------------------------------------------------------------
  * Stream operations
  */
 
-static int rkisp1_isp_s_stream(struct v4l2_subdev *sd, int enable)
+static int rkisp1_isp_enable_streams(struct v4l2_subdev *sd,
+				     struct v4l2_subdev_state *state, u32 pad,
+				     u64 streams_mask)
 {
 	struct rkisp1_isp *isp = to_rkisp1_isp(sd);
 	struct rkisp1_device *rkisp1 = isp->rkisp1;
-	struct v4l2_subdev_state *sd_state;
 	enum v4l2_mbus_type mbus_type;
 	struct media_pad *sink_pad;
 	struct v4l2_subdev *src_sd;
 	u32 mbus_flags;
 	int ret;
 
-	if (!enable) {
-		src_sd = media_entity_to_v4l2_subdev(rkisp1->source->entity);
-		if (!src_sd)
-			return -EPIPE;
-
-		v4l2_subdev_disable_streams(src_sd, rkisp1->source->index, BIT(0));
-		rkisp1_isp_stop(isp);
-		return 0;
-	}
 
 	sink_pad = &isp->pads[RKISP1_ISP_PAD_SINK_VIDEO];
 	rkisp1->source = media_pad_remote_pad_unique(sink_pad);
@@ -974,27 +956,50 @@ static int rkisp1_isp_s_stream(struct v4l2_subdev *sd, int enable)
 	isp->frame_sequence = -1;
 	isp->frame_active = false;
 
-	sd_state = v4l2_subdev_lock_and_get_active_state(sd);
-
-	ret = rkisp1_config_cif(isp, sd_state, mbus_type, mbus_flags);
+	ret = rkisp1_config_cif(isp, state, mbus_type, mbus_flags);
 	if (ret)
-		goto out_unlock;
+		return ret;
 
-	ret = rkisp1_isp_start(isp, sd_state, rkisp1->source);
+	ret = rkisp1_isp_start(isp, state, rkisp1->source);
 	if (ret)
-		goto out_unlock;
+		return ret;
 
 	ret = v4l2_subdev_enable_streams(src_sd, rkisp1->source->index, BIT(0));
 	if (ret) {
 		rkisp1_isp_stop(isp);
-		goto out_unlock;
+		return ret;
 	}
 
-out_unlock:
-	v4l2_subdev_unlock_state(sd_state);
-	return ret;
+	return 0;
 }
 
+static int rkisp1_isp_disable_streams(struct v4l2_subdev *sd,
+				      struct v4l2_subdev_state *state, u32 pad,
+				      u64 streams_mask)
+{
+	struct rkisp1_isp *isp = to_rkisp1_isp(sd);
+	struct rkisp1_device *rkisp1 = isp->rkisp1;
+	struct v4l2_subdev *src_sd;
+
+	src_sd = media_entity_to_v4l2_subdev(rkisp1->source->entity);
+	v4l2_subdev_disable_streams(src_sd, rkisp1->source->index, BIT(0));
+	rkisp1_isp_stop(isp);
+
+	return 0;
+}
+
+static const struct v4l2_subdev_pad_ops rkisp1_isp_pad_ops = {
+	.enum_mbus_code = rkisp1_isp_enum_mbus_code,
+	.enum_frame_size = rkisp1_isp_enum_frame_size,
+	.get_selection = rkisp1_isp_get_selection,
+	.set_selection = rkisp1_isp_set_selection,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = rkisp1_isp_set_fmt,
+	.link_validate = v4l2_subdev_link_validate_default,
+	.enable_streams = rkisp1_isp_enable_streams,
+	.disable_streams = rkisp1_isp_disable_streams,
+};
+
 static int rkisp1_isp_subs_evt(struct v4l2_subdev *sd, struct v4l2_fh *fh,
 			       struct v4l2_event_subscription *sub)
 {
@@ -1012,10 +1017,6 @@ static const struct media_entity_operations rkisp1_isp_media_ops = {
 	.link_validate = rkisp1_subdev_link_validate,
 };
 
-static const struct v4l2_subdev_video_ops rkisp1_isp_video_ops = {
-	.s_stream = rkisp1_isp_s_stream,
-};
-
 static const struct v4l2_subdev_core_ops rkisp1_isp_core_ops = {
 	.subscribe_event = rkisp1_isp_subs_evt,
 	.unsubscribe_event = v4l2_event_subdev_unsubscribe,
@@ -1023,7 +1024,6 @@ static const struct v4l2_subdev_core_ops rkisp1_isp_core_ops = {
 
 static const struct v4l2_subdev_ops rkisp1_isp_ops = {
 	.core = &rkisp1_isp_core_ops,
-	.video = &rkisp1_isp_video_ops,
 	.pad = &rkisp1_isp_pad_ops,
 };
 

-- 
2.43.0

