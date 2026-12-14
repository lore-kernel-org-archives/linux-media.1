Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288053;
	b=MummDSSxHELx95uTDdIWN0JZzKx72rXeohPY7jzQoLsqmjsg4s8KSLXxhzl1T52qYRJ0
	 mD+7h7H3oinmLGFW1ScJfSuggVkgOGQzIi/sUa3fdJEnBf+j9+Wq73fQYtbvmy/hdsIZu
	 IobyZaBIz+eUxYwHrcdnqGPDEw5chAPfHYeEYjVKWDLD+m0VcXeDBIYqsS3mYzdG01Kas
	 5u6/JjcDrrAaEt5M4ZSb94tKImPiHELeUpYHn+yMR1s1gI2Lhwmh1NHhujpzr//l6RxBS
	 mACqQfOtfv7lhlf6ZdyaollI4HT8u+RICtOOqmWghVywAW2fGvm9QrHGcAh9+LTJ1Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288053;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9QuPPdO/VJ5zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=;
	b=1yeR1UYdz08HA2imDFWA2KZRqKVdDqKnCNkXQyO/UelM3CzOB7LN930C/qdes4ZMzzP6
	 MNOiEd1UZHpj2PAQFkKIw26ngUwMJodRlaBIOE8gb9lcq0X2LeyC3OcMd0iRQ6Be0m/Hc
	 Orra3LJ6RqgYIxcqL1RzZ4nYQ+ZX2TUAli1e7QYwhRd+PnYPtMWfF2BFYC3PcaxcIZYqE
	 esiyrFumzVXV2cuetXSYEWQoY3O0sCf+60GRLvvYnFiQ2nZ+YbLmyh5Wc4B2TobILUAej
	 Y9LQEux4ZMZj1Z9N0+FLGOYtZY5JfltpUSQjkH6gocGuPvlZUAJiK6lMW4vKhbK1efA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+RjB+5Z;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eL2ipBhS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246F5606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n+RjB+5Z;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eL2ipBhS
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK9LpD2003773
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9QuPPdO/VJ5
	zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=; b=n+RjB+5ZWWsioGXcU0hqKSIijxH
	4xzCl7725gZavDJbhIP/30Beh4H0W37FLEwI3szKe76fuEq2E21CvHE7LB1A6sj3
	vT8HUvnJZzc/en0mbFIrGOhuVH2ezTOzgUUsfAlYUqcJNqEOyCEbPdWFpniTI/9b
	8P7c0hJt4lQvegiH5b1l1UDjPc+TQmQQjLvai2pGhnvAgtJpEt555pp3HLeeuJ4V
	XmND0kDBuNCEQmfh3/xSLJqU4yei4q6tlQYQ6Chm2IGkhIFj3ZEgXMEWWsPyvvmW
	8bTZb5bUaCo6zXRp4ETv6OBCdCShh3urlmT6SQ4XDmQM005xsr8+UfSPwaQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxpk9ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:51 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5383d650f2dso1024821cf.0
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288051; x=1797892851; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QuPPdO/VJ5zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=;
        b=eL2ipBhSAfeqUszK3Vjdi4adsL6KUQbeYRpXvt9+ODKonrmJsxFU3/gIQ+pqH/h08T
         Fsgy+kpbaMtmGCn4BHlhMEAqXUluIj3qHyWdXwMDaLNzWoQRNqFIS+9hylE985sY+Uul
         0D+rZmjHeiBPQKZB+ZmQOWQ6J7TUEfKUlvn+Nr2qp7gpHhM9WgmMlzJMIb7h9+jxOJ6I
         bpsE70PT89zWZRfNVHkdCl37eVYcSgSUHOi1IvGPt1wA1LAadUO754X5NrZMHnMRNaY+
         yIwlJBjggE0DU5cQpf9qSNlRMoyNpOaBaV2JC7sieqqwjTWUgWQepPAKMrtPOUZVkE0a
         tdYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288051; x=1797892851;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QuPPdO/VJ5zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=;
        b=aeBCXo5+SJW8Z+tZl1InggmKwIkunzXgxDqQAWOwtCHOVyjkpWJ4Ayvl/hMU2s/VWA
         HBNBAzVg4N9w/cDMtEvtUDZ3vjocy24BNxIwAWYBV6kpylBY6Uu3MzYRSEwLew5i8rcS
         jK8kZ/fLzBojPiJbF0R1gCWfSXSv7UQLRTBEFq3CJ46uZd7JZjdzu7uEING2W8DSFgYp
         wnT6tplG/tdW/YbUgfdLwmZ/cfYGdjUv3k/DNneqTUBL/qAjhlCpGfqyrQvfb3DCZOVp
         Gqu3OHMyqzPLopgc9tgLIh/lsQS1C8SkVYkk6P8On8SD5h8DIiRWKgi401AFRv5sVa0G
         ECPQ==
X-Forwarded-Encrypted: i=1; AL+hErHW3UPa2x0NrZTKfwraR4K1jP9WGD5clvqI8vpIUSxOFOMp+hteEL8I3/J561loj/2kqsfzUO1OFVK2Ng==@vger.kernel.org
X-Gm-Message-State: APuU4Z9qZ+xcqcsMLyx0pHh/xLkKoM3n6u7IZTOfTfI9mV1zi6pl8wMb
	lHcCd9mtfjcTc22/uRVJqZ8EFG9c7+7w6+JyGvIkAD3eQPo7r19gKq2okm20tL9KHKSDY9DNXqb
	r8FuOEPd3zLTyzy7Z7c+2kTWSoz/DeTbRxSAXlHb+UuwyjjJomO8Hd8kyQnDjuKXhHw==
X-Gm-Gg: AZFdTZfdYIWdssVO4q496NTb5sNtfxCikdPqo6g2CaEhMdZHYywSZWeQxjoX2Z6e0AK
	Nryr2G5RTZwZETXzhQ7AQFh8xDHJIBPEtRWzr1QrfZ1j84gq2CtQqRtdrxAVclQF2n9bvbD6O2q
	8ShxddSGwIoIUkWFnpB8P3YYtDIOqzPA7Myl9zLK6SbM9m+XM4xi345a07DjnebHnNCycoeDJkK
	LtMxbmZ5BCjI1UNIWolnkVrK0S9dio6S+LRxfeuhhyKRZ7q9mALAiRMi4PifdWJK5Ed4tERxnPw
	o+0dnpFA/xXwO1Qc1qkWJKMHC9KNu5F/BAFRANcTlsfU1VlwjtxUyY4OCzirzHAGLYnaOY5wfo4
	P3siRZoAQfEKYMFyqaRBc5Wl70zTRxLKPD95y3SkFT5NpD4QD2VtHKcIyB5lq12+U4GKdDE94sw
	I0JDim7obtkvu+uINJnYMvJhB3a/rp8/+mE2gfdB5tTZ2+8HWOCpR9+PnP1IiLGBBukCp27G/yt
	Amw+Fke6WEGI8FDqmb3+3Y=
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr119320691cf.43.1797288051099;
        Mon, 14 Dec 2026 14:40:51 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55eab59c507mr119320411cf.43.1797288050480;
        Mon, 14 Dec 2026 14:40:50 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:48 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 6/6] media: ov02c10: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
Date: Mon, 14 Dec 2026 23:40:30 +0100
Message-ID: <20261214224030.5039-7-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfXyW56zlI0LfYj
 mOUa8B+DUPDcvykGq4q+K3pG8eTdjQteOmmIEAJiVO28GELbkUA0PWVCsFUwpZEVj8VSkbHb0Ay
 O6RwmRybhLLpO/pHqCekGkVW7PNVwUE9HA7S6f7QsLYF09gMFy+iJbyJwIM57NMa5D1oCM9FLtl
 Ej8G1f8r+PmwGYE2+NgyjJjLNTHgjh1zwWA4tR9va2PBZ5xz29n4DlsVHYtqWfWoPhXYbgdJU62
 eqwg88k0WviaxJ6EIvIvhaxP2oI2+GfNPLVLHeORN+C64IJgKqsiukCN2/yRNkFojqmFpVxVE8I
 gMtxRHdfprlQFaLVUIoiQzzx3iO495srEGmrufGnQxnDg+WuIxGUSh+THv+91/t/OiCT+LL4vIX
 he8wfKHeZLNmSh47gcP86BJncAzaxQfQ1at+B4mLT0VoDnmnLSJ6Q2VQVQPCzEV+ZuLST0Ov8TA
 O9rcgLVzWu0DfDSJmlA==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b207073 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=0ivmlmIpegoYdPFsd3IA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 4cFflkHgtSfUWe7kdDlWK0TYgDE45gYR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX2LMMFfj0Ku7N
 GR7IPL2mqJgSl/feT/eD1660ZTK0OQFIF8XPbuqGvWRXdyQXL+i4VvfaqSQpZPV6NMYXquJRj0h
 cqq9QzcU89HPlNnuNyW+zIZrEApP0Kk=
X-Proofpoint-GUID: 4cFflkHgtSfUWe7kdDlWK0TYgDE45gYR
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140090

Instead of doing the runtime-pm get()/put() on stream start / stop
make use of the v4l2-subdev core V4L2_SUBDEV_FL_PM_RUNTIME
power-management support which takes care of this for us.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov02c10.c | 22 ++++++----------------
 1 file changed, 6 insertions(+), 16 deletions(-)

diff --git a/drivers/media/i2c/ov02c10.c b/drivers/media/i2c/ov02c10.c
index f915a64f8e47..887725f02cbd 100644
--- a/drivers/media/i2c/ov02c10.c
+++ b/drivers/media/i2c/ov02c10.c
@@ -590,17 +590,13 @@ static int ov02c10_enable_streams(struct v4l2_subdev *sd,
 	const struct reg_sequence *reg_sequence;
 	int ret, sequence_length;
 
-	ret = pm_runtime_resume_and_get(ov02c10->dev);
-	if (ret)
-		return ret;
-
 	reg_sequence = mode->reg_sequence;
 	sequence_length = mode->sequence_length;
 	ret = regmap_multi_reg_write(ov02c10->regmap,
 				     reg_sequence, sequence_length);
 	if (ret) {
 		dev_err(ov02c10->dev, "failed to set mode\n");
-		goto out;
+		return ret;
 	}
 
 	reg_sequence = mode->lane_settings[ov02c10->mipi_lanes - 1];
@@ -609,19 +605,14 @@ static int ov02c10_enable_streams(struct v4l2_subdev *sd,
 				     reg_sequence, sequence_length);
 	if (ret) {
 		dev_err(ov02c10->dev, "failed to write lane settings\n");
-		goto out;
+		return ret;
 	}
 
 	ret = __v4l2_ctrl_handler_setup(ov02c10->sd.ctrl_handler);
 	if (ret)
-		goto out;
+		return ret;
 
-	ret = cci_write(ov02c10->regmap, OV02C10_REG_STREAM_CONTROL, 1, NULL);
-out:
-	if (ret)
-		pm_runtime_put(ov02c10->dev);
-
-	return ret;
+	return cci_write(ov02c10->regmap, OV02C10_REG_STREAM_CONTROL, 1, NULL);
 }
 
 static int ov02c10_disable_streams(struct v4l2_subdev *sd,
@@ -631,8 +622,6 @@ static int ov02c10_disable_streams(struct v4l2_subdev *sd,
 	struct ov02c10 *ov02c10 = to_ov02c10(sd);
 
 	cci_write(ov02c10->regmap, OV02C10_REG_STREAM_CONTROL, 0, NULL);
-	pm_runtime_put(ov02c10->dev);
-
 	return 0;
 }
 
@@ -932,7 +921,8 @@ static int ov02c10_probe(struct i2c_client *client)
 	}
 
 	ov02c10->sd.internal_ops = &ov02c10_internal_ops;
-	ov02c10->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
+	ov02c10->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE |
+			     V4L2_SUBDEV_FL_PM_RUNTIME;
 	ov02c10->sd.entity.ops = &ov02c10_subdev_entity_ops;
 	ov02c10->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
 	ov02c10->pad.flags = MEDIA_PAD_FL_SOURCE;
-- 
2.56.1

