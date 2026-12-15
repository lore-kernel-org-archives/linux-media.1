Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330310;
	b=IBJjsOHC0pDTdk4wkVnlQffxvAjADQ8W1j0nDZV6TPSVX/v1ZFg9r842hGfbvYWpcLOq
	 PS8SxFN+eygo+BxUl9WAeICSWB+5UI3CphvP4+6Qf4Q33rNRPVHfhGNuZX822R3+HGlXR
	 7T62iIR7/4I3Rs/dr+VPfKXb40cX+5dqHRtpc2jRAXwbwDIc/n/1s9DGT6tdONNIlKRnO
	 NvbxybkHOhtanbON9Y8SOaYaD4iIlJLrIsheMMEyI5HThx9uXy1/uBaiZfXCBeVWmAGmr
	 N/Im+K1pEXYXT6l0r6vAu85X05jYb454/GZ9MBT0txUJVzRmt1kt5J3SIU9qcmBTekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330310;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=;
	b=etDcsOyz/UnpAOWT3STjk7HBtMQ1/oMssXFLPYI4tm7+YOUEiqiezLLRLrvtXEmCvg+y
	 ezjeHune9CUQRKOhy/qrtPxfpreAp0wAyncN5iDn0hoZsS3+FCCau6qTXKwhuwxH/eP9Z
	 5BPbt+DsXqDneZnYHug5zwmlnwW/u0Y8c/Tg8smVMx5T5UGSoYCTHlhRNuvTqKdv8W7st
	 NAj5sBaXTzsBH0n4UEO2IiWKSlMc1ChFU/tSYM3yw+UWOCL9kPIRVGsWViDP16Xe6fkv9
	 c5DAgdnLXtu0RADRVrj5kUCF4y8pFakmKFkofrv9rGdP3DpeefVFVBnSBhQ5f8syM2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ibkT2O4j;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReA4Ap3N;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6E1606A324
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6E1606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ibkT2O4j;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReA4Ap3N
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9F279726350
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=; b=ibkT2O4jaQ4FrQC1
	kMAE0J3SeVt419BMZczEWl79FZASRWHD+8owT1bDfODF+pWJaYDDodt9cMhED5Y7
	K9Jnutf5ezeq4cQCZczc2VPKL0lZKmzsvvrlupvyK9XTp5DRObLTbMrcUDR55TVb
	tSmEDZv4obZjMpPK9bz68M3glCaAQnRxG7XcHCJKtFjcH/tuGhbPfmI2D3M3qzmH
	ClhM0hdBGim3J7jSXhLYk7XFhYKDs+FMWft5eXIVwM7Rnbn6WUIAdx3HmvYPO7cE
	w5QyTbT/DNM1UmT4dfUnsal9FKj0U04nmDe8tYho2rpol22bZyJdn6xtHVgFb9II
	MFT2WQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuht6ca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:09 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5364f562140so10869461cf.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330308; x=1797935108; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=;
        b=ReA4Ap3NopOrfRYyXaJ+F/aZseCqxlF/g/sF/7+98+iHIylaCP9ZtLXq2pGmE4b4rd
         40XnVbISoGlOk/61iQ5LhKjmJpaB5WC4EnKvgsU2xBQTwiPRqvqGwFtQ4LZ0gkYKJWeZ
         1HpTdW2Yg+SFnz2nqHAP1QtRX4CdzN+EB8rUdVJ+SU4Y9MzHawGdUYQ5cCBcUZQ/es/y
         C7HzGNdK1BgI1jJkBd9Elku8AN9SJEsDRVY3xECPU82ieWRSlldbYwz3GPxjhpNX/IoB
         bODo22O8xVjzTqxHsqrUviLpbz+JgFXldkcdliyfuc0hQpTF6Vh7MbNiAHYfe9lfp8mN
         KTqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330308; x=1797935108;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k/hTB/lzjiLyFz0MECyaghcaeQIofFXC8Mqu48gkfRI=;
        b=GAySWJHRfqN/feu4w5DsPEfxCV55hQm/maM8sWiqJT/FRSgzeFuC3Vd0tPsffhSn0a
         /6tkEQXhO46ZBb30gJh5Ud48KP7h0AmVooxv74D7K6lvYMk5axcNEQ/sowAGHIFqdXqq
         l3BEanaWjFBa4Z2bIHDD3FR5K1ht8tZsHbmB4ln1g2KkPernrZdA+5zqCn735NUjWDq3
         Jv37GEEMlBTYYoeR7EIiIJBF6vXVDjOqqehLZA5XkCFemNfJrql6BTla0+U13vJUe0Je
         eWqXl7ThKkx5kmBNt51x0j6cNaqtTFv2h0heqmZ4T9SKz9MxSYBfx3ZQ/opd1Z3J2BM0
         lEIw==
X-Gm-Message-State: APuU4Z+ZPJ0/e/K5PkJi3lMmUFwk0vE4ZSNnSB42KvWB649MuORFiNBA
	ufBMSSnpowXG/+PlUezSFzMXtD+I/gI1oSymzMU5zS+hCtN0GctEzjbDrI/qJTuRtbOM9x6AbG3
	9T3DP2HnE3y90Yw+v171YrxaidrNkzS0RWSKTwTz6TvAujrcf5dKcL4+Eu3PeRakRcw==
X-Gm-Gg: AZFdTZd5C35bN/vOAb1TiBzw2eLMFhoJrghk7llE+pl+xwbuqwvo5/J/wbiFmH3LwW2
	2LN92OjyVpA5jvc+FHB4WvSEdwSAPV+owpfs04iYjFSfxFesDIrt85vzBYfyl2oIRDR7wiiEQCd
	bRWy73EXm6KbFoE9jcWwCaxyVD+YBjsY+DhCq8K2mKAYroy85D4IqJIJcOVoz1VqeLOna/uOrAq
	X5Oy0yLqOkQpy9h7HC3MvDN30aUC9TTj7H6bloYZJmPDJQlYuVnFgUE8owITiJgptjucHAYTqDX
	hPQMjGnaEMn7Hz15UZlULaOWiQBPOi8kP0ZtpHRkm8aCc/7A2U63xK6yK8GYAtec3MZ1PsdJNf4
	ItFjqhyIRk53Bip36OeQdEFTKO01yyN+UT8M1ihgheJ75KyC5zRRDM5sXkaeChIsV+obmDluAJ2
	C2J/T/xxmLvrT8qutNW/veP0VDifS6/jDZMRgXGo9PPgartFGOC1bCDpHI1yXHS/UJuun/IgClV
	rhRdpC4GSMMDK7YtYy5aKumzamlIepOdnCj+IY=
X-Received: by 2002:a05:622a:5a0b:b0:54f:50e7:6d69 with SMTP id d75a77b69052e-5602fdfd951mr30153111cf.1.1797330308291;
        Tue, 15 Dec 2026 02:25:08 -0800 (PST)
X-Received: by 2002:a05:622a:5a0b:b0:54f:50e7:6d69 with SMTP id d75a77b69052e-5602fdfd951mr30152851cf.1.1797330307841;
        Tue, 15 Dec 2026 02:25:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:06 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:57 +0100
Subject: [PATCH v5 06/15] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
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
Message-Id: <20261215-camss-hw-ts-v5-6-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX1OfZvccODILW
 rmuqTXYXChGxlBsnhSY4f3lZA5fa14y1kkMNJskpsEcRNcvja5F5dMMXfL7BH4j93ghVk3IQTm7
 RUxdjwcxjXRUUT/vabk3BHEOMdRAy2kZ63cdGtpn+jQ5St1rkdIPB514SeV7osD9xYt5Y57EpCG
 Kt9qTthuZSQ89fI3e42vS3uhq5o9dqaGY+RCQsjJEuygOgjYaiscdekg+J5SrO+TObloYkxOyer
 c7vX2VxpPZdbcdrau4sDvso9dtrEJJPzLmqGUnQgyl/jV6LU1pdU7VV7qpO3xhBR5vV6N310dLD
 tFewb9tk0AQO5HVyFqYmpxDfMtDTQJ603BmOK+Ceq3JwdrYFx/aX7QjrVFwEF47s6a5Ytt2r7V+
 iiQl3l9mUshTqhXRhQVuNy0E5s1HKT/A3YS+oWPGsVB5rU2KUU4BkjJtRRUoYaWJnserwv2977G
 aNy+gOjj2ya32pCwWsQ==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b211585 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=e6Flyy97cqtIGV8zVF8A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: m1fsX81oHCIgksLGZ87xlqvPc3tFZrmg
X-Proofpoint-GUID: m1fsX81oHCIgksLGZ87xlqvPc3tFZrmg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXxk+DMwYzULM8
 qgX+c9IzsOW4+y9SM7oPj/JDq+rquPskuYVPDBBERUfHBo8KxiABhPXF3pr90ryxwjFFi+5A1zD
 2FSOnaCJ6Dp1HvcbThsiGUkyZj252ZU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

The RDI timestamp enable and strobe select bits are programmed at fixed
positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
8300 the current values therefore land on unrelated fields of RDI_CFG0
and the timestamp latch is never armed.

Pick the register and the bit positions per SoC, and program them with a
read-modify-write of their own rather than folding them into the
RDI_CFG0 value, which is where they no longer necessarily belong.

No functional change on the SoCs that keep the controls in RDI_CFG0.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index a8b969bb4ad9c5e34557269088de5372e4a731f4..e3a06b54e999434e95c5bb72d326fe5c81646879 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
@@ -80,8 +80,6 @@
 #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 					(0x300 + 0x100 * (rdi)) :\
 					(0x500 + 0x100 * (rdi)))
-#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
-#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
 #define		RDI_CFG0_DECODE_FORMAT		12
 #define		RDI_CFG0_DT			16
 #define		RDI_CFG0_VC			22
@@ -103,6 +101,17 @@
 #define		RDI_CFG1_PIX_STORE		BIT(10)
 #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
 
+/*
+ * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
+ * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
+ * of [9:8].
+ */
+#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
+						CSID_RDI_CFG1(rdi) :\
+						CSID_RDI_CFG0(rdi))
+#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
+#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
+
 #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
 							(0x348 + 0x100 * (rdi)) :\
 							(0x548 + 0x100 * (rdi)))
@@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 	 */
 	u8 dt_id = port & 0x03;
 
-	val = RDI_CFG0_TIMESTAMP_EN;
-	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
 	/* note: for non-RDI path, this should be format->decode_format */
-	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
+	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
 	val |= vc << RDI_CFG0_VC;
 	val |= format->data_type << RDI_CFG0_DT;
 	val |= dt_id << RDI_CFG0_DT_ID;
@@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
 
 	writel(val, csid->base + CSID_RDI_CFG1(port));
 
+	/* Arm the SOF timestamp latch, whichever register holds its controls */
+	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+	val |= RDI_CFG_TIMESTAMP_EN;
+	val |= RDI_CFG_TIMESTAMP_STB_SEL;
+	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
+
 	val = 0;
 	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));
 

-- 
2.34.1

