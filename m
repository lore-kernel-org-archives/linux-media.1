Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758496;
	b=0pM6p8juo+fPtgkDfqtPQgQUSREjK6dK4hvxQkmNF4YMLM1o1gXKjTJfxnzyTCcNUzy7
	 1QjABqGPHO3LUAHIRYoI0FyjuF2PGYtp19jYUyPuwhvr8tATr/CIfPRhFWopeYfw+uCtS
	 0cIqIr0t+mBvDmCpuqq4xjEfSeIgUdf/BN2hKJlmCE6P0EmNxM36ArYAfFquWu/QveXbu
	 hBASCFSCsS/meot98fNx8h0p4p6UDZtoMrBWmLtew+SNpAO8IPS4yQCfve4azvqe2Ofrp
	 C24IDjlT555bZu7dUA5vbOwNJd1MyGvsi9ijHSo0tHYnagz4roQwqcPKDtWvPK1d8+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758496;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sZc3bzrKIiqqa3zeZd8rvefOGTPOMIAGkqFn8Iwp1UI=;
	b=ufQKKlftEcflwRdgZDzUs5aLjK9UIEwNkIVGPfxqcsWRgqGohz0Llu5KP8aPl1XVdDxz
	 AsovxTYynPWkYk7kTR5sazltQoJrjyssRXtXHQ09LRp6dCUThDSv2iW075Si+Cs+waxQT
	 /3y+5tNjhHrHwNoAFiDkIMGLaDxI+IuApi+TMLhY1icHMSydEaJh1yFtwhxCWft8029aK
	 x0MNo/WCdbxEmRj+/XxgY/mYoLO5qIvAyZahYMbZahbiM5ETveQQPIJ+40bjbcO/7FIl2
	 vJk+5p1bhJL590+PrRjrO15i/hdICvuvkfucIqTQSiZFZT3rTVDlLot98LwGr//s/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UeaThyLs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7W+WJa5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1651606A339
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1651606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UeaThyLs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O7W+WJa5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqQ25145343
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 19:34:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sZc3bzrKIiqqa3zeZd8rvefOGTPOMIAGkqFn8Iwp1UI=; b=UeaThyLs7U8IRFEA
	W4qjLngQe1uWlAeYyUFp1bnGmzjsca0GsBuG91EqETlrc/qQvxtPF4tMAtD/iCUU
	4xmi9M489qstyYXdt3FS6de89sY/Fo4eo4fsn2KWiopI87nXLb5u4Kvi7yQEX6KL
	VhDx6cdhosNlJoce4PUKrWqT5p0tbifQ5BGRwqUsAhV3Vk1iD6ZN4mSzqCfx3vsg
	tvwkUTeH1pTQ0KZAIeViL5Oy/rn6UVJ6Zwdy1dB7B+yIPXzB3gRfWQLPx0YWuuST
	oSoypvJwgvy5K8wiUkoz91RJIMiU7qWCa7kRbXAHJwUMmPr7+tsjPJjL+3iQ7/ng
	4ys/kg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3narh1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:34:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so53863685a.2
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:34:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758494; x=1797363294; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sZc3bzrKIiqqa3zeZd8rvefOGTPOMIAGkqFn8Iwp1UI=;
        b=O7W+WJa5WCdMGB7rowq7H455TUXePjDy1em9PFzSMdVy5WC6JMM6MFmDs+eCzUTiv4
         mQtrmzrDCcEAtnOvqP0aPzGwv+AGj6SedWke4FY9SS4yGDU5rcFgjZyKbC6Gc4L9gQLp
         00OE9yUeGTgvrLTmAQ6Rvlrm57gNArK++/kw8pL+RpmjLKx0xT8zt6pRj3+9WC4nQmBW
         Wi+isZiZk/0xMtSuSktvDdAhFay7+N/rN46QIlZnhbNSGyqTVIg+xRixpH7d9pjul8ws
         Ee45n53gMLt2ADeKgFCqlc4os/XeFsN/4cobUD2hu3IYQ9q4YlyMvK++q362mZPP/Xqe
         WPUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758494; x=1797363294;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sZc3bzrKIiqqa3zeZd8rvefOGTPOMIAGkqFn8Iwp1UI=;
        b=A4XbUBu7fjjWQYdY6T5cxqFIAQsB7VztX0tGiZW7Gmv+nLHZ9acWKJCKKtIcaaH9DJ
         Z5VxK0EHuY+HWxP2fu9kdzwr3FniLrXY+RaJNN5R5VAcUVm6HAlWwwlCm5hq1PAnKfla
         hNY18jFN0F1gSwX/V863QjrkpL0m1SSJJmhqCVm+nZr6OHlnNmR+p86AVzP3uNcag5y5
         F3T7lSFxnlf1S10Ds7oVI6rsQ+IwnVdZYqPKAGUO6rL8DAWD/c2tpeMqVhJoxFFhEdlR
         UQ75xq0yc9TvGvYqtOF1PedKJsvkYqBk2yAxcFd/rOqB3agfOV9AyG3Ed0EbUVjyDxMd
         ZAPQ==
X-Forwarded-Encrypted: i=1; AL+hErHWVKU1wJ5g30Uu0UBgC3maPX9l6t19IgtlrEV0eYsybOdqYTeRdM+9AeTmgqlHlxhh6n1XLIaJcuqq3A==@vger.kernel.org
X-Gm-Message-State: APuU4Z8SMnCXAF4MPCX4EwrQs1Im6VDT/ICM1D30+6zQh/kL8527DFwW
	jrJiAV+M221Gmoqq9bDzGbzZDxMPj/Sq3yPoXxUbnUpHhpN4a3RBiy3OknTBZIdHVGnEfbHy5EJ
	5KMAMHNjCltl/SFXWBN3YHzj/V0ewy2Rj8g93lpjTphx0lB4CGNl86kPgDoH2ScDK8w==
X-Gm-Gg: AZFdTZcKDEFyjeGEtkrgeaHrOKzebywQZB6hzbNugzJg6anb5TOeALEZknD6wQKuHYB
	xgmh+YQLeRWtMx0/DowdDVJUNzeqhaCc1uuUIDjQx0kPP4M12SYPBdL1STiBB+oRCobtS26yPRA
	BWU83BrqPnqM9W0iG0nqHzu3vjz8OkVkMs+E0ZOnpR3BCJtL/TSdQijLjBXsaQpodnTEDYr6A3K
	n78pSEvUqNpVFmqlnlOIx+p7a7rjBVvDSW3ODMlv06iyKx3fWHExY85dr5B5+LIBcgg96GnIB8M
	eaibVNdBXZjm56/YCixbRetrl30xIiPyPqQyxgBkvjPlsAPf9vEA1/gyLeGutT8L2TJvhnZLUNp
	vDpSYCTs5iIdFlpfl5x5SgODDw6+/KesXQV9t88QzU9wSsOe7jtgriYYbZR4hY5i6TrS8xKSEyd
	TSZ+9MjUw04s+QFQv/x2fbCZTYlNz6NwQk+z2J8rzAKv+PsouXgdcPhsIHzYopChBny5KbN0wN1
	0wi3egusHQY
X-Received: by 2002:a05:620a:1987:b0:949:b837:fec1 with SMTP id af79cd13be357-94ac2eba177mr95693685a.83.1796758493772;
        Tue, 08 Dec 2026 11:34:53 -0800 (PST)
X-Received: by 2002:a05:620a:1987:b0:949:b837:fec1 with SMTP id af79cd13be357-94ac2eba177mr95691485a.83.1796758493346;
        Tue, 08 Dec 2026 11:34:53 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798251csm7288266b.9.2026.12.08.11.34.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:34:52 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 2/5] media: v4l2-subdev: Add V4L2_SUBDEV_FL_PM_RUNTIME flag
Date: Tue,  8 Dec 2026 20:34:45 +0100
Message-ID: <20261208193448.28807-3-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: nunSK7uP30rvuxIX7tdCAqPRUWoNcqQL
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b185bde cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=LCWlJkpBAAAA:8
 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=IjY3aW6mamrkEVxGKbsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=z1lahxahPt366DkPXCx7:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX7S9B7+nWRDSV
 cdk1MXDRg3T23dkOZD6XjwxyVzDeuPI8Zh0kqezi7GdhlyNe4n55BNQCiTCpmKRYtxt6l+hXbT1
 ach0upThMJs8dRv4Hw5+R496sU6I8vU=
X-Proofpoint-GUID: nunSK7uP30rvuxIX7tdCAqPRUWoNcqQL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX4BGws/N0DCAk
 brA8tg08E/9IMT6uw0PmSMJMfTQ4FcFLJ2lAwPoNd+mf4A74Mj/xtlK3bbIM9+4OLTsYYTmOI2I
 SA7bhdNV4m/GNoq4zEkn4MUi9MLxg4yaDeeTdMp8xvAx3tizlOvXRc/0E5otS2Ql+0wyV+arwyJ
 +rlDS68LRY21wVomR15ku/nJAwzd+J5GvgswetYOUGkxMEDh5zlvV9KgaZ8S9SNuj3aDRpIiqoB
 BeExRAKbFEoDeiibauxPIYu4tX8LhjkxjPPZkFFczkbcFxwduIojdV8AAhpFX2CEMOLr9bfPwKq
 Zn4kV6LvOv8DGU53NQNBwNpnJO7ftqZQFQffwEbVF8ITDgoejNycAIk+hjQnqXWLTqNAtOMH/Co
 DkDdEadcRMhoS/lbr/+GgDEeaskmOHbLKojKtY/AvoCS1vB4qrbu1XUGjk+42lmErJmIuMSPI04
 nvbJpxuO1iIV2LcI8sQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

Most sensor drivers duplicate code to call pm_runtime_resume_and_get() as
the first thing in their enable_streams() v4l2-subdev op and call
pm_runtime_put[_autosuspend]() as the last thing in their disable_streams()
v4l2-subdev op.

Add a new V4L2_SUBDEV_FL_PM_RUNTIME flag to make the v4l2-core handle this.

This avoids the need to duplicate this in all the sensor drivers and helps
simplifying the error handling in sensor drivers' enable_streams()
v4l2-subdev op.

This also is a preparation patch for adding support for VCM runtime-pm
management to the v4l2-core.

Cc: "Cédric Bellegarde" <cedric.bellegarde@adishatz.org>
Cc: kieran bingham <kieran.bingham@ideasonboard.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/v4l2-core/v4l2-subdev.c | 12 ++++++++++++
 include/media/v4l2-subdev.h           |  7 +++++++
 2 files changed, 19 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 938fe8e390eb..85559b2d50b3 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -14,6 +14,7 @@
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/overflow.h>
+#include <linux/pm_runtime.h>
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/types.h>
@@ -172,6 +173,14 @@ static int subdev_close(struct file *file)
 
 static int v4l2_subdev_pre_stream_on(struct v4l2_subdev *sd)
 {
+	int ret;
+
+	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME) {
+		ret = pm_runtime_resume_and_get(sd->dev);
+		if (ret)
+			return ret;
+	}
+
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led,
@@ -187,6 +196,9 @@ static void v4l2_subdev_post_stream_off(struct v4l2_subdev *sd)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led, 0);
 #endif
+
+	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME)
+		pm_runtime_put_autosuspend(sd->dev);
 }
 
 static inline int check_which(u32 which)
diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
index 5796e52678b9..75fcddecf503 100644
--- a/include/media/v4l2-subdev.h
+++ b/include/media/v4l2-subdev.h
@@ -994,6 +994,13 @@ struct v4l2_subdev_internal_ops {
  * - Multiple streams per pad are supported
  */
 #define V4L2_SUBDEV_FL_STREAMS			(1U << 4)
+/*
+ * Set this flag to make the v4l2-core automatically call
+ * pm_runtime_resume_and_get() on v4l2_subdev.dev before the first stream is
+ * enabled through the enable_streams() op and call pm_runtime_put_autosuspend()
+ * after the last stream is disabled.
+ */
+#define V4L2_SUBDEV_FL_PM_RUNTIME		(1U << 5)
 
 struct regulator_bulk_data;
 
-- 
2.56.1

