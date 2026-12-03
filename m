Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316831;
	b=T7xYl6TzwAUG9OYVCMRwyh65FUCJHZ7RXAKZVXVNfWoqiMWrptX93TXb0iMHP/sVYC/3
	 IxY/5rKfB3nSEcE3cwuFHRjq+aJLxZxNhzS8g1Y90fjPR4+e0IC8J2pHUBZHpXhkfYbTP
	 ZgDrJ7H2/h+Aggm/Y2AlzlmWdzT1fSuluA7SOxC+kETatLAzRWuR3+gQ4yE7TdJgUJBYp
	 76TXw6SOh0EpLRakN3zUWPXYt5YQLECnNQSaNrALKKEaHpsohacPYRAFSdT8mJ9G4Q+QU
	 +B7wAJQ0qXh8crzW9OhqAHvVtX822aiLB2vIXwaXXsz7BSAqT8gQQFgX41UyK1z3Juw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316831;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
	b=3meJ1eyPtwicxdKeR+x+wqFLLo3eyGmu8SvVwpXhsmVzajWlPQ896qZzLIGCiXNH3PIp
	 OlpLMMDzi9BZwFlDcV42KhHzg0prw8icJeIikyqjc1w2/O0X0CbjVBtUtELuRXerhQf1K
	 Lh+IfbPpHxeWjUeVmV/y1nk+vw/SBbhj8ZKyQLA/gWVqZoT1NFv/piQ5nGMutgkOLXSrV
	 /66r0iKdxkZYO25pR8KXi014IN5nMk8UNKIcHl3AWKcSEguZySyP24hL+nM7fMmrwSlZ2
	 YtneEX/QO4PD3qbir+OXvyy+PvnEkxcdgvD7JAPqBaS5K2Wsm6B7jcANJdkYqruf/ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJxpHKFv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vw6mrqQ2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBAC60A2626
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEBAC60A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OJxpHKFv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vw6mrqQ2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3GrWRU1993423
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=; b=OJxpHKFvj5XJQDUv
	3WW0SwYdv43kDnkmzCDdkV+Bcu3mqLptle40/qDNEBJcWPLjU2lDXP3CE/fVQd9P
	fmKChfYqtH82vSRnoT4/IpPQi1ynGzr0q6oK8S6U3m4Pa+CbS0byyZuKfqQ5/LGJ
	k05kQWL3cCsvoAJxxg8OdMZZUuFugnxuPLj5Y2bwDdYT2zIptcGF2lYzO38Gixya
	zqy2KJCY8UyN3+shMUMqhfCXtjYJ+XLRjalm7nF8J/HhutaF9EHabg3LAx3aSgvK
	iXQ4h54ZahGrdlTHNafKuJuaNo4y62aGYs7zWAyB0B3qolbkuskJ3g5KrX+LOwL3
	N3NWUA==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbcbc003f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:49 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7d2e2cd9c85so53192137.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316828; x=1796921628; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
        b=Vw6mrqQ2lfm7YWUg+hm2s5kJ+jxLWw54K0mjHjaaepLllOBjluXZLhi5DvLOLt1ji5
         ueMGcdEpZ6b/g+4niDCFwMW9wjYcr23f1t4uAQXUt7npxAhGT1ypL3e5DNqi4avNyzmZ
         QBBmKvZoGXbOCzPEowAzPZWu73T9KIAuUpw3v9V8D/4fNfG95m+FZbIGSPsK6tZH7bGs
         804XNndwLHWx0oP9mxUGFenjk2pgBUwpbvws6AxYwCDeObm4wISRlRjhdyJlOluowEfU
         y8KJZvxYcoWMVVtjiDoNIi7/rV3aM7rm6rscf1br++01JsmxGO78Mt6nPIpQGVJGlPtf
         eByQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316828; x=1796921628;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GooQ3L9XZXoCVxo5mmAJMLT2ANqJQJ/bB4X7SGKdHqM=;
        b=HmNxadbk3zP//jRvCP0hrJlG4H/MjFkkRYKqssYilLtbEEehvVaMaUC4KSXx8S9+cd
         PCKKI1qaFEHMPyk5rZPs3tD7jSyWys6ZayQPNP+/7n5QYlCJU7MYYzxNKCxP4D+Esh6J
         Sam+I1xxrRT4Exo/Jn/tU9ZyYfHnIpfe9Oc+oJj7DW++IAvCZgdI/8CO3ldaPZrhxViX
         FlTcFYkb+G8AlUzq3worJAfzwDPtC1Q313aEepahPfN1m2vV1dt4QsRgNArg/UilXEtO
         fUn6VvM8EXIQJhdiQ5Nd+B+RBqUtKkKNZipDG7lzqkEXYe+PBcWkYbd2tqEY/n0RQZFd
         PI5Q==
X-Gm-Message-State: APuU4Z+wkU9qH5TnDA+8kvw2RwnF5v4HJRNeOJbExm+fFWFt3INmfjUg
	QngAu4NQ/zc9I0+e5Ae7CQHEj0gfEMHezemA5hvkGrrVeMHTYB/sbDweausbTCepwunl8MeCryC
	axxBEUJ71ZiJswH7iB4NBbarVqnv+/q23RljGYreRxdL+0NcHbcOsij6DMHNGhEmiHg==
X-Gm-Gg: AZFdTZc0RWPBHufPx3+ZvX/Z0Lq2D9fFoQIeBUp+3ao5l6/t1VrBWJ719i8bvB1N0Vn
	TMGaYfld3z5qkIT6IzC/KnDurOHYuz6Y6Ng+M7LBtVIKKRAXPnP5VzQYrb6U6h2RqVkba96VfJv
	nw464hKYrLg0rcK1iY8BBc6x1rNBPGhAHy4U/Gvw6b1aEiEhLicFqQskVfH4qdtt1++2E8aTLHI
	QTQxUko6jqqVDt6EyUeosgrkUNoLb97fKkugiKeKA+zo7BPPiquZ7NFIDJfn0fUuwqZHSL3a8MO
	6rVz49zpE2feAfBhdJ6l8tADjXUalZp+ovCTni6rVdcERoGo/sgncBzowzklpNiHkExVI98Seju
	pQ1dGYM8Ug7zNN3lSvIrMQzQ4iNMH/OsjyjIEIx0n/juCZ8WNIbe4COXiw9HZm9dT6Rl+VP7U4F
	g7US2ykZq0tgZUNWPgN9NkBm3ugMwEgbnJ0Pb5+2yVfEOkEFdUAvVVyuhRGJ5dHSTPH0weVdXHH
	J1aI3DfXHOxZNx1E79aSe70UrWn
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr32748203137.31.1796316828432;
        Thu, 03 Dec 2026 08:53:48 -0800 (PST)
X-Received: by 2002:a05:6102:5043:b0:7d2:d9c0:2e96 with SMTP id ada2fe7eead31-7d73967a571mr32748166137.31.1796316827778;
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:47 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:41 +0100
Subject: [PATCH v4 06/14] media: qcom: camss: csid-gen3: Fix the RDI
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
Message-Id: <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: 0YRySmhReKA-WAuVV1c2vYcfxCr4gn2c
X-Proofpoint-ORIG-GUID: 0YRySmhReKA-WAuVV1c2vYcfxCr4gn2c
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX+vsrQ4TTTXVl
 UoWIWwUFdokpq+NWmU+DHMGx+KiHVFEDEJixn1RXUyNy/GVOYA8IBnhdK+CggXDxEmm2aK7hikh
 b35ahG7G/vtx9GfDvZvAJS64xYGaU5c=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXw6fFmBV7Z4B6
 PiBhE1sxaR5MynnR9LCexYIW4s6RyMfHg1pREqLdZ2iA18/tarDk7S7W7VFHqtE7lsBUgT8IVRy
 HEXY/vUtz1s6bdgt/JqrzpK2dLom/FKm/A51Y91oWz08PGGNMjMpm6nrwMCBa+9aTro7GCiJP79
 3SZGYz8fGExJe2UGYfCiXXIh9991MwE6F1NDYjb8/MPgjwGqkKCVQI/H2BFPWSZBBaKasKiiS3h
 3Nsuuf7C5TmybwDDPFQYLatwpSQpjfrdOsjuxbX2NaI0TiZSR1xMFCWLh1daaAKyYuCZady3Ql0
 LdMismHtcbafRVeViazM7A80kKU8SofyaDDTskGNtjxaB75l0cRmGkWqjUBnOsDSykpnJFs/xKx
 PCPOZn7dHqtdJ6+VaGumajGvzoScuQxCdugbFjZHoz07tTDxzq4JTI/DNG52LNjpkdVkpcBGby9
 hmnS8fE5G4lLpCzdEHQ==
X-Authority-Analysis: v=2.4 cv=F+/C5ahN c=1 sm=1 tr=0 ts=6b119e9d cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=bcQctLKMNhu4RQlVDfUA:9 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

The RDI timestamp enable and strobe select bits are programmed at fixed
positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
8300 the current values therefore land on unrelated fields of RDI_CFG0
and the timestamp latch is never armed.

Pick the register and the bit positions per SoC, and program them with a
read-modify-write of their own rather than folding them into the
RDI_CFG0 value, which is where they no longer necessarily belong.

No functional change on the SoCs that keep the controls in RDI_CFG0.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
 1 file changed, 18 insertions(+), 5 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
index 6a538d825f78be5cf64691c351149b0a8fa68c3d..5dce6f722d05817f43341d22560cbe32def08cf0 100644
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

