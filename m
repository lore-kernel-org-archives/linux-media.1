Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758500;
	b=dlBKi5ztrNiNfIphZN3B+syRuWA/GRowA3cUxinXyVGVMVxinCsq+HnBCY27e8q5jEes
	 wrQ7cbcdn+XMO1LdAmWt4HQwlS9yqViHxEUl38OH6iM1snnwUU2qOD0Pcef3A9wsd6JYU
	 XKgqoBHgv5Pz3HlOyxOfTKL+zQ4PL6eNl4u4uONPEcUIY4CRUIav/XUL0MEKgIYblTEdF
	 JKTE2oqyyLQFycoyvtohwUIlK6sXfc/k+Ey7SWW8Ox8KyRRZnjdzuhVmNI1segJkm4J2y
	 u4FyAINo1Zsh4B/qmrsOSQq36kU0LpVbhSVtawnZqnCttxezjbSmFIHv4qWNNIvN7nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758500;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/OgPSlcRmzt8/AsGKVxcxJ+xEYWO9H6z0671I4eyBdQ=;
	b=Q/sSIJ9C3Em1fmd1RnifQFl295uhcPB8e1CqpRshIgUQvwB/bzTn24XP1Owg4112odOp
	 Vlm4YWqX3NCLfASLTHOQ/R05IyFRXP9JXZrDs/tutWePKSKH1vnvHu/CbKekSVjzKi9Xp
	 PGgz8Xxgr4KUV9KZ4X5DoAyZpsoDdmWom47B7Z99totghU8xGUygL6ZsM2j+B6GyPU8FR
	 7PeEu7QJaKxgojp6SKTRkZq66rv0DqbmeUOTeOw3Mkl5U55V8qjdzhcEJCzuv5Exe/E7+
	 5C+qZRZr0OnCP1TEXUjz+5wK1UarVFkUipD0nxTCzWDNlj+6o+LhpZUsoGrvn5luz2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JESGaIsK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hR+Hu8/j";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10292606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10292606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JESGaIsK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hR+Hu8/j
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Irx8f1579299
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 19:34:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=/OgPSlcRmzt
	8/AsGKVxcxJ+xEYWO9H6z0671I4eyBdQ=; b=JESGaIsKLnv06iViNfcKHdQ3WdB
	5hixsdVm7xm3avcBSVf2onbv3tMObP7BsASnHZ4VLxofLA4TPL4d8DJTt8hGua1p
	B+RkrFyE9khDvK5fRnaDuGqAUA1AjIq7aJkJ+Rk39eu8MZtRLCyGpZgBR/0Z/VRA
	fWkNoHAtCff1jTGKXJo9PUPir9TBdN+7z9IQwNbNo1kWSGV59fIyv14LOqCeRYC8
	go4O1XkzJLVZmnJR5uzNeKkf/Hdc7d07zVdAxI3iptfydArc8BFRU6r/Vpd8wX+p
	6wZTIPIbPBBGa6TfePeE7+1dze1vFDenEQm0ZA/jiT1NUnJ+4nYZceiAV2Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jee892qtp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:34:58 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f37c94ceeso237108585a.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758498; x=1797363298; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/OgPSlcRmzt8/AsGKVxcxJ+xEYWO9H6z0671I4eyBdQ=;
        b=hR+Hu8/jtUTiXA5J3PiUH+U/t430JJGjpDy4f6WQVV1hXOuuBxVM38cUBdhmod7icl
         8XIdT0/pSrEbDUw9vE7KUDx8VzYn7vAVBz+2oarScqZcB4w5IWiEVcQTz9kuz53DQiZv
         +CMwC7WH0m8ZkcBi/EfyMk5FFQNVgKCQiUHxkankI2t3JM3eJepNgQ6bd2DhXvSdrWTV
         fnomRV+CY7nShSHgZr0nQf7y2Tq83OMnvMT4sc2xBr4dnMEPiXWuhT0D5/f6Lkbyh6VN
         XQpdo726mAXNmhXp186BQRvAZ2Z/HzlZnV39LnHzYnpHpmWhXnweLxu0n5HyAA4uJ6Qa
         vYNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758498; x=1797363298;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/OgPSlcRmzt8/AsGKVxcxJ+xEYWO9H6z0671I4eyBdQ=;
        b=G2lr3pMa0+riNlZqHEAucL/iPYcoyBcQIopm8f3lnNzMbkRQH2Y9+fonLTW1A+jCz2
         KJ/NaowAD9JsICAYetNiO4LymR6u2iTheEjCTEZeCBAFTiT26lm6xq1NiJBUD3aPtdIS
         EGoZ+d9EO7kK4uLVj7AgzQtGRPo0Km6huNmXIyDbXXYS34hXYMDpcLzlNR7i8W5+XF/I
         5pFQdiPdJQMhFDY9xy2ENOBFfeIMk0tTxBcDJmnMa8naBZRTbrydywIbKWLUMDBgYoea
         uymQCP7dD1lLOsV2omvSLz6BMTHKg5iKc4TeiwB31Dx8wK+K/QrNb7Sxl69HSlAfdX9d
         8BkQ==
X-Forwarded-Encrypted: i=1; AL+hErHO1tH+ahDpcRlEpkYnbxHKA0fKC4Vb1W1xHOPhR28ms1vo53sUGpajZNQLrU9k4CddbJapjUQHshBy8Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z81fnZFmIa+C8Qn5S+GoPvpa+tUF+3TvXd99sAQmOzSsfUP4LqB
	7lDvDhX4DaFMmSxLS6HvYucWKiFHkpXtNvKue8Ltm4wpgic1UrWRN4s9fJ4oa9WyXTR72gsYsQQ
	OaBmd+QD69cqe0aLGkatTK7WFwOmsROyrC1qjQAhcd3i41v2YeZY/gxg7SPMoweVijw==
X-Gm-Gg: AZFdTZd8arhvzmPosSYo2hOfYV1uxOVMXJK/RCJMuasujJ4eWQ8F3ko0GcfInB7EopK
	xLFeERkEH5356ZCWMc5ledOJeEqxohk/TnEKUvoRjjU0xJsC+vV3khXyTWwIq72FrkSnbu/FUhZ
	tNHBK25LUsgQUOzdsPGV8CDbyzECOjTDi8bEYmE7VKJEHyA/Wr2UcULJjfMRgWBrSKcCddSOHd8
	A+TENOpdSVQeLmb2L8vI6TxGNyt4GSrku+XEGhjqzIY+F1iEE4I3TdqJeJDHqs1Lyy7ozelv+ul
	3D1FwDsiZaXcCCJ387w/YC/+MeNST7V/CRw7vx5Nev2TGAtLx8oZSAp3Mpcc3PaifL3ifvlnkDM
	/OUY+z8f06ySx2d6RSgDZj7xpFM1Hb55eEVfZ16RQ8zqGGnh1A+tqDFvFY0uly3/Yq93sxpGme7
	EpiicH12ybvophNU1P2jGH83Rwn8jnRv0nfeQQiMpvDIXhv8KL3X9TAPonS4SiIzD9mH9s99g2M
	kSXJg7n0dtO
X-Received: by 2002:a05:620a:17a9:b0:949:b99e:1d6f with SMTP id af79cd13be357-94ab428d7a1mr586979785a.0.1796758498096;
        Tue, 08 Dec 2026 11:34:58 -0800 (PST)
X-Received: by 2002:a05:620a:17a9:b0:949:b99e:1d6f with SMTP id af79cd13be357-94ab428d7a1mr586974585a.0.1796758497487;
        Tue, 08 Dec 2026 11:34:57 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798251csm7288266b.9.2026.12.08.11.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:34:56 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 5/5] media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
Date: Tue,  8 Dec 2026 20:34:48 +0100
Message-ID: <20261208193448.28807-6-johannes.goede@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Exoyr2FQJvGd0KlvLRP_siQLLGFIhfVj
X-Proofpoint-ORIG-GUID: Exoyr2FQJvGd0KlvLRP_siQLLGFIhfVj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX6sfolsXtA7to
 moXlux5t33v8EYp12kw8vlIUmzs/dDHQSDG6WkO1zwgD/5D89vojgb63KNpSwtTtwJIvrJUIqCg
 ueFjHYE9H/mQFY+s1jEhKqwv3Uptv6G+UxhZUIJmNqYIkcGwFF3nrl7zkmaSIf7JDcYujFi1l+t
 eJqDoQFQPeBWDNGN4HbKTDrXZyf8/syhMDfmd+6BZTC3jG0dGDU3mxIOsvvC7mfLB52RTLJ2TEB
 IwkHUB723kBx++OKVTnUfrID1aY4Pi/bc0HCj8J3h1xYViC3quacqyUAysWgNXIdBSTzNceAVaz
 3E9LY9VTrfJb2rKO9RWS24PYbtfZRJFULxZ8Vh26RRrgjAzNnWlJApUXM9NR8N0DDEBRNgKvZTw
 DFKaKr9qt3r1hEd4a90/Oic+d2DEsLqWmUkhHkYFIBnZQf8PExLVmy5F/lTqNiAC+VWZxaywIzM
 KJt+88xuoRotxWGOpvw==
X-Authority-Analysis: v=2.4 cv=KIvPn1Fo c=1 sm=1 tr=0 ts=6b185be2 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=8FRrMSYk0ilQ4XWwPb8A:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX2NVmHD5eMYAY
 e+O+Gb+IniOmiho9TCHZlqjEkMVPEygMFaGXyn//6uPntCUd4F9dWOC3KpCpwLAGuRJ5BSRAPdp
 60vE8Nd5KEphKK9KLTg4cFKKwcU/fis=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 bulkscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

Instead of doing the runtime-pm get()/put() on openening of
the /dev/v4l-subdev# node make use of the v4l2-subdev core
V4L2_SUBDEV_FL_PM_RUNTIME power-management which calls runtime_pm_get() /
put() on VCMs when streaming is started / stopped on their corresponding
sensor.

This avoids needlessly powering up the VCM as soon as userspace
opens the /dev/v4l-subdev# node.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/dw9719.c | 21 ++-------------------
 1 file changed, 2 insertions(+), 19 deletions(-)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 3b7ba88fd67c..0b0fdb401ef5 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -306,23 +306,6 @@ static int dw9719_resume(struct device *dev)
 	return ret;
 }
 
-static int dw9719_open(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
-{
-	return pm_runtime_resume_and_get(sd->dev);
-}
-
-static int dw9719_close(struct v4l2_subdev *sd, struct v4l2_subdev_fh *fh)
-{
-	pm_runtime_put_autosuspend(sd->dev);
-
-	return 0;
-}
-
-static const struct v4l2_subdev_internal_ops dw9719_internal_ops = {
-	.open = dw9719_open,
-	.close = dw9719_close,
-};
-
 static int dw9719_init_controls(struct dw9719_device *dw9719)
 {
 	const struct v4l2_ctrl_ops *ops = &dw9719_ctrl_ops;
@@ -373,8 +356,8 @@ static int dw9719_probe(struct i2c_client *client)
 				     "getting regulator\n");
 
 	v4l2_i2c_subdev_init(&dw9719->sd, client, &dw9719_ops);
-	dw9719->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
-	dw9719->sd.internal_ops = &dw9719_internal_ops;
+	dw9719->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE |
+			    V4L2_SUBDEV_FL_PM_RUNTIME;
 
 	ret = dw9719_init_controls(dw9719);
 	if (ret)
-- 
2.56.1

