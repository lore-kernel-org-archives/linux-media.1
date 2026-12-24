Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798092060;
	b=H364lFfhoKbL47p37gtBpT6hTCNwKT1cvX1//dzxdyAD0ONp+rGLHl8p29u5fsasFBIV
	 3CzuLaT7hTItBJleD0CDJlQvaQ7wwA1ZIwo9BgoTfcfznMY8yHgpOyAVaCWEmKIEmZTfD
	 auoV3HCcl2H9ZmEvCNBUX0GiPBIBpzV3LU4lI9er/z3YpyD3FIQyHL2Xw7nklI/IetDFu
	 m5VqlDbP5ivnRbbzULjMNFfEZSZUI1k8qG5IKVcLr62zqEKQ0RzO+H1/ILWmTDk7Mahip
	 DzWpVsaOp8hE+qeOTyyYIUkOneRFeARYffO2URlDOPFwqLIzG6ARVf8xIQo4GL4UGIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798092060;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
	b=YqY3sv6D3gULTM+8CiHqWrgH27Vs4sV4UTEjygZPl3U2ixtzFoyXAL3nWORBJlkZmWQp
	 bbi6PuX7WfmCHAPq+afMJr3l2zYkIJxI2TVcCseNspLmOrEttc32i7l1xkJGLzzP1gA5Q
	 8vpu7E7nPPC3D6FA2+tddA7kK5u69QRAdgfxrw3LBb/GJuioDIsNNlNzxGap8TewZEluP
	 0MnPxIigcL8xzdThIqZ2C+zJP1SBg3Xm4xvoCjg+3jplkBuC6aAbMlJeMuXnlfIqAUZ/r
	 HA7sxSXLv5ML33rnL8WjMDL9ZGCBw6ky7hDD8HYGqHq3RTVDS7Ym1zofs3kxxLF+Lkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LpAc0nck;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5868B606A333
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5868B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YMn8yPIP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LpAc0nck
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SIVs3660260
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=; b=YMn8yPIPzRlB2p8I
	+33ZsnjPldUuWmse6XeWW5QveNTyKVREnAF3RHCrS3fYiMnE2HkRXRfjNlT8Ql0e
	okkFLkRdxmx5cnXEMIFZVXVJ3+fqMPxOaiZizphRaEI49XcqK+tCFRXvPkvepX8p
	gvesiUWh1/u9j3DGTYvBx68fsUa1Cv47XBcndpeVPezapjUdsr5+FBkviI94WKCy
	EKkpNyw1U/bXNz3cdIN9ddkp3KH+wBV1medqXuzLVa/r5DnOl/p+mLt/7NfmRpkC
	H4uEea9W7q4JHkYqBVP5MB2anYIEzplhtxymtlJkNNcfAS4oWenpMGw1Wt6AlRWK
	BLYzGA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbceke92-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 06:00:59 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8ea828e2415so1428755b3a.1
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 22:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798092059; x=1798696859; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=LpAc0nckbm9+HVQV4mqTRUg3YOJJcgEg2mCz1/cd5trtFgR1f42mbDMK0dE/mZ3hqT
         ht/r1YqtBpXmYhB1D4G12JXPeu18pLH1a/Tn9wkbxajkBcA0OBHS1kU5vzW2CAR7n9lW
         lFoT9F0Pmb7hi3KLej9gJZ4RC8iulhbnbiQSIgVZbfVbLRMYzmmIXtptlnP9N0Yxg4UU
         XolejhuO/w7mbleOqJ8EWth5vQm/ME6NnnRwdCy/wJ8L7d3BXeefVWNZfv4sNDGeyaXQ
         de+/dcV7Z3dEg0BZmMnWDAjaF4jnUZdsaAhBScClKaPs6mL2XKYdSQZAHQLFSnlF6z4h
         nfFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798092059; x=1798696859;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d+9ztPplnv3k1/du3UTb6tY4mh5cOgRmMXywa82o0F4=;
        b=G9A0XEGs//4hIOzIECcS7CcT3Ifl2wd+8VNKoK+wiDvGqWhpf4beUqEAEcgnRIn4qL
         GFF7D+mK72VV5kLxvW0IcULESAGNi1ih3hzKzzMrfY4IQaUjEXl1242v43JhNRD67hS0
         xsUQTdtQoL6bIO2+0tJfbYT4SRc1W28y//PZghEBMFA7TUxBas6v++82ebEZBtOL92cs
         TTfWeRPfcIQkcZrXQw3WoGXzXQ+GvfRvj0DZD40SO0Ev2Q9PVvqA78qszlOI5xaNORp8
         ldXQz5O1zJL+Xxr0Afe77A37oW9UBP/d95u7vufu3bqbzU1yURwLzDNHYV6JjKB1GoDo
         03oA==
X-Forwarded-Encrypted: i=1; AL+hErHVriXsvHiPQ0+mlzJr4yptixm/ArM2sZXaRYg+K6FLI4bK6VL+0c/H8pwfEZRuPNov8n5zEGeFxXTC0w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFHV6Zv8RRIQfEZaN8tHddNH0w1LqjQgJA7mTeAqL7AYiEMJdZe
	3ENTgkhVBX3JOKizaqAf44EhgaAeMhTfmet9uw/SInTCrcI9PUEdQD/lGdZ1dK12nglphHhJCaA
	xBXOGvj2s34P4oUS+mIbgCScerbc+nDFySPhk+eDYdxknMNcyEi03X+jbYjw6woxdrg==
X-Gm-Gg: AZFdTZdPxsm2ZuGCWqcPnz0LlQWqZlyMIDvq5nO+ySXFGAhef0GDvbEfiMCAmhZoErN
	AX27mseA3kzZ8MjEjnndMhyG+fVWVkdu1BuFw+S8boCfapKEF/Ew2mEf3Rzl/UPjoRyDI47T+Xa
	xHj/dpaPQ5HhS+xmqaz+TyC+1M6SCwpdj/fP14jdYVFndz/GmSbFw21vt0/5mNMxSPbBkxuHkjh
	1hX96WzLcCbc5zSI42B5Gh0GKv3DtBI+jqWmkehONRTyMrY1zKGzNZc0o+/opKksTtlp0yQ0SSM
	8eJPzGG5vq4+qEokWwritgmu1eMCwMZ3H5gpjy+4OJ2RvubZy/d/EbB/wPMv1YUP9lvBeErxOg4
	3rAXsrQ6Ru5r/5521QUis4TrvjgzaDE/k0oyTIVNigDcoyQh3p70G7EKHpeDnDXItVdt0xSb8eh
	UH8ed/4Bvp0dAfvC4IY+c=
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420419b3a.25.1798092059000;
        Wed, 23 Dec 2026 22:00:59 -0800 (PST)
X-Received: by 2002:a05:6a00:2e8f:b0:8e0:467b:9b2a with SMTP id d2e1a72fcca58-8f274d71fbamr6420354b3a.25.1798092058481;
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462525e9sm12490778b3a.21.2026.12.23.22.00.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:00:58 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 11:27:20 +0530
Subject: [PATCH v4 20/25] drm/msm: Register DRM private data through devres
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
Message-Id: <20261224-jshekhar-dcp-v4-v4-20-cc623f1deaa0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798091829; l=2481;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=O/YTaGoGjnqGOKlJ+lEQG/zwaz5pbJ9DN2TVE3Cy1YQ=;
 b=5V4o/N22Q8wQd3sImoi7GD+HFieMUDk81wdEoQp+3Tec41Bfhrluh7lU1LgKWl2s4clAH7F5W
 cmPFi0llEx7Cb8nTvJneGZyNiOibpwpit9CynN7Qo29RIHf1uRapbHc
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cb51b cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=CoXjSYQBkbJwkPef8mcA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: _4XVGwWoCXe3H9gIsVRfMCNdZZORtUyf
X-Proofpoint-GUID: _4XVGwWoCXe3H9gIsVRfMCNdZZORtUyf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXzH16eWwgJYkk
 Waxzs4xi0q0XDBuzTSxcS4xg9g5H55aRgdJcHHqczPYyfcJlZYa9Yv1U1xdElAJfOIEJByUas0Y
 sYo1RE4RtQL7hr/+TMN7V6PC9J7WWSY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyMyBTYWx0ZWRfXwQv8j99+oFGb
 aHgbxrIPgPd/N992ZI8edIPl2SrxruNlUHszGzlTu4SqcKKimVMCq2rE2unCqUnvNRqYI+f80GI
 c0P08PyQ4PnSwRh7C+bdPrJXoqhhY7zO80ehIWe9BwuAdOPZnVkTHbo4I3FmxME+ts174N6U/EE
 TIDhqYrtz+dC7ve9pxU0Ld++lzk+bJM/+tIyxPpJA3ErnFTzZw9Hed1OfWbtbnTW66wvKG6zoVV
 ROjEnLuymv4vlgYirNPJmku6F8XtOrdtc7Pg2UhtYV1DfDEnxSLKlm1tLzAnQJnAh95jPTyKEsy
 HBNs4wbqcBBWm0DNKqqc53G8aOnan9Fa9hZg6KX8Q77ShndSBWXxekJiGD4LnJ2VDf14cyK0T2f
 yxzfUnzaM7N80xw2A0v7awWDRmp32NZ4u1wLJuq5u9Y5JEUlGfz95btv/W+wijwLlA0QM5Udgdn
 NMwV4Ep1D6Kyad+IE5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240023

MSM now retrieves DRM private data from a devres entry identified by
msm_drm_priv_release. Factor the allocation and registration into
msm_drm_alloc_priv so it can be reused by both msm_drv_probe and DCP
before component registration.

This ensures DRM private data survives component unbind/rebind cycles,
fixing the case where msm_drm_get_priv returns NULL after component
matching completes.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_drv.c | 18 +++++++++++++++---
 drivers/gpu/drm/msm/msm_drv.h |  1 +
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/msm/msm_drv.c b/drivers/gpu/drm/msm/msm_drv.c
index be00e72bc624..20bf751fb360 100644
--- a/drivers/gpu/drm/msm/msm_drv.c
+++ b/drivers/gpu/drm/msm/msm_drv.c
@@ -143,6 +143,20 @@ static void msm_drm_priv_release(struct device *dev, void *res)
 	/* The devres core frees the allocation after this callback. */
 }
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev)
+{
+	struct msm_drm_private *priv;
+
+	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	if (!priv)
+		return NULL;
+
+	/* Register before component binding so priv survives unbind/rebind. */
+	devres_add(dev, priv);
+
+	return priv;
+}
+
 struct msm_drm_private *msm_drm_get_priv(struct device *dev)
 {
 	return devres_find(dev, msm_drm_priv_release, NULL, NULL);
@@ -1156,14 +1170,12 @@ int msm_drv_probe(struct device *master_dev,
 	struct component_match *match = NULL;
 	int ret;
 
-	priv = devres_alloc(msm_drm_priv_release, sizeof(*priv), GFP_KERNEL);
+	priv = msm_drm_alloc_priv(master_dev);
 	if (!priv)
 		return -ENOMEM;
 
 	priv->kms = kms;
 	priv->kms_init = kms_init;
-	/* Register before component binding so priv survives unbind/rebind. */
-	devres_add(master_dev, priv);
 
 	/* Add mdp components if we have KMS. */
 	if (kms_init) {
diff --git a/drivers/gpu/drm/msm/msm_drv.h b/drivers/gpu/drm/msm/msm_drv.h
index 102b855129cf..eb41b3d97bf2 100644
--- a/drivers/gpu/drm/msm/msm_drv.h
+++ b/drivers/gpu/drm/msm/msm_drv.h
@@ -530,6 +530,7 @@ int msm_add_gpu_components(struct device *dev,
 			   struct device_node *gpu_np,
 			   struct component_match **matchptr);
 
+struct msm_drm_private *msm_drm_alloc_priv(struct device *dev);
 struct msm_drm_private *msm_drm_get_priv(struct device *dev);
 
 int msm_kms_pm_prepare(struct device *dev);

-- 
2.43.0

