Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457389;
	b=tZKOERPa7rZxb7iN4ShDInHmaZC7YAasHEe3RxOkzwnw+2EPHflZyBOkp3y7inKfhlul
	 fgnDZM7bq+wI1dSiWyusdsWSMLiUvZZVaT/oGfo5Fe0VJiLvKAOUBpsGa3GJ2bUmp5HUG
	 QbaSWC0g2KdV0JErvr8XqHxNae0mQQzaPq7CqaqP8Z3r4Th4CnYVtaf71TE+QoJixQmRW
	 ZU5QhOE0YCsnZ7diEtig1ei46AOhOE90tH2c4HOHiErpBeoKiV8kznMkJ0jSFGk3QXq4c
	 Ifh44pVCTflzzYRuMGASHJZQSveJsH2h+Cfj/DnLW+SYkl+jjbRLdqHHSfn+pB7Wprw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457389;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qvLx/XsdbrAj8xsfo3117lgHY12cAbCHMiIvIz53Mv0=;
	b=xGQVGK8kI3bZUKBXAA9PbIF77WH1aVH+72TkXGKu6QOfsIA5qDV83YfZ2ZNXEI8cvmke
	 Z04rFcGTEo9kPCN7JYTzFa8AVahZrdyGSN4iZREQQ+THglGZS3AhTd1aVpL/tFK6LIMON
	 KpZWP1X19n9V4P3HPjIClNqt/ieeiffv5Pqy/T5c/zjZPCQvPlkw85nlnnPGMLCogemkb
	 pkdRKoISqsvnFPLOQ86ojUkGDPdaKZ41qL65PF9uX5WzyzZKJ6q6VPPeKW7NfwinYERLU
	 63aKeD0s1HHWYyGLbBAXMMDwR3s2yQ+NEmLIyrrOTUH1qr+ZZyGjFI9tJbsbkcbCvAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="ZSkRyt/g";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="EIf/jZkF";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A753C606A684
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A753C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZSkRyt/g;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIf/jZkF
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6d6w325209
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=qvLx/XsdbrA
	j8xsfo3117lgHY12cAbCHMiIvIz53Mv0=; b=ZSkRyt/gTSu9PTUPB89Y/B2c014
	Ia5Et+d9s7R1bVmTr/yoK+DYR0aUhpawVLayGVhv4D21mpzTtinsDzqULMSsVKWl
	HIoqQZkS+OYv5Rok2uz7fJNZWdKmqLIrcLBVNs3zWrqqqonMskk5HaS3bF6Qskyp
	Ow2lJksN/STssR/QGWpSqFDtxA9PD76lzSRjVxj9+DKQcMSqMg29UIPg8ZYViLNf
	K98IUrWmKQ+vsAo6fi+Ff18itSSlhsPZlGKNBpBmaAPHjNIy4mqTQQza+jz8j6AS
	kZXJ/WnizItRSjSM5CVpn3nUC+QzTO5xuUvujIaoqh2cN2cF5Y1HffaUPfA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9abbqe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:43:05 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55fc89a25dcso9629101cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:43:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457385; x=1798062185; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qvLx/XsdbrAj8xsfo3117lgHY12cAbCHMiIvIz53Mv0=;
        b=EIf/jZkF5gZajPBKnwm6JqCceqedKrlsU67/FqOhYgbEMFMwREG2c9ExfVHp3vv9mN
         1zmXB4CEwY8F9KHFZYQxsqXppnyYr23GHjOUIbmLC+PAiss6QjNq/jQVavEZP5SOTQIi
         I3oRZ2ggN9RcIYyvewiLmZf5WDzDgSgCfRNyx+j9YovbDjGhRZWnqLcCuzHWb1K4uqdL
         7/eu4nOXSogX/NDypi2vRm6sZohTtGEwVEzYcyc56zC9d9JnULgrHYL2gfI0SetpQp8+
         nUFbOO1PuQP0RrjTS+xXFdcytUqmCsAVWBA4yM7UMvUa8riSV2lb3M32Pqf0Wy24gHEW
         vVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457385; x=1798062185;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qvLx/XsdbrAj8xsfo3117lgHY12cAbCHMiIvIz53Mv0=;
        b=kaXLqgSQaurxEeKf+rpEKtQc5rXPkepnaR4DpbmY0M3WKLLJ1oYBYfHp2L99X5afCX
         RSlTwjFAlGJ+EmyLGTs8ST3h3yiuLNVcA1XpxW30MqJXqyn2nL7Db/QbpRSTAiIeyFpr
         Q4f9kgMmHoVoQYcY+XOEqtcHFtth/iG3+XPF6rNxqQzulRrNpUXZd/tRxmNZshfP0E06
         2mwoHN5Kzx1lAIDov8LZmv3aBYM+oUSDWs2eK6cRTH89gdKSPdxxndp1H0s1zYIZAfiG
         isgYD4a7bsJgX56x/bViY5JdIBQABqaudkKmBbvfRhXUGY2UfkyDwauzqHKquHkJpiFN
         GJFQ==
X-Forwarded-Encrypted: i=1; AL+hErFOSdRMdgPELHf10Gq5A+IlMubV4jQWvPvA8nhjhx6C8C/iYtE7pmKCXdiZTiNgj+rOsaRl5WV+E4/Pyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlugesKWuZEhe1bLEn25PFMBibamiKeBO2cIghef5h0h87I9cX
	5Gxmn1QHqhpOIduYnpEHCbAloKaiNeiFbLTUSjCj0Ev0FtWyhNbmXPe47AEqmzu4BMJWeAqN6H2
	Yp7JwY77L1skvefRiGQYqdTSBDZ/rwJJk/vD34IHzSl5fQc9DwckB+dtBtzkRYgjgsg==
X-Gm-Gg: AZFdTZdnizbPRSW1GefTS42Rkeci+dpFCqscyToPtEfW4RH1XqdgVw3Z28+IgYjnVQ0
	fS950UAnM35+19yYSA9ljqRMiNymZpKb7aNKajuSRPrkhxSnnCjMQ7hTC53FIhbf6cFt6lbag8b
	8gKC+FDK9ymvXV0Nk/3+M6Foztv/GNRhNo2+K7O7EJ9KFs+jWfjo+6uVaCWS1Zb9JUJdBwt9lvP
	2xRYQKH+vpX2VStOgtYEwv1CIguoRpGaU+J149EfGFhnAtQ2n3F4E3YH1zM9fowT2VOpn1bTKYF
	4sVzxCFfy/mK7QAJCRhkKuQmkx7FiOJl2wQIfam3peL8bqzuXXvbTO2LpRDdMhWdZLvqY15+jom
	Kh2W4yPPs/379rxbeK3tBFZ+mwK3tpcnfdmNi9XptJTrDkF6aMPLSD9Glv4UBOq+ZnnG3a8D81f
	tPK4Ci6vxVJg3sDZsTi7Xoc+3kQwK+WXs84F8zwhoBcyTio0El0MFIMm6hE1J9RdbufWTIYj2MI
	VBKNrAZMWTNOavk3Lj1oFtp
X-Received: by 2002:a05:622a:40cd:b0:536:6c22:e340 with SMTP id d75a77b69052e-56048d694femr27509841cf.23.1797457384813;
        Wed, 16 Dec 2026 13:43:04 -0800 (PST)
X-Received: by 2002:a05:622a:40cd:b0:536:6c22:e340 with SMTP id d75a77b69052e-56048d694femr27509491cf.23.1797457384304;
        Wed, 16 Dec 2026 13:43:04 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.43.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:43:03 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 13/14] media: ov2740: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:32 +0100
Message-ID: <20261216214233.420672-14-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2305e9 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: -d6hKf5Du8qwsar4lCLRj9LnQZ_n7L8y
X-Proofpoint-GUID: -d6hKf5Du8qwsar4lCLRj9LnQZ_n7L8y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX8Twb9ds4ESRp
 A35NWVPhVkKXwxsKr5A7RFGugwe1SH7qTiVuPl7UQprN+Pokpz6BPHx6NhxByHk4qaoKUGhBADO
 EZuqp4Gmc3s32AU6l86OZvtgJAgT8Lg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX4Q5WsNzkH9LN
 a//eBCgiO3AbQTbnnhakKpPev6UJb/IMa2lIf9E2tBy92Pc42VgvD703bVtl/2Gt24SqjMnoheP
 Laf+Qlm5+UMmAC07AIF7xszgvijkwLfggtWjmmdl6HuioDp1Zeao3NfmzK9VqT0SrMVEdXVy3s3
 /BWjJzluPpy4pmoPs+kTOkf2Gcs/ohe6Z/2HTBlSmFW2rj6d3tg9BioE+4iHDP3oKF0OV/iY1/y
 JwJWG7j6k3urb9+2/WZ2oQuKLcJDK5yTwzvm2sXS8VE2p2Y/AotT4/ASnqkQ2tAf2lhGWnJx+0V
 BBt93MRtqEryUJjZ8NiCgthxZfMxZWT8STqIUs8+cWu1YD36i6THJg1TQf3+HcrHimAkqlbkzhI
 6AwGOHKv5WxIdnXaqKadK1GRrFPt0n6GOSUMh1T2B1g2GQyh3pEXxqzpFwL0spnRj16GaxCnldP
 qumHTCZxE9QjW1hKRKw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov2740.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index b7c0f2890820..de76870d2719 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -1472,7 +1472,7 @@ static struct i2c_driver ov2740_i2c_driver = {
 	.driver = {
 		.name = "ov2740",
 		.acpi_match_table = ov2740_acpi_ids,
-		.pm = pm_sleep_ptr(&ov2740_pm_ops),
+		.pm = pm_ptr(&ov2740_pm_ops),
 	},
 	.probe = ov2740_probe,
 	.remove = ov2740_remove,
-- 
2.56.1

