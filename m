Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288043;
	b=ucUPRCywTgOdaUOv3Yb4xHyhaILGEo17s1QuRpYnkR9pSmKF5YuNWB6P2zfihRGDRw/5
	 hzIUxSA8R6d0EVr5RPQokQan6yDudTBKQasBXkjWQhBvFH/vdGVs0A9FNeeYllCUt7f2T
	 AaRw+b8XFanJHT3IKjEWWvmYfiT1KlyJbEHATpIjhdSevKrAbkbZyk4d5EAdySD0I4Efe
	 MQeWXeBLcP+sLQ9carJq51YNt0rPvDpzlgmhSBaZ4P1IvwrH73ZSqZAUHiZXojOPeeyxp
	 jYMspHN/h3lM5dNa1JnBR8DwlMhwU1aT1vUapeVuKr1jNGr5lwZE7nf7lDIJP7FVdJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288043;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qcOPX79ztRfXSEKTqjLTLXJxff54qTOe5npmwx/qgU4=;
	b=nZSuDY9XV41RmLX0vkqW7HPUL/ub4VntyIIWJtH3EcK5TDGK0/troTfbUKrVuhzWSZlk
	 5UPl5AGlqruKHEqHMXEs+7B9mS27vQw0Gczl7ox4J207+DBg6hUvyj1YCxZc7ssnmispD
	 z0thZtD7njvfwGOm6j8bvfZfLgvPHm+p4FOUbS8Xv8uFczOUNebiC+D5ENcOMkaYVappd
	 e1X43JOdUGuwSldfjDh7kyRIz2kcMYn1ibj8Au4aVfRvRHYl1NuoFFEQRxlHGI+vAro7v
	 jzGs+uz5rOPDMKpUY/0Q26S0LuV19V9tATdt787qk0/H87hGTWT4r1UVk7gIVsWKSHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="bBxdG0m/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJqPawqi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21608606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21608606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=bBxdG0m/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NJqPawqi
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9SMO933295
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcOPX79ztRfXSEKTqjLTLXJxff54qTOe5npmwx/qgU4=; b=bBxdG0m/qJOO6tuA
	P2YTiivs2Sdl5xiyvZSKU3SQkyKfH/4WP3TyXN8WRBaoU2hQ6WUbOb21ckeEZjcy
	lwGsUAKx6khLBJV0n4hrwRnNUAmrPoQvYC/LAFvtVIOlmx3f29BaK3EOgKWtXu25
	0gkj8G8vsg+Qm7TY2Do/we3Jry5c/8lkynvDx1mxJUE/sYvpJFYZufxzT3/iiJzR
	lTPn/xNNUOs466ryq/VVnJbrlX4GIs+VtCLGR7Cyim4NzSdULa/YW3j0AoOmYTkq
	AsVGZl4IBeeFZn8lbsiBufWEYCaNEe5UE22xNqsgGw3+ieEvgD83+9wP0wnWTw7d
	iwyO/w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjegcjtwx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:42 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-921286add9fso607496d6.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288041; x=1797892841; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qcOPX79ztRfXSEKTqjLTLXJxff54qTOe5npmwx/qgU4=;
        b=NJqPawqiLZzKXvizAuGifABd02OD46Zxu0QwWEk8FWb6Nq+LxY4PgOuSkDu3DDg3iM
         xUKww1tYEGRUAnWbz+DhyGBPM0FIBfePdOkFZk9n68DZPuDXIUo8Iwwre5M+oLBX1Q8g
         QJ59lyHspT+yBKzEneRL9ImMw9D4fu1eLcxHel1iXhBc6YgOrGTB//+ZQHVzfowxff5J
         zEnRcuxquARSDymvdHAJ8Yu/cvIw7vAJ8GQv9YaFPKIddBUhZrz50Bb8wxPzk3Js6FhW
         YovP8Nt2a4rkOfScPs2eVsVhI4YQeJ7BJckwxW8wNx7F31FK7IUGMgEXmVnwGGo6CR2o
         k5Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288041; x=1797892841;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcOPX79ztRfXSEKTqjLTLXJxff54qTOe5npmwx/qgU4=;
        b=oDO8s2Hj/Yn33TQ7Bs7+4/Z1ZZH61oGujz1CNE/FdSStRCpD9+VL667guAcsTJ9Yjt
         Zqej1ttesaep3PMufVJ8nV8a9/4RRAUa1xBZnLdxUBsq8pMLmr7bhAT4KWVHVRqNmSDG
         pD2Nfx8NlbkxWY4CEOaDeh7lYpByrPms8WSvIJ5Jjq78vWZ/NM5gJ5dXMV17+Bcx0uzo
         K2BxjhrTtJ372e1qE165476FxcJ6smfB4JD8QYK5hgIcZxxYAthGx9Oct9M228yiHs8k
         2zU5c8KvP5kbdOma+gPnYf7hgrN3pm+/DP+WHt6LcbmnOlN6bTjpZCMY9gti50VQdUpx
         96PQ==
X-Forwarded-Encrypted: i=1; AL+hErFCDEHfUL9Fta8X+EET36gfP1K9fbzlt9pQUGc08IarEviJ2nqQcBbaUwencNw5iW0w5bAIQlOYlikhFw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+4mIDbetuqpn8QFjzr7IYCn62MYlVOESfB+tDsRe8Em29FGh1c
	M5UAgjt5bjf4En02G7ynO+TFa9h15lT5P73qafgzmcW8T7Eqm53TK+TextbSidk8KqQ4r0nBf3O
	U85QvRKDZaCwHavwNP+/o3Ae95SAGZRYcK8l8FvQyO6b4RU2kuSvxrzD0WdGtBDiqiFxwjGB9nH
	Zk
X-Gm-Gg: AZFdTZfo+LdoTzEYEIuHeAhqFjPg04FjHo5ohLN8a3tSgt410zkQnElM+yCIhh2SCEK
	ZZLDU06o6JAP6ptQBaeq9axHGLdxmgmhJcT2cODQjf/fojGTdv3lB1pap2PoDCRwZ1gOlw42jPK
	mbfqDRPFBwvsxBXjVyK5fuISKYTOBJE9IAnH6iskUdaB/53aLWo8E6oTED1Ghkiy6oT2TnaC/a7
	MPJYUxsSM5Vt39UoUi0ryHAcozA/Kfg7uedjz6F5zr6/Gn2tyxThav7wlBb4M52Xr0fTDcmsxSs
	mHTrD+D4wWO4a8psmmX8EaSsxmgnz90TbvGxP5YglNMUzVgP3ROLeXnq6FJMvrQLqKbeYvRgmJP
	2b3jhemlXzKMNfkkBMchPse21xGJgfmGzum/og64q79F2xjqklx2TQGSFILVECo5gHyD0kV8ks8
	BwkFRQJxgA6zrnKOzNPylqzi2g11ZkLk3SjLKPjw+1Vg8C16WcBz1bunLSiT7GkCLnIkw3d1EmR
	g2UsoBLsIORXWq4mN56qOY=
X-Received: by 2002:a05:622a:190f:b0:536:6ff4:652d with SMTP id d75a77b69052e-55eab5cfe16mr140070011cf.45.1797288040979;
        Mon, 14 Dec 2026 14:40:40 -0800 (PST)
X-Received: by 2002:a05:622a:190f:b0:536:6ff4:652d with SMTP id d75a77b69052e-55eab5cfe16mr140069571cf.45.1797288040450;
        Mon, 14 Dec 2026 14:40:40 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:38 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 2/6] media: v4l2-subdev: Turn on privacy LED _before_ stream on
Date: Mon, 14 Dec 2026 23:40:26 +0100
Message-ID: <20261214224030.5039-3-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
References: <20261214224030.5039-1-johannes.goede@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: asTZs-4TtDyiQqktKOgSw6bFaSI5Yan8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX8nvK79fiKvCH
 /5Rlbc/NqSIKBZ1g0h3cJFaXo394JoQQT4Sc0o+K0KXa9/kj8GEWM+Ng1Z8Cb8JjDzMEjxU/iEc
 vcR3YwCgPybCzD0XNV3WWVei5PTfdi+RfW9/4ARpa+hPBkFsW9RqRK+XNPqmNxL6YQh9JayiNZb
 zmQGk+aFpw9tqNMiwVe9t8jJZuxCU2iZmEAn7ttEtIBaRH4iu/IPKZta+IMidqTuLsBPAmdfqWo
 lxb4hAByI7tZh4ebiH6mTMkgZ8PeJRCc/B5IiRxOPKf8vb+5vBEUzMJ1wqV71UXjim1PdCFVAYM
 dql51BoO7A5kN2Qhhcpe43fAPvioLRHxMMWhi4h3nbxd6NIFTGzyqMCVo+JYL+HMEN9/IQnU1me
 enuJpqN7bAWfd7/QkJMJJrQNFpKrDISDX7kti8jandO9ZRILPaeWmTYO+3Q5JZgcku5vGfgwCE6
 muTc7IYURwXaRIPS2Hg==
X-Authority-Analysis: v=2.4 cv=cssOAF4i c=1 sm=1 tr=0 ts=6b20706a cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=LCWlJkpBAAAA:8
 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=MUAb0f1M0x64s4QRpqAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22 a=z1lahxahPt366DkPXCx7:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: asTZs-4TtDyiQqktKOgSw6bFaSI5Yan8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX4Jdo9KHI4mhP
 +n/tTSkuHOhJA3tgJUoAsrTqoeBcDk25ikJwSE3Fwg9j6K4Bl6cxUdaNqtfcZMGOV3+TBETuGFk
 5RzPN8KgwL18Wfy3buBt+02c3qrP7eM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015 malwarescore=0
 priorityscore=1501 impostorscore=0 lowpriorityscore=0 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140090

At the moment the v4l2-subdev code only turns on the privacy LED after
a successful stream on. Technically this is a bit too late.

This was done for easier error handling, but as this change shows
turning on the LED before stream on can be done cleanly and this is
the correct thing to do.

While touching/moving all the callers this also renames the functions from
[dis|en]able_privacy_led() to pre_stream_on() / post_stream_off() and makes
pre_stream_on() return an error.

This is preparation for further changes to make the v4l2 core do more
before / after calling the subdev's enable_streams / disable_streams ops.

Cc: "Cédric Bellegarde" <cedric.bellegarde@adishatz.org>
Cc: kieran bingham <kieran.bingham@ideasonboard.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
Changes in v2:
- Fix pre_stream_on() / post_stream_off() getting called twice when
  sd->ops->video->s_stream == v4l2_subdev_s_stream_helper
- Fix post_stream_off() not getting called from v4l2_subdev_disable_streams()
  because of calling v4l2_subdev_is_streaming() before
  v4l2_subdev_set_streams_enabled(..., false)
---
 drivers/media/v4l2-core/v4l2-subdev.c | 51 ++++++++++++++++-----------
 1 file changed, 31 insertions(+), 20 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index cf1119169a72..adb1d2046dc3 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -170,16 +170,18 @@ static int subdev_close(struct file *file)
 }
 #endif /* CONFIG_VIDEO_V4L2_SUBDEV_API */
 
-static void v4l2_subdev_enable_privacy_led(struct v4l2_subdev *sd)
+static int v4l2_subdev_pre_stream_on(struct v4l2_subdev *sd)
 {
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led,
 				   sd->privacy_led->max_brightness);
 #endif
+
+	return 0;
 }
 
-static void v4l2_subdev_disable_privacy_led(struct v4l2_subdev *sd)
+static void v4l2_subdev_post_stream_off(struct v4l2_subdev *sd)
 {
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
@@ -503,6 +505,7 @@ static int call_get_mbus_config(struct v4l2_subdev *sd, unsigned int pad,
 
 static int call_s_stream(struct v4l2_subdev *sd, int enable)
 {
+	bool call_pre_post;
 	int ret;
 
 	if (!sd->ops->video->s_stream)
@@ -516,22 +519,31 @@ static int call_s_stream(struct v4l2_subdev *sd, int enable)
 	if (WARN_ON(sd->s_stream_enabled == !!enable))
 		return 0;
 
+	/*
+	 * pre/post stream on/off are called by v4l2_subdev_[en|dis]able_streams
+	 * when using the v4l2_subdev_s_stream_helper.
+	 */
+	call_pre_post = sd->ops->video->s_stream != v4l2_subdev_s_stream_helper;
+
+	if (call_pre_post && enable) {
+		ret = v4l2_subdev_pre_stream_on(sd);
+		if (ret)
+			return ret;
+	}
+
 	ret = sd->ops->video->s_stream(sd, enable);
 
+	if (call_pre_post && (!enable || ret < 0))
+		v4l2_subdev_post_stream_off(sd);
+
 	if (!enable && ret < 0) {
 		dev_warn(sd->dev, "disabling streaming failed (%d)\n", ret);
 		ret = 0;
 	}
 
-	if (!ret) {
+	if (!ret)
 		sd->s_stream_enabled = enable;
 
-		if (enable)
-			v4l2_subdev_enable_privacy_led(sd);
-		else
-			v4l2_subdev_disable_privacy_led(sd);
-	}
-
 	return ret;
 }
 
@@ -2429,9 +2441,18 @@ int v4l2_subdev_enable_streams(struct v4l2_subdev *sd, u32 pad,
 	already_streaming = v4l2_subdev_is_streaming(sd);
 
 	if (!use_s_stream) {
+		if (!already_streaming) {
+			ret = v4l2_subdev_pre_stream_on(sd);
+			if (ret)
+				goto done;
+		}
+
 		/* Call the .enable_streams() operation. */
 		ret = v4l2_subdev_call(sd, pad, enable_streams, state, pad,
 				       streams_mask);
+
+		if (ret && !already_streaming)
+			v4l2_subdev_post_stream_off(sd);
 	} else {
 		/* Start streaming when the first pad is enabled. */
 		if (!already_streaming)
@@ -2449,16 +2470,6 @@ int v4l2_subdev_enable_streams(struct v4l2_subdev *sd, u32 pad,
 	/* Mark the streams as enabled. */
 	v4l2_subdev_set_streams_enabled(sd, state, pad, streams_mask, true);
 
-	/*
-	 * TODO: When all the drivers have been changed to use
-	 * v4l2_subdev_enable_streams() and v4l2_subdev_disable_streams(),
-	 * instead of calling .s_stream() operation directly, we can remove
-	 * the privacy LED handling from call_s_stream() and do it here
-	 * for all cases.
-	 */
-	if (!use_s_stream && !already_streaming)
-		v4l2_subdev_enable_privacy_led(sd);
-
 done:
 	if (!use_s_stream)
 		v4l2_subdev_unlock_state(state);
@@ -2551,7 +2562,7 @@ int v4l2_subdev_disable_streams(struct v4l2_subdev *sd, u32 pad,
 done:
 	if (!use_s_stream) {
 		if (!v4l2_subdev_is_streaming(sd))
-			v4l2_subdev_disable_privacy_led(sd);
+			v4l2_subdev_post_stream_off(sd);
 
 		v4l2_subdev_unlock_state(state);
 	}
-- 
2.56.1

