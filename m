Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288040;
	b=CxsE1mTIDn1vfYFtwFChGlpEAL5yUXLiLAR+9pbHmCwp9egHnaswkPCeHP0PwNObwmIj
	 qMsRaULNkpXVs8o561PnnYfUuwYB4gRozE3fLRToNg+0X1ZE/QwWwGFnHR+FBpc1gXsOd
	 x0bXzJdaySnLMgj6EphEgCF6hQl6439+TpfDv/MhYQdZpK9OGOX7uScCHJyh25bNW+g34
	 0PBWTDuogtfRUpmqvBguMjAS/amghdAbYz+gflSNKxQuZbk/b2xmhganEnq8jdTPgszj5
	 ndX7ubRqQAd+6fb1RBdvV1WKKwRtwFbpoZ5DIkpO0fR6YdmZoACn2Lis39OrVF3+mTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MdEN/pCb5xD+6zh74m1O0Af4mqsHDR30wQofrELFvdY=;
	b=fO7qLcS8wB3GHH8lP8F1KqTEzeMzYOp2fa8sQa/1oEDZ37YEkn6svaOTu41JNiLVmkV6
	 dgeMAWPxwPot1qUlXoujVxwu8AxYBUnAfb5kcQFRi5/ABQWA7+vsBoMxWlIS/82sRZrDU
	 I67PeXzPaOdo1SBCjuhWyil+j0T2IOkommMgNCRd0NrkkYTJ2QNtmERh9QvLFI0aaZJsq
	 7N5f8jlPV6KnebChdMLtz4gNSo+HQzwI35roUmq0MRqmOjx+OaxCiaK7KU4eFwj5BmJ/i
	 k5ThGrAe8a3H3/nh5jiECNHhlEeKehjWjRx9UeofkMi/xV/yQuKEV2GVK6+Ud5fQLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZc9ILN7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="G/TbgCJ0";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C272606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C272606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pZc9ILN7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G/TbgCJ0
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEK92Jh349142
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MdEN/pCb5xD
	+6zh74m1O0Af4mqsHDR30wQofrELFvdY=; b=pZc9ILN7YEXLumnxNQDYvrwFRZ4
	X0b60QwKznHEDAL9jPg7vjz4DFZ1viNjQB8Jyq7eqenzz2uaYzTVNCp9LsfWdX4O
	98qcTcrdmftwnPXbQ9ggammrTwaQ8RutO3JwgpA5M7TUUoxIlscIy2BBBdpl7Mvj
	zcstd0DQQ8xLwo2RNkZRgzskzw7ABUsi5rL5NQZZ2BjblyXXK7FPiHt3b+V7u14M
	RLfvdt6fXyBIDzXf9YYFvkcHI4uyHL17ctVgR3uJD+UJDeIop9Z/P5rYo1aEdTVp
	6T4x60PL3RqR5KYVbI4f3nQnLwe4pRE2LLBgBYM9g9QbW5tR7vXvFLV3hMg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ktr2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 22:40:38 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece60633fso1015881cf.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 14:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797288038; x=1797892838; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MdEN/pCb5xD+6zh74m1O0Af4mqsHDR30wQofrELFvdY=;
        b=G/TbgCJ01as8iUG8pH8LhupFG0PhmRAkqxq+5EPizIOOfwp7AvgRS3p7DIPLnIr871
         io4lS581NQvk7Adl8SU+Iws+7ZGpF7ggta56UwhysQ2UCi2xBM2/aC49hwXrmmEEik42
         WrbyDMjwRf03RErwlEzXDuAjHyk1BxcQHrqhVWAsxvJEVUqXPhTBHSpPtBE38t2yPeSW
         CltACgPFtDr0tuSWO6ISu0daip7+qkjXK53yqpgm5pFo5eupinH8Y+YXdZPD02VNrP7m
         g7mybZLS6JgmM+d3lHw6LnzNtaHe7BiRiuDLBsmxGU0vM2I08MQ0wN4f0xVSZm0rJrFV
         SH2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288038; x=1797892838;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MdEN/pCb5xD+6zh74m1O0Af4mqsHDR30wQofrELFvdY=;
        b=xcrYHqOCewqWhTj0uQjP0mgq5f5+w9xZyiOPvy+PsVVqIXpqtNODVi0+iOLq2fh11k
         WbvVW731SIWmqMlXJEzZotSE7GpOo5rPPlmVD51s+hTitXi8nfvyXzERXth6X0qb7la6
         C1QHWKY8zzELrufzzZqNzA/ZHBd10jScWGZpc7RtUZ29Ue5REHBYUVcFjweIic6620MZ
         U07ZDxT9jYqc319NdxnPTsyEX40WsB9BPB8A40UN/56nbum1PaxwIChDFMbeyh3VhzTy
         Otn7HGEKfhqLNcpS5cuNZ7jqwBUf4uOikpDae9xMVz5srSjyxUaqd93KYm30wFSWoNBV
         A5lg==
X-Forwarded-Encrypted: i=1; AL+hErEEdpMfn/AYgwh8Gjd29hxHYjrTO+vfeahT33V54WyWhc5Nmb8NK97pS14HbI33CO0LeVvJ3IGOcoF50w==@vger.kernel.org
X-Gm-Message-State: APuU4Z8vWNNYM8Fqlo9UzTc1Yjq6RwH6eqp655h1Far3m5gkSx3Za5Xc
	jLlQpsAWjjwwfGiW1Xq0UbDydiQfv/WhAQhWUAtAAqG+I55DMmq6VviFBocZwoK/i2ChCwh0hQ8
	8tSkKC6j1rgXvMemlb8Gdaj2sq3G1Jm1TIQN9II7u6EKrpE+yslwuy9rX9ybGNZ59kw==
X-Gm-Gg: AZFdTZelCMP4PbcDtFS9LDeZZoRH1RFLLcu7ZyaFtRHp7rMua7FmnUV0CA76fVfCdr6
	EDmzuC1LgxXekNxrEgzzs+mopb5+jlK4K0hnJ59YAnyxqBtJlfq+e+Sua/xfbzKOWJqMOZ3Of5K
	fry+xHv3yS70ssCNyRsPxydjFMG1BuBNj6Y2rherMVkNGbOkqyHCqYh5RItnmldlSAj9UFdmDaN
	79iTIarbLVA0IXS5DYE3j+f9vU9/0nhbO72CIpYhB88ScQTcIozavl27X9GM3cXDw6cKfRoXiTr
	o+BaIpH55xjVV1vI2FZPHc2aRAbVIhSVPY6kkQ0raxw1Bc96UTtsChGNMl3WEseIebwFlf8Igsc
	ANupwyiDBmIMVa826AahnO6cWWMk+BQCt59aV3r7bs+e3utHl7LszI6BZ7JFmwPAX7gI64BMt9c
	qR5DfUPSWuMuUooPD+yrsRKHSspDPjPiWTDugyynYqW16/TOr6Fgh/sNvmsrq+6U6cLyqqmAD6j
	lu4JtAmyBwDEmyJVYjqms0=
X-Received: by 2002:a05:622a:1a97:b0:560:234b:a7e9 with SMTP id d75a77b69052e-560234bab18mr73162961cf.26.1797288037884;
        Mon, 14 Dec 2026 14:40:37 -0800 (PST)
X-Received: by 2002:a05:622a:1a97:b0:560:234b:a7e9 with SMTP id d75a77b69052e-560234bab18mr73162601cf.26.1797288037281;
        Mon, 14 Dec 2026 14:40:37 -0800 (PST)
Received: from t14s.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-dbc5-963c-ebfc-3eb2.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:dbc5:963c:ebfc:3eb2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56510917a6sm533266b.46.2026.12.14.14.40.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:40:35 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        =?UTF-8?q?C=C3=A9dric=20Bellegarde?= <cedric.bellegarde@adishatz.org>,
        Kieran Bingham <kieran.bingham@ideasonboard.com>,
        Naushir Patuck <naush@raspberrypi.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, David Heidelberg <david@ixit.cz>,
        linux-media@vger.kernel.org
Subject: [PATCH v2 1/6] media: v4l2-async: Always put the privacy-LED before subdev unregister
Date: Mon, 14 Dec 2026 23:40:25 +0100
Message-ID: <20261214224030.5039-2-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfXxJof1lBqHWwL
 ZAAG0B8AN2HKHV09yd7w9fW5qYgHa3znuPfewZu4Z+2bIyW0LiKLeNHgt3X1p3w2uzjZbqHahni
 CfE+uDZEAt0Tju+S699VB/2sAyEvG8biOtZh+FipBrMAob3beBvRID/sQH9b8gyUWB4knD7UnBk
 s/pCwvk3yz9AR3TTfr7BUpsabMmcg4X/5NijMNekzf9e0hDCd7d7GSyuvS7Rq12rZDqpUE88NmV
 jBPInKyPDWTpg5vhEr2y/VtKHnzTe+P9ZL8cuDnOBNvnEC3JkxtuE6OFHSv8EIP1ZC9sQJ6OBxS
 2tok4aLQklMeJKtSK7H3HroY6mCjuuyY/CpjlJm+s9daUB2DU/SWpIumaQsdxWRCLiboTWz6xi2
 Ip7jDdK5gHH/jAY1oAUrfY8zFGcGq0I5DybwfUzxl27y45Q5csmCRTvf2tYKeXvCgSuzXo6vL1p
 SBFxX1RqOVC/Xudc4mg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b207066 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=7DJIEt4h2STV8axXR3cA:9
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: Af__7us80kEVO7E4a7HYh69qa21mZdnv
X-Proofpoint-ORIG-GUID: Af__7us80kEVO7E4a7HYh69qa21mZdnv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA5MCBTYWx0ZWRfX6zvVsMjNoqtS
 +w6NntwpLSe4cUqh9H9Pj6Pi+sdV5FFlhegrUw3yvIZIiSPQI4TiAk+s6ekOnhxB6/8Xx1yRFiM
 S6CaK2EPKwxJ3CR7bl0tvt6RhsJ630I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140090

The v4l2-async call v4l2_device_unregister_subdev() outside of
v4l2_async_unregister_subdev() in some error conditions and when
v4l2_async_nf_unregister() gets called.

Wrap v4l2_device_unregister_subdev() in a v4l2_async_unregister_subdev()
helper and move the v4l2_subdev_put_privacy_led(sd) call there to make
sure that the privacy-LED is always put.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
Changes in v2:
- This is a new patch in v2 of this patch-set
---
 drivers/media/v4l2-core/v4l2-async.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-async.c b/drivers/media/v4l2-core/v4l2-async.c
index 460bf3dbbb88..d58e8203f49f 100644
--- a/drivers/media/v4l2-core/v4l2-async.c
+++ b/drivers/media/v4l2-core/v4l2-async.c
@@ -338,6 +338,12 @@ static int v4l2_async_create_ancillary_links(struct v4l2_async_notifier *n,
 #endif
 }
 
+static void v4l2_async_device_unregister_subdev(struct v4l2_subdev *sd)
+{
+	v4l2_subdev_put_privacy_led(sd);
+	v4l2_device_unregister_subdev(sd);
+}
+
 static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
 				   struct v4l2_device *v4l2_dev,
 				   struct v4l2_subdev *sd,
@@ -395,7 +401,7 @@ static int v4l2_async_match_notify(struct v4l2_async_notifier *notifier,
 
 err_unregister_subdev:
 	if (registered)
-		v4l2_device_unregister_subdev(sd);
+		v4l2_async_device_unregister_subdev(sd);
 
 	return ret;
 }
@@ -474,7 +480,7 @@ static void v4l2_async_unbind_subdev_one(struct v4l2_async_notifier *notifier,
 	list_move_tail(&asc->asc_entry, &notifier->waiting_list);
 	if (list_is_singular(&asc->asc_subdev_entry)) {
 		v4l2_async_nf_call_unbind(notifier, asc->sd, asc);
-		v4l2_device_unregister_subdev(asc->sd);
+		v4l2_async_device_unregister_subdev(asc->sd);
 		asc->sd = NULL;
 	}
 	list_del(&asc->asc_subdev_entry);
@@ -887,8 +893,6 @@ void v4l2_async_unregister_subdev(struct v4l2_subdev *sd)
 	if (!sd->async_list.next)
 		return;
 
-	v4l2_subdev_put_privacy_led(sd);
-
 	mutex_lock(&list_lock);
 
 	__v4l2_async_nf_unregister(sd->subdev_notifier);
@@ -904,7 +908,7 @@ void v4l2_async_unregister_subdev(struct v4l2_subdev *sd)
 			 * the sub-device may still well be registered.
 			 * Unregister it now.
 			 */
-			v4l2_device_unregister_subdev(sd);
+			v4l2_async_device_unregister_subdev(sd);
 		} else {
 			list_for_each_entry_safe(asc, asc_tmp, &sd->asc_list,
 						 asc_subdev_entry)
-- 
2.56.1

