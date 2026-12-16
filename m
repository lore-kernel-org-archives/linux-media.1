Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456984;
	b=ZUUUKUyO+FlqEnkyngO10DHiMQxvg+dDCMRj6cHPwW0N8hsCMVFwQHF/WUy8LCQp+lkJ
	 my+QDOrRNi+fPz+mvHBc6xiWJEWp/2yGZ4Md6ouiTyenzIHYXaHRmSHdv2o3GDIng2RjE
	 VJAIqODBzZFNaaN5g8q6c6dHlVx9WFQMhg0rVxlxfmz3TDOyOtbfVzvGXF9Ul+CTXtXbp
	 Dj7CBNpgiZx4OZ83NgTZHPURQJyO1Zr4R9FQRxx0DqxI4keaxSqXkixI4+vp6hrasAfNV
	 K1R7GiUaJ+6vRHheEwyj0YQ8R0nXbPArRrqJXPFpUmaeiEwcjbvKkELe8ovsoxCVb+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456984;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DVu1frwQJCEGov0SXM9jp1W4xLLECGPO8/+ouUhSZiw=;
	b=ujWhGv12WLqon9hTyBtjoaeEwFyhRn92Y71GC1Th18G8qXfBXFTfIqmbgtXFrNde9sFY
	 mL2jNavH90S36QFvjBh9aYl4azCvOHzzbGU0bDNSwxQZtPIK789TaueyKHwXZyp055hXZ
	 GK27do3wp6k4InZCDVbL6tJEJiBQQyJRUPmMYB1l5/9k8JdskPdOBU8V0ljbDXB97c7So
	 w2EeIHz0q4ghXfLXqRLJ2xFp5BsCaZUd/799O3PjAcMHC02Yyj/h3s63EqrQ7LGfltFUb
	 zyPprvDK+vZmcu0uIeW4Qr4Ra+8PDnDsfqUfN2ZRFu0Q/fP+dar5CGXhwdgglBhGpTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gDiciYDW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhisIVxY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97A1606A326
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97A1606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gDiciYDW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DhisIVxY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6kMn4079044
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DVu1frwQJCE
	Gov0SXM9jp1W4xLLECGPO8/+ouUhSZiw=; b=gDiciYDW7Iy1hZl7mqp73LdgpPj
	Gx6NKpO/B2xqTmDjvZptFiWsMuQ2c+eoOYGtpC1305Klspx3p9weP8xgfzo8iHLW
	vLIA239/QTMfFgbMDItjVE/RLOs5fhRJ4xCYKyVy5nfHOfNu/26nR08CoijdiSD8
	Ud+womDsSJyAiYwOiJs9yByP82vv60YJTAV3QGsmjBNZdzxrdZ+M9xFhxfvC8TJ0
	WlpJfgTCtNodV76QY/+dy/ssvWss92XCVhCKddtisPCRarIKnoq4jSZefa8QBLxN
	I+4ABfatkIfgtSuyRdFC70ec8Bp1+Tlo164kxA+CjP8qOECwLt0m3+gex7w==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46k3x4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:22 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602bc25cd4so1659781cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:36:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456982; x=1798061782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVu1frwQJCEGov0SXM9jp1W4xLLECGPO8/+ouUhSZiw=;
        b=DhisIVxYLQpVxJTyV3a25jsDlm3RDfIzOqehkkv6YNVNb5C59F2Up505x8Hid6PZlr
         mHbvmVa11WRVifNfqoT8/oSXmW33yMz8J1Mlv2c9rjqxqQD46g5vYsQnsDlmHS97o7up
         VQugb73zJtxwdxtfba0ykJzTxrgvSXDRuqitcH5rdJ+gZTwAQPRexh8aeYftmXNvYv8r
         YuYsdodSJYPibwiNEOh9WGxQWz5320xl3RHS+Nn/BfGcnsaz9YDaDbw4TTpA2rbUcRqu
         IPgEXLeop2tr1IJQQIJdaTGTWzqpFaU0LTlfdbqCIOu7Bhtw4Qzag1UGKpHMyZFAK0GI
         or8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456982; x=1798061782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVu1frwQJCEGov0SXM9jp1W4xLLECGPO8/+ouUhSZiw=;
        b=XCHAYSE1wSIVRLjPKgPIDp0zQxGJMFdrT+XMXnZrjZJYu6O1rg/aCCzJOmVG/vyp5B
         8Aza4N2qxYWPKMKI1ev2hGvu07GciB+eNnN26kzlinlp8q1ThlrJpM0fDk5F1cwv0kfa
         otpqoF0W5Vsl04kShOFgkWLR/E8J053lo9B2l0GFJs6wEbd8/Vwwo6rxrKwKum7qo3Kr
         rS26rnH0egLn/FIIlUdpYgos6NgKSasKyh9yX/HdcPNSoHEmAAXTJZmYGOgl6oAocCn6
         /RXPScCvLNyLDHuWwOpt/PWn9qlGtYYA3MAbqlZ0GJuXmOyY0J+Cgh09VTE2WR8JL0ls
         X98A==
X-Forwarded-Encrypted: i=1; AL+hErEg4Epw2Mk7MbdbXRWYwWB05Un0dWvdZ+Yr0ZqfEQebxipbgSNHPryKowRnKgDNbAwUFjkUigMn+zyq4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFBX9Jgx1S4xOQl+u3D+lWNVmipmY1fQFUAv4kltdLEfQJm7Ryk
	K+zNmWFpEQ4WUyqgvhJn7kHAAqOuAhM/ZdGnktgY7AHgoya2tEHBEtDR+cazgGCWHCW0f3gLeH9
	1gb8UOMl0oC1GICgzMn3hM/QOtVDIH+nlTLP61mnHXBow96kSHVR+yUZ4j6OrkYt+yQ==
X-Gm-Gg: AZFdTZe21izMXMB4TFyllmi7dOqlgpQJLWsKVSvPnyZoryOyxfZdj1k0zfMbk/VsIMO
	Uz38//AYq4gOxJaajzQlwoU8mUiJjyx8YK7gveqOv4Bdnmu2SkMYGw+Xt2S0GgHJVsVXgI8Lc9M
	bKwWmEFTDKSXsNpJ70LSdXcJySPABT8gT0xw4odHBSNxxetG8hbOUqpLeEpwOI7rDaVZBcZjqkG
	SqUioq95jwIyjVYpoZ022GaeUNnNmwIW24DU6pV2oLfAMeBRjWyRSE3SHA09E8as4355Yi0Dj0U
	0Wb+gYqW7CZskLyVyfFlujZWZnWNPBMpj7AlWhVV7x9sxoEKuB15WicyB+10gx+oVhGPDcBolIO
	yvS1Bv1PWKBKpCmLRKKUfhyNezl9VXFvumVlcUyKnej8Dz2GIG6iVQD98XetpLMGGrKE2M+dtzV
	EhNvZV5R5EiIbW6id4BU6Uvkr/RWxWb2VEhyFN8S0l87WTYrmHy7ThSxnIevY4IpOWvrXNK2jyy
	AkWs+bTJRe+6Y93qYS1hmbdNg==
X-Received: by 2002:a05:622a:8d09:b0:560:4ad7:caa with SMTP id d75a77b69052e-5604ad710e0mr9905561cf.22.1797456982109;
        Wed, 16 Dec 2026 13:36:22 -0800 (PST)
X-Received: by 2002:a05:622a:8d09:b0:560:4ad7:caa with SMTP id d75a77b69052e-5604ad710e0mr9905151cf.22.1797456981422;
        Wed, 16 Dec 2026 13:36:21 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:20 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 5/5] media: dw9714: Define prepare pm-op
Date: Wed, 16 Dec 2026 22:36:11 +0100
Message-ID: <20261216213611.417299-6-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
References: <20261216213611.417299-1-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b230456 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8 a=vjPQGkykWyWYP-HT1AUA:9
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: oAkmuq9lZia7qwJ9bW3eEkonFNFYcLpR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX3kRu8gShvwSk
 uudZkMGCbxEWX35qOfi/afoqCjfcz6oMcQfDrumRrV8JBh2DdtHq/vbCoaNgCXlznLKhaM/sc7z
 iR+NXGmCXxLfQItswe0L5hYwbZzcYN8=
X-Proofpoint-ORIG-GUID: oAkmuq9lZia7qwJ9bW3eEkonFNFYcLpR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX/sMR/bHXjTlY
 fY9el/eQ5KxirXkKcQ0g750/ZbT+5H5Iefrw6Ui8rD6fUe3MkXCyGho1BsTQpL0FT2awBh/CIrx
 ZtnK8XpIlOIBzZQxNYTVS5A7vQwFhuL05gw3pHJrAm5uzgL34r4u60h5QBa6yMCir23rNt/HopK
 19rbqnAhXXnHcjGxVUsUyISx4ny65018nN8f4qLZGCUt2aEmO/yvw7xUcPZXdM20af9o/aCtqoN
 lIfpI1Fw1pM1LuygU822SzmliVsBN72DroV6XrQRIBPJBWnjWQuUNs8ffg7q3AZjvTHm3DFknjJ
 wIw6RD48lffeoP66Df1DWXRt0UUn2LEneGtGM5L0UuXFa0bvfOhiw10TjdRibDztXGPvrTi8tk5
 i7XGwRIFgytgkZj1x1fRV3tzz4dkeYdQ0+/lOUQZbhG5wXRUJ+7vb6G6oGKBrM0lkWf1LDlzCwt
 j4XNZ/gU76IfwVeDb2A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160086

Without a prepare pm-op direct-complete (moving from runtime-suspend to
system-suspend without calling any pm callbacks) will be disabled for
dw9714 devices without a pm-domain defining its own prepare() callback.

This results in device_suspend() calling the pm_runtime_force_suspend()
suspend callback. Normally this is fine as the latter will simply leave
the device runtime- suspended. But going through device_suspend() without
direct-complete will cause it to call dpm_clear_superiors_direct_complete()
which on x86/ACPI disables direct-complete on the sensor due to
the runtime-pm link from the VCM to the sensor.

The sensor uses the ACPI pm-domain from the ACPI fwnode which is shared
between the sensor and VCM. With direct-complete cleared this leads to
the acpi_subsys_suspend() suspend callback getting calls which does
an unnecessary pm_runtime_resume() on the sensor and the direct-complete
being cleared gets propagated up to the sensor's i2c-controller parent
leading to the same problem there.

So the lack of a VCM prepare() pm-op is causing both the sensor and
the i2c-controller briefly getting resumed and suspended again, which
is entirely unnecessary.

There is no reason why the VCM's system-suspend path cannot always
use direct-complete. Add a simple prepare() op always returning 1 to
avoid the unnecessary resume + suspend of the sensor and i2c-controller.

Note that device_suspend() checks that the VCM is runtime-suspended at
system-suspend time and if it isn't then it will disable direct-complete.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/dw9714.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/media/i2c/dw9714.c b/drivers/media/i2c/dw9714.c
index 1f3c24ca58a9..e81f26b3929c 100644
--- a/drivers/media/i2c/dw9714.c
+++ b/drivers/media/i2c/dw9714.c
@@ -312,7 +312,13 @@ static const struct of_device_id dw9714_of_table[] = {
 };
 MODULE_DEVICE_TABLE(of, dw9714_of_table);
 
+static int dw9714_prepare(struct device *dev)
+{
+	return 1; /* Always allow direct-complete */
+}
+
 static const struct dev_pm_ops dw9714_pm_ops = {
+	.prepare = dw9714_prepare,
 	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
 	RUNTIME_PM_OPS(dw9714_vcm_suspend, dw9714_vcm_resume, NULL)
 };
-- 
2.56.1

