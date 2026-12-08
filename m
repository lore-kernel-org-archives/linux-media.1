Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758497;
	b=TwHj4c4GAuQLF+ySknVoY06+Jsg7QliJerBtP7ZEFEvnPOsCj8P+bKeAVT6Vbed7N8Qg
	 GSTeGlfkrCeo57N4GtycIAjaD/Kng0ly8JTEtf5BCvHlAPsiLWR+c1gQICayMiRo588cu
	 /ycBR9u0PJFpigDvn6THD+NIxV6hQ35m/YOp+bhKlFHM2r81dSdDtTKoTa6XuWbHGGbOS
	 11ztXFgdXvml8Ow4n1MznHrLuileKg2xsZQv+CnS7nRundjQfcoZ72+ioNrmY+VzpTEYV
	 ETKu5/BGYhegetnhcfUJXuT+VXsSBUTvifu0W+FtnDKoL9S6i+cktoI08l8glWGUyTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758497;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=l/+3qCtYzFNT/CF9UAS77Lu50i7h+Hf862Hmh5glQpA=;
	b=EdMhy2oyS48U2imOXnLdIHd6gI/h6noJNsDe4UK2UoRAVMU+andheJQbxiSW0ehVi93A
	 +XwHwCYnJIGJu1NL3ap9OuA3/jhi5OBC1eYKp7hVMGEPbx/s0Iu45MvnoUA3WoJ2MkS/k
	 1/UffKXUuj8luMHYSgWwO15fmN9P4nzKoDy+IyPXtH/KcoQthF/bu/SPm5tGSYCHDoLGy
	 BIkBqsk4FfIdXcvprqF99NfBkvpXqUlW+Xh121tkdfGafp34lFuG1yWPRB9v7w70WdLDn
	 rpTfnxWD2kgKVkPu1zUk5RM0HmCXkSNDoCUbGZvKRVeLtaDIS7XeWOr7/LGfYzbvqBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkHF65pC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kTYN+soN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E846B606A336
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:34:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E846B606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VkHF65pC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kTYN+soN
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8IqS3L145386
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 19:34:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	l/+3qCtYzFNT/CF9UAS77Lu50i7h+Hf862Hmh5glQpA=; b=VkHF65pCYktZUY8T
	w+ZdH0ZnIsxqS1a2AY0bdGrYsbBYgNyG+QH1nWykBZQGsU66MNi1MaTj7vg04Qec
	MopMkj6edoEQS6+Y8uoU/ehYFilV0aYeppfMsGlrBHcFLNN8LLIed9i5H8vuhDP0
	qWnFksBiKxu5al1ayKzmXwUiAt67+44Si1cD+5xtZiKt/tCbJvyDfR+rAkFEgyrf
	VRFH5xEQxH7h7gY3NvEYHH6N4Zz1QfWuU8FUvujx5SI2V+hXwc9pykEghb0iq509
	cTKUwH3VcU4OJpNHY20yJUwDQN/MuFQHcieVMA51iiR0lxvZVEJDB8UhO2zk/zd1
	aDWvnQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee3narh9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:34:55 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a75bc3ba8so36379685a.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:34:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758495; x=1797363295; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l/+3qCtYzFNT/CF9UAS77Lu50i7h+Hf862Hmh5glQpA=;
        b=kTYN+soNhX0M64G9ynjoCFlWln6FwEw6iLSIabR2CgyTpdZscfPedgc6oSPrlbW9CE
         QO+VoQi5qOoCHs5LJ+ap1SWAEcKyi5HQgLCdBIetxDZe2JNLnxFEnLaJdCK09Ia5t/CL
         epJv16PXqU7ETuttmCXn7SNogPVaLWJrx3O8AC5HafcNDa495fqtWahYQT92Z+IsY23W
         9fWuC/hc+thsQ3B5qCQ8vLFvBa9gel8sTsWGN9NSx3w+lFp52olSoTzE2rq7M+cGRC6P
         QF7wq1rtENeSiS9K3B/yNIG5LXT0PkI33U9HMEdOv2NKTSuvHCjo0A90HeRRWHyYazsN
         wd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758495; x=1797363295;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l/+3qCtYzFNT/CF9UAS77Lu50i7h+Hf862Hmh5glQpA=;
        b=X7wJz9qoQi3SA4fr0BqEZJemVZq1BHoOoaRp5tY+Nk8r4dSL2H6HYNYzoxoQzzAt4l
         yRtV9+o1sZcMFuOosVK7p0ViN+fi+imfhHVT2C1eFWtzcj6VvpKJAHBxYVySFz4mcSza
         TiGOncKlBRccPdBa4MUX6Coj5ACOgE6G8o7sIzMALt0LfuvR6EFELvPetMj9mleB7w+N
         ixEuTw4k1dOQ2paubCBa4T9yetYB+9L09YhcIm1X0gglp5zzhzGTY5Gw8C2pKg7WoNF2
         MSGHmFS22Rd/JximucY+R/W7j0niui6PplhqRzcOKGICMXbEn4Ank5mTwcV41zgY7tuf
         FDDg==
X-Forwarded-Encrypted: i=1; AL+hErHI/ynJG0O6LNiUku5W3ZgCw9lK9oJP0j2kOf9EkoHMUUbdMcjuAQGqHEoa8t82YjNz4tXMqcIVhLOReA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/w15AhjyMnSsPUDk6tFskDzAEWeTr2MPXPKwZoQgvLFcDF5Fnw
	G63MF5S913PreCfimnhcqiFBPmuw9wpB2wZu7Rw8QjNOHfWE33RYunY7lSXDWTSGvHw1f0rkvj8
	sT2tMIJMXDiQ9na4akSHftcrJOFI52MKlZBvTDjp5+DJtzmksi95xlM4NhN8rOwfCE+wQC6r+hl
	s9Csw=
X-Gm-Gg: AZFdTZeO82ea+uikJr8NT0hF4sI6qst/NZnfPTOGTwMWeA7IVs3InDbu3VHuod6Imwl
	ETYhk1LVKdwSrh9mvUVlNqhY/LrLQEMoJv8uBItnW4vKzSaH3J+hv3oPjlQDQLZq/ezSrRMH33J
	C1CjPEAT+n2ZUuM5GH4XfdSJbCU9d/9JxBfUBYfVX1nVpC5vVw/RdU60jwNy3ZNyP3QslgvtsqR
	EVZ7AwBkt4jvaf7Rfh3N2NSCzEHcwOgCLL55iDQiSHE+DgfzynmQO4cXeckqj+h2OfbcTWq2D9N
	myFzBCsSeunpApyeAqdT+TdZ3EiGgqV/k03DpitJCb+okM+r7nj1HSrbOBCaXRXaLyA3Bx8FFam
	+BDnIniz7OhaXyhuROenLhPySpxbZZ3ottjLJs293O2VvVo9UPkuA800sX+23vmaFbslzA6ReKA
	jVf/S4eSVjF2fDuPUUryu3PcgNfSB32ZcrlB8V1dOUiL++fp1np1aMRzw91AxVPyI+Asj9/FIJP
	t41baCgXbG8
X-Received: by 2002:a05:620a:178d:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ac2e9492dmr96913085a.54.1796758495203;
        Tue, 08 Dec 2026 11:34:55 -0800 (PST)
X-Received: by 2002:a05:620a:178d:b0:949:70ec:7e8e with SMTP id af79cd13be357-94ac2e9492dmr96910385a.54.1796758494716;
        Tue, 08 Dec 2026 11:34:54 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798251csm7288266b.9.2026.12.08.11.34.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:34:53 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 3/5] media: v4l2-subdev: Extend V4L2_SUBDEV_FL_PM_RUNTIME flag to cover VCMs
Date: Tue,  8 Dec 2026 20:34:46 +0100
Message-ID: <20261208193448.28807-4-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: KIqPHyUdIjX4iQl0a6CkVjEw3SfztIM4
X-Authority-Analysis: v=2.4 cv=WZ+Z+EhX c=1 sm=1 tr=0 ts=6b185bdf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=LCWlJkpBAAAA:8
 a=P1BnusSwAAAA:8 a=EUspDBNiAAAA:8 a=r3_Ca3y5ogDXqBua3QcA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22 a=z1lahxahPt366DkPXCx7:22
 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXwze8Lunf7bJb
 Ds8G2gSuD+q2Ugd/+ygTDWCh250pyZXm0xYt5u745iAZ6LGpVYgTFOyU+I29VvSIKtywRCd0aEI
 LwtJgHZnsl4+vtnY0BYq2+Wi59OQWrs=
X-Proofpoint-GUID: KIqPHyUdIjX4iQl0a6CkVjEw3SfztIM4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX1x1DmZqpvFlP
 5tOJAAarvDtHIxV1VYRAOooZHxYPEcbRohoE8gpB5BOuIX+ameilaT3GZCmyHoGXZQ1YHFtSeLu
 YKHx2YKAXHY+UdHb1uPTWqWUEY2jRHs8FF2i6LhbW1UjxoKgijnP953BDrIpTcjf+VstCy2FiE8
 wg18SvGt3rglseDjWCCJvHON/gK1n1u2Y9679cQnancbZwZNkrcz/N6JbfoBHRNE1vIe34Ac+Wz
 4MPPEj6DHNZw7YbBYW7a7tEmbRIw7NTZDWB8zVUYl8qZpP7kzR/dAnJJo5CxBI/AzI+xYKdFEi6
 1vwI4Zf59w8MlxtaN5j63jog1/o4YUfHROlPe3ARZdn74c3BZl/GtDlHGvrSu6DwBvc/C//ElyN
 F9rtH3tGCSSIZ+oG6Celm5A0crt3Oh6fTfv5BDOPWBKIH95nrXspYmtg2Jgonc4nckdUf7ccDUQ
 smHKqw0GgSWomH2gpWg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 clxscore=1015 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080070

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

Cc: "Cédric Bellegarde" <cedric.bellegarde@adishatz.org>
Cc: kieran bingham <kieran.bingham@ideasonboard.com>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/v4l2-core/v4l2-async.c  | 20 ++++++++++++++++++++
 drivers/media/v4l2-core/v4l2-subdev.c | 22 ++++++++++++++++++++++
 include/media/v4l2-subdev.h           |  1 +
 3 files changed, 43 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
index 460bf3dbbb88..473dd2dc1120 100644
--- a/drivers/media/v4l2-core/v4l2-async.c
+++ b/drivers/media/v4l2-core/v4l2-async.c
@@ -330,6 +330,11 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
 		return 0;
 	}
 
+	if (sd->entity.function == MEDIA_ENT_F_LENS) {
+		dev_dbg(n->sd->dev, "Using %s VCM\n", dev_name(sd->dev));
+		n->sd->vcm = sd;
+	}
+
 	link = media_create_ancillary_link(&n->sd->entity, &sd->entity);
 
 	return IS_ERR(link) ? PTR_ERR(link) : 0;
@@ -887,6 +892,21 @@ void v4l2_async_unregister_subdev(struct v4l2_subdev *sd)
 	if (!sd->async_list.next)
 		return;
 
+#if defined(CONFIG_MEDIA_CONTROLLER)
+	if (sd->entity.function == MEDIA_ENT_F_LENS && sd->v4l2_dev && sd->v4l2_dev->mdev) {
+		struct media_entity *entity;
+
+		media_device_for_each_entity(entity, sd->v4l2_dev->mdev) {
+			struct v4l2_subdev *it = media_entity_to_v4l2_subdev(entity);
+
+			if (it->vcm == sd) {
+				dev_dbg(it->dev, "Clearing VCM\n");
+				it->vcm = NULL;
+			}
+		}
+	}
+#endif
+
 	v4l2_subdev_put_privacy_led(sd);
 
 	mutex_lock(&list_lock);
diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
index 85559b2d50b3..2fb13328a16f 100644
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
index 75fcddecf503..020344f84520 100644
--- a/include/media/v4l2-subdev.h
+++ b/include/media/v4l2-subdev.h
@@ -1108,6 +1108,7 @@ struct v4l2_subdev {
 	 */
 
 	struct led_classdev *privacy_led;
+	struct v4l2_subdev *vcm;
 
 	/*
 	 * TODO: active_state should most likely be changed from a pointer to an
-- 
2.56.1

