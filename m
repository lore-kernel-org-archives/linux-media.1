Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844325;
	b=eOxGBilBLIZdcoFBXd9buCH9kttn5uGIUZL7oOH6lW4+DL+te0ID274HZDzwTBpL1JTx
	 Wx1Qua753nXliSr4njsuTd+XIPCJTwgouTb3bWaPrVsz0yyfvODwsmW02z1MUozDwD1sv
	 MCHLnZG9aU8Jf/n3mjPWXkdnbC7HgzTYYeKFltxynzTwTpi/cCWcXgHo2shdhtPcTkfOk
	 wEt432WsBJWEKZXsKLY30bT8QPYfU4uOj43g60QhYzWTLV2HGx+e4EyWw4Pt1M+Ob5VtO
	 2OZi14CPZyz0t6t8g4r9AE4SdRMNubS0kh2Y1FHqe4rXObJnVfVM/ZGZl10wLbG7IHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
	b=TDlLC25axSfQnRl9DWjqtWLeX46zY/ReKLErnb5jPZl+myZ5kdf2vFVJg6QzQcZ/73+/
	 9t0QX3+I/2eIPf5uG6oG4ApVock8StUiwghiZ2mT9FNp1gyWi0QbXirdwLO13ANB4nE2c
	 eZVRSPtP14a2kNJwfRKO/FNa5euhRnM8wup0kNzNhYTe2xL8WX/cLAZNkyxWAE3gMDyG1
	 XLYCP73iOz0UlAr2LJzHvl2LBD/BT2x3x32ya1GaX6Fvy6Qz38mzjBI+kla6o4/Od9JRT
	 9c41oMZWMDnYdE2UfFkpt6rxjokIdMsMBYLqL32HNwVw7zYkB+yOuNwMm6yOeyJR8Iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTPlMU2h;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EDA606A31A
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 19:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EDA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iNJVaI5d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fTPlMU2h
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GjaZ31062992
	for <linux-media@vger.kernel.org>; Wed, 9 Dec 2026 19:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=RL9ykVM85/x
	p8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=; b=iNJVaI5dwrg874I9g0X1fGaVZPJ
	edDtKGa2iQC3xoG/USuinATy6g0t+eSiM8jOC84rubPstRkiwJ7Y9B9p91Gpa2W2
	Se8lK1xdPogdqEyWBWFKlFBgdzW+9pWpzvlqyjqv5mOAmSu0Azvnf3qEekep3R+H
	vASttRZokf3hBgz6g1dxl1oNa5lWvpj9pUNcKQahvt/VVq7SPEGKDM+UWslnLnun
	TXZviL5dyJGnkcr/FZFDL3hCBhR8IMYKKsCmQCa0PB34DlSs0PnndP7NuT2a725C
	4YNq6KY0faCMg60xwHK9g36EGrb9P3goFImA/jDakpiwfmYcHSCc7TcSMJQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqtd49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 19:25:24 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso1183722a91.3
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 11:25:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796844323; x=1797449123; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=fTPlMU2h9uG5s1dUAn0szeU9NfwHc1xz2hU0BSRpQYYKMdWPOx5P74wrlfGeQPwQrR
         hMtU6hQzd4TQLpx8f8bQevUpcMno9n+MYsNLDMSczrEH0dOUB2pGxtu5MKCLV/JoH/it
         NyOro3UGTlqJ6xUAS/gyRsuCLVHSEjTNz7L/IBPQp/Bq3NQoyAEkXLtNdZFVGboQUpyg
         dkJ8jHCxQADbG51PRnqAr81OapYLShjSOSQVNWMY+ULqexvLedbynkbgw7vw1GOhledo
         DtctcTr4JzDhgklxrwC4mSEZB96Ra0ywCOemE1F8Mni4a8YZ93p3H1RNRe4EVywyJNJo
         X7Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844323; x=1797449123;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL9ykVM85/xp8v6sFJcy89c8U84qQx/CCW8YQHnvcBQ=;
        b=P9g6O9epnXjaHTQ7GQVZTcmm4s36ZIMuAoz5V8hG5qwjFPVVeuU9O4nbGz+nFfNn1V
         yBXsRkVnw4i3gGksWlz4nNuQuvqcgs8cqo9O4RlmMr+L7VNfBlXTG9DPMyncKWC2T+R3
         3br8QMPJnM104aWLRpjKAUn+R0BuSJfzn5lNTaHd/ww9tqFNQLpc0dMxNa595cvV0Edz
         c35ae/qIjY5LN9DporsY3+OaYJSTIlXz9dowd9gGkuI9sTDCZ7EHPLnY0/Rpw3t3OO6C
         b4lRGBP5vO/YztesxpTx48hvP8ucXqSW3fOc1I3dkpVKalCknU0G+bWvohOj8gmtCEh0
         cHFA==
X-Forwarded-Encrypted: i=1; AL+hErFd1F5VYFwbAqqrm9NJ3r9MO4s5XAvHCEU/amGCX9rmrKh9lxprico+lBjmInpjBzJsPhx5e5j3HwwOLQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdm7DsDbuL6oIjWQB3XI+8C6gDcwQa3RHXSFd30JBrDPceHpPn
	1EYCHJxr0i1SAN/lxZAr7TVs4uAElx1+OHtx1pGSUVeVR/tr9fBSmdq5r70LJKq9iTowK28HsJk
	LO81nlcyZsQ8u9naOEDKuazgWyXjtJ+nW9bz74l5z1eCYtIG/Mxv4Fx+CJA4fwMmsVw==
X-Gm-Gg: AZFdTZevL8k/3DQaS008dFVk5x3uJdd/EJADsWYwxV1fOvaXihbvQJ8UqZ2v2JNwlu7
	OgP74OCrPnDum7OHLF6jz9TA0UBPCe5u4xccdh9k5HlLkl39VJg8KDBgh5yJ9v4UU+8JcDmRx8M
	x0Fx9AHTBqdeRN7KNUy9khiTfXM50lpywByIMF7qhJKNxQr7GL86jNbviUtX/TQD/rUK3PHJljQ
	4TZoeCDjj4GOh8yYdiuJV6K6A+EtCAX/vLMwitxAs7FOX9wh1coD56qf8Nl1na8Rb5VlCseOhP9
	rnraB1tapnpgWeoJqELrVxV3WTL10ZYAmyIgpHBPzsXAR8Nj+S/7/kK8TE8B7n7+uUSsRpbc6oB
	8Ze4R9baRG88oM0ShboCZ/whJOclTwmVaObSb7oxSsm0bMXK4VKMhfJI60A4wpWpFy4VoHzzTBX
	Y7
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561882a91.42.1796844323104;
        Wed, 09 Dec 2026 11:25:23 -0800 (PST)
X-Received: by 2002:a17:90b:2ec4:b0:3ac:c005:cf07 with SMTP id 98e67ed59e1d1-3b86f35a6afmr3561720a91.42.1796844318829;
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:25:18 -0800 (PST)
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
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 1/9] firmware: qcom: pas: add qcom_pas_context_init() for pre-allocated context
Date: Thu, 10 Dec 2026 00:54:43 +0530
Message-ID: <20261209192451.2978605-2-mukesh.ojha@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b19ab24 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=A8JJMgtFIkyHT4jqAlUA:9 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX7sPVco/VJA/d
 oLywOrQo7If5ODLkA4/LFk/NXLw1Oh+h7swthIJDbkzOAovSx35vM5DDAWnsqWaU4OY4zko8eIg
 SqqFVGIO2R4z1WqFoN1JInVkFNjQ1/8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfX5V8h/t7Gcq/z
 IWzYbbIQtEmbTbzY+Ridp3BnvAe1nKlSenOrBEZB8IuBQUlijBBNke3a0DL5ZUzWiHt1tsmdCgD
 eB3U3iiQLh537LWsblYAbjo2s3o6/vPMHSBw6+cIW+Z0tjlEDIdI1Bx63iwr2ISO6MQsXBNwbEW
 XwUINK1M8/eYvSBy0IY518Kd6tHe1F4sJo15z8M8bwQDeqftgEIHrt75LX0UXnoYLAbzB1zphZX
 GPAtjKfDitGiAXavVamSZKLNO/V+ALvSCRjMXkBET4/XJPTFgCEmDqhkVeRw7CLMoMIcqwZfSQw
 gjNXIHYDQ8uoLmzWn168pXXc8njcIGLJ4uvP7DoXVElsOZzS4E7sO0MOaGUsu/EGpJ78pdDOrZJ
 cj+xbeF/R43N25LFmk+xrCqnaIKqz8670gC6EAIaNxS7TSBX9C4j/UZur53xMSBAkoHYCaMZwQo
 OskFiw2UwYr/u0cdJAg==
X-Proofpoint-ORIG-GUID: _fYVqo-T1egPVsO-k3civwtAiHSyy3OQ
X-Proofpoint-GUID: _fYVqo-T1egPVsO-k3civwtAiHSyy3OQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090073

devm_qcom_pas_context_alloc() allocates and initializes a struct
qcom_pas_context using devres.  Several callers, however, either live
entirely on the stack (short-lived helper functions) or embed the
context in a larger structure that is already managed by other means.
Forcing those callers through the devm allocation path is wasteful and,
in the case of functions called on every power cycle, causes a devres
entry to accumulate on every invocation.

Add qcom_pas_context_init() that initializes a caller-supplied struct
qcom_pas_context in place using memset + field assignment, with no
allocation at all.  Rework devm_qcom_pas_context_alloc() to delegate
to qcom_pas_context_init() after the kzalloc, so both helpers share
the same initialization logic.

Update the kernel-doc for qcom_mdt_pas_load() to reflect that the PAS
context may now be initialized by either qcom_pas_context_init() or
devm_qcom_pas_context_alloc().

Signed-off-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_pas.c       | 26 ++++++++++++++++++++++----
 drivers/soc/qcom/mdt_loader.c          |  4 ++--
 include/linux/firmware/qcom/qcom_pas.h |  2 ++
 3 files changed, 26 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/qcom/qcom_pas.c b/drivers/firmware/qcom/qcom_pas.c
index 567b8e64ffd6..7fb3eae7cedd 100644
--- a/drivers/firmware/qcom/qcom_pas.c
+++ b/drivers/firmware/qcom/qcom_pas.c
@@ -14,6 +14,27 @@
 
 static struct qcom_pas_ops *ops_ptr;
 
+/**
+ * qcom_pas_context_init() - Initialize a peripheral authentication service
+ *			     context for a given peripheral
+ *
+ * @ctx:	  Caller-provided PAS context to initialize
+ * @dev:	  PAS firmware device
+ * @pas_id:	  peripheral authentication service id
+ * @mem_phys:	  Subsystem reserve memory start address
+ * @mem_size:	  Subsystem reserve memory size
+ */
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size)
+{
+	memset(ctx, 0, sizeof(*ctx));
+	ctx->dev = dev;
+	ctx->pas_id = pas_id;
+	ctx->mem_phys = mem_phys;
+	ctx->mem_size = mem_size;
+}
+EXPORT_SYMBOL_GPL(qcom_pas_context_init);
+
 /**
  * devm_qcom_pas_context_alloc() - Allocate peripheral authentication service
  *				   context for a given peripheral
@@ -39,10 +60,7 @@ struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 	if (!ctx)
 		return ERR_PTR(-ENOMEM);
 
-	ctx->dev = dev;
-	ctx->pas_id = pas_id;
-	ctx->mem_phys = mem_phys;
-	ctx->mem_size = mem_size;
+	qcom_pas_context_init(ctx, dev, pas_id, mem_phys, mem_size);
 
 	return ctx;
 }
diff --git a/drivers/soc/qcom/mdt_loader.c b/drivers/soc/qcom/mdt_loader.c
index 0d55e9e0af3f..c6ec67e1da09 100644
--- a/drivers/soc/qcom/mdt_loader.c
+++ b/drivers/soc/qcom/mdt_loader.c
@@ -476,8 +476,8 @@ EXPORT_SYMBOL_GPL(qcom_mdt_load);
  * firmware segments (e.g., .bXX files). Authentication of the segments done
  * by a separate call.
  *
- * The PAS context must be initialized using devm_qcom_pas_context_alloc()
- * prior to invoking this function.
+ * The PAS context must be initialized using qcom_pas_context_init() or
+ * devm_qcom_pas_context_alloc() prior to invoking this function.
  *
  * @ctx:        Pointer to the PAS (Peripheral Authentication Service) context
  * @fw:         Firmware object representing the .mdt file
diff --git a/include/linux/firmware/qcom/qcom_pas.h b/include/linux/firmware/qcom/qcom_pas.h
index 6a5a3860f174..d80aa2b43def 100644
--- a/include/linux/firmware/qcom/qcom_pas.h
+++ b/include/linux/firmware/qcom/qcom_pas.h
@@ -36,6 +36,8 @@ static inline void __iomem *qcom_pas_ctx_map(struct qcom_pas_context *ctx)
 }
 
 bool qcom_pas_is_available(void);
+void qcom_pas_context_init(struct qcom_pas_context *ctx, struct device *dev,
+			   u32 pas_id, phys_addr_t mem_phys, size_t mem_size);
 struct qcom_pas_context *devm_qcom_pas_context_alloc(struct device *dev,
 						     u32 pas_id,
 						     phys_addr_t mem_phys,
-- 
2.56.1

