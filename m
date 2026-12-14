Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288050;
	b=QVEZTbHCxNSUOmblcbzslHYB3z7LFNiKqY1FsGKyb7a916E3Cr1ITtFEfnAR7xnA4jo0
	 CPIQ96btV5uMUvrT+CWX1cJlQqKVIsuoCT+C4eRbWMQ8yyA+YvbUyMOYxAR7+WwGuQb5h
	 C3PSD+qsuHtbF1S9lINRxvHZt6hdP++o/VOmXvhGHwOATMTkIXIOjycuuAQLyHPs5KWY1
	 ETFJ5cG7VtV+83vBFdl/XPm/jcOdTXoA9ldzI+nZ1WEXeZahBrli0emZ9snZG1vTe9YEO
	 lbmynvJleZzi/tqQJmwqCOKPahfQxzJXDGRlqaY4R75Eem5SehNXQEqevtYDEasQdSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SZlFtJQGweNaYA+4vURetH/qWazH20mv3KZYuGxLmQU=;
	b=Icv9XlJTmcHjs2GJLtiJz2YRFrcpREWYyT7gmC3t9ewVQTertgbjo8Jx+ql1dWYM+6Uy
	 j3j8mRO5TeFnNnlLND5ULWWCTeoh+hCWBw9F8QvC+zKKxai3wRf0ssNyQz2hHKA2zb6Rc
	 N3KDPQUNuyVU5AzMAJQywFy1+tXyaubP+6X8Vu54vw5TRs4b2w1Avw4x2tTc1bOXfPLE7
	 FS0hnBhGiuCgCeXDNoPfCimR8JMSufk9x9HaU4n/jsFQyvgeUjetnNaZWB+EPHTKoA4CV
	 15lygtmiuCinLusTi50es8Ne/g+f8ZlYvAKflchn6T/F+OsOvuFemABDDTkfiIebvvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S/zUy8ze";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+rZ550J;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEFF7606A326
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DEFF7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S/zUy8ze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=E+rZ550J
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9Lpd2003759
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=SZlFtJQGweN
	aYA+4vURetH/qWazH20mv3KZYuGxLmQU=; b=S/zUy8ze5B0QrBffnJ9EoLiYih1
	dWdX2c2y+5W9FTopSZ9vc2J8GcGFQjLYwDm12anzSKBvKByXOwLkJFuVLTDDZJQT
	sd4g4lnPDBtOQudpLHkfu6etIEWJaJnwC1MGsQg8bx6jQf4BGzb8CzDA1q7or4HZ
	9XJSFm1mJBzBYyMJmntG9oJ+jH9n5jCQNby6b7z5mkdmm7QUynDYhATJ2gsjlM90
	9jfFN8LA8mH7zXnXLtMtjqIlUM9J5zTgmVeWDAP2Ho3vlH8ShC1TO+hxB1s/6Z26
	y+voRf86n2HlEr2KWgQO8jTun7TSw9DqnEzneXzh/Yx9BtVeN3AHMu62iWA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpk9j1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:48 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so817241cf.2
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288048; x=1797892848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SZlFtJQGweNaYA+4vURetH/qWazH20mv3KZYuGxLmQU=;
        b=E+rZ550JGLZPC+l/kPIPYEzfU/sLdolVYfsFTdaIEeiWPLNhxFSvGGa1ke+hLXDbkz
         1oRJO0f68RmNQkq4sEIG4WxlntsERJ4lUMorjaAFnB9mNtAP6Fhuza+g4x+oJu9loCzH
         Q6PZHXn1FXxPBSGEG9xN/zpGQW46lfgnw5rqLQi56TeOJbUga3n7dLRq9y+w9/kOeWWM
         iT8gO8o9/z70OqGosOhNzkfiTnhd7XaC8AWaYdi96LiDn8Yi1756mEjs46bQAfON56E8
         VW5pYHsHnpscZPzsKFXYVqifI9B5KFH6y3E5NbUDSwvXQGvd87ygwD5+u8s6EnKakpAO
         F8ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288048; x=1797892848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SZlFtJQGweNaYA+4vURetH/qWazH20mv3KZYuGxLmQU=;
        b=BBBb4OeOJdXbnf7xO8txi3duVGa3kRNH6dZvf+iaDXL/2smyHl5UDLKC28hVNoDh3a
         EvTE1pgu6cvrFJgqHCUvwcWuPuszHkb/Oi9lAHEXrc1rUbevsiwMogXH/yD6AC+AbgMm
         SX3mljHeo256KbvF/fnTzcxo+FCslS6GRggssFSnqV+pnoZgOiHqo788IXRxmphlpoA5
         EIFbuM2G3/m6bV047xWY1tKZzHu7Goylc4xU6JQuZ9C9JFldrVrWZS7NdFqhvoIZ3iPo
         77cUWE6LRYP7D/EkJtpCXLVwLbzVTC0BOQ6jgGxtixttY06l4B57OaTD4vPa5xTC67lW
         yYUg==
X-Forwarded-Encrypted: i=1; AL+hErGA6Izf8VeRmY3v9BoLVk/x/ZIq7il8B+XWVXuO6aDLyjJ2GiQaTCzqBfzl7OkEZsBiuYqWc0Hu7G+5tA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+bBl2yoCsgKTp5d8YyC4FjSWhxffIMq5nzGD/WpCFQI+nuOgRM
	Dr6QBPJQ5fKQLCuTEzWE5K0Fp9IsOqEDw8XPXr7lQkkWX/l6kpvHEatP92hEWe2cq5MFTrMapCp
	Gf0piUBuEMiClQU62HmH2bgNI3a2Ozbubtuw97GWATQrmMhv4gSlF5f1qPjZ1Jcv0Aw==
X-Gm-Gg: AZFdTZeQswNI6CkiTZUMOo5xR+JhMb16FL3TEe6aEnowKRZHC7VepuWV4y2bM1rmLT6
	VoLZmeEyLbkRhNDpcvA6txhuvcu/jNYv2+oGjY0G6LN8uecHxttAXztl4HP0LGk/iBdfeYQ9v1z
	CQXlXuf5phGf62KpxEQmOfpwx+3Zh3Rxjl7FWhaLHeSAoz/HK70JsiPswf2/MfuFXbu/tUQ2t+J
	ylnsMAUI6K8peNtdPYFaXsGp4NZbBwNFKLeCd+OIb/nRcHeEK3ZOYv61gyqOiEAFUZVRaDmBKJA
	obMqPhEuRTZ504DKMhdfrWwkGfXk2VlhBUO6eRUUq3W5FVZygTOFvJxK9+oPCgx+aOKe49ZeNl1
	WcJOfPHoPUc7iIF7G6dyRjumQTMmHkSlRwzjmhmDj75Tg+oEYvVUqe4JjTrsaTDomxqctZundyr
	ErLof1KgwyEuNeuOls58I70i3FsYPnhmcTfUci2O5H18kcbK91plJDhXxFcsWQhyngQrFk+DO7g
	PJm+LW3F4iQ//bIDiIbnLA=
X-Received: by 2002:a05:622a:17c6:b0:560:2dfc:148b with SMTP id d75a77b69052e-5602fdebcccmr10226121cf.46.1797288048233;
        Mon, 14 Dec 2026 14:40:48 -0800 (PST)
X-Received: by 2002:a05:622a:17c6:b0:560:2dfc:148b with SMTP id d75a77b69052e-5602fdebcccmr10225701cf.46.1797288047680;
        Mon, 14 Dec 2026 14:40:47 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:46 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 5/6] media: dw9719: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
Date: Mon, 14 Dec 2026 23:40:29 +0100
Message-ID: <20261214224030.5039-6-johannes.goede@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfXwM+JbTWz8ygU
 ugkIp0M9zbwJeQ2IcFk6ZluKYygb6ndD18F9z987OSa8fijPb8kOPUknp/isV3jCtKfq2xK04rt
 lZbGfDD4MuTxphmonG/8fMileayWpaPEFfiryS1HnB61fT+eMcMQCctO8vFpybCQIbcesfJ6WPD
 nzbI0R41CebwT6gUXeR3o5aBYzM3zMC3DozUVsBsHhUzLc3ADEgdk2ptIIna8OK/W2fKm7p3yMP
 MUesHh5IXxTB0cbFDyqdpKwcNLmsuzi6xgbUrqMZ2Ugtf1bZT5uv4yA+i2Og6l2AzljkP7zAFS6
 NLzyBB199G0ylH64b7xeE722Zm9ig00puSe5cJStoznOoQ7tHVBMYrx+7ePtYQfGJVdUv6ABg6/
 lsAyEAl7RlPZP57UC9aFWn5KwFyguegxFZwummQrkz5ymLVBeNxo6VV9jrkvCZzLsd+RLr/Kj7+
 WI0QM+Bu8sxiz7lbFBQ==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b207070 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=asUYenBD6WrjwwRc48kA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: -UfhCxb7OrNS4cB9QQtOtyJU1625TQgQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX3vu5H06kTlYK
 1llOgqyPNmr6/2WVTJptE3T9xleQueZ/0m7MnffG1m6JLxd0RS5L2D3TM0KqMg8Iwmh+KbGFlyx
 mzd1OuEqcNs5QU9JaC65pmtVRz4GCrg=
X-Proofpoint-GUID: -UfhCxb7OrNS4cB9QQtOtyJU1625TQgQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140090

Instead of doing the runtime-pm get()/put() on openening of
the /dev/v4l-subdev# node make use of the v4l2-subdev core
V4L2_SUBDEV_FL_PM_RUNTIME power-management which calls runtime_pm_get() /
put() on VCMs when streaming is started / stopped on their corresponding
sensor.

This avoids needlessly powering up the VCM as soon as userspace
opens the /dev/v4l-subdev# node.

Switching to V4L2_SUBDEV_FL_PM_RUNTIME allows ctrl writes while
the device is not in-use but still active because of the autosuspend
timeout, also switch dw9719_set_ctrl() to pm_runtime_get_if_active() to
make sure ctrl values written in this window actually make it to the VCM.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
Changes in v2:
- Switch dw9719_set_ctrl() to pm_runtime_get_if_active()
---
 drivers/media/i2c/dw9719.c | 23 +++--------------------
 1 file changed, 3 insertions(+), 20 deletions(-)

diff --git a/drivers/media/i2c/dw9719.c b/drivers/media/i2c/dw9719.c
index 3b7ba88fd67c..a894c974c126 100644
--- a/drivers/media/i2c/dw9719.c
+++ b/drivers/media/i2c/dw9719.c
@@ -239,7 +239,7 @@ static int dw9719_set_ctrl(struct v4l2_ctrl *ctrl)
 	int ret;
 
 	/* Only apply changes to the controls if the device is powered up */
-	if (!pm_runtime_get_if_in_use(dw9719->dev))
+	if (!pm_runtime_get_if_active(dw9719->dev))
 		return 0;
 
 	switch (ctrl->id) {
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

