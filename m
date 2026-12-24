Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092050;
	b=Qj7K6A8It+BAZ+SsyC+kpoo1cIprmBlZenM10q2o90wdtDg/WaJDwK/z6X8BFvkKuPy5
	 IvA+yGjjdD21CasIqDJrTgV96PjHCSm3fLKTYy6hOvdG+9tmj/6Tz60Sc/Usbp6RrT/Lu
	 +Ix91VrmqKOq1iEdeBZt7Ozjd7vhFY7nr1IebdX2w/OU91W4oDIfvmyXHWFBru/042hZt
	 ZH7n7wxYY/tU8fZsdBZibddbBVk+TZWaBUliPaW8sFRG6bHCdl4CRw3G2MkJLOM62zH1d
	 NjG2Qa6lvA/IfB0YFJRdOQtU3YvAQfze496Xc1fE/Xowo+h8t7lz2NdXyEfyjBDMzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092050;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
	b=QBfxZmnHiCuJKZcX9u8It2OchFsWu0Bh6JWnQ/6gaCpJ27rJ7ioDzz+oA/AkWDLb9olH
	 NkpQ16r9McvFvtQNk6nTn2j2E+lmxNBu2j658vrbewWXyZ195WS5UiPXHij3a9QvgWb9E
	 bC3VceQjyf6eyZis2Krxp1Hjko0hpspVwwtPsq51opaaelPw9+MmmutJQ8j9dbbYOUo6C
	 AjAZ+GGDvvycOt5bSxnRGFm9BsjLtfAZcntA1Y6RzVmFGSt+MpL2/P/WbnFHz4jFsatE4
	 2xuVYtDqgS6wwSjcVpo6JfT58INW7ju6dIeNSsrnUeskmVmqhjBTq9sk/HJ80GJ+yog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="WB/8WdXd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyZUNcY6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7211C606A689
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7211C606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WB/8WdXd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OyZUNcY6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SNUE804712
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:00:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=; b=WB/8WdXdSACfpqRu
	fe4riDzHaz12S8lnyloFWHhudl1Shm1VKV+QSdAqEA1BuQ699ZPRo3wYiWCFgvm+
	NCboWVt+3f/Fc1RQvyRL4rwzg9hF4QX88UXTtnMlR+S1m3tsiURTBurOgMNxp6Ge
	SuuUATpVm3wucSWX+uerLQ+XTwf8wUTrPMD4QEAAgzNCNRlLd4JM8IWzRZ2zfrP0
	xzy5Hl9B9RaRZsCCXV6E0YBeIgR+d2Pxefd6jR/+sjpqaOLKDq9s49wAS1S8J8R8
	/RCKij6G1BIFbg+MllAPsmId7BiKXb6ajBW/0pGFAc/qeewYqTncs8QyMFqUS6JR
	NXhe+A==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr9stbr3t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:00:49 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so2224426a91.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 22:00:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092048; x=1798696848; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=OyZUNcY6WBtuhhF6GZsXs6vpF2vuiMplfsg/8XSnSHT/eWI6duSoJGxlPxcHHLDYeu
         1XHWLqr+kuhZ0b9rgxQj/ch2j5s2EIygcgWUmbvKjaaeChTorJXqvdATCeAxKGunyQQK
         aiLzUZcsxRv6H205nJRN+7i6AWxZZHBet6bReQ2QMAXxQHWVfRMmOG6J3c7NvnpqBypA
         yx3ZuaHbUZxt/gvh5EYyAG3IxyjpdpAqkU1vJXd9Ia+uUTletx4tuRS0iP+gdUEh9Y41
         WA+vwqQnV40FFUqBUm30S9lbqC92db/vqcQo/z/fx8oNWq2cCi6+lDhZOgDBXvezBlAH
         WA3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092048; x=1798696848;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LHZCQw+BwhdV/gYk3Y21e4TIPLAifzSbi+LUN7TjXTA=;
        b=SWffbyOW/5TMAMrk6NRHWMj1zeMxEpHjkCz94Cw7sVjNv/JOBwXMIWWHjCzb0FmmSk
         G00Kvmc7WNz6KmYbJvar1dFcuT0LpAUouGbf5eu8Rh74kP3c75tJpJfR8IPirQbtOTdA
         y+5VSA6O9O9U6SchWljp42tn/tv1SWRFmR8Cw56CbvqBFJNLlKc5Tg4Eic69Hbs2+qG/
         lk+JJDsidUfENlkfNLgbsuF3TE/tizhO41Kg6flm3igfY3wKGXPDKKgQfgP2/XrRu6FT
         WAUpnoEENGVcfF9oZNfvrHvQfJBMHANVbcB19DB/X0ZEYaJ/B0VIdqK9eRIee1qlxSSn
         x+FA==
X-Forwarded-Encrypted: i=1; AL+hErHv6QiDLorVUsmCJpoBKTYtg05XzFi539bVdsUc62FXDgmRnc13BZKl0Qlo2XXKG0lxHFMOP+vw42wNMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGKnVcW21orYmxZ7WGAh+4ZV8mwNIaWrFdW81203C5Ka40yDAVv
	WJOAMukhR9EBI0EksFHFE1nHqgolN6yehOWwVCtfRTKGm9EaB1/pfC1YwxZ1guoDH3AjW09cYB9
	Y4HFzaX2PZfN8W5xGN4VdWeJ9FvYyBSdlcdQ/vaQLLW44hym3tKOe2TyRyUfiM1YIhg==
X-Gm-Gg: AZFdTZdcN5L7nWxa1GSm26ZCgt4uj7gnqOjadphXlGVsiW1QhMyUlcCKJOzRDQpXXha
	yvtZt8132k4lYsfaDuPGmD8YbvPeBiiZ/FbfuYxjMqg6/w6tjWBcP8f1VWa5cktM+uKJJB70S8M
	N8ZXXttbpX8Bz0AVkAmXOBLAdYhiqc9pfIas6GXnDiXLF6+bxIpk5EXbGRlVekZPRh0xv50EmYU
	2vfBS1ICrbEGja+xG7phZGnV2J73pYM6t2EVwHoqPYbNaRA7298vlp1u/eD+Ae54zvXIlf/NFH5
	uvkOCOSqBGS2NGy8sxfTbk+xK7lxQVelPbaJ6KW6p1Yyk7eRK69Hxe344jXKhFyLJ/mhKCw5SBe
	EMn/8GZfKIem6XkGZDu04REzsIWGP9yuPHwTh9ln5tsjYeNAf42S9P0owGZA2WW3oAiNfzGkR/s
	AQBMMr/SpFk/LWEj7ti7k=
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680379a91.53.1798092048241;
        Wed, 23 Dec 2026 22:00:48 -0800 (PST)
X-Received: by 2002:a17:90b:c05:b0:3b8:dac9:d328 with SMTP id 98e67ed59e1d1-3bbadd467f2mr4680328a91.53.1798092047685;
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:47 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:19 +0530
Subject: [PATCH v4 19/25] drm/msm: Export GPU component matching helper
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-jshekhar-dcp-v4-v4-19-cc623f1deaa0@oss.qualcomm.com>
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
In-Reply-To: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=1828;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=AjlG6R+6ThUxOIMtim8G8y03J9b8sk//ac0hM7AwAno=;
 b=tUkO+apGqiC1YM2ZVA/Ba/r6hLEKjaYWmSKC97zBCq1u/M6ZlZ9gP2niaSKQiJfYCuLJ42nGy
 Tp1NH2nZGZvCbo+IEIUeYEyGHu0eluIn1/xoO9qCBJX2PpeMnth4jlN
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX0zEjaBajQV7G
 e/NYWttDV6pigBzQ27eWmLMY/DdmFd+xNw6i4doYuS8n7eGqOg2LsCYINTdQwvkzhAFz2QEHm+5
 eCunt6PjMCjYOMrI2TxcAT7ykXYbcCs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfX4uYTeyK+dwgo
 lx2ValYbILd5Z2p/9ksLEu7Q/iNjcJJX5huCXBLnZyNOMncEwPx1ESwb8SSuG3DJsiDaOe2VuRI
 +yTxvQlnjFQ1QT5GHvbyt2HK/m+flf9pOjD0cO7Hfz7TCiJNmu/nibcFyUxq9lUOiOR8ptpxU3A
 ks3M+yL2SmBOEsU8bbSE8brFhEG+g5EBUZDd5fT10lEc9hhD3/GNwsSuKCBUhSG7/+fH7XStE6M
 n/sAj47Q2shjBL4qaRVSy+0vD597GaHNnQYkQ7mDqIh9+j8Vb4GdxoF+SLFpwitEPCZ9z+HMANg
 H/qTRgyVG8WIlbRYl4rJzJD6Z3LJbtJdjmiWN6V0UVbKSLsUYfMlC13al9ktp6OWGHGH8LagLWO
 JCkEVlHGvH1fiudwWHmq6mhxtBpOxuw6Qrs5wtihDq01qeWnPESQtZRpf5Peh0KWWGmgtWKJu1w
 IRrEkSovyGXQbtLx7rw==
X-Authority-Analysis: v=2.4 cv=Tv1zFzXh c=1 sm=1 tr=0 ts=6b2cb511 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=mz8N674Hdxlc7ZGPZMMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: gnBnt_bowNfOtAyJbvSSos4iYqtkR6Rh
X-Proofpoint-GUID: gnBnt_bowNfOtAyJbvSSos4iYqtkR6Rh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 impostorscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

The DCP DRM master needs to reuse MSM's GPU-component matching logic.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 8 ++++----
 drivers/gpu/drm/msm/msm_drv.h | 3 +++
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index 42cf102e9fd5..be00e72bc624 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -1103,9 +1103,9 @@ static const struct of_device_id msm_gpu_match[] = {
 	{ },
 };
 
-static int add_gpu_components(struct device *dev,
-			      struct device_node *gpu_np,
-			      struct component_match **matchptr)
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr)
 {
 	struct device_node *np __free(device_node) = gpu_np ?
 		of_node_get(gpu_np) : of_find_matching_node(NULL, msm_gpu_match);
@@ -1173,7 +1173,7 @@ int msm_drv_probe(struct device *master_dev,
 	}
 
 	if (!kms_init || !msm_separate_gpu_kms_components()) {
-		ret = add_gpu_components(master_dev, gpu_np, &match);
+		ret = msm_add_gpu_components(master_dev, gpu_np, &match);
 		if (ret)
 			return ret;
 	}
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 3357c32ffd21..102b855129cf 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -526,6 +526,9 @@ static inline unsigned long timeout_to_jiffies(const ktime_t *timeout)
 /* Driver helpers */
 
 extern const struct component_master_ops msm_drm_ops;
+int msm_add_gpu_components(struct device *dev,
+			   struct device_node *gpu_np,
+			   struct component_match **matchptr);
 
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 

-- 
2.43.0

