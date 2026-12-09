Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844330;
	b=eI/c2LsgiPHxW1ZK8NierkBmN90RsFhfXSlbQ4UHBW3nvuhlk1DST6TpsKHGrkeCqTK0
	 Q1uvGvqXKNw5oC8atMpA6XOOBxe7riM9bnh4BaHkDT1qZ5M/g2Gtlr/TxU72wQpsdWQd8
	 2ajHdyJpDGgJASieCqNgxbl9t046hBjmUQGZjjuNq2BjEfWCZmZxPzHo11jL4YZjf5dVO
	 BGQnn4/tcO4vX6THz5BlblDs2jJ/l9bLNrpbhhRKaQKeO2TvMLdxLsJZTjGAufF+lm97m
	 YQSSbSvDEkmgx8cb5yesya1VgF9lqPm8AHvuYHPYvwa6eS3PaC/j5RUUdhDEz/k46Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844330;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
	b=kTU46/yYlUaacuTkxLd3MHYjWpf26OuBxpeHdWJZFqtmyytqmTpJx//CGlp9Xy97EQpV
	 vV5tl7OI8ypqfyb+xHva5qHEylufiyEJdtRe1G1B2RAOi+/aZvBl9Ard17XrONUgPpAA+
	 e3yZV4X8bfTRf5L930cDyKiAMNZYpYq8ZQkwSmR0KjLrYJqeDvR5cupmpHmXUgdrQ8G0i
	 dzwTJ7xqQg21GK4/lidqylIaeVvsg35IXndd8Tx9sJV2pWUAUx47IDZ2AdRbKSge1DvIQ
	 cwYjmCaUGd11nQtp14R+Qoc20yLT22X9TrP4KtYj/0jNQNJf7N7XR/gfi6SLxJbFzWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVQNlW8q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPBg1D1C;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4448D606A323
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 19:25:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4448D606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JVQNlW8q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RPBg1D1C
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Fj8v6218971
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 19:25:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=9J0xFFKYLz5
	2QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=; b=JVQNlW8qRJKZoVNGOgxl1K3zfOq
	OswQV0P4TTHH2pBU/579kxcSJepTNPqz2ipfmSWgg66jYWHS5LLE0ilNXeUtUTbq
	Y8MsbdphHg9ewKPnKgrW5Jt1uPXym9L+SDYj5xnCUA4aI7xQmSPmxIalPmDtTybM
	569btF7ll1EZlHljziKnJffvFCqhXSxxXpYMPHwsRN5zz8UeMFRv98XohB6h5wk3
	bYoOWsKLj8v6FZdWxsIVnC/e0t1mpWxCkOg5jukh8aBaGOMqoLaXKS6vB29x08xR
	3ONHxt5c9pF6X6mC6caaLqBTspnxCY1yolxX/H/PIFOmRVuvA4GHACUPhyQ==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pqhayk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 19:25:29 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so638133a91.2
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 11:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844329; x=1797449129; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
        b=RPBg1D1ClfU0qOQy23qfv/el2j8Iu/LLSm5i2thvlUErF8O44K4OC+OZBYGz7fbv9O
         j+yN2nJ+DjxRyJdC7spN8gwDbv/in4WwzD2SzWuIcMSBmUFYgCuyh0SRtNPDe+qWRjD4
         GoyCoRB4yJfmtYdQ47oq8oEAsY8L++LxPJRYe3dvbhZKHo1OOmCUpHMLXEjPJ1EQfDiS
         BxnIuA4jCxi7UnmbFn6/i+hpeVAF+thAsdYyr8qeQgZtJYzzA5PQ18PrFtirq3p/Ud82
         zuJdYNp+1fTNeSjQKJW1bEPKXzXUbEmmMoD6ttcWKOJLhOEH+n+rCNXxQSdrrqW1NIVa
         d8jA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844329; x=1797449129;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9J0xFFKYLz52QPOGcDDaeoGB42L8OdzvN3f7Xi/XOKU=;
        b=V/rXG5YVRNIAEkC8Z4rNJ3D98tOAkueLt+Y1ELsZR5v0IlecIyqfjOKQFhNw0uUjCK
         4JAgHB6ix/hP6XFyh4QHuA71XH2rdAU422SfRAeGptt+sVo5OrMTDoKlQZA1WuvEBsMM
         03NyNoZSQSPt5bOvHksXH0fXotw6P+SalheKQzb8H1jo6i7Nin3+QLhc8TNEKji7w2Wx
         BAWfBFIVdYKw3/JuraRH+jjwg0+fHD56QX3jL7P//W4/LS6OdCCoRRlRsud10lun0VWy
         SwTc/aFKVvc7kCnB8+bCK55tCAtnTbDzzyda4V+g7PBZEM4cLlgqArByOhrOyUDs863F
         5mWg==
X-Forwarded-Encrypted: i=1; AL+hErHPjp2XquUtnULM4mMai799iemfMx1A5KTJuwBOP9QQj+5+bGZMzg1b2s1BicRqIgyNgm8LRVn7fe0GWw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtD5tlKa0kiJ23VDqRpaARvFYosEbKmjYvuBnMbjudZObPUHBf
	yMi2H3GUM8+rsipZVVIx5b0xnUsDggk7yInY1g5juAIrdjRkJQuNaMtkEERv2BILQp3m71UK2Oq
	/VEga3h+oEY0v0FkGWf+XMo0q1nhQ8rM49TKbgDtpcDcyHIic9YPVrUrCTMC6aTn18Q==
X-Gm-Gg: AZFdTZcb3anjPXHUvZGwec1HHv6BLMwNS0buYUBpvzexTBNg6+sjDLq+76ko71Bo5Gd
	y/6/NYu+Sj16oiUnk54839ypvBOZgSYO8K2MjmDKpCBUbk8+ZLGGjvPsHoN3kf7uh1/Wt4jdt4Y
	arfTPcMRhwDPn29Y9aRQPIzwEd4yID1qX0nOQZh0W7CRD/lGwGAcF9pKfR5GX19O+JpIFtV/Ul3
	jYygN9Ykm0SfyTxl4oPVK09iW4dAXFEy5Q6ZyqRA9P+8e+IR6yPSUjLxRUwmL64DJSvZ5RgzCjo
	eMW2hsy1BTwCntBxuLrsYz0HEUckgkXA45QIEe8HWrJffWVVYCX4r/wgaJl+zn+zqvOYuAVvV6S
	Y7JELO8zyfVEj3dGKP3wfE85XmZFRBvs6dyyZ6vEUxkHzHE2YqEv780p3ukgUO8iyp/8xJ8aSS8
	Ck
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b86f4f9603mr4499552a91.53.1796844328806;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
X-Received: by 2002:a17:90a:e7c1:b0:3b1:bdc8:c32b with SMTP id 98e67ed59e1d1-3b86f4f9603mr4499524a91.53.1796844328368;
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:28 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        "Bryan O'Donoghue" <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
        netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
        ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Subject: [PATCH v4 2/9] remoteproc: qcom_wcnss: migrate to qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:44 +0530
Message-ID: <20261209192451.2978605-3-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=N+68hG9B c=1 sm=1 tr=0 ts=6b19ab29 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=BENypEIf3hN4rM3MEzYA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: mDaNK4LhfNjhfMu1icjfH94QhLM_TJjM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXxdrOundKv5oM
 JifCGUkNZLbZOrSKUS0suhTne27161tx/C6HBo0X7pSDQ2+5w7wfpF2F1MU3KFp8usyua93S//A
 eWRL5CIgNGVCwwdEwnDUIs9KYd7lv2Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX4MVdTcpfEjsM
 jtW2dLkniFzxE75O2tNLvVoTe0N1KG4XASkWuvuTD6Y8nBEXirhlcmP/y0nD86OoK0NkG1tbKLZ
 dsmIVDmqok60phcv4jGHAw+cJjvC3q42jMYZzWqsnfJ2UIYogfv50P3lmNlwIMwfaC+FC/v46dQ
 tDUV2Om6njuGDZwKIet2Z9tidTLMVE+7gwdgZibaInnxZ/lDniUAQNJjkwk6viM3+biD9VZn1Wl
 Ium6ApfBYufBm1nnL4LQD5jEgIRqYVekYNC5UPKv8Qro4WzZilZwkth0Y8NGQs4qrNdwOtjxaEy
 ptcG746t71hSLfQydjunClmUCAuq5Oy6veGWRENOBuW/OyqzHToN3JEQ829gylPvUrNmw0Azkn9
 kOqED49ocfGZpu2RBpYo8FibuAMGzAuRjxqm2rHCpBM7mMGUdSEEskfJtz9Z3IcrL8T1LwXBQ/z
 NXA5Ts76SEfBP+oB4Dw==
X-Proofpoint-ORIG-GUID: mDaNK4LhfNjhfMu1icjfH94QhLM_TJjM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 phishscore=0 bulkscore=0
 spamscore=0 clxscore=1015 malwarescore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073

wcnss_load() calls qcom_mdt_load(), which bundles metadata init,
memory setup, and segment loading into a single API that does not
expose a PAS context, and wcnss_start() calls
qcom_pas_auth_and_reset() for TrustZone authentication, which is
the intended behaviour. However, a new qcom_mdt_pas_load() has
recently been introduced that works with a PAS context and can
handle everything qcom_mdt_load() provides, along with additional
functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to
run while Linux runs at EL2.

Allocate a qcom_pas_context in wcnss_probe() via
devm_qcom_pas_context_alloc() and store it in struct qcom_wcnss.
Replace qcom_mdt_load() with qcom_mdt_pas_load() in wcnss_load()
and replace qcom_pas_auth_and_reset() with
qcom_pas_prepare_and_auth_reset() in wcnss_start(). The existing
devm_ioremap_wc() mapping is retained for wcnss_da_to_va()
address translation.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_wcnss.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/remoteproc/qcom_wcnss.c b/drivers/remoteproc/qcom_wcnss.c
index 02f38fe29f20..840fa67a6928 100644
--- a/drivers/remoteproc/qcom_wcnss.c
+++ b/drivers/remoteproc/qcom_wcnss.c
@@ -96,6 +96,7 @@ struct qcom_wcnss {
 	phys_addr_t mem_reloc;
 	void __iomem *mem_region;
 	size_t mem_size;
+	struct qcom_pas_context *pas_ctx;
 
 	struct qcom_rproc_subdev smd_subdev;
 	struct qcom_sysmon *sysmon;
@@ -157,9 +158,7 @@ static int wcnss_load(struct rproc *rproc, const struct firmware *fw)
 	struct qcom_wcnss *wcnss = rproc->priv;
 	int ret;
 
-	ret = qcom_mdt_load(wcnss->dev, fw, rproc->firmware, WCNSS_PAS_ID,
-			    (__force void *)wcnss->mem_region, wcnss->mem_phys,
-			    wcnss->mem_size, &wcnss->mem_reloc);
+	ret = qcom_mdt_pas_load(wcnss->pas_ctx, fw, rproc->firmware, &wcnss->mem_reloc);
 	if (ret)
 		return ret;
 
@@ -257,7 +256,7 @@ static int wcnss_start(struct rproc *rproc)
 	wcnss_indicate_nv_download(wcnss);
 	wcnss_configure_iris(wcnss);
 
-	ret = qcom_pas_auth_and_reset(WCNSS_PAS_ID);
+	ret = qcom_pas_prepare_and_auth_reset(wcnss->pas_ctx);
 	if (ret) {
 		dev_err(wcnss->dev,
 			"failed to authenticate image and release reset\n");
@@ -599,6 +598,11 @@ static int wcnss_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	wcnss->pas_ctx = devm_qcom_pas_context_alloc(wcnss->dev, WCNSS_PAS_ID,
+						     wcnss->mem_phys, wcnss->mem_size);
+	if (IS_ERR(wcnss->pas_ctx))
+		return PTR_ERR(wcnss->pas_ctx);
+
 	wcnss->pmu_cfg = mmio + data->pmu_offset;
 	wcnss->spare_out = mmio + data->spare_offset;
 
-- 
2.56.1

