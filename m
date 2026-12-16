Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456980;
	b=H9g8A7i7PwvYV9gTCwfZ8YWjlfIhngzCefRQ/+EorGATn64Uk7fONwvxYqRxdOCAY2Ds
	 LcuHqF4quZSjXw7fixt5NVKYE817EktBom6BAaa89eWY6QFKtAiTspFo0RDuhmoYqtowc
	 8ES77d/fn+rUCdiz2MtYw3vb5A8nAgmkue2O3RmHkQI76FwSofjIS8xUEVEL/Mh7wdYGT
	 xgaym6uM0ePUWj6F9gqG2vcksuOK/+DbHqjThGQN71GLgXMYOeLTQ2wnvOVFcGPvUgxof
	 4AG41CaK4i+mOwYs6BsrM6gyLX3lutJT2KNCrX8aGh2vAuLr7kC6ojdNhLYgajsXxgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456980;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Q1pTyU7f/qbZqkyU2yo4O3KtRlU6cjrlZhQo3yK+6jc=;
	b=XoNc5NbAMF3O5Vf7J41nRu8tOX44cRFWmLIAX5NecDVWtthxQAlER8pcFH7lbRBL/CTb
	 RdhFAgDExOlBha0r4U3/6RDHq2VTZYZm3yhZnRcp2UKDySpRicEiY9Wb/MQ7X6E0f/zAJ
	 HdFm/QhqSGUQpjiS4j/LQQLozU6OuoiCZQn2maWZoH+WFH2nGAe57f4ta5yz2GKtP+44A
	 MTEt6gKYzFlqtYYMTiIxMyYaSLbzTZdyZY0oSoEWyGPEwPQh83IPMFb2haBox9gVkUCg5
	 S2QD0/vRXbBQOflW24H02KcvufK/teTgCWTtQMzFUg0ei42J4KObt9jtPQwssSAyKEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U+1LApVn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRKRzGp8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C186606A68A
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C186606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U+1LApVn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YRKRzGp8
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fH31238306
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=Q1pTyU7f/qb
	ZqkyU2yo4O3KtRlU6cjrlZhQo3yK+6jc=; b=U+1LApVn6gx/KSdSw4r7hJicKjB
	918PX92MBIGUuBbhg8XrrYHTrXl1t2ViYfwYUMnBSP5JYXCEtRhfdu6ClB1FMFXI
	P2cUxN7tfW0QM75iZGiSaSBR3QKokehlbwJ1IeGeAVQr3JAdcQNc8c8bO8D3WdvP
	qm8LT9r5uabvu9QLSWHkf0s8g3CP6jjCGgcofbI5faJ0UGq2gSPpN/3EYZd+wED/
	opOE/snodsvDEXrM3IcZpVD9VjLLtjymY1LgyjehqP/3zkwvZUAK7ZpTuSlhYTGi
	E5bK1rER+vsP8mP0Oj4o4NEssRN+5WevpK9oRk6zqEr6hZ1OgWmBYJZs6tg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e0r7y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:18 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f803d850aso2053671cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:36:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456978; x=1798061778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q1pTyU7f/qbZqkyU2yo4O3KtRlU6cjrlZhQo3yK+6jc=;
        b=YRKRzGp87uI7gUjwUdjsO1zSJtG/dYz3iH3ofTANAtezhV7szh4csdN/Rc5cEyHy8f
         onknc1Je/BWU647icU8KFzMFPQm1nFtd9ur6dF/a/WQfvNmeFWfWAAPHSxF0ZxrVrmD+
         VgYKE2DCzYI4aN0O+0BLTeqfC+tDyYzJQZpNDVre4iOhcWSXw6lLJyh6LbEWTjJKEldO
         J6/H6DSFOYppyhw0bqx+IVqMlwOwytce87xAQDT/qezbyG0MC8+0HXswn2cXuIFuhNOv
         CAvlHVmP3xRccLTfOsOOdsvsrnLzd0FaN8V/0n0e3P1y+TEULvMIGD1PpvWorwBcobTs
         J1EQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456978; x=1798061778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q1pTyU7f/qbZqkyU2yo4O3KtRlU6cjrlZhQo3yK+6jc=;
        b=Nl9QC5dDjonZv3GjOwzy6Y69rCiAwQawuCBH8IhDeG9px71UQoCR64isEYtzpydI8R
         eHztUi4LpLG/xdnKiB1mAll+WqR7sJCiPvys3A5WfOe0Y7SYhqxChk+aIVkgW1xbkZ7m
         Ol8cR5jecM/mmVYfc0vgNftOeSQ5gAt5gKarJilceMqqcfWeQkB6XH+/6kf6suy1sgsA
         WWga/P3WZl1EhxUDrlnp4T7t7s0ytBIbKzeDsJAN27qltn53n+caU4+nY8CfP9qFsiDh
         2oLQ6+naAXHdfy5/1egT6/S6dryCFcd4Gp64boYFu4reOyYpZydP9Q2kbaKDkN7wRUob
         B75w==
X-Forwarded-Encrypted: i=1; AL+hErHGzPkbch17Wa0We0cjLMvjGaVrIiJyhPni3OMMvYJPOHLyn13916pVFzbogsUFxDkAhqEVRLvmWbrXdA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEIWfBEnj2SeXNlK7bUAOzuvPaYl0obShftTvHC2UsDvPAwsZVD
	Xllpe+yH3a4KnkXIUkiId/juL8mwl/F2frm2OAfCiLwQOK468fR6yrDccJvEA9P0hgtpEYn2eAa
	KER5kT23scBT1+9b3SucQNhXSqZ6RQ7pvy0ln11cWO4Jo95T/nsaJotUIpTa9UbS3tw==
X-Gm-Gg: AZFdTZfu6AH79c6RmJXFZK78lPDRkdrshcVa9ErWRGmLmTjW/3+FODtPw8x79SYiLvN
	yfZINw3EUwqIPMaKYyq44wxfc1uUgAf6t6HsR1xhc29qoSDKUwhboq4HWRTRZdaNkoCTN/0eGgT
	YB8Gue0p0mY2FpjdkNj1RfDKYbQTX5H8xdvtDD21HK2c8VafpZl4I+8ldjTvS9Lk/VQ7GRwUmJ3
	CAqGrZxTiC11m8Z3Ho6+CYPS4DZp37FFGdUnrFOxSDW1lmnpCiyIS2xxBFDLZLq/kWkULBA4lpU
	PcCYBBvnndPuynrP43Rxz0YjsNOQpfbE8Q7mrg8jFeHki+0iwtc1Rv1Stw2Yo2b2SSja14MCUuu
	6tbsQVcUSGlMjpQeZLW3NCpr6/vaVxnAnrduMov4EMrvKCNGUmznrKY/9EOBG/7fkICJrG1vRCe
	4OKKkWHHhcHkfwA467JiAArjkPdkILAt++mJPBzIkihSNfTUXSyeHgfl2obj5bJWXGFOKE5Gk0I
	nfnZ1D7cInsv3QHraGnhjR4CQ==
X-Received: by 2002:a05:622a:8356:b0:560:27de:311e with SMTP id d75a77b69052e-5603ddebb82mr59803671cf.50.1797456977950;
        Wed, 16 Dec 2026 13:36:17 -0800 (PST)
X-Received: by 2002:a05:622a:8356:b0:560:27de:311e with SMTP id d75a77b69052e-5603ddebb82mr59803351cf.50.1797456977380;
        Wed, 16 Dec 2026 13:36:17 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:15 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 2/5] media: ov5693: Use pm_runtime_put_autosuspend() on stream stop
Date: Wed, 16 Dec 2026 22:36:08 +0100
Message-ID: <20261216213611.417299-3-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b230452 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8 a=3xyKyyXEYdvZ1Pk1IQ8A:9
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: EStcUn3Latuy8pH-jTyFzZb87i8wvZZA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfXxWFfICL/xK3x
 CTQF+i6L+U6bCcMXBjomErniRFqOYNfV6T/hPi8koDkdZ8sCZtB3+V+9dh9vSLT/2xoQReeVbFD
 SD8WinThfiPE+oI982wDiZvwMTyliNM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX05Is2B8OOMR5
 zBCFhpXKpMW1AakXXCo8ebUK0uohHUL045N/squV1V8MEPpC4f5iDO0NOe8kx35K1d1G3+XRqHf
 J2D2hhJ+RnI6Acdx5t4Fbba1F8NQtwqm0xnzjhmMjjQEbG6f2FtLJBmTT6ESDe1tjZR4epuyYWf
 gfsffowoXdTnTVPSBAlOMzdKkfShe6mWm/qESFjoPMwn0ieOm8nR6NnAl1OM4IPjcUxiE5MPqnW
 zsyjv6+3tswTuvq1tPP2C3N0Lv3B8ZRgyiQ+Vg/4EAkkVlzWP37Wh0uDQHmH2tLTUwiEJtznwBw
 pm8Gy+KMDgR3Il231JxycCdjX1wOTJoCQvhHKoA1hLsZ8BCA7xhjwI88yOJVmCCvzXxBLURFHmz
 J1H6n8DTKBG6yTR/7uu/2MriMDc0qhfUAiqmC1CgtdjvGqgAYJEfGtAYZJ90kdSdpvzYFk+1xnD
 085ky9oE9VK0FOljEFw==
X-Proofpoint-ORIG-GUID: EStcUn3Latuy8pH-jTyFzZb87i8wvZZA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Use pm_runtime_put_autosuspend() instead of pm_runtime_put() on stream stop
so that pm_runtime_mark_last_busy() gets called and autosuspend correctly
keeps the sensor for 1 second after the stream was stopped.

This avoids a power down + up sequence when a stream stop is almost
immediately followed be a stream start, such as on a stream resolution
change.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov5693.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index d142c818efde..67f7947bc069 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -1017,7 +1017,7 @@ static int ov5693_s_stream(struct v4l2_subdev *sd, int enable)
 		goto err_power_down;
 
 	if (!enable)
-		pm_runtime_put(ov5693->dev);
+		pm_runtime_put_autosuspend(ov5693->dev);
 
 	return 0;
 err_power_down:
-- 
2.56.1

