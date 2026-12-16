Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456978;
	b=hhp1BDsgJA5aMvcQUGBT8NEx1a8waNL2wCUmPilp2enzsfyNVpPpDywp3+wCHqNwgi34
	 PTXCVckmv9bo4bSxgh/SNUfqnOHnXLdAXYj/sJSbknRG1fazdjYX5aaZ+24m+IvPP+ssM
	 9r8ubDI94+d8TcppY2SO4x7RwB61RHNEY3qGGb4Eitr2CGRxmrUdgIPZnLDU+Nv9TcdJz
	 yWb2cSyLsxJhThBC+aRAZiz8LlTvlK+5eM758mCGqsU7frAPAua04QiRj4bQgvbrQnU6/
	 pcxRjytw2yGhGsSVpvS3/EMzj6/Tb0LFvsDYcn8vkJQrggbO55MNgAy1yHVV5K7nodg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456978;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=mjOPGWXjfZ5upYJWV5tL3LZVo5f4sSeKZ3AOYF4iPDY=;
	b=XOSNfh6/jh/0n6VbKM3fM+pk0Jze+905l039Yh+wPYEMlCAOhduA0lHdC+egOAF1v/l8
	 sc4NzsAH+Jyt7vjYLaDBrrMsGqFsKVJuJgkluP2EZxS39Nw2Q3+di03H04lpLozL5GNdu
	 9q3ItWYTUDbZyFj/erlSzKzIfjWnFpZNLZtvWQXBpU0onh3iD93PLaKRGjaFB/qfmG9GO
	 8o6dFeTxMm0gbW3VjzJAaSpcUof1Igr8A03zva+beMiD9gyn4gpagtLeRDn0mff+5Fes4
	 lR2+HgXlGDpLmCHygP5lCIGD4me/xiD2+45QuvrlXIQ0x0f1tOnS0WPj0liYH8A9k0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zr6cz5Qm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvMah1C+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06394606A686
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06394606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zr6cz5Qm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VvMah1C+
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6nkn1411281
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=mjOPGWXjfZ5
	upYJWV5tL3LZVo5f4sSeKZ3AOYF4iPDY=; b=Zr6cz5Qm9zafBZo368HdRy91vNJ
	C5L6vXpBLwq7ESMJU2y+zi1cJAxZzXe3l78YGqXpFbOtRyxxGS/PxehT/0l2nb0Z
	7MIym+eLFRNWzVRmkKGFVbf497mzKubcUfiVwncvJ3T7CyZ8cyjiQsGxtbTXsoSK
	4n99iXyTPJTIWxJIL3In65e84sTjqG3WNpWhzJIa4KFC8QmsCcuG1VBbzGiGJU6s
	Cj+dCDWDla8voGUtm+LquWvakoiQRUiGb+YTgNmXU4NzpSyLsSaFfJNQ022AYI0m
	5s39i6bohLz5c5Hz8ito9bUyRVbf5m2WS4yjOCMEqNX90gUz/wtZdWS9gSA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkrd0jyvv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:16 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f25154c37so2351141cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:36:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456976; x=1798061776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mjOPGWXjfZ5upYJWV5tL3LZVo5f4sSeKZ3AOYF4iPDY=;
        b=VvMah1C+p6oWJ4tCU3bkjZasceXadhQb/aguaVIksDW8+XX4yCjbKO24k5bmUTvoqp
         ONJkc8+92vYWQI/L3fEWJt7e8BZQUhQH4TZv0j1/hV4TUcBU4vHpWyQ4EctVByToIn16
         XUaZyV3PD49piqMu0UnpixSYDYRGums5MRKBEofRJLLPPbB4sp5lX9cHCbYuBcQgzmxF
         hZ7QjeqJmMDUazncaWzn741q8VatjS+NA316FkvdDqH2xzWLZxIXmJKfkoi2AFw1Av1d
         NyRfpEZOQESp5mDmkwXvf8HT9oaJ3pvenMB/xqDZB08EKzAcYl/mUTwYwIETUo2Z57kv
         chGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456976; x=1798061776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mjOPGWXjfZ5upYJWV5tL3LZVo5f4sSeKZ3AOYF4iPDY=;
        b=fC3/lOzf7eLsorVby3QpiMfwRFj0ku3tdxGO9rvv8gjhO3JeVxWwexMRWfogu60zlk
         xmGnDZ7hBPpVsfdkwWJoN8XR5++HVKcenMl/u3Ja63XL13z+92Y4I4qOTh3kkRXQvWdR
         hppfGvdlEYnAXx/Rmr/ZOsqIEqc4NMwnVn5r9BV+MRW1yx4t3eBp39LRPs+lWlwLATUW
         Fn6FAA34by3LxqvLhLHekcMylSr+n1tu3+gcUfcjtCvMDUnuJnYCi7mFtUIw6am0e+bV
         RXrqgRErXKDmb74PItTTz1X6m+yszw/JO5baDi4MqyZUzCw44hTQQh4Uc341fGUrVwr8
         r9Og==
X-Forwarded-Encrypted: i=1; AL+hErHttOePNRgDQqC1dR8M77zjFJqLso3vTcFNbk6ZELGmdjlIVomrcWSIVwVuHLCNubYkfkMDplz+klPoNA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEgwfxVeQfYYhFP9Skm8ry946CzXu19pIp0BPGueUZrehhWe29b
	BgiLnzb8B70DwBVn4/vay27s1sCx6fseSD0vLYZsKd0zlOyX9Wz5CovddTerkzYCOceZl4m2WZr
	U7B1jOBCGqAbC60WPkPY2N75b2AcqhPQWP48eDsWJKkNRYtxzSvEBRAloL0bV6VtRUA==
X-Gm-Gg: AZFdTZfZCW2FxpQYFpI/UbkCgTayP/AqiPoHWelMVf/IXatK/2bZbmUBe9nwEWi/ooK
	AlgElyGBqXBN1Y7O7VwLwk+zfBEvjnwZfk2pLGLwhbDchGqcG0eiTQ4ynd+kRMG33rmqR+dwYJM
	jAflTFJXXpf/WgMUtmnZIiqq5bbKElvgl7Rh1RjTu+mH6kOoEHEbBtfgWWOMd97dN25L6VnuDnQ
	Lld1P2RJoPar7S8JDI0uhoUwKNGpDKR+k7B84644OSeMA/CglSVC5a4FmXoukidu/bwf1WZ4aK3
	KqACoUrasmiO6AXlH9LgZzMTnSxkj008YUmL5dqiFLbJwyq1OPnStwlhZKStsQOmWiV9zpij5vO
	AqIcjlr394deOwM5apF6KYjpckccDclP/n+HAPou4aAab9ryOsPNu1ROe1RUmsxwfNpu2BzttAX
	OU7GPsbATH0wuujgtWC9syVB+WNTCvwPurDlzhBXBRAhM4AOufhEzqNBgVPVe6WqW4B0kcr0idV
	yE3ErqsRiWUULiUZ3H1oEbIVw==
X-Received: by 2002:a05:622a:1b91:b0:560:2999:ed55 with SMTP id d75a77b69052e-5603fe00b75mr62089361cf.17.1797456975914;
        Wed, 16 Dec 2026 13:36:15 -0800 (PST)
X-Received: by 2002:a05:622a:1b91:b0:560:2999:ed55 with SMTP id d75a77b69052e-5603fe00b75mr62089041cf.17.1797456975511;
        Wed, 16 Dec 2026 13:36:15 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:14 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 1/5] media: ov5693: Define system suspend and resume pm-ops
Date: Wed, 16 Dec 2026 22:36:07 +0100
Message-ID: <20261216213611.417299-2-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: s15RFx_ytgsAOvouslKiYR_dGfGHEAav
X-Proofpoint-GUID: s15RFx_ytgsAOvouslKiYR_dGfGHEAav
X-Authority-Analysis: v=2.4 cv=DaWCOftW c=1 sm=1 tr=0 ts=6b230450 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=LNgduk5qE4Cz37SuRkUA:9
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX5cBF8Xtjo0Vg
 s5u9KFS48dvciwzThXzmI4EbaKWLea6y4nf+g1oKBMhwTSNTFc4Mvn9mcavgulH5DPUlK4RFjno
 jwRKYbxc4FSEBI4XNqF6+wJVaFepW/M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX6ChE/USVAaA2
 LFzZzTFN5COwKkoEU/GQGKc9NqdglrEQVOuUR68Yu+m4CBhaf8VUIhe+JLWeWpJCuxNOprtSNUs
 U7XBSw11yHNzU1yPKcQkIwAUU3iUTUCSYLLGrGtlXQPq/EwZnwgh1H28mTlt9N613DEDOvvJ52I
 iSLuJkqaRFa/mMu1NwYEVu5j1NamErNtp+dPBsC45PDvnxz2EkFoWw5wEh4af069vjBEAyQ2R7b
 +haaoCwXAXFe1ZTbfh8nRe6307xkhZgeYcFb0i2ppkms/QVume05/cxhYbgHf4spmtkiBPeu6dp
 hjyHadVelk34Kp4ez8aMzt8byaU1eFL31V1BRFPi3BkBt1fcUe22WHAyM7CGZdqkCRDNN4uJUDQ
 9yAaomjAbXlgH5TQBuK+N23wqGIogqWfaXwEfWATLy+bn95ZO45TPYkFGmO5hHfBQLQ9PaeTZHU
 M2TRloSdBLaDdtv9L8g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Currently the ov5693 driver assumes that the sensor will always be runtime
suspended before a system suspend.

But there are 2 scenarios where the sensor will not be (left) runtime
suspended during system suspend:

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

Switching to DEFINE_RUNTIME_DEV_PM_OPS() requires using pm_ptr() when
setting driver.pm to make the compiler optimize out both the pm_ops struct
itself as well as the suspend/resume methods when not used. This allows
dropping the __maybe_unused on the suspend/resume methods.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov5693.c | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/drivers/media/i2c/ov5693.c b/drivers/media/i2c/ov5693.c
index 6b0b6c6104fc..d142c818efde 100644
--- a/drivers/media/i2c/ov5693.c
+++ b/drivers/media/i2c/ov5693.c
@@ -716,7 +716,7 @@ static int ov5693_sensor_powerup(struct ov5693_device *ov5693)
 	return ret;
 }
 
-static int __maybe_unused ov5693_sensor_suspend(struct device *dev)
+static int ov5693_sensor_suspend(struct device *dev)
 {
 	struct v4l2_subdev *sd = dev_get_drvdata(dev);
 	struct ov5693_device *ov5693 = to_ov5693_sensor(sd);
@@ -726,7 +726,7 @@ static int __maybe_unused ov5693_sensor_suspend(struct device *dev)
 	return 0;
 }
 
-static int __maybe_unused ov5693_sensor_resume(struct device *dev)
+static int ov5693_sensor_resume(struct device *dev)
 {
 	struct v4l2_subdev *sd = dev_get_drvdata(dev);
 	struct ov5693_device *ov5693 = to_ov5693_sensor(sd);
@@ -1417,9 +1417,8 @@ static void ov5693_remove(struct i2c_client *client)
 	pm_runtime_set_suspended(&client->dev);
 }
 
-static const struct dev_pm_ops ov5693_pm_ops = {
-	SET_RUNTIME_PM_OPS(ov5693_sensor_suspend, ov5693_sensor_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(ov5693_pm_ops, ov5693_sensor_suspend,
+				 ov5693_sensor_resume, NULL);
 
 static const struct acpi_device_id ov5693_acpi_match[] = {
 	{ .id = "INT33BE" },
@@ -1439,7 +1438,7 @@ static struct i2c_driver ov5693_driver = {
 		.name = "ov5693",
 		.acpi_match_table = ov5693_acpi_match,
 		.of_match_table = ov5693_of_match,
-		.pm = &ov5693_pm_ops,
+		.pm = pm_ptr(&ov5693_pm_ops),
 	},
 	.probe = ov5693_probe,
 	.remove = ov5693_remove,
-- 
2.56.1

