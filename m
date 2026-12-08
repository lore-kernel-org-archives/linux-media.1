Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758498;
	b=YsfrNIks//WjsoW17GBl2z1GRm4kx0auKo+JIHLguOyx7D+ecWx1h6AJhqRUPDkzgO+0
	 tCwrTPekeqSCBZZry50IYl5h0OBxaOhIKf2L4byTks7ypGG7Hrjxel64HdR0NZnQXuCYK
	 jxTqSCZHPAHmo7+pwunT+SpEmGnMJD4EORDRsu+ZczSk/vMHwP0VSc4PlTOqyLczN/Blc
	 TGnOaAgKceF2NgQ48jz1fzrxLSAdYygL/9Ckr1d56rnemAM1fUDqbo/smvf/lOyVHYGwF
	 8Inj3ECCdKWawpJQfyCMSm1rRyD7gsVQymLUfqR61RGk8iXzTEg4EFlD2hv0kD9cscA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758498;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9QuPPdO/VJ5zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=;
	b=ZTluynHsRmoG2xi0H9WtuY9D7zCEsz6iK4Y3zfM9giK+e5OjSccen/hDN0fpNdwhVlPD
	 +FY042L/XmqstT56u+rp1GefQIDnFBboH08MwKZVX7a0CjnRVpaKxsTm8QTuqjZhgQk2+
	 KjQu9SRCRmzcGn3fyNOla0yet/0zcHR0x57jir15s+phQA501TenTacovNe7pmh55Yixd
	 cbumsWg9SsjtCp0Azkn/8Xxy84IAHMMDc/bT6L+SkDSNGDMtYshBP/pUuFii2f0GS4STa
	 pfR1pFJF0aGZMsyUyt/2NuzgwKcQioeerPt20sOZOs8ge3Wg1mycMPlLOkSLFKxULBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mvd3uCYl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jqNYfZj5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 151BE606A339
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 19:34:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 151BE606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mvd3uCYl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jqNYfZj5
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8Iqu7p3962587
	for <linux-media@vger.kernel.org>; Tue, 8 Dec 2026 19:34:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9QuPPdO/VJ5
	zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=; b=mvd3uCYlKmDw82uywyim8Lxjeh5
	CfjEpIoK73KEFXWtvx9A1+wCkOErdKB2DZquEB6pSc0tVOUt2UEg37NgOZNM9Mqt
	G/uhgCsUOIkVDvXnX/7006gwaP9/J4vuHLbDzCVR905r6RaJy2foDuB/rIMbh4kR
	etgdyt1Rd9q/wArqXao9dO6WOLgJSwss8FgtcQFv0LaqDBdPvLheqWQwL8f3GH8I
	G0DlZPX/YTeH1PqhnfhnHGZqUs2MU2cju7qNpxqNIGgD7uFL/WZD3sg/3ayqhlWe
	+jIKQWGe8h8l9qelfMkHSVlMJRfiNiBw8wxYQRX7uPy575ZGTsRuueC10ig==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedv6as2m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 19:34:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9495a1f5e47so37545985a.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 11:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796758496; x=1797363296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QuPPdO/VJ5zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=;
        b=jqNYfZj5beIoICPwIqOR/CiMg8edmjp+ntQ7rijrsTyN9MOfGnRP3A4SL0ePLWx2rd
         ybo76LM/3nTxJEj/z0t6q5VxfAL1uPqlDmnRDcyblkaKuWz6eX+7qeEDCaR6lORreiAM
         o/hpDCIJFtcaPL7VKlcQ7l1AkgdZU9+bZOTdUTa6ciZ4QYqs6X8X7qz0dQMbhlizszcf
         ahwm+eAModB9Oxf7bC65cMSa94cusEqSYfyybGml9N/uIkKNeVFw44oBiZZXFAl0zIgr
         4R3JNtZPbpG3OhfveB6DnqCiJcLL7ZG9gLm1pX2EVz5zm6gkjnkORCodgpIqP6z7mqEj
         T95w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758496; x=1797363296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QuPPdO/VJ5zpUvvxab2pLWbBMbD6IdVhvgGYKNFrck=;
        b=jQYbALHOKEzyjPM0zoTNyZqSOo0cdhqNf4YguBSGgnfEE3ITUBulkCXWvwmy0otHDZ
         qjPqUBK4I9hrv/GV+Uc6BLOC6q6a4/Bd9mJbju6TSes29Xy8bgS7zLWr8+Aa1dp2alOO
         4VhizZ8MebKew6vag3FoyAZ8ZGf3NUhfh7MsaMtyraEy+dgoiUhANgfkWjJ31QJrKXuo
         eIYukLkprl68BJXQT7OIHudXnoobEgPmngD3zff4sdY9lSWrxHSZu5aPqhVeI4LjWvaf
         gwpR5vNtBuiXjMWhYTlycmX+JP9+ESZyS4AuIpIEhaD0NNWPWE1NAzPGqtTaJ80aVC+0
         xr+w==
X-Forwarded-Encrypted: i=1; AL+hErExGr1efBCb9xBo5JUNUNy+s03ujv3zPfixAyp8IjNf6YldIYPrP7U2RodOe+C9vwN65sQEYIGlAAVXSw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8q9uF1dg9qQuyRrjz0lIGMkyElp76xNFMY+wwm0YWNfj/Xk4yS
	N0Y2SyKbWlon3ei8Y2hHeCsf/qoGUhqibnxjO7fDZXE6zOqXiu82BkWNNWmtVeEkYejap+Jk0Rr
	czul2PjT9tUaKgL7PEUyTAYA72+EYi+KveRz7TsXJyCweU1hXxlcHO+EGCBurYj0qkQ==
X-Gm-Gg: AZFdTZe3qVnGU0vCcGJINjgcsEH7zxUeW/OGT9KIDXV+dEx7R+4HKaP7EhWiRi0PIQn
	Ar7s3tU6oGMYTjkT526EmlOeTV/jfC/j4xFgLK2wphn7GgNtNJK7XeYGbzTzD/KtVOX2Y3OJmyW
	c4F6Rjcqj0moBGlK07y0itDQWqZEDZOuq2nJ4H/m7YRfRXoqSXwR5prIcO0Z2UkTGCQTgUzcoXh
	sMRkz9Xg8gLjWTHoszf8i6ge8hNPI+iFIduuF7P8tQFCCiQfCm/KL8WSw4baswegtUlIYnehyq0
	Xtdwhx5T7FkXGV2G96B0Yw0ppwiAbYQ/9oZuIOK9cKGk1wrS+gOeEitpEcf80RJlEQeT+BMYGIv
	V0hJ7nwPxG+ASBmmwM1KMg8a9aembmGOu9aitnbsY4icQ3kyXqnxDZf11wmdkS0jG+benvMqpWj
	/zOobihdQFt0zwNuF1jBflBcwJdtutDaKFR82PLvpor6F+gPd3N/AYHghzR91c0c2HR5uw7AYE6
	maJzyp/9Gg8
X-Received: by 2002:a05:620a:29d4:b0:945:d22a:e82 with SMTP id af79cd13be357-94ac2f302fbmr100038285a.27.1796758496535;
        Tue, 08 Dec 2026 11:34:56 -0800 (PST)
X-Received: by 2002:a05:620a:29d4:b0:945:d22a:e82 with SMTP id af79cd13be357-94ac2f302fbmr100035185a.27.1796758496081;
        Tue, 08 Dec 2026 11:34:56 -0800 (PST)
Received: from x1.space.revspace.nl (2001-1c00-2a07-3a01-f271-322f-26b0-6eb5.cable.dynamic.v6.ziggo.nl. [2001:1c00:2a07:3a01:f271:322f:26b0:6eb5])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c559798251csm7288266b.9.2026.12.08.11.34.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:34:55 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 4/5] media: ov02c10: Switch to V4L2_SUBDEV_FL_PM_RUNTIME power-management
Date: Tue,  8 Dec 2026 20:34:47 +0100
Message-ID: <20261208193448.28807-5-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: fQ8fMW3YQKi8dXxksQFyzWDtA21YS6JD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfX0Kz2lp7xP2vU
 3aHkD1OYu3JzwOXDXzt+BM55IOImrioF8aHojYhWG4WPpKFT5PxrH6MIvdIYYXutuczxJGrpf6y
 u/RUXLLa2QdAiGh3HAjxlMYlWHSUxHQ=
X-Authority-Analysis: v=2.4 cv=afP0Dhot c=1 sm=1 tr=0 ts=6b185be1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=0ivmlmIpegoYdPFsd3IA:9
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA3MCBTYWx0ZWRfXwmHvkR5Mrgb6
 m5O+6BpCn9hnmb6lXo7Il0qmKJiHOfLXBVxM/LdzUkFL3UCTXyM/lUGUYD8A+jnZNOzpda98Cdf
 QYVcaP4Hupn3vFa3hduow62L3h6Bh/vBJVezRLteyE3ek6qFE3necDixx/KBCVeWcENGyalW/6a
 4EzKFOJpci1QxeO1Rj/SBEhkqB578g4751pYMoeEx2MV7BOqrYP7NAvjgVv/FdvlybZ6hUNibxb
 lSE2LiZd8Oe5zAvv3tJ3g1vIIBLqsyID5KQjDBFe6Qxed3AwVPrIvUQUCe7bGcdxXtb2qrXztax
 Hq8fmUBTFlRUy+FJk9Yr4R3o2ViL8ow16jA0K2hPNLvOY9jXyEAwqPmwW1d244GxLGB9PGp5Xak
 iGZzHJGnW/nWfknj1KQCl4T1j7kU3pQF40YwpfhKtOln8jZHbL1wnVWN3Xf8MfB7VYO4w+Jk7Hg
 AWEt3fD4cpkdgWXT+KQ==
X-Proofpoint-GUID: fQ8fMW3YQKi8dXxksQFyzWDtA21YS6JD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_03,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 suspectscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 clxscore=1015 bulkscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080070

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

