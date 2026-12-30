Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611392;
	b=Idw80fDJPqA5RCQ7BiP5q31j/t3YKJd2OmcC+kEHnAzBGmoEq/8jiWPehRho7o0jROOY
	 zHCsXhpn5qX4ccn9I/BQXLvfUeSpn39goRUEF+5syWzeJWkTwNs2vteSItNG1J+URh6kn
	 8LuTPgxWABzdWISiG4XveaF1wSXGAuAWobDyrdmF0hAz42BvMiZY+wOs4YRdI7zHKEq5y
	 bohG6moSXJYYZBIW2Oa1bRLz4SO4JeUZBCPu/UGqlFPFgfqREqP7ARPEfRSKl4PUL2ybP
	 f+IvTfelimWUK0yxEC8SBEITQ61gn1g0xwzE9FT4ygSQwYU2/Z7Yzk+AxieVs5LMO4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611392;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
	b=uZXuZ8UBAm1+S4TTu2ElRNsRsCsbeI87wAKaxXq7QFdh+E41f39q3priiXYw/DLzliY4
	 pCrYP8GOsg/lyjCUSCYXSXgjsLrSemCyRPEZvJyoCCA7hOlA4Gh1uyj8KP/y6yAdz4GOR
	 V2QHEh9kfion01sUPZ8hf9T2xuEjbQXkIWmozMP+C32QKqlIcOW5TWAOtIVd7E0LnOROu
	 c/I/HdiRyM/IsmHO/nDAaLlfiHEccUYf0rL3i/Jpa+oY9qO/7IeKM3KzV1ITKzH3SH2UI
	 yrZSqk/8cIQqUxjFk3D3Ppm1hcR6RtLw5ZkWnKMF8L98NuXoCXl2FckRE7ZCls2LOmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0EF606A683
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0EF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSzp5auQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AgzHE+go
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbS4W2516589
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=; b=MSzp5auQq/nSCDqC
	VBxFZIpFbX5CZE6MieCkiqkTfTFAE6NZ4HLufUNix85aRRtTfTvXfHsd+J5q9FzJ
	5zDvZtQ1t9UeSNZIEtv+vCd93tZS0YVh/axxAlHlzvWeROktAPfWwi+0/m3gAT2j
	Bl9Tfa4c8lfKqYO/aqjShG3/SqQ/hCPH+Ec2k8dkNo56RbJouxFI08bpDEsveLiQ
	lysSllcXcoYzYN2GZN8t5jur+vafAK5mbAIP9R3+3OLh1lfF4k11c0HdfBR38naz
	09ykUJ8hUTj+HkTC2SuD+5Jy9F8sRzKLO4T3GqjSNotE9dQ9cZ+CEI1ebYjIasS4
	mQJ/Ng==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjp31kuf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 06:16:31 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9b67a813aso7653881a91.0
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 22:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611391; x=1799216191; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=AgzHE+go9i31xnr0/+pE8/fuyAApgDylyO/RWBKJ9bmwPjkqC3ix6QoVrcx3fs9jlo
         fAv4pD5uPD9x3S+t0uzgNIyvhJcIAN+WalH2PeRLmoyJyVHNBosWmm0ht19UhC9LBZyW
         eqkoU8uXm+Cs50DYxbTEW7f2thnbTzE6UC6b8sNF2I5wMRZsSBr6Tce5GfiJ9x80Qqy5
         y9OSHZmpZICaz1aQphERnJKp2rGKZj58aakCmU3fuWHHUZft44iBJpykuscV1lBGAYxz
         Ft8e1pmEMDX/AP7S952y4hOGo85cYbQd5/gmPLUyDOhkt1qekCEWfp1PwBHuMNYfTrCh
         H0Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611391; x=1799216191;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+3VsTizvW7s0IZrXkdGL9yMfYDCzhlOxqF6qim0vlEs=;
        b=2OQ6WC686mujjBwFn/jVKgZLPNEPIPcT0s+/dfLTsWzLJruZSqC+euFMgjyxbjYpj6
         ipcRNTrjI+hDXtFExDO0o6POxmHO9zaWQm0i+l0IpXn9pJOeMHeGT+oQr4H7m6oNqYr7
         yHYb1vnytjAkcaf/w8Z5PIBQx467ifRdYBJ1jkSssXg1fkRwi6Kpjm0bZGBJX+Ltvd/B
         YewgP5fV+B7NzCKbO8tCMut+fH02grDef4jDBuV4HS+GcxwYY/4lfD0hzQLFXEpIY+yK
         D88Diz89PKw57rS97X6WNU92myOa0UlhH+XmW01T2DHibkZNPRAOmenXtAc5UuZuqrtQ
         pj8w==
X-Forwarded-Encrypted: i=1; AL+hErEG2pVHkG1psXXOz6pIkxC48CAZS9IGSXYBph5O7hSzCEPGXLRRx5pmPxySg1i2Mp39g1FS2f1lQmPlog==@vger.kernel.org
X-Gm-Message-State: AB4q+uGPZP/+icyd0jW+b8ZVD4ZmLdEW/5pEpUYVeE2mY0jc/Eemtkwk
	a1ZEdgWrgqbZn8fl2dOr/kWWyKDJmMKZD/z8eMdMK69y/ygHFnuXVVBVBLLXL7zCPNNqbCYYbLz
	ThBcp+bVfybyH231Fb/k3437iIQWUFuJgoxeUVucf1md1WLTjTTPRIPLPMIqAw0aTKg==
X-Gm-Gg: AZFdTZfjTsz9g8xdXGOTgYp/MZvQ4EvDZqqv7GpC8oGzSRXzIpHcOFSxDoHaOUGooZP
	aFJI+THHAGMznwfy3PgGohR+2hhMyQHgP0TtCr1dWNDWGIolAJkg195BI64zCCJBss68BE/UN3R
	pvbrlzyQFD+qzue6updRniec9hbchlqx96NvRdHub2LekFI78/y2oByCf16LNZMNEt2d5j2fx3h
	bt5J3MI2Ow4oRwskhTgGjSLUEwORjhRSWWsmYMiOLtBPxKyA5PtDmBCD0HnoYbWeg5GFgQSiRPa
	msrb52kLKcr0j5znfAAB3FEH/iF88LXPnsgQiUIkqAoktpPEUIlajH9Z7f5sqKpnfZJHt2B58Im
	BBdPuiahBZyHojKwNumljN17VS34QBGI/Cb0e8uDu57aE2JgWJOX8Pb9bQqxbgA2MTF7Ojn0/nf
	X74Mhvjfl+kCijVGo3VTE=
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319096a91.46.1798611390581;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
X-Received: by 2002:a17:90b:2784:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3bbbb7daaa1mr20319073a91.46.1798611390041;
        Tue, 29 Dec 2026 22:16:30 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:16:29 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:54 +0530
Subject: [PATCH v5 20/25] drm/msm: Factor DRM private data devres
 registration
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-20-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=2370;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=0exBDwjkNFIXdd2pyxVHOxjjOsQ3T20EFLHnEwM9Rrg=;
 b=P0A6LKP6h1YKPmQ0vcLtZMqYAhHNSRyv/yWzHE8jV5YbDXo/l5G1gjy/rGkyee70Puim/WoyY
 E4P41TDqaCIDcBadUszv9VIxC9kRecRUCkPzLjFfzYwxjGM9Ie2scyH
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX/7KeDpiIJ9hE
 KGgZUurafQn3RPVRdaKrhA9FJNF2yzqdWnB1WivgJxkcV+Fh68BaqPUKG/c55XrF96oHEDO7FF9
 ogBVKVCDo55mlTlGT67xx9x6wVTAxRNWQ7ZDOgQ8ymx081e2qP3geiySZk2xbhZjtLmOMFCFmfk
 9WvshnfaE2JFm5nCF4NwpeE/7p8EQVtivR0FgvNy0qCoSbk/+uF2AoH9iuVOlCSCpC12grwhfrX
 pquLoWVkFBfydv9h4o6F4U3u4cTrupQYCMZ8RViRcveMj92B4imfOBnKa0aCb5EqffLCvM4Nqjb
 lZp/5xSGCfIwDTA+TY/eznnP8GXZ4hHmaMV9/5fD+pUu14yE9R/ogiitn48JSsArZFzpylF9uRA
 9H4+WH/FWbzDAG75/EzWL/7ZmYvT1+YfBu49mBW1sZ/a0afUvhqCLLSXQyqwKn/5OpDDMu9oyKg
 VpJd+FSgpFDAMRguayw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXzENxSRJP61Uq
 EoQ0ablV6XEvCP61KViZgaRvrpRzO0JO17qsn5D+mr4WRKsYUFHdRc8/cnQH98p0TZTv3/NtAmN
 HEkeUd6bQoy9Y+rDFdtu1V5zR+tPnz8=
X-Proofpoint-ORIG-GUID: aFFBUejw03pqyVvlefAGA8rq-oU9TJxb
X-Proofpoint-GUID: aFFBUejw03pqyVvlefAGA8rq-oU9TJxb
X-Authority-Analysis: v=2.4 cv=PuQG/AM3 c=1 sm=1 tr=0 ts=6b34a1bf cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=Btq-CrBZ4dOK8GCVLg4A:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 adultscore=0
 priorityscore=1501 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

Move allocation and devres registration of struct msm_drm_private from
msm_drv_probe() into msm_drm_alloc_priv(). This keeps existing probe
behavior unchanged and provides a helper for DCP to register DRM private
data before component registration.

No functional change in this patch.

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

