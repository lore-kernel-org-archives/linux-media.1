Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797543714;
	b=NJvBFdty11B1ZQQDUTYkp2sOddR55QD21WcSifZAjTVLes85LrF64/Dr9a64ACqCQciv
	 5UXDlfBwQJWW1JLsHqWnxymPxmTWMczvIPdh1r4Q6FY8Vat7UllbcgZ+5Rt9jttSYLqc6
	 v7sfvI0FM3I5vzBznXtGpH5NQ8rNyegqm+VDkpoa8dTdKlE98dTkDZdSyugQ/T3Qcca1b
	 jxnrdyOWBwUjkQBj63uNFWE9CNOscpB0Od/wzj70hGCfaWfj3P7acoEjOOq9n041qI4qd
	 2WGHoLAdGxaTFVVCzbamwvgMZAkZpxaTjYrP2/6ARqQWJvRK4FBlCdOU/WQwHKu+tGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797543714;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=59sepV15AhQk2iIRARR34IjZKb44D64Sf55/13OOtG4=;
	b=yzDt0bPc3WGlFPy2sb0Cc9Vs846asPEx6fwz8aMWFk3+AqMpRZ90Zqobk/H52UoqIn0m
	 Tktb/UJXC5b/F6qyNu8c9iRDMlJWMmlgHfr3elkKrtX8QkvCGLdGL+4fqOUKZZ5iwgm8X
	 riIiu8GeLMU2LZ2lFn61WeRXdWz5wQRbkGWDhOOUG9Wv5jOJnuwn1kgVdprM8CJBkZb1X
	 vKYWGUoqyCbqeKsRXi09OUdohrLG30OohL++feOzYVbqAgKKwVs04YWc2X7uaqmJe4760
	 1PpKYstziyLijsSWQM/l9VdrdosEKiJ5wKn7Iam+KyO3UdxyrY5tthwJDNPYUnZeSCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZFJyJaut;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A182606A32E
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 21:41:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A182606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=ZFJyJaut
Received: from [127.0.1.1] (chfd-03-b2-v4wan-176392-cust229.vm15.cable.virginm.net [82.19.20.230])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id C01F1232A;
	Thu, 17 Dec 2026 22:38:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797543536;
	bh=y5kE9pjTr2VG+tPqJLsUDAW+rF3EJX+e7FYtrcXgFwQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ZFJyJautORk5QdRF5+dhR4NgjqjqboqJ/2fzVurN/ZgW3L0Z8E7NB5IDgqTWiGt15
	 fRVo00JEY3FkMikk5M+/6gt2qXhmn1KvGRnZDamfA+nnde7a/foEJ41Ly9z7U1/9LP
	 aoCtSYu2Yr/JBH7z5P3O7eSvsuhcnZJrFeX588DY=
From: Daniel Scally <dan.scally@ideasonboard.com>
Date: Thu, 17 Dec 2026 21:41:35 +0000
Subject: [PATCH v2 11/16] media: rkisp1: Switch resizer subdevice to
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
Message-Id: <20261217-rkisp1-suspend-and-resume-v2-11-bcabd822c335@ideasonboard.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3845;
 i=dan.scally@ideasonboard.com; h=from:subject:message-id;
 bh=y5kE9pjTr2VG+tPqJLsUDAW+rF3EJX+e7FYtrcXgFwQ=;
 b=owEBbQKS/ZANAwAKAchJV3psRXUyAcsmYgBrJFcSC6hwnhFFfJ9Rmt/hmmm9+mOsep6+oZOy+
 Y0XqBtPh5SJAjMEAAEKAB0WIQQqyuwyDnZdb+mxmm/ISVd6bEV1MgUCayRXEgAKCRDISVd6bEV1
 MjP6D/4+Rlj4dHl07t10ADP+hRPzhy7kbMURcynUj6mRTi8DJyiDkjoblotgTORBi8YO8s2XvQW
 GizU/7mp4CN8EyVUZgP5E3vNPVhWXBLS4dlchKoSwQPOx4hnW+Ynk36S+KZnqNqGRCaKRUh6b29
 OFQtyFCKKGxY9GnpgimKlcvUsLnEKR4RcWVv0dCBaEb+dBXXC3nqd3j3yWJf20EX9BDACV3NGBK
 jGMAN7YQu5A4r3smZZIlzRJ7lVt//8qKpfBG0UC0xZNLdzDUq0mlv/08BE5opcOJ+cggi7qiauo
 Lk8On4ipoTtHnyKUKbTakWSwKptDmoqkOQEX1mlDk7G9RvlmZfFLHNzO4stX0z0o7XO7nOzUmah
 e9lU96BlZMMEx4kIQeVtiAs5G34RMve4yM8UJjPMnekmRemkxHNwQuOg3xRgiajYZPQvSBMHgg1
 iCBmMYDLsSgsMTacT0Ipis0lOjWLJ+7E47M4/fMmdrCPCDao3QA+PMyz7IvqXgQQAzl8HX+UFsk
 GQDjqSOHMIYrV1XQA1TY66OIrcZzeGTGC7flsCLzJ9wCiXGJOdFO2qGmMCb60l3m7sihFgc3eaK
 Cm4VGc8uxWJTlkZOocGiKYy6SlWeuHlLGIXCbuKiTUBZ0VMScmCd7pN9YRO4N5vzPyC0hwCSS9m
 lsbYZ29m8VtDaHg==
X-Developer-Key: i=dan.scally@ideasonboard.com; a=openpgp;
 fpr=EEC699ACA1B7CB5D31330C0BBD501C2A3546CCF6

The rkisp1 driver's resizer subdevices currently use the legacy
.s_stream() operation. Switch to the newer .enable_streams() and
.disable_streams().

Signed-off-by: Daniel Scally <dan.scally@ideasonboard.com>
---
Changes in v2:

        - None
---
 .../platform/rockchip/rkisp1/rkisp1-resizer.c      | 62 +++++++++++-----------
 1 file changed, 32 insertions(+), 30 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
index 5926917434af441f718b46388860139600af0fe2..ce0b2c68cf826992ed07c453a611a7cab7dfb96a 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-resizer.c
@@ -615,20 +615,9 @@ static const struct media_entity_operations rkisp1_rsz_media_ops = {
 	.link_validate = v4l2_subdev_link_validate,
 };
 
-static const struct v4l2_subdev_pad_ops rkisp1_rsz_pad_ops = {
-	.enum_mbus_code = rkisp1_rsz_enum_mbus_code,
-	.get_selection = rkisp1_rsz_get_selection,
-	.set_selection = rkisp1_rsz_set_selection,
-	.get_fmt = v4l2_subdev_get_fmt,
-	.set_fmt = rkisp1_rsz_set_fmt,
-	.link_validate = v4l2_subdev_link_validate_default,
-};
-
-/* ----------------------------------------------------------------------------
- * Stream operations
- */
-
-static int rkisp1_rsz_s_stream(struct v4l2_subdev *sd, int enable)
+static int rkisp1_rsz_enable_streams(struct v4l2_subdev *sd,
+				     struct v4l2_subdev_state *state, u32 pad,
+				     u64 streams_mask)
 {
 	struct rkisp1_resizer *rsz =
 		container_of(sd, struct rkisp1_resizer, sd);
@@ -636,35 +625,48 @@ static int rkisp1_rsz_s_stream(struct v4l2_subdev *sd, int enable)
 	struct rkisp1_capture *other = &rkisp1->capture_devs[rsz->id ^ 1];
 	enum rkisp1_shadow_regs_when when = RKISP1_SHADOW_REGS_SYNC;
 	bool has_self_path = rkisp1_has_feature(rkisp1, SELF_PATH);
-	struct v4l2_subdev_state *sd_state;
-
-	if (!enable) {
-		if (rkisp1_has_feature(rkisp1, DUAL_CROP))
-			rkisp1_dcrop_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
-		rkisp1_rsz_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
-		return 0;
-	}
 
 	if (has_self_path && other->is_streaming)
 		when = RKISP1_SHADOW_REGS_ASYNC;
 
-	sd_state = v4l2_subdev_lock_and_get_active_state(sd);
-
-	rkisp1_rsz_config(rsz, sd_state, when);
+	rkisp1_rsz_config(rsz, state, when);
 	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
-		rkisp1_dcrop_config(rsz, sd_state);
+		rkisp1_dcrop_config(rsz, state);
 
-	v4l2_subdev_unlock_state(sd_state);
+	return 0;
+}
+
+static int rkisp1_rsz_disable_streams(struct v4l2_subdev *sd,
+				      struct v4l2_subdev_state *state, u32 pad,
+				      u64 streams_mask)
+{
+	struct rkisp1_resizer *rsz =
+		container_of(sd, struct rkisp1_resizer, sd);
+	struct rkisp1_device *rkisp1 = rsz->rkisp1;
+
+	if (rkisp1_has_feature(rkisp1, DUAL_CROP))
+		rkisp1_dcrop_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
+	rkisp1_rsz_disable(rsz, RKISP1_SHADOW_REGS_ASYNC);
 
 	return 0;
 }
 
-static const struct v4l2_subdev_video_ops rkisp1_rsz_video_ops = {
-	.s_stream = rkisp1_rsz_s_stream,
+static const struct v4l2_subdev_pad_ops rkisp1_rsz_pad_ops = {
+	.enum_mbus_code = rkisp1_rsz_enum_mbus_code,
+	.get_selection = rkisp1_rsz_get_selection,
+	.set_selection = rkisp1_rsz_set_selection,
+	.get_fmt = v4l2_subdev_get_fmt,
+	.set_fmt = rkisp1_rsz_set_fmt,
+	.link_validate = v4l2_subdev_link_validate_default,
+	.enable_streams = rkisp1_rsz_enable_streams,
+	.disable_streams = rkisp1_rsz_disable_streams,
 };
 
+/* ----------------------------------------------------------------------------
+ * Stream operations
+ */
+
 static const struct v4l2_subdev_ops rkisp1_rsz_ops = {
-	.video = &rkisp1_rsz_video_ops,
 	.pad = &rkisp1_rsz_pad_ops,
 };
 

-- 
2.43.0

