Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410853;
	b=alkZNXjwbh/wrRhHZh/SP5b2iGNK9MdaM0LywvAQp4CFpsmeVZya04fWY8PCN87UL8rh
	 MwxGQvs4BuSAlwCpmR1nhx3MPsUFZQmzGJy/S1KYZ3HN2nAr/AlIZWKmqHST5juCfUPo+
	 k9wmbNb68keff1adAJBv08Teuh0kg+bugvYberc5QH/OLSEZjfmI4Hyb/ocrjmoseHWQG
	 pnIb/FDFz8wJz9Uk9dNc4TLjV5LRvvQ5ePt+nFGw4oEb1KxoaXPVWI7xd9M3/kZ0EGqp4
	 Pb60jHHOYDBFtKFbfOK2QWC2qWIj5+Y6skQumNVoHGjhue7Nnwpkfo+Z5Qa3mS08PvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410853;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=jU/wGLnagzGkxBSYSnskBXPmMrxGtZa/6DPQPH/5ecM=;
	b=UcFacf3rtz6zDE/oxx0FecGPIbTLNd8r2FyOwHgeW453zZccJ2h4yXiPrhefEqaNMTxE
	 UDdvK0Ez+UvE+4Wlq6n/cAgl/1k3t04rA41f2XVpLd53MLjEIoVNui+9Tmh6vcVZ9JBxE
	 z9JDCZa1dtkFpi+urD5UFnfkFjiaz2XDCZGx7HgS00F2DRWaUvc+yzoQhmifQADDoJMFR
	 5UIoaaOexhl1ZNWZnor48Irb7/VMt63j1CUvs+7Q4tR1MmL6cCpMgds/B8nvCaspNCMlV
	 YSuiFIywa4c2hDLbbVWUVLQSWoTtn0FwcjpNBXYc8iIKhLA6UV3EAvFw03J3o05Axog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FD5ZRNm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4sfuvma;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CDF7606A31F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 08:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CDF7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FD5ZRNm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a4sfuvma
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BLBH3034858
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 08:47:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=jU/wGLnagzGkxBSYSnskBX
	PmMrxGtZa/6DPQPH/5ecM=; b=FD5ZRNm3aJMbFwxT5k7z4zd+wHBINd10ElUZbd
	FmBnYl5PIn2rYwM96joJXdyFoocCxNzOvjy89m1Qs2+YR/Mjg0YfuZR7D9TUNRwA
	ggkdRTiPV+NBLHsaJtXaoFN0nELA5ISfSV1oIVXuHeHV/ZYyAR7OF8qNuFLdpuoV
	/1HOPwNvmStVYA/OZDfeDbWuw+JlptNLya4+LzP/qE87E03Xu+Z8cmxnjgtext3f
	RFYtBU/qc+Jp3IogHC4p3BdJmcoU7vOgHxpwWcCoU8Md5C0Lg4Mw1VQTfiIbilTe
	Y2BkGl1zRmvXDitYR8y9XD3BeDsLyagAsswzhxXDnZRDZkPw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7sv6f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 08:47:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f2373e9b4so219908885a.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 00:47:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797410851; x=1798015651; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jU/wGLnagzGkxBSYSnskBXPmMrxGtZa/6DPQPH/5ecM=;
        b=a4sfuvma1VT1mJ5EgHDVHYmZ4enJ83L0rMpFOEKBEuir9Kpk6mB/g/Zp/f0FWz8WTs
         NRzgcg6bh0MT1yGqn/PfY7mRNhd8F2ZvruG9pFbMz1wR9bgYt4nPVA+5MDnwqFxlqxLa
         rQy9yhtN/smRWE+HaDHgG1NkhhWyZI24PZPbMv+obE9uV45WPOz0uyakzpfcZccjTcNU
         BDpGs4JA9+kK//nELlFz+ql8m+VfMqui4lnwUWON2Sxg9h94Cj4iTMDWKkdtHg+9WhM/
         9MlfcErzknUS8bsiHu4CHi6lFKFkWXY9/FETE/FCn2CbN7bFgg9zcdm6iuzbfMY/KgId
         BQ5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410851; x=1798015651;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jU/wGLnagzGkxBSYSnskBXPmMrxGtZa/6DPQPH/5ecM=;
        b=o/mzKIX36fFfcCho7MMKyQe9Rp7vuuz6Ib4nIcJJ4x824FNsNKR/mopOpvlKk/kaQg
         AiXV5KjW81m3fCzM1mjxUIIJt1zedb1b0hk76UiaPO/0EYmb3vzHM2wifETyefS1S9E2
         cAmvvrSYx9iFTbOfv6BJmGWdUUw84p5zGRw/wiOh/OWDRytGFhwd8Rdrvy+bxiGoUkzr
         YsBzcdfEsRTTCH/6/XgrDwbkX8pgpoGGNg/IBsdLT7nOqN6vm2zzz53yzmGl3zUnLLLE
         etrxvbvNoCZe8srHVW2zck0+b/wYiWx2iCa5KOYvbdZVEmGkUnyBWGAhGobIqnQmqM5F
         wRcg==
X-Gm-Message-State: AB4q+uHYJrfC/hl/hbRxy6AMeioRuJe59I3hAix6J2SXKZwhW/x3kW2b
	7grm5/sjL85WduNv29ERtIZaiZkYPtkucZHFt3Rh9EbPZ0koXZiW4yI+KPvh8+A2joUM+nGDc+F
	rGn/o4tmQYZL355ej1ouojZplJ5rpBp57JuiNuPbDmPiyaHiM7LJAlgZHm57bi4vUzQ==
X-Gm-Gg: AZFdTZfe4qwCzPowdgW3Yk+/quvd3BKRKQDwZUPxSAuYxED1MdDDHUDk7WK2gyTA00w
	5NBPfhJSRq+FUMKAQBW8bjCHAYz1lhhPXakQ9EioS+rSKoMs2XAewFbmRcW8NUGZ0Wew+l/5ruT
	vvjMleb/i6tssOvX2Tie8b0tXuuaQXRyfiqcemNWVYbmp8EB47oPbqMDlDey/4UqR3pqxDEY8aD
	TO87nck6Ic7aC1BciNL26VWWJs2+y3W5ctWDzGmkjfpyig8LeuafvxomEvXi3jH7hWcxQOfh8L1
	y3GEsYxecMmvZoEvGzJ67+AbMrecJZKJkDAkkUnOaEXPDNNX4oZauIR3++ELigEcxGJ9dga4bnB
	75h4MAW0ZwvT0/pbQR954pOn4/qYwV0HH9VwBAWDhza2JpLzztfbtBy+Cx5s4MDSE+gaN0wSCCI
	fLOEq3ECavGcN4HenQ8dQTrebhfKOAcKKyV9RQQw6jLr9rk/N700fLYg==
X-Received: by 2002:a05:620a:410e:b0:949:44d2:3275 with SMTP id af79cd13be357-94d7fa70134mr255125985a.21.1797410851221;
        Wed, 16 Dec 2026 00:47:31 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:949:44d2:3275 with SMTP id af79cd13be357-94d7fa70134mr255123385a.21.1797410850740;
        Wed, 16 Dec 2026 00:47:30 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3df63e1fsm135366385a.9.2026.12.16.00.47.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:47:29 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 16:47:10 +0800
Subject: [PATCH] media: qcom: camss: Do not use legacy CSIPHY mode without
 hw_ops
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
Message-Id: <20261216-tpg-fix-v1-1-d0b028d7b839@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAA1QImsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0Mz3ZKCdN20zArdJEMLM8vExMS0JCNTJaDqgqJUoDDYpOjY2loAkx1
 MslkAAAA=
X-Change-ID: 20261216-tpg-fix-b1869aaafb25
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410847; l=1466;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=ZwgJBJsDevpu0LviLUOiVbsulQRQHvE3xbDFSYvlStc=;
 b=UtXm8D+uZ74qfdd42u9FkiCk65gEdknMRV2Ie8iTpEWlVcLPUSZxOAiax2hDLZ3bQsUrfrKsA
 1yn/DHcR1hxAYUAa8P+srC0NkdblgIyGFFoiDhXF3AQXc/88RKL2Cl1
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNCBTYWx0ZWRfX/t//7wg9/NOs
 +Gf8J/X11PCTi5/IVmgwQY7FXf1pEPmvhiu/D0XaNJvPy+LDHlZegcQ9ohO00RwORgXi7/NQ3D3
 cDf2hjVKhDRZrr3h9zUMB69AOUgQnx1Bl9ip9VEDaM/hG6kQEcyVVW11K3qU2+R2bAn/SXFnf0u
 fWVUHTH6vW+RyVxB8cqgbn9ZeH/cQcWt7Vq0Trm70bbiuu2xOIm1Xjxg4EO9xiqBI+JG9SAi4rZ
 chZgc8n6bYphdTJcQ8YtrvO2Xh/UrUAwaC834o5vq3fI9Lj8XgUCiFHiR998xQAv1FjOGSCSkss
 1Br5JYztWMgrHmUOtfnYMWKWGeXhIySXHQOUb1fpXzub6INu/80rK3RK6nPNq5FeJ4LR2cFiNq8
 +4rRW/KoRcqj659cEzUiEj0dvfFwnvPdZdoNErEWBPvFHcls91TKjX+ouXe9byZ+oca+e7awycK
 XlmZprO6wpfy1W9wC+A==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b225023 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=QJLVD1wHvyW3rMBbdoAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNCBTYWx0ZWRfXxLw6ePMD5JeJ
 l8sZobtPLA+SoS/Qwg48R0ltVGeXX8MUdsNZL3rQ/ihB93xOUYlJ26cWUOYcWKcfqL4dCw0jQbY
 dVOK7ZmYpqBN70O7Vg7OZcNJAckg7dc=
X-Proofpoint-ORIG-GUID: Xe2ZpyqSj-CV05WPtSKv4hf3M2_z0-Fb
X-Proofpoint-GUID: Xe2ZpyqSj-CV05WPtSKv4hf3M2_z0-Fb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160034

When no endpoint is found, e.g. when only the TPG is used,
camss_detect_legacy_phy() selects the legacy CSIPHY mode whenever
CSIPHY resources are provided. On platforms whose CSIPHY resources
have no legacy hw_ops, msm_csiphy_subdev_init_legacy() then
dereferences the NULL hw_ops.

Only allow the legacy mode when the CSIPHY resources provide hw_ops.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a0c0ae49ce2b39b10268369e1c824..e767be52d5057dcb66684586439d6faddaa72fa0 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -5369,8 +5369,9 @@ static void camss_detect_legacy_phy(struct camss *camss)
 	struct device_node *remote;
 	struct device_node *ep;
 
-	/* Legacy CSIPHY description implies the provided CSIPHY resources */
-	camss->legacy_phy = !!camss->res->csiphy_res;
+	/* Legacy CSIPHY mode needs CSIPHY resources with hw_ops */
+	camss->legacy_phy = camss->res->csiphy_res &&
+			    camss->res->csiphy_res[0].csiphy.hw_ops;
 	if (!camss->legacy_phy)
 		goto done;
 

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-tpg-fix-b1869aaafb25

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

