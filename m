Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758495;
	b=WDGI6wS1qKg0XcoWwn7RxcK3XigLx1JrIQSz61euO09ZH9uUPUtFz58wVnRbEFfE6OK6
	 cmdgYvBdW/PfVlIWQ4ehG7gutwt+ATgqO/334zK6sJqUhUzl2rorsdv/zcWBKUluxuvcG
	 xvP2cQOD1wMgGF+qLyUNqiXxdP8RBMv5SPzsQitSCgHktgqFWQ0j7yaZSX0YpJbeAArq5
	 3JXYBbYx6V1nQJQAsekgYFh3a/NFjSOUsSEg3/OwE8NwvNy+3X9w2UHyQOkSUT4p0T4a1
	 UFyqCJ69ULF0x9i+22cI/uDWMLjzV2tM1zo7d56RltbwmvcVUiOG+53z7Bfy9gpv5qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758495;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nlNs4IjjNikG8V7STq7WvAQ7y1dX1fXfGgwPyMim0mg=;
	b=kmBFYBbCUf1gv65VCsu1y1M/WrWJ8GYeo37oNi3pIcrueHol2k12OinKLwTjeIxHv6ky
	 X+qqi5scID2bn3CqFnb0tGa6jQpJgrXDejjTTl5aFrnA6PTgidkdBwtFKBfcN1oSlJdO9
	 KPrMycgpuWfOFxfODY9tWcBPxBYtPpZAEg8irRouKnNMYPG6qi/1IBu2Ic3xyuHMILJLW
	 dycMUbCKg8bjDAYMi16KI1yRLLVW9w6t96WRqedrixCyxl4PxF0Hevqc8kmjJosoFYONf
	 eSEFKsvbcJ0rgZpx52bjp5kC5DIxuN81wqGsSaE+vQSuonjKYJgVeMg1LTxoT0M2Mlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="b/IXHuGz";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLAFlAPP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F4BF606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:34:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F4BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b/IXHuGz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eLAFlAPP
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqISN2541157
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 19:34:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nlNs4IjjNikG8V7STq7WvAQ7y1dX1fXfGgwPyMim0mg=; b=b/IXHuGz7NJaiZ7h
	+rDb8oa2dy7VGbSYdak6aDvJJ5bujNJv94GLFKJrKPuaxVAjzBRArPjHOncCYwZg
	lTu9gD/sA9+Gb5++3HT3wyzzKly4bRwvyKhqHLqFhQQDXpqOWpEWCC9UYse3kJgt
	jfO57klNsPQJzli7GZrVEQq+thRTKfKV8YmdD0YZtxksaQuZe/YbJw0W8ZZAMxcr
	yOiKUF0pNpUul1lqJkhzyY7y1HUWVee7sp2NfjTSLFvza8hIg/pf8dB80Q7OxMgC
	bKkElHYuunm6+FoG+5eHdTwoLa0OUtZTdXunQZheCJdIODDlUQAFX2mgU2657Z0k
	Fk/tlw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeqbv06vc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:34:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9493e89d4f9so31483485a.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:34:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758493; x=1797363293; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nlNs4IjjNikG8V7STq7WvAQ7y1dX1fXfGgwPyMim0mg=;
        b=eLAFlAPPG/XImbpZkHqc+J5CRlc2AuNDn67gwBe29YJ8BbnqTBz55CZsNKBeYpoutZ
         bhvLEXYH57ez7gcGQstTxoRJVwdd8ZXvxRFbAbtwUNfjX3ofaFCdHDaCeJzJnBo3XANR
         3cfizdgK4AMCBni+QVVv3lZyjDxYX6mNtRHkRQLCAFOFiew8Ns04fbVZ50JDnysh7q9c
         e6NR/vZ7XUG7Mq+bcgWQqafGOzyT2qFVQa7p9HqGUgoBkvv//gHTuVtLKjYMdrPjkL0K
         kVlNIjrxvxblxqgL9omAP9wGSueStoOt+bx/Nx963F7cpvJAyfmsUDRGCDXdgtMuk0be
         ZYvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758493; x=1797363293;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nlNs4IjjNikG8V7STq7WvAQ7y1dX1fXfGgwPyMim0mg=;
        b=cp4K9qk1HaZGNr5TLlqXE/zXU9n26qHYFfSlLrZus46q7fIIXRCuxFvNZyZo61IWUp
         t4Szx85vV9NtlXNOyV0ztim7dirASjBLYS+wGSyUJoyKPW2t/t5QcwcAkWpYQbgQ23ut
         9gkVTFKl5pCJj0vZ37Ak6GCB5sPrKPLfL0PJ2lWt771rNWJi/aOuHlW0n6ixqz5HzDDw
         cJOuYBv0G4QMQBKOAIIbEcWBj+NOFdMNGywedTCKOo4y9K01wsRkZzr/HmovE6yDpHXs
         tNGzbdZdKa8pMRwK2I/+sEvVz42AVQ9ROWDRuEdCDQ+YqC9sjV+iKXnwtnz8xKMHkkSS
         PmUw==
X-Forwarded-Encrypted: i=1; AL+hErELsikm1+8n3+7gsK33yPne8nzw9vQfiXQablJB5vF/D1vRMsWFuaO6hpfK5XdVU6/0OgIDQpjZERvY8A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8wYz5PicGePQ7Z+iBXFMB5B79ooY/khwmH5PDh5YRZN+TWLHLj
	TUJKG0zsqiX/7+KIMsphYLjbJiO4QC7CA4C4dkobAx/4Y6cbXN4o+7MvM5LnVvnBDcCCYyBkceY
	HUa8W9RgrHbQoc0P6P1IMYbhskJVyQ24i67zqizXNaVKPMazdY3vl5OVdZ8KY8VsCMA==
X-Gm-Gg: AZFdTZc7eL0PLoRnlgJHAfzCR0qBIQxfBZeQQuhAU5p+Nunfktn0htyEof9gClrW55j
	5Szi/ApZHuOdMOxEkdOvX9wY7culxlO1nBPJC+h1LpiiPmHwewx6bBV1EbkzZGGg+cRT/ZL5M2D
	Q2tplQwpGPsrMUZfncLIDWQohr1lo8txMnM+9tkHBxZRr+rM0d9CTu7UNH2jkzv6rBKa4S8QYr1
	LtbmIyP2v6FUYM8vIm6qCicOUBYVxnspE4qC8JIUixtoOfQ4R2Ds95xHuLseSUjPgQrjmlYQBpX
	8RVefZrddGEQD8GwaxnWci7Wfn9B7RxWPAIScry2HSjjAYckwGAG2eBErZTpAHUq507fCRacPLO
	x7YcHJ0CWW4yFNgZRZs9vXYlB5UOcw7Wck2vQH4Femp9HnYV4K5PpOWDIGHeWy3Ttqdk/kSfLH5
	jFrL3AeCwbpKphpQSdUkkQKyWjnitx9SyOHdoyKcMweS+jAeTDp8Jesd2C8NI132Mkf2+2KhkOE
	O0zAA0Vptvu
X-Received: by 2002:a05:620a:4510:b0:94a:9c0:c348 with SMTP id af79cd13be357-94ac2ebaae5mr97837685a.31.1796758492543;
        Tue, 08 Dec 2026 11:34:52 -0800 (PST)
X-Received: by 2002:a05:620a:4510:b0:94a:9c0:c348 with SMTP id af79cd13be357-94ac2ebaae5mr97833785a.31.1796758492035;
        Tue, 08 Dec 2026 11:34:52 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798251csm7288266b.9.2026.12.08.11.34.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:34:51 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 1/5] media: v4l2-subdev: Turn on privacy LED _before_ stream on
Date: Tue,  8 Dec 2026 20:34:44 +0100
Message-ID: <20261208193448.28807-2-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com>
References: <20261208193448.28807-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: WS1qNgkbjV9EZqrmYD5EoulUij3k7-DE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX33HRB6z0gPPi
 W4KClrn7GY+JCUGojnuiQiBjlwI91xUMuyvQGzhZRRtz6dzacE9EarDc1tgMNrc0AOdgg1sIJM5
 izFEXbczeUKbHtURi+Dc4rerKLczQ6kHiAmiM6e2E+n5UXeSANntFmUywqihGmYW5cGY120iMhA
 tqNkaiIPXH5u43AUK/O84IND0diAjUnaTXd7MWmanpnlFCFDPcnctZrK6fQRYXmtw+nSUuAI4jZ
 HmWonKcOzIAh3MpT/B3gCm+PZuDB/EYhcBaFfdVyxWGPiFGVAOy8gZXFmHEyqdPVL3eMUNNHia6
 1o4p/0AKu2HrCwZJflrPP8csbIVBDGStecgyWL0BiDIr1e1iOZZWA8azD8iCZNDB9gyuBzrBp//
 HsvbG3+v7KcEmbd9zQAsAtj14OUIuPQtoaJBW01H8n1HjY32j5z5sMAh6S5EXInoRxw2mCpBIyh
 LudSGGCQg9/4hvEagyA==
X-Authority-Analysis: v=2.4 cv=G/CJgNk5 c=1 sm=1 tr=0 ts=6b185bdd cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=LCWlJkpBAAAA:8
 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=MUAb0f1M0x64s4QRpqAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=z1lahxahPt366DkPXCx7:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: WS1qNgkbjV9EZqrmYD5EoulUij3k7-DE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX/AW2ZfyABwIc
 geqUm5NKmDOaAxpIcw0ocENr7gpCYFdpNpAPE7ZivfbzBiE6QfNcHraKPTgnoowN5ZIJJFpZjAP
 PcRdEqZehF0uix42NZ/aJC2HKwr2tJ0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 lowpriorityscore=0 bulkscore=0 phishscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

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
 drivers/media/v4l2-core/v4l2-subdev.c | 51 ++++++++++++++-------------
 1 file changed, 27 insertions(+), 24 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index cf1119169a72..938fe8e390eb 100644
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
@@ -516,22 +518,25 @@ static int call_s_stream(struct v4l2_subdev *sd, int enable)
 	if (WARN_ON(sd->s_stream_enabled == !!enable))
 		return 0;
 
+	if (enable) {
+		ret = v4l2_subdev_pre_stream_on(sd);
+		if (ret)
+			return ret;
+	}
+
 	ret = sd->ops->video->s_stream(sd, enable);
 
+	if (!enable || ret < 0)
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
 
@@ -2429,9 +2434,18 @@ int v4l2_subdev_enable_streams(struct v4l2_subdev *sd, u32 pad,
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
@@ -2449,16 +2463,6 @@ int v4l2_subdev_enable_streams(struct v4l2_subdev *sd, u32 pad,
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
@@ -2531,6 +2535,9 @@ int v4l2_subdev_disable_streams(struct v4l2_subdev *sd, u32 pad,
 		/* Call the .disable_streams() operation. */
 		ret = v4l2_subdev_call(sd, pad, disable_streams, state, pad,
 				       streams_mask);
+
+		if (!v4l2_subdev_is_streaming(sd))
+			v4l2_subdev_post_stream_off(sd);
 	} else {
 		/* Stop streaming when the last streams are disabled. */
 
@@ -2549,12 +2556,8 @@ int v4l2_subdev_disable_streams(struct v4l2_subdev *sd, u32 pad,
 	v4l2_subdev_set_streams_enabled(sd, state, pad, streams_mask, false);
 
 done:
-	if (!use_s_stream) {
-		if (!v4l2_subdev_is_streaming(sd))
-			v4l2_subdev_disable_privacy_led(sd);
-
+	if (!use_s_stream)
 		v4l2_subdev_unlock_state(state);
-	}
 
 	return ret;
 }

base-commit: 8fd1cd28e9f96e85d2381a046ba2519dbd46c606
-- 
2.56.1

