Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288049;
	b=t4K2BW0xzp9Cvbwft9j9ffN8IZreH4Ajg8v3V5dMqXSwTbqZ/BFVUELaj32T5E4GNXkP
	 EYJJD9xquTns0boV12Df3J6icJKSXpOPkUHXe1As1zr91nhGKxRUfcVXucxgmjbsy1nId
	 5NWKoec6gWjl08vWQphOttQfkX946h+pCAx2CC/lwfAAhK9W4+m3A0jtuCZ+TuoU/rsAJ
	 Q43+/+VYV2otnf1pxJv8b1JZtMYQW2btOYNlc8a8nT6ygZWojyB5iFij8Hwr+yztt1Zrt
	 DKG59vow6iS1t0EDE/ee5wnVQmMak/J1m8DzNK0+PaViorc8NU3nYUJiec6tj6o3NLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288049;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=11sjZ/MT9GWXSLLEdMN2KjWzetotfBpLD61WPx8sCcc=;
	b=4WHr6zWDzI1dvLK6jrtwfg+G8gL1Tto98Kh7rFptHJ7W5kgOAM0llPFHFZbV4lhEV3sm
	 TaVDzt5tPzlpZYwDUO8zOvF8HrkY0hvf0EjFg6dToIUob0ijMSN9KbV/vbfENd3w5+jFG
	 xaySohUFumrm9K5a6n5zB/7C0Oe8d/M/yPcMOPaHZ/V0Sym0YKAimMpLhqQ5xB/qOu3jG
	 0sp83deGxbSBnfSjlIAXEz/iZgJXF2XYTlheZreEPmaLbAOvw8Q15DiGukk+Sko3ORWWb
	 9idTPwV8RF9EaLgCdM0hzoah0PFXrKFMn5GQArJgMhbM1BF3AuMKDODU8ZwMacI1oDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pu1qhDpe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wvhgpzpf;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D431C606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D431C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pu1qhDpe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wvhgpzpf
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BELC7FD1970784
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	11sjZ/MT9GWXSLLEdMN2KjWzetotfBpLD61WPx8sCcc=; b=pu1qhDpeVJ+WLFVu
	QEGlmMzr5G/QdhwOc+GdRTaHuX1awGXBWt7zLZUUazwPb5fVTQUew6KfqKv0scmM
	kqEECsy5EaeLKzNWxpufrQZ8GvQ1Bdb/+UA1DX4ZVtOEMmBCawT3Rtck9J8eFbMr
	2NGOoijcvsP7wvP4rSo+8LB7vkH8OEwtiOwT+nPqDjG4sJqZVG8Y6jYqJPZirD1x
	zHvhxrtOe3aXB+q6wDbp1ei4J4fv68DTcGlc54r9nI9zdDexjlxTAIAZfRv2ouje
	Povz0XelKU/SjQsA+2ROsD+tMl0hJY350ajEPd++2avVO/M5Gs/urGmFgixAax/L
	Ja8ALA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5s891n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:47 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55fc89a25dcso10028851cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288047; x=1797892847; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=11sjZ/MT9GWXSLLEdMN2KjWzetotfBpLD61WPx8sCcc=;
        b=WvhgpzpfvoJvtq+/FcoTqLD+gvMA+H/InLRJQb1umGhDYHeVloWd7XP3zCURGhndy0
         sP1lLR34cuCebjH6pXRPdYPB6gdmnx4tiArXxlaaeF9s7gpEKRxMFz1O+l74awF9iGBU
         SCRECnDfqGYQiQsj/nKV2om6bK1YSQEGSd19NGo51oot+KHXqBkBKUiUmpaAHG7Xqg7D
         EgQskcbyyW2fekTnAZQHEH4hh+TYcEb6DypTMBllkdCXv3+lJczl1dHYhkx2mnQWqWpX
         5nqoMPh0IUnoyed4tP++arJyIg+RY1MV7IGc4EA6D6ZlMPyGCB/qTxdrjxdqEb70GaOw
         PgJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288047; x=1797892847;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=11sjZ/MT9GWXSLLEdMN2KjWzetotfBpLD61WPx8sCcc=;
        b=mEYWbs9DPcoGInfbSNlx8Ewt0DE1AwR2gWOylAQ5hOPRTShUGryUB43y5Kv96fQYbW
         YgfDn1Vg+zu2AJTAa05jFhELR1TVzo3NYS8dU1vI21hin0gZQpbjJ1W3/KbvvIB3PkNe
         1/2Nzs8OkBBhCyTePg1IDpjMRK93Ixj/pRfLY8roChVVLdYDSy5zKDdMzjv79ttL//mK
         aKmeVAvf0mlEK8wMlgNN9HvvYsp8ivzzUSBsES4h7XR0BytYZd/lChnU6/6sALKa/D0L
         uKgOys9JKq8ffAzZCJXjpV2bzycy7AxwnO86xtzWWkt3uLYSnEtmAF3kV2bX92C76TMT
         3qVQ==
X-Forwarded-Encrypted: i=1; AL+hErHE6hq37JZr+YaulCs+qxYg1cNKcgRQl6ojHMhiaiAPVsuSiJcUuvKq6CWe6Cj3DDErkMQZ0aSSx8fLBw==@vger.kernel.org
X-Gm-Message-State: APuU4Z80UurafWm6E/dxUcBmjfH8xYj/k4GaZxu83BhcXUyac45WySdU
	1xqll/MZxVwRaZLifNlz8jmuVMhfezU3x3AtYN8F9ErNIEby/pcsrMmHS25GzTvczX5y7YmDqkY
	DRB5HhBcrFJVHliM/MjFBtpxoRLWtcr806TA2K18QvXQWyu3AHWfnfc9uOXn1+0svDg==
X-Gm-Gg: AZFdTZf0GcIrgu/U339njoTerEaUCdXteFDNSulRPa5jjcuh9qc/IFBBuZ5OG5TjCQD
	7wMo1TpT9l12IzbkjcMfAZqo2ZWZx0tRvACOMAHGqTCFQkt4xS1W+bpcTeRfVlec4XwJuqMKla6
	ROfqWfIlrswGal7yVowF0AJJENgXyCdyXGSoGJWOd/kpMyi6xyg1Y7jq7svo+OyMnoIsr9RISRS
	O+oUK0BsOrP28l7g29ijtTEKM+fEOc3wC+2pbr3F9S5UDiEN7Iz0FC/PUqjALffeufaFbj2OXMQ
	/Y5SIrYbCSfjER9C3wefIIWh0ibAzoricZEIjXrqt1TOpVfV+8bDgNp3/4e1lZZW0+0GBV/fqVM
	FY9wmN8WjhUFjrBX0+QPRcLqY0E58lDqZ8sF3s37vr1KzuowaRCIz6wNFtnN1QEnJ7ahNepvm2H
	1xH3D0dDm/TlTbwH8+PtfLefEJVTqf/sD8GVnADVk2JtBjnxRsvIg6gxUPxaOczriu6lmPyjQuD
	zW3RAQCYHKquwOcg3///pI=
X-Received: by 2002:a05:622a:5d1:b0:55f:f5c7:cb7e with SMTP id d75a77b69052e-5603008d372mr8313801cf.34.1797288047063;
        Mon, 14 Dec 2026 14:40:47 -0800 (PST)
X-Received: by 2002:a05:622a:5d1:b0:55f:f5c7:cb7e with SMTP id d75a77b69052e-5603008d372mr8313411cf.34.1797288046469;
        Mon, 14 Dec 2026 14:40:46 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:44 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 4/6] media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover VCMs
Date: Mon, 14 Dec 2026 23:40:28 +0100
Message-ID: <20261214224030.5039-5-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfXzYXU/UFyOqyP
 rifiekl4PWHTlZFL1sGVVtAAXfHAbNvHAsl72tmBq4PeGfTEQS5qGSmVTTFeMsN9b2nm1utoG3/
 Gzl4FuZMEgD5r5VlukV3cKQhHoDkrtI=
X-Proofpoint-GUID: Xf4w_rKCf1kvAtYhXxQ0hB0uazI5dJFF
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20706f cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=LCWlJkpBAAAA:8
 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=ATWwPj0VKlDb-S9AXt0A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=z1lahxahPt366DkPXCx7:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: Xf4w_rKCf1kvAtYhXxQ0hB0uazI5dJFF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX0b4KqQfYx7eB
 5fQT1TcsSCkyXO3hpgl5PZaTPYB0xNRK8eZEKVQ086G+nN9c0UticpQrzpro5WUQXN3zv5Hmj/B
 pLWGJj1IWTycobeFjpX5A/ehwxsPghISAhEzk7LHQFfHVYJTGA2oXR/3Jj0jiVgofOA07ueBhmv
 B3DP+bcsVpFs45zw9+CE6UqCLRRTfd/yhRhPXFY+11cv2sXJ+l/N7XWBWaOf98ZSjTzY1PvlmUI
 yaV/DoazLrQwa6WtM/CPKrWH9GRP5o5BfcsK3081QC1SW7I78BQNXTKpMgs28ZXqQU9MDfkyvL1
 Qfa8rt17faS6MhFvGU89aaE2AS8mEow5G3QX3kpxWm7OfzBz8IUpKwY1k0ow+brkqqDO4YcpHdy
 oP6r1C01FDy9HLpCurA3fxsItliZa9oaHgXXxiMX9lcmEd0cbhjheWO/wL9YC8y1meH0bYGnPk4
 LGHiSTRaXf+DSmrdEmQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140090

Currently VCM drivers power-up the VCM as soon as the VCM's /dev node
is opened and through the runtime-pm device-link to the sensor on x86_64
this also powers up the sensor.

Powering both up at the same time often is necessary because in practice
the two are tightly coupled, sharing the same I2C bus, regulators, power-
down GPIO, etc. Not powering up both together can lead to issues because of
e.g. the unpowered one pulling the I2C lanes low.

Powering up the VCM and sensor when the /dev node is opened is undesirable,
without a VCM sensors delay powering up until streaming is started. This
allows querying / negotiating capabilities without powering things up.

Sometimes a long running daemon like pipewire may keep the /dev node open
all the time. The kernel should still be able to powerdown the VCM + sensor
in this scenario.

This commit extends the V4L2_SUBDEV_FL_PM_RUNTIME flag to cover VCMs,
allowing VCM drivers who opt-in to this to instead have the VCM powered-up
at the same time as the sensor when streaming on the sensor the VCM is
associated with starts. This is much better than keeping the VCM on all
the time when its /dev node is open.

The new sd.vcm and sd.sensor links are managed by the v4l2-async code and
are protected against races by the v4l2-async list_lock.

Note that there is no protection against the theoretical case of a subdev
being unregistered while streaming. This is a generic pre-existing / known
problem with the media-controller / async framework.

Cc: "Cédric Bellegarde" <cedric.bellegarde@adishatz.org>
Cc: kieran bingham <kieran.bingham@ideasonboard.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
Changes in v2:
- Change clearing of sd.vcm pointer on unregister to use a back-pointer
  to the sensor to avoid needing to call media_device_for_each_entity()
  which causes a bunch of locking problems
- Clear sd.vcm (and the new sd.sensor) on media_create_ancillary_link()
  errors
---
 drivers/media/v4l2-core/v4l2-async.c  | 26 ++++++++++++++++++++++----
 drivers/media/v4l2-core/v4l2-subdev.c | 22 ++++++++++++++++++++++
 include/media/v4l2-subdev.h           |  4 ++++
 3 files changed, 48 insertions(+), 4 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
index d58e8203f49f..e9655c7f3a60 100644
--- a/drivers/media/v4l2-core/v4l2-async.c
+++ b/drivers/media/v4l2-core/v4l2-async.c
@@ -316,6 +316,8 @@ v4l2_async_nf_try_all_subdevs(struct v4l2_async_notifier *notifier);
 static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
 					     struct v4l2_subdev *sd)
 {
+	lockdep_assert_held(&list_lock);
+
 #if IS_ENABLED(CONFIG_MEDIA_CONTROLLER)
 	struct media_link *link;
 
@@ -330,16 +332,32 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
 		return 0;
 	}
 
-	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
+	if (sd->entity.function == MEDIA_ENT_F_LENS) {
+		dev_dbg(n->sd->dev, "Using %s VCM\n", dev_name(sd->dev));
+		n->sd->vcm = sd;
+		sd->sensor = n->sd;
+	}
 
-	return IS_ERR(link) ? PTR_ERR(link) : 0;
-#else
-	return 0;
+	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
+	if (IS_ERR(link)) {
+		sd->sensor = NULL;
+		n->sd->vcm = NULL;
+		return PTR_ERR(link);
+	}
 #endif
+	return 0;
 }
 
 static void v4l2_async_device_unregister_subdev(struct v4l2_subdev *sd)
 {
+	lockdep_assert_held(&list_lock);
+
+	if (sd->sensor)
+		sd->sensor->vcm = NULL;
+
+	if (sd->vcm)
+		sd->vcm->sensor = NULL;
+
 	v4l2_subdev_put_privacy_led(sd);
 	v4l2_device_unregister_subdev(sd);
 }
diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 9e911174e2ef..c5bfd025b318 100644
--- a/drivers/media/v4l2-core/v4l2-subdev.c
+++ b/drivers/media/v4l2-core/v4l2-subdev.c
@@ -175,12 +175,32 @@ static int v4l2_subdev_pre_stream_on(struct v4l2_subdev *sd)
 {
 	int ret;
 
+	/*
+	 * Power on the sensor first. This assumes that any I2C transfers for
+	 * the sensor are done from its enable_streams() op while for the VCM
+	 * the power-on will also involve I2C transfers for initialization and
+	 * restoring the last written focus control value.
+	 *
+	 * The sensor and VCM are often thightly coupled, sharing the I2C bus,
+	 * regulators, power-down GPIO, etc. and I2C transfers to the VCM might
+	 * fail because of the sensor pulling the I2C lanes down when off.
+	 */
 	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME) {
 		ret = pm_runtime_resume_and_get(sd->dev);
 		if (ret)
 			return ret;
 	}
 
+	if (sd->vcm && (sd->vcm->flags & V4L2_SUBDEV_FL_PM_RUNTIME)) {
+		ret = pm_runtime_resume_and_get(sd->vcm->dev);
+		if (ret) {
+			if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME)
+				pm_runtime_put(sd->dev);
+
+			return ret;
+		}
+	}
+
 #if IS_REACHABLE(CONFIG_LEDS_CLASS)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led,
@@ -196,6 +216,8 @@ static void v4l2_subdev_post_stream_off(struct v4l2_subdev *sd)
 	if (!IS_ERR_OR_NULL(sd->privacy_led))
 		led_set_brightness(sd->privacy_led, 0);
 #endif
+	if (sd->vcm && (sd->vcm->flags & V4L2_SUBDEV_FL_PM_RUNTIME))
+		pm_runtime_put_autosuspend(sd->vcm->dev);
 
 	if (sd->flags & V4L2_SUBDEV_FL_PM_RUNTIME)
 		pm_runtime_put_autosuspend(sd->dev);
diff --git a/include/media/v4l2-subdev.h b/include/media/v4l2-subdev.h
index 75fcddecf503..bbdc4f170424 100644
--- a/include/media/v4l2-subdev.h
+++ b/include/media/v4l2-subdev.h
@@ -1061,6 +1061,8 @@ struct v4l2_subdev_platform_data {
  *		driver. This is	optional. If NULL, each state instance will get
  *		a lock of its own.
  * @privacy_led: Optional pointer to a LED classdev for the privacy LED for sensors.
+ * @vcm: Optional pointer to vcm associated with a sensor subdev.
+ * @sensor: Optional pointer to sensor associated with a vcm subdev.
  * @active_state: Active state for the subdev (NULL for subdevs tracking the
  *		  state internally). Initialized by calling
  *		  v4l2_subdev_init_finalize().
@@ -1108,6 +1110,8 @@ struct v4l2_subdev {
 	 */
 
 	struct led_classdev *privacy_led;
+	struct v4l2_subdev *vcm;
+	struct v4l2_subdev *sensor;
 
 	/*
 	 * TODO: active_state should most likely be changed from a pointer to an
-- 
2.56.1

