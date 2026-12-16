Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457381;
	b=lrhRf5jgI7xiZULHDOO4KrDesfjC5ouTfAjWGW0Y1T4pK6Ramkh8dfPLBxt4RkqARc6b
	 JDTRjLiyGNFMHTw/PFDsrThQb4eg5HlMCuc8PaRS1VR5dOVpGJzvSSEXYFdKt7zvxID8u
	 cFeW80K+kXMPBFBo3c+TYXQHkAnu1rnUchNTEyyyp7X/T+1LHrbSiLyeeYGqto4bcmNbM
	 OY+PDSHcmJe07gVPAh6xPsGSDobzjZSB2mWlqrUxInDvQDSzIvVeAttr89zvEIeea6jLv
	 YwB+XatV4guz0+RZ0gTZcVV93sRV0zMc1VoUBRqBjBvP0SB35pNW2S5QfsWjMsq5ptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457381;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZCafakHHfG7XFefVbKd2+whO9jw6pbrCDgwopjyDLTM=;
	b=lSJbJhrBIQKkXPIz7oEOreXxfqxafP/s2RJy8WDfiQZZmxi7/TMBokDGLp9S/cgFugeo
	 NDQ/Bam7x/0O5kRjiAMXgAiY+K+PNnNQSIhxTCXP6pibXSgrPYsxSM1ubZyTp1HP/LA4G
	 2gnNTcFlRbCANdaZ+WnRUP7VAyP7z0QJLodNfyzB6lYvYbHPLqhGC3Aw/fMV3TyiH8xkc
	 D10YhnyZkJ4uToYRgY3L3cmJK9M92Sm83yo9x4v19b0FR9FRDxslQHF9DwxoMRkIp/ja0
	 Ccs3nNtM+il7e9pPDiy7TXcZ5w7BJe/Pp0LE5zsUGFUdHLnPivLw6uWoFuIt8omYABA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBXXKTrP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ks3qR8At;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41262606A32A
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41262606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBXXKTrP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ks3qR8At
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6hh82596872
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ZCafakHHfG7
	XFefVbKd2+whO9jw6pbrCDgwopjyDLTM=; b=ZBXXKTrPnzDI9ccpJFZKvn2SZC9
	EARHTYdxp1oICanPylhOG6e8AhXtYu5hGAI96exaeIq39+X/l5vwtVa+ws36SrOW
	ngCK2hIvkOqkRhZPr8ycZ1EW91gRlJJWD86vRWrQVksEye2QGZoQpSJ4d1N2PO0e
	LEHYqDUj0Gpiz59ivCVkeK/8HWBsLT62PLv815fyFhF1cyyHXZ8RGcU/o4bHRTwL
	46HB9cjrYMefIew4fFlKDX6KfQGQNwkxBNyHfdiCLt7a9Xx/4wxT60G32BPU6iDV
	aL+CdOmaPkCw+Sg9tnNoTNsTKREm0qTM70RTFEczu2dyb95KgZib/GF094g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse72m9e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:56 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f803d850aso2160721cf.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457375; x=1798062175; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZCafakHHfG7XFefVbKd2+whO9jw6pbrCDgwopjyDLTM=;
        b=Ks3qR8At9D3RRBwRIjT29qZ4ZMhQ4xXmSaU9G+LO1EkHJqdoK2W3sc+LDbccGbVGHA
         5nSg/GgQJqWkS8+ZOKw7zAq2KNsiUfs4J0OC7zM4FATG8qz855ZbCrCNDBRLPr3MPofS
         LNbv0qCTczhwRcaJSZ9H8L07Wym7ZVmDIolRiiqLKWJEoeCYJaE3rY3amxEomGp4qXLF
         /IfSCzE79JHa+1+kvduRsRGNlGgbNh7CjPYKtRzO6vPuWFThOEmBHIwxwWcMkk79rz5B
         Dc0Mi/dDr1ZOzta+uJaoU3RG2IDbO3Dm1f3ic2Kl+61/9m6FhREHy/cfgwgcTzf5jq+e
         PC4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457375; x=1798062175;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZCafakHHfG7XFefVbKd2+whO9jw6pbrCDgwopjyDLTM=;
        b=SeKLmSlvY2ioj8uZu3TH5K2fC9Wd4vKznbcsVdjhe++Lcnp9r+LFIZxbHvY+HFDngZ
         iK8AuJBq33bZOgT9tLHpSzHp613BgzGetp14VSc/YISWV3SfdkGGLhK+u/joGKfESoL/
         rKs0Yc2SOONEJLVhpMOsECb0aEIyXOQmQMG6wy96lvtO0LCIfeI7B5bdPTF9Wk4qGcsk
         aL22eNgfnJntEzjY5yNeyFumJGMUOSxMP0LQRM0hzR1GTkv/niT0zBebnjD1MYDWmwDf
         XV/Nsd1FGbkGoMysvBOIPLOMZr2eVfsyoMfIqRRkttzNeXulDJF6dGZnJFpjq5GAN2m6
         +NAg==
X-Forwarded-Encrypted: i=1; AL+hErFF43Oo/lSHG+vr6LuIi1vwMzKEaDuL/17BmphG+YcHgdFDawl6jb3jDlMw+BA7WHkeK+XiVTxsAf7yxg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGtwDAE2dANWDUZNH4vfFcT9n0Uq868IFtIEi+DQGuBhmhfA5X4
	AsDBMnRl8e3QJiCJjy1Oxm7QP+NCYcynsjcBD0Jotr9ulaCavEiSDpRIZBj0QO35VO3XJi43LgJ
	G7NaY5l33Usi9Gl9gXUheNYS7GCptRKO+uotKnm9f6O2LqtXGDLZcoszyJc6EcXKBWQ==
X-Gm-Gg: AZFdTZc6NLVRXRYi/0RdfSi7Z51ZSTLenW5gQTNOwX+Lgxmj7RXWb/lWti39ob4ooNX
	e/w1UEpi7Y6ZTAdD8MLYPHF08rFdnoD57gHiarqFIrE695qtFeSdoZVLlD4vVOPPo6f6+kN1Ygr
	SHpMxcuJBU80799NbRoUd6sHtCLWEEFiZX7GqgR1DcM+ZroGp+HPSHBTEUgHFZ47Yf2Xt9pfwze
	D6DIRIhGHzVBUzwQCrLEIf8vWoACL4nM0cm/HCAzhDM6Y8BJA1k02T5oSk8vfMLp2W3seFgZjsr
	rT93jxJ4Fjqgu4slI79nScUCqIkiH4lz3MZi6AOZtm0uWy1x1zUkmAOEqlvY6w+fP0Gbvmrbnrh
	rCscfD0bog+rQFoIFXYB4gmt6LLvK+VyglPvBNSGdr92LC7K/gusqBYQCGf8I1fFN+WIATrMX+q
	HuWjqEIYlesnM1E40Kota22E7HyWxuQcrp7hOF2E5zWyvRPKio0hf02VvmNjf+cgpXArb9kmKQm
	KMrnmvohaUWlUrB5hwAli6m
X-Received: by 2002:a05:622a:c09:b0:560:21ec:18ee with SMTP id d75a77b69052e-5603dcf771amr71424461cf.5.1797457375526;
        Wed, 16 Dec 2026 13:42:55 -0800 (PST)
X-Received: by 2002:a05:622a:c09:b0:560:21ec:18ee with SMTP id d75a77b69052e-5603dcf771amr71424261cf.5.1797457375123;
        Wed, 16 Dec 2026 13:42:55 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:53 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 08/14] media: ov02c10: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:27 +0100
Message-ID: <20261216214233.420672-9-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX3NHzZY65QlJk
 vt4QEZ6RhSjJqyC3R90CaS98uU7kHAYZqgvYi1zGWh2JuD+njE9FuCliAgaG9PRhMmQRG4uTwex
 mC8YpAovhqSLutztdcy34BC6qfdCwCs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX0bg1heCRkmHu
 S4yIasgBxTjuiWwGkWztBv0GkNF6168fX3DBRDWI13T6zeZdjf4nnZMTdooDWxABNHQSKkLZvvM
 tp6k8DRRGrascOvIUX5dDE67+Y3uQN84+EK8QFUweI9TAm+KyUAjMOxkbrBbwNaGpDhozyLxbQ2
 Fnf70YQigYoSINfFF9yPE0UPJPgiYraLrFBgOd9EMB6JTlOLjlagofR9TxdlfY4IreUF1mSU82F
 twE22+Es27A6jaPADwTPlO/g4FKY7UQIXLzAMRTJqej6wsXhCq7IoOYIH1v0VE9MvF0yu6nqJuL
 JBuEAT5gX7rHt9Z6Q/YQdVaCrr6Os3kG8eWB9Q0Jct8spiFUEbnyNY1FE6aofgItYhy3fCVtz8E
 kFDlpI3T3tLWlKq9cVPFP4XZQt8pUW0NKISpixg5dIGSBrcH/0qNoSrbR2nRMpAJySQrz96OinE
 xNgesMV6oGuq/qlLBCA==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b2305e0 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: WOSRSDZFPkYZc10hPQnXkFysnYBzdTfW
X-Proofpoint-GUID: WOSRSDZFPkYZc10hPQnXkFysnYBzdTfW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_05,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160086

pm_sleep_ptr() causes driver.pm to get set to NULL when CONFIG_PM_SLEEP is
not set, disabling runtime-pm handling even though that (CONFIG_PM) might
still be enabled in the kernel config.

Use pm_ptr() to only disable runtime-pm handling when all kernel pm
handling is disabled.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/ov02c10.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/ov02c10.c b/drivers/media/i2c/ov02c10.c
index f915a64f8e47..e6d060c1015a 100644
--- a/drivers/media/i2c/ov02c10.c
+++ b/drivers/media/i2c/ov02c10.c
@@ -1000,7 +1000,7 @@ MODULE_DEVICE_TABLE(of, ov02c10_of_match);
 static struct i2c_driver ov02c10_i2c_driver = {
 	.driver = {
 		.name = "ov02c10",
-		.pm = pm_sleep_ptr(&ov02c10_pm_ops),
+		.pm = pm_ptr(&ov02c10_pm_ops),
 		.acpi_match_table = ACPI_PTR(ov02c10_acpi_ids),
 		.of_match_table = ov02c10_of_match,
 	},
-- 
2.56.1

