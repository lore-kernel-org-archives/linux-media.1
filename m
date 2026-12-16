Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456983;
	b=BF0HtQHNnCnHjwTZFwatXNex2lywiZ6rsEcOdq4gx+52NAQmAxVZ2oMUieg7hJeGnTAq
	 QSY5OQOglcJHY7ss4ZDNBeskJ/T9SEy2vRWB+gBQca1/JFqjENm3T/AxEvfPkxc0Iw2wb
	 HIsLNVJsB/lJIOopTWIH82Xxm8m3Wrc6PKi4Yq/2iuCJBqwMMcgVA/QjASObxiRAVzndp
	 yo+v8/34AVwqDYQKu3oXlNjt9xrQ/kpx8VXjtF2HqJhlSiibB+ZxPSECWfA3i4SE7QO13
	 yNDq4Pct/2Rrx32KSzs2nsVl4jvi9Mgye77HInSNItxvIN/qy4Sa/FJ5Bz26S985pXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=GwGPdFMAnBRjxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=;
	b=E2CqBbJzw7BHMo6O4htb0OwelC68qyxHO56U3Ty4AZRH+oOjoiHGuQGLrvVGCq6I+nIn
	 FMgVWuQo1+LfvjRHfRaK/+PRrgjt3nLAQvyqOxVBGbabbf1K8B7YFc2W9NBXwHpsuoDR2
	 MKjU63vT7qesIllAj0lO8ukxq4C5Jdxqs9zw+qzwtWHg12TFvBTzAmQxprS4tzomvQ05D
	 7o1w0u82+gdP6sYhUfvXuA71QAPVwf8CkjU5IpG7OwE1JMn0d6llpa7v8GKuq6I2Fy256
	 gT7h6Po0dYm26vZjoTiKRpVJhGXEWKPg/SD/XGB2evkgz2ysY9R4vsOfoAJJcM38q/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XdMF5OPe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ik6i9TrH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E38606A327
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01E38606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XdMF5OPe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ik6i9TrH
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6ljq461543
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=GwGPdFMAnBR
	jxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=; b=XdMF5OPeensUf16By9DQoUrdwSn
	Y5ZjTljgsp5gyx5HAQ2mP48JVCQQAf6k92g0XVpR7k3IuFzbUu7qmqGi7pBY3dAy
	df1TG/n2VS3lOIMYrV//738ubJp2hzIAxpsbjkPcOUX7WC24I1nSdGEaXzt4kOMd
	IApt189Ci3MyJgHV/IbdPkkG5S8cshiN4m7ByndQg8DIPxgiLIqvKQ+NcMwBXNQF
	MgjRkp/7qClJpEtVpkIFhoSO90PI8xH7r/NTk4sFehvtViY3T8VQQNrhBiTvEWno
	a5XVx/6SdoPOSEqSRztyaikWYo+Tqzaom4WSNSFdsX/VkEr1pXjDLGmbQ5A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxrbh2wm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:20 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-53661e036a2so1981271cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456980; x=1798061780; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GwGPdFMAnBRjxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=;
        b=Ik6i9TrHnVgigRTijsGeduEjVWc2iZvunqILTink8Ptdf/Twl2iZ5zWgLtzyE1/6nU
         AoXGt4qk6UqisvyCbTar1KhllzOTvf8qtpbcHyt8vJ3Fpi7zN0DRKyXQG9DpQ/UIc9rL
         o+XOIx/qvXbf+RoxAPUONU2nZ8mMuZcCgC6Ub660yTlzNobdnWkcVSvtQpjGGyG6IvNd
         2i6Fs6u0bSNbxfipbUeR8GgVrFgBNY/zreJ8KYYMqUZh4qtMUzitYIPhUQxXr8pdLtIg
         bWAfoQyomM6eVTndB+ZZ55LfbKQySQ8uk/28yTCKFU8DRquprxKenrmR1NbKGYTiju2W
         mChA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456980; x=1798061780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GwGPdFMAnBRjxTQpxB/mH902tk8td8Tz6+3gd4P3NVo=;
        b=DJN7Z7AlVTq8cwGTcE2nCG/q8GH0t6LlY8Q+zIUGoFcdr6SgivT8HkydT50usCuvDk
         TcaAktL9xs2uxVPd38Na8UhS6t3B609nHGLGr5mT+V0XOUq4CxlBNkGL5XqJ8vBVScMt
         F7HVbp6InVn2FOtS98ukP2KtHTEtVWpxL7R4DM6R017j2dRqQYTccP6tQmPyyQt2qxJE
         uYKN/ZSlt7rI7bNh4Fn87InJ9sgEOlnmR2K3nX97CFVhtReXq4WCgZHGfeHwSA8TX90l
         NFEo0YhGmO0Gz/QZEGLObk+0gQym7F1bV8yLWL06Ahz/rwAiI43foPLt9KyYL76gaHs7
         pq4Q==
X-Forwarded-Encrypted: i=1; AL+hErG1cUC7pF1faAmA5zWM4eiUsv7BDB81z/sWBNuH2LfhUisRSuz6ehi1CVYbolUPozoed0mRtG1Y3P9LlQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uH9p/cDIjKOLchG8gFjLel+nEUfbHkv0E1BuqgzF65Dj4oV5N1q
	R1l4qlmRznb8pSK0t3Ta8KoGaWBir/EXHIw9jKb8zOFJ96w238YoZ91x2Fx7+a9L1wnm0gyRc1T
	Tz1T1+EFRC2b2fPWCGTE0PUzuqOwBX9DOtwDPlWfJ2gBYncnXhPVPvqQZ/YJUltSNag==
X-Gm-Gg: AZFdTZf5Jijjchton0xk/MJSewdc+oOSGyqnMDnYGHrL+5uOpWB7XNy9bZrAIpTOmOY
	/XNieyjwEe1RQZ4x5U2mXurV6ww2QQEEbBkqGcKIhSNQsSvPg6pc/qpHyoUiCqytWJd/IW4vVl/
	CNNbBWjxoiQ0RDFvy9RY0H7Kj1X53DW7ZfiCGSqDk8yEV+Q2hvSFzAfatAYQI1p4py/hPWPig64
	IVi4lwP15EFV4FyihYWUSU2uNuJeJKLi1wUqyl/wyabmnQgNb0d3wu61+gB+RIo14vlGjuQNlLL
	BFsI9bGzGUD22GjsjNSJaKVV1C1Y6eFwgbiPxo2iV1jBXOz6WbAgtwpQ5I8G8zlTAD4PVIa9X3U
	kUYuasoQirSQ5dzTtpE2vYqASmfGTpgomZD4hmmqQqh1sFcaWEL9jmE2NNRL4pBznFxSOWwF6vA
	koCi0T0YcWgqo6wKp1A5WntaUYGrDoFhLOBFPVS9NH14KxWVLHPZmgYnfWchA0aNV909QhrRriN
	U1hi6Gk9BeoALCcq69iEWxpww==
X-Received: by 2002:a05:622a:17c9:b0:560:3a6c:a97e with SMTP id d75a77b69052e-5603de2680bmr74340941cf.65.1797456979944;
        Wed, 16 Dec 2026 13:36:19 -0800 (PST)
X-Received: by 2002:a05:622a:17c9:b0:560:3a6c:a97e with SMTP id d75a77b69052e-5603de2680bmr74340461cf.65.1797456979308;
        Wed, 16 Dec 2026 13:36:19 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:17 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org, stable@vger.kernel.org,
        Babis Danias <b.danias@tutamail.com>,
        Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
        Charles Drolet <linux@cdrolet.dev>
Subject: [PATCH 3/5] media: ov8856: Define system suspend and resume pm-ops
Date: Wed, 16 Dec 2026 22:36:09 +0100
Message-ID: <20261216213611.417299-4-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-GUID: bNGBX9Q3pv9gsCWAu7R1PTWrjFGU4k7S
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX8L86fDT64xXi
 6h7jjOUoqOM+gn/+em1J1Uyeg6nYf1RQB02+WCXE0b9F254L7bFglKtmJBT3GWeGez3fXPrIgnA
 DmJW0sV5tutoNVmSKyLG4YU+aZJndY8=
X-Authority-Analysis: v=2.4 cv=BLgmP1QG c=1 sm=1 tr=0 ts=6b230454 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=opkI-JdcAAAA:8 a=P1BnusSwAAAA:8
 a=EUspDBNiAAAA:8 a=TsTdLnWl6O-lNTUWB2gA:9 a=dawVfQjAaf238kedN5IG:22
 a=Ww8VKtPN2Pdc02dhIGwG:22 a=D0XLA9XvdZm18NrgonBM:22
X-Proofpoint-ORIG-GUID: bNGBX9Q3pv9gsCWAu7R1PTWrjFGU4k7S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX2cFkBKm/JwOR
 lAaqpJzsu3ECVQgFKVm31liY4UtlTQd5cV9vVhmdXWLzhyvz9GXcjwO2LZxay9DBSczuG+laM6B
 DE5wXlNWK/ycfSKsLcBAJa7tvl/4bAlXOWJpg5HBNribqhKpl+DpI5OWPmH0xoLHFus2BVOLFHZ
 KTLchrh3sXLhOiZmtqWstrRw66mgeJ6wvSaiuEREPTmC9jMPeV5UDTIViQ3cCznL/HGeMgEFvyD
 85nZa88Kqlfvd2MA0Y5/9pbmiDzOt5zZUB+5PVPGpDgHmqIS2Pmu7M36xtcA+gPQrKT43Rs9jEe
 kp4STV98qsejaDI4fac6H8ExqY37d4OR/YMNGS1HKUScoJbEZGdhYfijKOSC4LpWcIsJnrLjZ/W
 pkUOxd0ea/unXzZiO1XRN/0rVBTpDjKh0RVi9VpcdFFBM2VSDGqVUFZhofrk7kXX4iGY++0wFM3
 HwJKI5a+VEB815EaMjQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160086

Currently the ov8856 driver assumes that the sensor will always be runtime
suspended before a system suspend.

But the sensor is not always (left) runtime suspended during system
suspend:

a) On a x86/ACPI system with a VCM the VCM will have a runtime-pm link to
the sensor device since the ACPI power-domain which also control the VCM to
handled by the sensor. This leads to the following sequence on suspend:

1. The VCM does not have a power-domain itself, nor a prepare pm-op
so after prepare() its power.direct_complete flag is 0

2. device_suspend() calls dpm_clear_superiors_direct_complete() for the VCM
this clears power.direct_complete for the sensor

3. The sensor's ACPI-power-domain suspend() method gets called because
power.direct_complete is 0, this method runtime-resumes the sensor before
calling the non-existing system suspend handler.

4. The sensor is now left unsuspended (runtime-resumed) during the entire
system suspend duration.

b) The sensor is runtime-resumed at system-suspend because the autosuspend
timeout has not expired yet. In this case the sensor is kept powered-on
during the system suspend due to there being no system suspend handler.
This has been reproduced with a modified autosuspend timeout of 10 seconds.

Change to using DEFINE_RUNTIME_DEV_PM_OPS() so that there is a system
suspend pm-op defined and the sensor is always suspended during system
suspend. Note that in scenario a) the sensor is still briefly
runtime-resumed before being system-suspended.

Note that if autosuspend support is ever added, the sensor being idle, but
not yet auto-suspended at system-suspend time is another scenario where
the missing system suspend pm-op is a problem.

Using DEFINE_RUNTIME_DEV_PM_OPS() should be paired with using pm_ptr() when
setting driver.pm, this makes the compiler optimize out the pm_ops struct
when CONFIG_PM is not set.

Fixes: 19ae6ba57f88 ("media: i2c: ov8856: Drop system suspend and resume handlers")
Cc: stable@vger.kernel.org
Reported-by: Babis Danias <b.danias@tutamail.com>
Closes: https://lore.kernel.org/all/20261104-ov8856-pm-fixes-v1-3-1958b730ce66@tutamail.com/
Cc: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Charles Drolet <linux@cdrolet.dev>
Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov8856.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/media/i2c/ov8856.c b/drivers/media/i2c/ov8856.c
index 8e5fe1af47bb..f7a36c295c83 100644
--- a/drivers/media/i2c/ov8856.c
+++ b/drivers/media/i2c/ov8856.c
@@ -2458,9 +2458,8 @@ static int ov8856_probe(struct i2c_client *client)
 	return ret;
 }
 
-static const struct dev_pm_ops ov8856_pm_ops = {
-	SET_RUNTIME_PM_OPS(ov8856_power_off, ov8856_power_on, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(ov8856_pm_ops, ov8856_power_off,
+				 ov8856_power_on, NULL);
 
 #ifdef CONFIG_ACPI
 static const struct acpi_device_id ov8856_acpi_ids[] = {
@@ -2480,7 +2479,7 @@ MODULE_DEVICE_TABLE(of, ov8856_of_match);
 static struct i2c_driver ov8856_i2c_driver = {
 	.driver = {
 		.name = "ov8856",
-		.pm = &ov8856_pm_ops,
+		.pm = pm_ptr(&ov8856_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov8856_acpi_ids),
 		.of_match_table = ov8856_of_match,
 	},
-- 
2.56.1

