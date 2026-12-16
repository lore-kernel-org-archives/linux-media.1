Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457382;
	b=IjQM3WFpViYXhYkPZJG/7bjI2mPlXEONnKAY2qci7Sb9avL1V4KezekbPj0KbMK/9zR0
	 QmpL526ohUcsU5W3NPipi4G6dYWjbZPf7dIst2rxLT4MB2AIEsDBhWr4dGTl88lCZ5Ow4
	 iMDJc0gFuRXusWRLko2MA1A6JitgTZ8pX0531QtDmmE5A2I9W3mFQTFkkyN79d3uSiyVt
	 jSpgPOcO97OGgcL6ebV8gw8JZwVz/Pxvd7OgDZsyWCeNroecyTliwLaIQxQjs2Gz20Z7Z
	 hBWf2R3AQ40mHMV7MjtlCYOhu7RFTPX+BBFS7zNDbmgHVvJMkRxF/qwjknDf1di261A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hMLhmsQnbQRxeTjS5p4WeeodNDfOS+jp42E096xECyQ=;
	b=DeOtfMo8Qq9PNwke5ZgdiYcgu2bkWrreVwZcWwEAlMOda3MRNWb1X2vtM8wuKqwMUEc+
	 UzI6VhXk7UxiSgh2ynKUw+XEwKd9I7adWszWMVbTLEnWP6adoxOTtoVyDjHOtFhonLRhw
	 BZzRKOnfmpfO4NO3psqCORDO5smkEE/AKMHGbvmjEveaf+SRa68sa17MtrZrWKzYD+50x
	 tVOazh+dlNjhJZPM9oIg5aKJr4dYv4rnBQu3ibUR9LtT/oKsxtYnQu+2VwiQe/R14RqLt
	 mPmtiuQ6SepqxkD5apmxV1o2JZL6ua+a0Hgzx5Keq1SbbtaICFDbsHr2asZqPsBdnTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2R5Chcy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss1iwCKo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20360606A33B
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20360606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B2R5Chcy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ss1iwCKo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6fox3467245
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=hMLhmsQnbQR
	xeTjS5p4WeeodNDfOS+jp42E096xECyQ=; b=B2R5Chcy5V+IgzgL6GlvPEcZcOc
	xAr6z8Ag1O1VkDpwfR2Ri3WWcNzV/Ug5F0Qg3ldjm2+kPP9xBjUU2j5WARf6oL1B
	EK0+Hf7BPDde0rQn4ICx9xjwisqX74rek5l6sO9BfnZaWMdQzRlr1hNhHJz3Zg7W
	jRsjB8GZYkyixExKFKChkTKY2jaXeEh1REsgCjTqvxeCG3wv7WF5jK9K7j8qWtDI
	xTOZvpnPi39rjaWFskMhGOcHNJfyKQqqCjDvJSA8NaRw69fxK+atd6g0KnNhlLMr
	aYOxkO28r3I3zL3i9En3kRM/V64d4uLE9ZV/PXc+AxCz3Vqr7l/uSeh5byQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csvk8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:00 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-537548d4bc0so2605471cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457379; x=1798062179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMLhmsQnbQRxeTjS5p4WeeodNDfOS+jp42E096xECyQ=;
        b=Ss1iwCKog82UlHGWJovA7AFT6xY/gSxC47A1L55+vImtlnYJfr3c/KfJGPu+/xLoTP
         ghBEgFeEJ96l6zmhoW/5zIFTzMh5S2yMIMXNdR0zSHhHtXv26ddD3U1KpVGjdV4UerjK
         8YSgrm2x9AnP1RnqxtVbzZZA4X9g1VPq0KG1dRDukes6WyfK5sLgTdETC3tYQ1whkJTJ
         AEv5HoGw2mWso3s4nVpNxO5wuOmJo9YEjFwICIIeIABlHAvDHS1r20J9NalaqzwfiM/m
         S/MJBptFT8CiAydn4gZ4ZGLOMMwd1oQJGGqylKXrKXANaF5RjVD3eJXzwIDs4GvAIcE3
         i7Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457379; x=1798062179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMLhmsQnbQRxeTjS5p4WeeodNDfOS+jp42E096xECyQ=;
        b=Wg6e/wMYd4dREppdgxKyJlkA5S7zaud+rJb4AKRLvMmC2f+m6BuLxDI2iswGHAbe1c
         EifOvtXf2lQjLLQOqtWEXIA+tmJEwjhjyPc/jWE4UTN32uo3u4F2OF95R5jfqDLM3DOE
         A8yhhcFDEgi9bJSKN+iRGH9rpszFV42DKZkZQmgnwqigt0nTZ4X2Rv2vIxVt3ymGqPf1
         7XLVyvY50gQ4zEwqtrY1IZsWvNGKE1OJEprAyzsN6EUf5entWB1ImlR5zfRtZBgTjE+8
         hrxvLqXy599GI6CtH2nxIhwhxAKWg7rqDxnMvyxvDfno/4eOdYwHFCWEPcHMuYR/ZUHE
         kDMg==
X-Forwarded-Encrypted: i=1; AL+hErHm2ibGj3xpZdM/dqk69JhLMFQt83dOS6pxQj+BdYbDLDaV35qTrE0DjnoUhZk3KGnsDE5Pegd7jGOIig==@vger.kernel.org
X-Gm-Message-State: AB4q+uECKbNznmn4GBm8fMsxjK+tDlYlht1OZ6dzXgjYjn03t8XCkpf6
	AfDK3YGyxUdb56zE7MYEemnLSZNr5uaQ+EJruHSAti9AbfXujZl+DjvJN/2/MMeF4TekmekwoVe
	8mb5rjrVMYMjpNHbTy9nlMlPmhjT9Ta1dSeOd2WwK7zkk8cypPHQOasw/AHWJZ7YD8w==
X-Gm-Gg: AZFdTZeYWE+4+2V5FDTpYibN16WKaiTh6nLd2dIMFmE997TLTbzxcLJtyWkflKbmO6e
	JnCO3zASEyB/a1qYVARDjruvkcSOtA+0Xw1YxOr4Pg3rCrJ7tpDaqVBNAmEQXbp1FBymU251vs8
	vxnCvlnCv3f16CDkPQN14+4rAXjV35Jg3uUgn4h27FAn2cF7TpaGkHciMoa+g4+p64nvY4tLpcQ
	VuqLU3i4CTm/piPs6vMdlNTVS/T+5dOqAZ8d6OEYjhp/1UKG/k6kG+Lfaax9eWYySLBoXlYocuH
	sZK0BDLitHNL5FObppWxcyfGK6zW0iL1CQGJyamS0M5I96J9qo/YwOahDbK9ZaIo6bKubH64UcO
	f2c9zi04Tgya+y+34MdJjW+evs3eRrcP6fS0mmUScbmRq9bW8cbvR2lRhSfFmQdYEkvYHlPGLXq
	bGpJDnvZrkYaG4utOrYfLX83MHKcuQjpFSx5UFSTxb6W/Fv5qLk0sH6qDvKVUnK9EdGCDFzKGK7
	8J0mr1PfjrUfsYSuERiq31S
X-Received: by 2002:a05:622a:99b:b0:55b:361:a90f with SMTP id d75a77b69052e-5603ff7dc76mr55849971cf.69.1797457379240;
        Wed, 16 Dec 2026 13:42:59 -0800 (PST)
X-Received: by 2002:a05:622a:99b:b0:55b:361:a90f with SMTP id d75a77b69052e-5603ff7dc76mr55849651cf.69.1797457378677;
        Wed, 16 Dec 2026 13:42:58 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:57 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 10/14] media: ov08x40: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:29 +0100
Message-ID: <20261216214233.420672-11-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
References: <20261216214233.420672-1-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b2305e4 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX0wGOEWM8FQED
 oHbkPq04prK6X9OUEFF0k5s9RlipClrCcTxom/kmCKEGprkCAmFzTZQ+2CqptA29WS0PHrr0OCT
 yJHAobPzZ0NpU0IneDuFNJ0gmexzJ08=
X-Proofpoint-ORIG-GUID: M_FFqm5WgGiqP-MLq_aA2ju_QHmpIuBj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX1JngVf990b4q
 RnqugUjJ3BoRZDGGaKuxcBOpDQVbNDuufE7srxsAmPodK5bdAffXipZXnsI0cg8XDXQUclq595V
 wduCD2AZ7xlJA+WluOn3VrVPSY0hq0n889bZGWxk3NRWElZsridsKothrjilMxZ+h8oVJP7JnqY
 bKPNC/GEMKeBRMH6x/MRPr/RB5DBntSVsyhoMBvxk5oSWJC9Tq/J4Vip/N5FCH6JiCdtLCDX4Gs
 qorYm1nkQJKpJA89BA4vq8RdlsjBMWgZtvPZyGWSqHpBwF+yBVPj6tloFxROJLBT+NWcO/sDqPC
 LxIiHJZza0BXXUh62ldLRjssxms5SFavI6s7bIIRR8xlLHQxBvQOj5KtM5H8FZhYNJ8LpEm7PHi
 2Io+NKhnF1C2UNi9DWzEoCZaPhV+06qMtaOQ/i/1eunkkO7BOEnAqbyuoUCIfLy14vlolBIRZtC
 tKwgsbRBhDaKZP1PWTQ==
X-Proofpoint-GUID: M_FFqm5WgGiqP-MLq_aA2ju_QHmpIuBj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 adultscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov08x40.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov08x40.c b/drivers/media/i2c/ov08x40.c
index df2c63d64e62..15589127cd92 100644
--- a/drivers/media/i2c/ov08x40.c
+++ b/drivers/media/i2c/ov08x40.c
@@ -2390,7 +2390,7 @@ static struct i2c_driver ov08x40_i2c_driver = {
 		.name = "ov08x40",
 		.acpi_match_table = ACPI_PTR(ov08x40_acpi_ids),
 		.of_match_table = ov08x40_of_match,
-		.pm = pm_sleep_ptr(&ov08x40_pm_ops),
+		.pm = pm_ptr(&ov08x40_pm_ops),
 	},
 	.probe = ov08x40_probe,
 	.remove = ov08x40_remove,
-- 
2.56.1

