Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456983;
	b=nPK8QKLKBXoqhGzlGtorOO5rfpb+mtzPmGUBrSFaikkzPGMIkVIAFDJMDaAF5VnZ2di+
	 IzFuqqgkjeHfVI3YsODFyo4rcM1XYb0dfu2Nc1jDQnoD+Pt2Re9E3sfx92YTFL4Oi7wR3
	 F5Ebar0GGsPgkuctFm7p+izlKnBF3IVOdC4AR6Dxctk96BsOU/sNuDFDCamTzEJFtau9v
	 l+LxEaOCm4VzLudrTNWKv8xqvo9Z7OKeDIh8L0WuEdzU1nXwSyMZNW7mIMAZN3Rpka4nE
	 GsKW2NBqW6e9xg/szi2pKl37OCH/hXQYGxckXbeibOD4cGD2RHPfbdx67ayFfWBasVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lsDqHsB8gMURMjoytx81nCwNtV9I9KUzB5plB55CCUk=;
	b=2kKMv4cvQxZa6GbvOeUMXMdLvKL6UbEekIn96NQSVvSioj+UEdbL7zNzzS7wDQSVg+/u
	 DpI0dCMsqdhmyCHTCS6UWTAXfAHvVXrCJcmkoQYxRbpcAdgX58jHleOSjnHXKrYP0t+n4
	 L622NtzIwEQkq3delRqQUsfA3U65lMSRf6ONRk9xan6Mnh6Emwz1kwVPs2lX1Upuf9wl5
	 PUfkaWsgDlFeoZrOZ899uRgFIl59kZ8ZmdpX8yebanIfErKDGiaI+TREopVGj3HvzIdWH
	 1Tj4ainAcYcaLMzqcMWsssMwkEFhRv0ER/1wZYbio7cs0rQKaanALFL0TnFdUHFSXFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFbvSZ1q;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UgtOlx/S";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5C5606A33F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5C5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MFbvSZ1q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UgtOlx/S
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6hgS2596872
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=lsDqHsB8gMU
	RMjoytx81nCwNtV9I9KUzB5plB55CCUk=; b=MFbvSZ1qitJFq0Qb+cPPHclrfK2
	GMu44Uw08vvYFN4IPxJNwNqj6VFESdyHJJvhuiSHxfsi2rTPm+VXH/qON6SPtmbP
	dRZXjeo7hcRexxrXQb7zO4PDsxyndd4F9kMwanBz8aM5zSnWKDnS96bZMsX2OsU8
	4i60usPdMobWc0ADcbrZU25rEzP3k4OZgVe3Ng6HxFp94vNsyX0DbJeyt+b39DBb
	sB6Jlypn8iUcUL3cW9OEPgOFRo/hazSzIIJTqonKcfL/6d+IgYE7rnSkc8/6wAQY
	t2fK05Gf0s7eqg7aJTUB4g5WeFwuBzPx4bv0NoA9S1fQiFp1zlWmO7roRUA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72kt4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:36:21 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso1638531cf.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797456981; x=1798061781; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lsDqHsB8gMURMjoytx81nCwNtV9I9KUzB5plB55CCUk=;
        b=UgtOlx/ShSKaWTfKy51x2oEuvdvRF7lwk12sk5RaZLzxQQl2sw35AeEpA9a9z1xfNa
         LAJjB0x8ybqqpHPIsXbtfQL4ECiJlPI+dqv25PRBkKByWx8RSdpKgnZLN++De/1LUkgI
         Uuca9I8HRk66G+u5QlsLHHdDetxqGmth/lsutO9S5aZbHQuERdd1v/jINtUemsw6VRPx
         MyxXs9UN9ApiDcM23OdwxqDndKrwHf3Eg+rZOcP6cnnzrCfVuhYRxKxmLHTmTyI/aNWM
         WwvvD3Pq7ToZ3E0SlZkeuGLg5ZjwPAggTGHYBdY365Blz5Ky7pIRwN2yyJidpCBLkPK1
         cBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797456981; x=1798061781;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lsDqHsB8gMURMjoytx81nCwNtV9I9KUzB5plB55CCUk=;
        b=pGCgtEmfk1wmrp9gBj6AlqbM4hzqYXhct9JdagDxtPUoTkEfGq85dQhrq2oNS5lvWf
         A21JHAAkoXvNz42XYZs6TCpWiB/guUhpIPe3EQEDab10+MOqMnoyBd+/gzW1XPMpH1Ed
         yYPBjd+91Z2z3lc7jKv+mn5aqVHvDY5Q+Rk4cSnQAZDMWbu3lXA5CItOYHk6uq7sHceK
         YEslk7m8qlYzN6piWefV6ngAuhSBAyOVR7MR6JoaoLA5OYpMoEVBRs3pzHMU42GTOl8e
         vGcGxMgBO5RSUY8RFTDunDM34GseXZ5L8GQN2C/d+sJscrGHjMRpm6mPgp6Z86UFQd/Y
         GLag==
X-Forwarded-Encrypted: i=1; AL+hErEBJWQmA95qzRDaFa3MWmpOoO3uhtvmsf+NVhbbGkcLqxc4kWtWijFbzdopNNPNDovgSSPLYtzf2DSjPQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uE4BX529C72qb77FY3GwHAgbugR8T0NodXqilCnQizmAOB8nf2h
	KGG7JpwR+AC63nrBI3vD823libPwwVl31xQOeFRLVyMF2f2voETeJlV5KW5w3tiejW+bQ3JNAE6
	IA+MxFzgd8ZJKHkvggTu0hExVki0gE5zMh26BfoCNgipMowyCrjNa3DhoPiv1ENb0Hw==
X-Gm-Gg: AZFdTZfZHOG/B24JRKDowc/AAjb1kK1OobPB1cWwm2dcsCzMxjcmSb65WFp4LpWbMiH
	HADeVXC2elcMIervRD+sJZEjyu0Ev+MIFOdwy8Ui/feD3TFY/kOV09pdBRRh5vwYdtcMQnu45GY
	922d30GeQENKBGaLRcvVXN3/whbxaZ0aMI9lgexPpYONA0sV1de1vE7RURAgV36HZs63yfD/X9a
	xj4OIKm9pbDNre5mnrnFE5fO2hQBUw7NFSawp60ZeekEuweBpGXm2ZkGBA+pNPvUZroaExVknBX
	nfVntQeh9wJ+pK0zrMc8wyXC3ddae5PP/GboLDcAS2dLadHmR1F5zPH5JgZfaZ5DZneUfaIl0la
	rpm5NeqUqm3D+Bk/3NDhy4Z7kfpfXNVjtwS6GbmRwGKjWnfCqipULpzo9MeGogAAHmG0WvkecR5
	7hStdVlNvVAf3gIB+5giN6h2Nb9nmMCqfDBmXRvdLohTZIygIQ3w8CtU1FxU/mjC2jJj8YbzIEB
	sE00DsytE/oBGCZnVDGzNkVTw==
X-Received: by 2002:a05:622a:13cc:b0:560:3589:b1f6 with SMTP id d75a77b69052e-56048d8eac1mr23655361cf.26.1797456980834;
        Wed, 16 Dec 2026 13:36:20 -0800 (PST)
X-Received: by 2002:a05:622a:13cc:b0:560:3589:b1f6 with SMTP id d75a77b69052e-56048d8eac1mr23655091cf.26.1797456980411;
        Wed, 16 Dec 2026 13:36:20 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90dcbsm112346766b.28.2026.12.16.13.36.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:36:19 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 4/5] media: dw9714: Modernize pm-ops handling
Date: Wed, 16 Dec 2026 22:36:10 +0100
Message-ID: <20261216213611.417299-5-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX/DO2WUi5XfEY
 zjBeBYF7zWTk9YwGwJ0/8XETOQvK172f5V8sphHNvCwVXBLKKpYrg9AeQYwms5SdCyrkI0nJ0a9
 I3lWV6+78jCQCCE+oFRJ4wDKjp1plO0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX8DCT5ef3e2W2
 I5J9VwDT9jD+jab/zoXxUVBuJaefpXYqdedv0IDTPq949x3gU/c31yHmqdrrGlXYNk4kfjPDhdx
 qjYQ4STg2kOPratZystldQ3ZAolN15TTvztfmoOyJTEpKNV/MAQW8I9AR1TN/nVwkU4P51uF0D8
 mUDbY6YrZYMp4lzflGTyEnLTEcwKM1EHQgxUJkeMnXf5Ld8wydnTXmsEBW9ph11NjoRH7yu35Dy
 vzZdhX8P7YA75PdoyICJ8jqw0M0Vcy1IUFAucxGL5BEgJ1qMOISxLlFCVeMLXZoMTK693U24//A
 TP3Ozl+KvXWbPYBqdeGVntngszCxtwGWuvcEL0WpAZMLAAdvzEDxwCaqBQMZwAaKupga3JN+AxF
 fWZFCDg+L29U4MOY0o9BGxcRJfNmBfBum6YFvjNHkSO5qJ4pkCzklhz1YpoWYR9RoKnf6LI2lXm
 ib+AjFnU8S8ZYD96c0g==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b230455 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=-QKgeE_Mf0UQOcxlPdwA:9
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: d6A3DbVnZsVpNES1_0vakULe-zwcNZr1
X-Proofpoint-GUID: d6A3DbVnZsVpNES1_0vakULe-zwcNZr1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

Modernize pm-ops handling:

1. Switch from SET_SYSTEM_SLEEP_PM_OPS to SYSTEM_SLEEP_PM_OPS and from
   SET_RUNTIME_PM_OPS to RUNTIME_PM_OPS + use pm_ptr() to set the driver's
   pm_ops member. This allow dropping the __maybe_unused.

2. Switch DIY handling of system-suspend while already runtime-suspended to
   the standard pm_runtime_force_suspend / pm_runtime_force_resume helpers.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/dw9714.c | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/drivers/media/i2c/dw9714.c b/drivers/media/i2c/dw9714.c
index 1d686b1d2fd7..1f3c24ca58a9 100644
--- a/drivers/media/i2c/dw9714.c
+++ b/drivers/media/i2c/dw9714.c
@@ -244,16 +244,13 @@ static void dw9714_remove(struct i2c_client *client)
  * The lens position is gradually moved in units of DW9714_CTRL_STEPS,
  * to make the movements smoothly.
  */
-static int __maybe_unused dw9714_vcm_suspend(struct device *dev)
+static int dw9714_vcm_suspend(struct device *dev)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct v4l2_subdev *sd = i2c_get_clientdata(client);
 	struct dw9714_device *dw9714_dev = sd_to_dw9714_vcm(sd);
 	int ret, val;
 
-	if (pm_runtime_suspended(&client->dev))
-		return 0;
-
 	for (val = dw9714_dev->current_val & ~(DW9714_CTRL_STEPS - 1);
 	     val >= 0; val -= DW9714_CTRL_STEPS) {
 		ret = dw9714_i2c_write(client,
@@ -276,16 +273,13 @@ static int __maybe_unused dw9714_vcm_suspend(struct device *dev)
  * The lens position is gradually moved in units of DW9714_CTRL_STEPS,
  * to make the movements smoothly.
  */
-static int __maybe_unused dw9714_vcm_resume(struct device *dev)
+static int dw9714_vcm_resume(struct device *dev)
 {
 	struct i2c_client *client = to_i2c_client(dev);
 	struct v4l2_subdev *sd = i2c_get_clientdata(client);
 	struct dw9714_device *dw9714_dev = sd_to_dw9714_vcm(sd);
 	int ret, val;
 
-	if (pm_runtime_suspended(&client->dev))
-		return 0;
-
 	ret = dw9714_power_up(dw9714_dev);
 	if (ret) {
 		dev_err(dev, "Failed to power up: %d\n", ret);
@@ -319,14 +313,14 @@ static const struct of_device_id dw9714_of_table[] = {
 MODULE_DEVICE_TABLE(of, dw9714_of_table);
 
 static const struct dev_pm_ops dw9714_pm_ops = {
-	SET_SYSTEM_SLEEP_PM_OPS(dw9714_vcm_suspend, dw9714_vcm_resume)
-	SET_RUNTIME_PM_OPS(dw9714_vcm_suspend, dw9714_vcm_resume, NULL)
+	SYSTEM_SLEEP_PM_OPS(pm_runtime_force_suspend, pm_runtime_force_resume)
+	RUNTIME_PM_OPS(dw9714_vcm_suspend, dw9714_vcm_resume, NULL)
 };
 
 static struct i2c_driver dw9714_i2c_driver = {
 	.driver = {
 		.name = DW9714_NAME,
-		.pm = &dw9714_pm_ops,
+		.pm = pm_ptr(&dw9714_pm_ops),
 		.of_match_table = dw9714_of_table,
 	},
 	.probe = dw9714_probe,
-- 
2.56.1

