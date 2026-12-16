Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457375;
	b=JWKqak2/tDucx3HpZNhroO8fo9Ueh/Y0/iOC+dCV2i20XMUZXW6CSp7vdPQn4tCHJY4m
	 WdGVedj65cEvmX57OY08luDCBd1iLrgPxnIUg5hnDESfQnt+Gyi2m5LW/aAsQeWKCGxuL
	 g3oS3R0hzpVPc474boE0OjSX7TjYj3xC3mIr07k1FA7bEAfhZXusPMIS22PXjbpIcmFku
	 VIOlhjzFgb0rCINdZ5K/6sZ6YFRC2p6IFR9zmQ8+aS8HhAaG5bdtcH3GN6D3B5SxukmOJ
	 MGDGTcasP7pMDw2ll6ZDrR0oBBEgHT0H6naQ89b8/+CRgEzK0yydU6PT/EZU5wVXhaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457375;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8AZJ8c90P3hTdLML9uTCei2H69VQx4xgchMTCmmAYnA=;
	b=3pavS3oT0K87jrqMBD3HfHWUccVZZEwJC+pjartdF4QEwQ90YStBD4u2nDFpnTEhDENy
	 9hO2r4KKgYSwAJE377AvqrdGY5pKmuYrDN+1CNU/YeXn12JH7lr2Tu9kZndNXfVw/ivQU
	 JaROnnLbClsAnAErI1CxrWde4l0pkbOCfY4Y8aoP0mJU4GE30D40Hrox586SdTz/9kC2h
	 rWdMbB9IxJAre5Md6ewXlSHv7pPxxHJcCuiTr4kjG8wEvx6GlfmI06eNJsP3Al/HIdUep
	 u4iRuivggNuB9ysmhdDi8iEbm8er2osaVo1nnuoaXSUyyFbBOGw5zFEJq7xA0lkIeBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldsayp8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="KTOP/Rlq";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3792606A688
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3792606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldsayp8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTOP/Rlq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6cWG854799
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8AZJ8c90P3h
	TdLML9uTCei2H69VQx4xgchMTCmmAYnA=; b=ldsayp8K9HkwUl8vOZVRSOzm2qE
	8YZZLApVlStOWgIXrx1mtPBlgqYi35rZB4mT5MZpbyUuK0wx6YaE1c2jFsSW33mk
	s08AIcY3ryL8sIZAjEZxwYZnDUEvySAjRijQYBeJ0n3D3WOEl61fuX9e2lF0ICj5
	CbsMCdVILBCMgSC7oQOdRLdWSfNTgt343m7Q7qIafr4d2yydToXmhl7KWeegO0j8
	P9WSZL8gBRqqnSIEQ3TXyRCgHdDCKxi+RhqOZvX41Um3LoAHchsQKcF/frbPqiqh
	vH3UhpvqxzOzwbgZDddqQDrPl1127mhSTq2cqW2gZmjJM9Bot+6WywTOm2A==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxh4vn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:54 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210ad74fdeso47918956d6.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457373; x=1798062173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8AZJ8c90P3hTdLML9uTCei2H69VQx4xgchMTCmmAYnA=;
        b=KTOP/RlqPwVkU7Rq47hM8zqGkzwCrwSu9zvOTi1nhAK4ZKqRxBTuqgUGfNy2dhyS9o
         S9RUblpyZI5H+Ne+uQzfkqb7SN2dmn87pcqh2J/LoLzTqculgQ6mOalS7BSJn4IagTXh
         XE6lVOrardx5uOjZwmCdWjEpt0DrKZ7nJuqqmTFlYFainU4YDV2aNjaBnvuxOD+IwNha
         OOO3nDII7lvCQYyW4WUrUcJUlK4L9sucp9fw+Ptp0BJ4yRsgqmA6K0j+e/MXyp2Tjj0X
         DdfO4BKe2qrN75126Kn5v+wObXFM/IO1HFZTQs6X/Bk4wQ3Kft37b3OKs1XDHALUhsG2
         OqIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457373; x=1798062173;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8AZJ8c90P3hTdLML9uTCei2H69VQx4xgchMTCmmAYnA=;
        b=cZEuvfDKIRGcLIbNLSFBXPIcPiKGWqP7+VzKWDcsSEwqujOZhXGxeq11ZCqUMKPhmS
         esGz83gVjHGSADAt5PNmHaPF8W0ajCmPxYFp2Ia6ZEwH8y6Aul233m6Q3Q1AsOCFADvA
         xoVANqhrOdmSy6PpUrA+eOGVlDIixLGVa5OAQwVGLs+wNr17v4rkm9T8iAQwia6euCcV
         wdjN+C3CCtDlvdqkPe4EIroXjeSid45uklIH0iFfEu8cY13fl9IbkJuozjo4ooEA7BBU
         YWZTsJMKQq58e3kGr36O9yhsRJifTvy1RoZH9Ep+0Tk8MX3XcDjqhw0XlItU04jz75QN
         rBSA==
X-Forwarded-Encrypted: i=1; AL+hErHhewxd/w4lXdJd2D3k9S5aX/+hAnRGQ0tmYjckmBLUe1T1HACySpcvz+ofb1WdrsKq8JwpmisCM5cMtA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKuj8rKVQHEvTMjanSMIwBCFsa/QZgWjgX9TFvyVwa5Zi55wPl
	5B0CH9yZvHhIsWrjL8ZsN/zv73YhEGQpU24nuYGGYxSYvbV+/KLMqzai6HEP+s9Gh79T/c3NOhp
	O2ReVXWAa1hRlgV9KNHYEWAvn8rzUuxKTrCWZ+/sFOUOq+mCjCKBHUCamDdatnseGRnzlEku1G1
	e0
X-Gm-Gg: AZFdTZe6usMNEAmAHHkrj7IIJAFyf85ZEaN5GyKgZcztjNSpPlGml1vZlBT1ySVwzhf
	TDHUa62gScbDpzsOsbmtWpqQ4Yk9zu/E1zqDTmXSgz2WYqLXb3JMjqphFypcIytAu+/z+ZHxvvV
	3BdbD7VimQpFjCkPKzIlIqCwnicFE1IKJRi9PZuYXCMuFJ3r4nFpjeqrnw2d9JzwxTQswCngtnY
	sOhcFtTOJz0iJc1IbIXIe94+pO6UkLkTvr65mGdJbspp02vk1og9J275bHxFsvXlcjqemYOsIsu
	SxeQpXPeaPUptxN6HTDvPoVX9gklGthQaLFXyNcd2FPeY+zimXwG64sfGJbvfayhe2MKyBpSV3W
	m+ifT/CGeEgGvvTv6lMZbYvQvhZzt+kxYJ2MWwpWSzn69CBYegqZ/dwYF1f2tpHsYPeIR0NKsvw
	3mqOw7OIWN+RSJy/6mesveSaCmNaxe3R9OApx2arl3wvHwXFQb8s6tIeTcAJJZ3oue5+NCCY75h
	12HcbrYCwwztEzGAr45d/bD
X-Received: by 2002:a05:622a:1791:b0:555:e775:5d84 with SMTP id d75a77b69052e-5603ff879c6mr62587841cf.44.1797457372947;
        Wed, 16 Dec 2026 13:42:52 -0800 (PST)
X-Received: by 2002:a05:622a:1791:b0:555:e775:5d84 with SMTP id d75a77b69052e-5603ff879c6mr62587391cf.44.1797457372353;
        Wed, 16 Dec 2026 13:42:52 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:51 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 07/14] media: ov01a10: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:26 +0100
Message-ID: <20261216214233.420672-8-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: hqc4OL93vTjr0BqYixBxMB5OpYQ9LvjZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX895/TzX3P3uc
 IapTrYp8tTjE+uDthsoNdVr8ZTQzbc8VgVUwyoU1IY/tnBUakUGgN4CAS4EGIKvVjWR9AIvz/22
 x3STQJpMeMNzLX+PuvTFkDbYdJ2lr4g=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b2305de cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX+Ljhoo0U9nuN
 bXudzfiYke/5v0SA9mj7h77tQF73rjKuR0HH+2V/qoaQ5nbiE2mu5i7a+ZMn2XzglMhWWyKvm4R
 Ml1z4//wXEC2GF5RrckFsaJbfdOGGF5yYFCZEP0zqNipMBJmvS0zZ0B65It+ssgJRKPdmRFimNN
 rhGBWEf9co7pmACQe6M9Bxwe2YzdQ5VSE4GV7TPaw288CtoQKooH2ltw46kW/dQ+k2Burl72I3f
 kjvr4h90E63+POrLLJMUydnu9nl9cvCa3k0GPQw2gzMyPOyPpsnXl1LNJvoCriG74rVBkbO97yQ
 b83l12ez6mLOIZOlDCRGTKTZuauHH85OMGKS3TB0IljB65HBE4wOsUnVq8GWdYZMTLEhIxJZxsi
 rlXJ6XX05zvAkuczDZoLO+Rf69enwycOdBGOyhLcod6tppVSbuqMbjPnpt5jFyAT3YMH84gYtYP
 QTo2io2MfVRylDYRKDg==
X-Proofpoint-ORIG-GUID: hqc4OL93vTjr0BqYixBxMB5OpYQ9LvjZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov01a10.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov01a10.c b/drivers/media/i2c/ov01a10.c
index e62486676575..2ae34c0e3cc5 100644
--- a/drivers/media/i2c/ov01a10.c
+++ b/drivers/media/i2c/ov01a10.c
@@ -1125,7 +1125,7 @@ MODULE_DEVICE_TABLE(acpi, ov01a10_acpi_ids);
 static struct i2c_driver ov01a10_i2c_driver = {
 	.driver = {
 		.name = "ov01a10",
-		.pm = pm_sleep_ptr(&ov01a10_pm_ops),
+		.pm = pm_ptr(&ov01a10_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov01a10_acpi_ids),
 	},
 	.probe = ov01a10_probe,
-- 
2.56.1

