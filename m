Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959211;
	b=UPiICWVclq+wZYnE/ouFyI6uyrfrtzena3qieWbOIc/a+o6P6zVND7SGL4dniWeZh1Ao
	 SJKSr3kXxunIMcqCri7ZAfNReAr3M7cnWggQ9JNlyynP3AERw2EsHImNERCkpaiM268JD
	 wzHKgjK30YyfCnBa72cuoHGsUbSNl0T6AaSgQisny8Dh14YO3O8YYuCwMcOXolkHr+tOA
	 X7oMPbfDOuGQ8or8l6ntBsHE3jY0Bg/EQuNEe7Mk5KmEtESbMxwaXh1rl5co+fT5h/tI1
	 KVUwDcWWexL0/nWWvnX4/XImhAiya8O790DNnMya8B8Gw34HKOh7Q9GszsvV+6Gfl6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959211;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FmCcTFrxY8Zp7m/YtXnmer4DGeRtQlLsdFaRZVQb6Dc=;
	b=v8NU7VxQ90gAdmJ9P68KxW9vBQ4fboruuacBRYQgMS09l7aG9GrLXE/StCet+zgdH3XJ
	 d+4pFZv5e9ppZVs+7GKrZoNNMU4EBDIiuyPGeNliIUKREtt8DxT/q0IhPJ5HBfNiJzXBr
	 KIcXk7OhQEv6ZTCova56b2E8KmZPYed3cFfjzL5WDUkzUie9Xpq8vg1yQf4XZtCWmNboO
	 +J4M4sLC9w2l+UA5pTCyuIC+90EQGjnXT/WM2GUnm5sz/sju7zGYy1sOzPiMh64HNvrWR
	 sYRFCySNGxzTJiuG1t9N7Ge7+vPu/RsCn7XtCGWxqxzigylRW3JKRq4v3SbiynPDvmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN6DaazD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDD2606A31A;
	Tue, 22 Dec 2026 17:06:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mN6DaazD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741501F000D9;
	Tue, 22 Dec 2026 17:06:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797959210;
	bh=FmCcTFrxY8Zp7m/YtXnmer4DGeRtQlLsdFaRZVQb6Dc=;
	h=From:Date:Subject:To:Cc;
	b=mN6DaazDO3HLa1AvLi+g2exLJnAZbQeQbhAP3Uug01376ePflgQeiGGQbzyBsfK1T
	 VWxlTDD2aM4wTDZWqnpcCxlsnOBzvmG7E//zIPBKwbfWEs4m8SFRuHohV5dlzJC3hd
	 WwNypv5WBPNCXpN/3f9ww5yO7FxVzqafJ3L08n/g22Xq+aCnZk4MwMjiRLloQUKv6c
	 30MqmO5+bmk1Ip7+lyhtoo1Uzz7VXpmDX1lFdg4wqZfbWeOBi/FOA7xwEi6tjo8nZF
	 W1TAKlKlXS/WBuwyNv7SPt4yVTG/fdgeHOsl9sy1N/dtu1A5nPuhVHMSbraIuMPlxo
	 VCUM4K3u4qmGQ==
From: bod@kernel.org
Date: Tue, 22 Dec 2026 17:06:46 +0000
Subject: [PATCH] media: ov8856: Do not update the pad format on get_format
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
Message-Id: <20261222-ov8856-fix-b4-v1-1-b8e09ecd3203@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AQAyF4atI15powwRXEQtDUQtkBpGIuxssv
 7y8/wIvTsVDGV3g5FCvyxxAcQTt2MyDoHbBwAkbYiZcjjzPDPZ6ok2xL9iIEFGXEYTP6iQsX6+
 qf/vdTtJubwTu+wHH1m33cQAAAA==
X-Change-ID: 20261221-ov8856-fix-b4-f926ee111d51
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hsin-Yi Wang <hsinyi@chromium.org>, Robert Foss <rfoss@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Bryan O'Donoghue <bod@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=4331; i=bod@kernel.org;
 h=from:subject:message-id; bh=Cvuq4uE1ZbHyTa6WMyeronIP55DZdH2i1UJDV7CwAms=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrKq4ohKitSgAUB4qIYwoiRAPL8Wxef65l4Tj+2
 EAg+XcqO1KJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCayquKAAKCRAicTuzoY3I
 OnSVD/0Tl1qXGavKtKsomHbbONe6L8lsp8gCWrEEro1uOibt7r+7KY3imdEym/vbz9b4bjOuYEr
 Ee/aJMad+QPk1DyS6tKUCXSU0ValtxDyxbn2A5xHZ4cJM8fMsLdUtSTgZ4DZ2m8nLJKyp3G5g9j
 DKkp4ueyCXscNY2TQ54df1aq630WdDD++LSa4feOUb0n82dblU7/j8+PnJO4PghjHDhtfsC5eHN
 FFygOCIw62YyX97O5Hmw2gelf51qm3KFCUOtnGMr4Yzh97ewSLEmUjkZ7/Ha7gTckpFT2z0eFls
 pGQRAc8jP0nn00Auti1QKZiav5tJyZa9p2u67TLyYjmkB8rK4cvkky+KvQa5M2UVdJ7c5EvUIUo
 JoYL9d8YplT6z2s4LQG22vXzfM+U1bb49adBTZXGQoenbxgifjOj4UmFxhWqFYfVpx8T3XYmoft
 z7YWjnxweMfN02wdrWCUUnO/+NItglcgKPLmzHM9riTLxemtSg/yNslxYsRxNqWf7Tg8uSv51wp
 IncgZbsPAtjCMJyUKX+tKMMJVpO4YyDx4kf3y5MhsCotNWoxtlhIv8IR4UkY+UUqNEeSGim4CK1
 Xj1DQMDJv9RIS+XNv1Jy+DOMyOxn7W889niMo730YswPcXeYH2Lmk8qRcoQFfXrMAgB8CjEn1FJ
 zGsbmzxsCavBfZg==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

From: Bryan O'Donoghue <bryan.odonoghue@linaro>

ov8856 has a bug which is that on get_fmt() it updates its own internal
mbus format index, despite the get() path being a query not an update
method.

get_fmt() does not pass a format code as it is interrogating,
update_pad_format() loops trying to match a format code it doesn't have
and instead selects a default, updating its own selected index
ov8856->cur_mbus_index to the default value for the mode, SGRBG10 for
1640x1232.

This means it is not possible to set the media bus format to SBGGR10 as
only the default index 1 == SGRBG10 survives the get_fmt() index rewrite.

This is obviously incorrect, get_fmt() should not change the currently
selected sensor format index.

Do a small refactor to create an ov8856_mbus_format_fill() which gets
used by the get() path. Once done get() no longer updates the sensor
mbus code index and both supported pixel formats can be selected.

./build/src/apps/cam/cam -c 1 -s pixelformat=SGRBG10_CSI2P --capture=10 --file
INFO Camera camera.cpp:1205 configuring streams: (0) 1640x1232-SGRBG10_CSI2P/Unset

./build/src/apps/cam/cam -c 1 -s pixelformat=SBGGR10_CSI2P --capture=10 --file
INFO Camera camera.cpp:1205 configuring streams: (0) 1640x1232-SBGGR10_CSI2P/Unset

Fixes: f1363166f91e ("media: ov8856: Set default mbus format but allow caller to alter")
Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro>
---
Signed-off-by: Bryan O'Donoghue <bod@kernel.org>
---
bod
---
 drivers/media/i2c/ov8856.c | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 8e5fe1af47bb6..21739946308bd 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -1976,22 +1976,32 @@ static int ov8856_init_controls(struct ov8856 *ov8856)
 	return ret;
 }
 
-static void ov8856_update_pad_format(struct ov8856 *ov8856,
-				     const struct ov8856_mode *mode,
-				     struct v4l2_mbus_framefmt *fmt)
+static void ov8856_mbus_format_fill(const struct ov8856_mode *mode,
+				    struct v4l2_mbus_framefmt *fmt,
+				    u32 mbus_code)
 {
-	int index;
-
 	fmt->width = mode->width;
 	fmt->height = mode->height;
+	fmt->code = mbus_code;
+	fmt->field = V4L2_FIELD_NONE;
+}
+
+static int ov8856_update_pad_format(struct ov8856 *ov8856,
+				    const struct ov8856_mode *mode,
+				    struct v4l2_mbus_framefmt *fmt)
+{
+	int index;
+
 	for (index = 0; index < ARRAY_SIZE(ov8856_mbus_codes); ++index)
 		if (ov8856_mbus_codes[index] == fmt->code)
 			break;
 	if (index == ARRAY_SIZE(ov8856_mbus_codes))
 		index = mode->default_mbus_index;
-	fmt->code = ov8856_mbus_codes[index];
-	ov8856->cur_mbus_index = index;
-	fmt->field = V4L2_FIELD_NONE;
+
+	ov8856_mbus_format_fill(mode, fmt,
+				ov8856_mbus_codes[index]);
+
+	return index;
 }
 
 static int ov8856_start_streaming(struct ov8856 *ov8856)
@@ -2133,6 +2143,7 @@ static int ov8856_set_format(struct v4l2_subdev *sd,
 	struct ov8856 *ov8856 = to_ov8856(sd);
 	const struct ov8856_mode *mode;
 	s32 vblank_def, h_blank;
+	int index;
 
 	mode = v4l2_find_nearest_size(ov8856->priv_lane->supported_modes,
 				      ov8856->modes_size,
@@ -2140,10 +2151,11 @@ static int ov8856_set_format(struct v4l2_subdev *sd,
 				      fmt->format.height);
 
 	mutex_lock(&ov8856->mutex);
-	ov8856_update_pad_format(ov8856, mode, &fmt->format);
+	index = ov8856_update_pad_format(ov8856, mode, &fmt->format);
 	if (fmt->which == V4L2_SUBDEV_FORMAT_TRY) {
 		*v4l2_subdev_state_get_format(sd_state, fmt->pad) = fmt->format;
 	} else {
+		ov8856->cur_mbus_index = index;
 		ov8856->cur_mode = mode;
 		__v4l2_ctrl_s_ctrl(ov8856->link_freq, mode->link_freq_index);
 		__v4l2_ctrl_s_ctrl_int64(ov8856->pixel_rate,
@@ -2183,7 +2195,8 @@ static int ov8856_get_format(struct v4l2_subdev *sd,
 		fmt->format = *v4l2_subdev_state_get_format(sd_state,
 							    fmt->pad);
 	else
-		ov8856_update_pad_format(ov8856, ov8856->cur_mode, &fmt->format);
+		ov8856_mbus_format_fill(ov8856->cur_mode, &fmt->format,
+					ov8856_mbus_codes[ov8856->cur_mbus_index]);
 
 	mutex_unlock(&ov8856->mutex);
 

---
base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
change-id: 20261221-ov8856-fix-b4-f926ee111d51

Best regards,
--  


