Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798285318;
	b=RCPzoDolpcq9+QhMOXxrOwn2tjpne3cocaUpD0AbNRF4Ni8Gjern7O6uE3G5mtBTWZ7z
	 qLnc26nmBdLlHsP5gE86/lizAVeFy0uc6tMzFRh3A1xGhGA3lBugKV8rqm5q1McJJx4Vp
	 vAUfSL0WAJVPl1Cx35PJVfgA9uYvnsFm/KwY0qZRa1IftRW26pipCyHoBzxxdIrkZj7by
	 u9YkghMDqk/EPFlgQHgtMlf21OtECah2jXjfrQg1Oy6XRjI02wKSqTp15kBcTAfx4hgPJ
	 VLhtBNjtpIGj2zWE2kWYW74XXNvhjpCQKF08w8hfaNx3tnEoXWeNWfLVypGlqqAXpJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285318;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2SfeLx+/YZTRc1JLl9g4iIgrH57J2iwZPrFk3hHgS2Q=;
	b=OfwZgdQyKnRUmnzT8iIuaomrwAJfWQx4S4Cen9IPCy5basJECXa+1KBJhRm6Lu6GK/aU
	 CP2xAcn7suDKZebn31ZBN0zSnUouy3BcQyfKjpCXu/NNkeF9IFCvr8Z21RxBDUpX7x9nI
	 Xmjqd9QW7fZmfHEErMyGEczU1DxAK1dClDlNyZo3lHxjw+BO6AHboke6rja5hnF/sLWz5
	 Lt1i3/eXiY7xGK9+dZG0CioLts40SzLM4lF3Cj714YddRdujo85GHGsDnk/9sNykoT2P8
	 9BdHek1iYGWQbB0C9IY15HYBlfbSy/FrWkan+LPfqwsg+1V+XZIWXN608mWPkrfXXRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XznJn4NS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSIByvju;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC13606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFC13606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XznJn4NS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iSIByvju
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQ7aYJe1866154
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=2SfeLx+/YZT
	Rc1JLl9g4iIgrH57J2iwZPrFk3hHgS2Q=; b=XznJn4NSRu1RT6PMJFAuoukgmc+
	ejCmYxYN4JtOiJGlhKcGkvySEd5HvMlSFQSSORD5y6rahUquE9Xvldjf4ixLtk/l
	KQ5lHxQozPD1MSV6ZRkfdz8L3OOB48NuNwTqkPA5n1Cje9VbCqzSmIqMYa4+e79E
	jG6qJpTzW+7nswbVZ1MUdEFvSGdMiCGdRm4L2sHcj+wCDwybcSBSvy+p8IHLGwav
	e3/8n7iNDGjj3z+4BEX8renoQIBOu6YoAGYFDulZSaPFR36pHI1Tzi7961qFXdRj
	GS7zmz4F8INuyhsv8mHeVT2+RRG4TSNo0A09TwRfiFItxBYkR5fdyM1OX0g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4wh0nt8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:41:56 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75e01so568105385a.3
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 03:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798285316; x=1798890116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2SfeLx+/YZTRc1JLl9g4iIgrH57J2iwZPrFk3hHgS2Q=;
        b=iSIByvju0diodA2t0ufeIEHytcN5t82VQqyzxpZbvtl112PdhfnzO3x/DfnO/UGk8T
         e0vPSZ6QzYMUXAW0RwqUXDzsuIaJ9q/E5iwJQyH+BaafQiVkpC9au39AePh9Sv2wk3Lo
         Z/HvskVIBnQ6q2QBU+vBhX+LItt/DdZ9t3rKV4FxWee1Kfp484RNBJx7qDJBTr3HSpto
         6oVcwQsysjoz5u+TPhUn9DxjFK+E2oevw7U9MHn0T2lK4xmENN89iuy+c7pLZ2IJbQAx
         YdsPgbsMuMCtCiMcAIXjrER1rp7QxWMOsyGQ0J1cy4t4UQoogRn83s4qMo8ina4t1BEI
         TS0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798285316; x=1798890116;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2SfeLx+/YZTRc1JLl9g4iIgrH57J2iwZPrFk3hHgS2Q=;
        b=utjaw6+txpJ7+vE+7KjT/w3wanlRPGzRbpP9jt/G2rqt/5vkdjIgU2kQbiHXgL34uL
         bY3PLZfC4pqM5jWrRvWoV/SV++VhARo2kD7EsnzzEsBsA3BjosFta4jv1cwVKywTsm8C
         78NiKtADjYA0P12wy82c4h05JphZ4jRaWBcOAAeRSf94lzTQDAJrIxvRgq24NWP4bJmX
         vLXKVNQZ7axlTAn1pqv/SbkgF+cpEjaZAgljkJYU7lnWXJRb5gdkdgUCfpa4FgKFgiXB
         Qtl7ctSir38DPNVWm1vbhXhremx5xIp+14HMlPFEhCgKq6at6drFq3FXBQOkbzP33RoU
         J0nw==
X-Forwarded-Encrypted: i=1; AL+hErFnOX0A0/Fo+89YYBNya2GCyZSuaCrzsHLVaZEli4dD0XdQFPgL/k5tN3HYbASml9icftquBIzdAlmZnQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGK/AH7CS9YmKfuCjrP3Rf0PWilLHPMFcgsMF0YrS6cHqvQcFb4
	jyJleGPIdELvzff9RNLbKTVfvbfp6dpEsasGQsOs99MdQRAcvF7I/6vLvoa6kjTRklyEJXJKkPK
	HeOsp4PoJKv3v62UvleFOUsIckBEgRRYy4oI2f6CLnnkvC4BvaZ+LWxOJVMMYZE0DAA==
X-Gm-Gg: AZFdTZdES2Var+ro0q6brK5M0qeDi0UYVo82yyP/3ZO65X9fLt6cSQD0XpOl7uBLB/3
	uVshIWWjgxbZKduk8bsPIQclsRMBHN+5ftO+RyUGKOXY4kVFgNzj+e//No1tMwvUto/LZHsqqJ7
	UHUE2JyYA1LXaty4jAsGkFuuKfzIOG+5wTOh6sbuzZR2dRWgIYjrZVY3hQ0jPGOMjRsoHFRsGgE
	2sW4k7UZsFCLFcJEI2BQb26g0LAKERNgOt6PQ1RSlqGm6vwplnLdwXZr0D8bBvkZaa/0hvFAcVj
	rZV9f6eLWo3slcpMM706LRsIpLvBVZJILTc6mVxMw/l28CigBOHV+027UM8RPp88sI1tg8WvrsV
	cZSx85ZI4lOHcQlLT41kOI/25RPXkGszgVe3+zlUiJJsS2nkxQzFV+E4CCQuVcfLCAj2A4tmoRz
	2xNn1LXnxaoxFf3IS0lg5qaBJ0iCEb7X1LXsFOj6cWi0ZOrGc1eYCDeEvsPp+Ca4jJY/Eq7rCLz
	XEEf+QnUImTOpvlrMWzI79H5Q==
X-Received: by 2002:a05:620a:5399:10b0:94c:981a:7441 with SMTP id af79cd13be357-9562e5cf49cmr1698357585a.64.1798285315806;
        Sat, 26 Dec 2026 03:41:55 -0800 (PST)
X-Received: by 2002:a05:620a:5399:10b0:94c:981a:7441 with SMTP id af79cd13be357-9562e5cf49cmr1698355685a.64.1798285315182;
        Sat, 26 Dec 2026 03:41:55 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cbd64sm602717366b.21.2026.12.26.03.41.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 03:41:53 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Hans Verkuil <hverkuil@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 4/5] media: ov2740: Convert to CCI register access helpers
Date: Sat, 26 Dec 2026 12:41:39 +0100
Message-ID: <20261226114140.45586-5-johannes.goede@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfXy83I7kDFhFZt
 noZ51yw8Q4HXNihOOML2DYTVW7DOONVkTiFKwWk8yNkhi9d4911+eOF5wghod7SFMrThkI+gv0w
 va2ZvWKcDzssEvTgB8YREV8qW+TUA96VTKWuHsR18hRSRWcERcBsZTfxqLLWmibyKfrCKxrgAnx
 LnDWCMGI6hYTjnTLghWEOatSs07aOr/uE2ZM1w3My716ENMNCA0ny9X8nEX4eXITGEYthAUzJrs
 ZI5QHLoJZU8sy0ZB/EZwfyhYl1eLoJ/6eU7TYHqEW8FzRTt1Oub9SXuRa5gDARKL9GC2xzisppT
 9HixdsOL1ohkjNVfycWw010YgKcI1Bgjk86SelkSstjb5/bZlLIiAy/D2VaL5Zet/+w/70j9wtD
 JhbQNniaY7Zqv+WOUzNXTBO8L4x1cdmrTMDyxc9fAnCQr++XZRCUOq6gNHlx5X31i+rWdQl4puS
 vuwu1ayOYXIZydsaQgQ==
X-Proofpoint-ORIG-GUID: -yXPBeOgbW96FOJ7mnOrCxJZ2FcwLXBi
X-Authority-Analysis: v=2.4 cv=dJkzC+Zb c=1 sm=1 tr=0 ts=6b2fa804 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8 a=ztsyMDypOSxuY5vU1csA:9
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA0NiBTYWx0ZWRfX17MfZU5aw7Fe
 T91dsFO0olQeC9yuaHinvUvUvPLTcaPiLmfNZeRAyU37r+j4ANifnLwg0EbRKc0exfV89FJtCNg
 gw4tMvAQLw7XRKM9AxupYN3/BVQknMo=
X-Proofpoint-GUID: -yXPBeOgbW96FOJ7mnOrCxJZ2FcwLXBi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 phishscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260046

Convert the ov2740 driver to use the CCI register access helpers.

This drops some error logging for individual register accesses because
the CCI register helpers already log errors themselves.

Signed-off-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
---
 drivers/media/i2c/Kconfig  |   2 +-
 drivers/media/i2c/ov2740.c | 350 +++++++++++--------------------------
 2 files changed, 107 insertions(+), 245 deletions(-)

diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
index 25fca08fcaab..4e7fb399cdd6 100644
--- a/drivers/media/i2c/Kconfig
+++ b/drivers/media/i2c/Kconfig
@@ -614,7 +614,7 @@ config VIDEO_OV2735
 config VIDEO_OV2740
 	tristate "OmniVision OV2740 sensor support"
 	depends on ACPI || COMPILE_TEST
-	select REGMAP_I2C
+	select V4L2_CCI_I2C
 	help
 	  This is a Video4Linux2 sensor driver for the OmniVision
 	  OV2740 camera.
diff --git a/drivers/media/i2c/ov2740.c b/drivers/media/i2c/ov2740.c
index 847928836cfe..68cca630c114 100644
--- a/drivers/media/i2c/ov2740.c
+++ b/drivers/media/i2c/ov2740.c
@@ -12,6 +12,7 @@
 #include <linux/regmap.h>
 #include <linux/regulator/consumer.h>
 #include <linux/unaligned.h>
+#include <media/v4l2-cci.h>
 #include <media/v4l2-ctrls.h>
 #include <media/v4l2-device.h>
 #include <media/v4l2-fwnode.h>
@@ -23,59 +24,62 @@
 #define OV2740_DATA_LANES		2
 #define OV2740_RGB_DEPTH		10
 
-#define OV2740_REG_CHIP_ID		0x300a
-#define OV2740_CHIP_ID			0x2740
+#define OV2740_REG_CHIP_ID		CCI_REG24(0x300a)
+#define OV2740_CHIP_ID			0x2740ULL
 
-#define OV2740_REG_MODE_SELECT		0x0100
+#define OV2740_REG_MODE_SELECT		CCI_REG8(0x0100)
 #define OV2740_MODE_STANDBY		0x00
 #define OV2740_MODE_STREAMING		0x01
 
+#define OV2740_REG_SOFTWARE_RST		CCI_REG8(0x0103)
+#define OV2740_SOFTWARE_RST		BIT(0)
+
 /* vertical-timings from sensor */
-#define OV2740_REG_VTS			0x380e
+#define OV2740_REG_VTS			CCI_REG16(0x380e)
 
 /* horizontal-timings from sensor */
-#define OV2740_REG_HTS			0x380c
+#define OV2740_REG_HTS			CCI_REG16(0x380c)
 
 /* Exposure controls from sensor */
-#define OV2740_REG_EXPOSURE		0x3500
+#define OV2740_REG_EXPOSURE		CCI_REG24(0x3500)
 #define OV2740_EXPOSURE_MIN		4
 #define OV2740_EXPOSURE_MAX_MARGIN	8
 #define OV2740_EXPOSURE_STEP		1
 
 /* Analog gain controls from sensor */
-#define OV2740_REG_ANALOG_GAIN		0x3508
+#define OV2740_REG_ANALOG_GAIN		CCI_REG16(0x3508)
 #define OV2740_ANAL_GAIN_MIN		128
 #define OV2740_ANAL_GAIN_MAX		1983
 #define OV2740_ANAL_GAIN_STEP		1
 
 /* Digital gain controls from sensor */
-#define OV2740_REG_MWB_R_GAIN		0x500a
-#define OV2740_REG_MWB_G_GAIN		0x500c
-#define OV2740_REG_MWB_B_GAIN		0x500e
+#define OV2740_REG_MWB_R_GAIN		CCI_REG16(0x500a)
+#define OV2740_REG_MWB_G_GAIN		CCI_REG16(0x500c)
+#define OV2740_REG_MWB_B_GAIN		CCI_REG16(0x500e)
 #define OV2740_DGTL_GAIN_MIN		1024
 #define OV2740_DGTL_GAIN_MAX		4095
 #define OV2740_DGTL_GAIN_STEP		1
 #define OV2740_DGTL_GAIN_DEFAULT	1024
 
 /* Test Pattern Control */
-#define OV2740_REG_TEST_PATTERN		0x5040
+#define OV2740_REG_TEST_PATTERN		CCI_REG8(0x5040)
 #define OV2740_TEST_PATTERN_ENABLE	BIT(7)
 #define OV2740_TEST_PATTERN_BAR_SHIFT	2
 
 /* Group Access */
-#define OV2740_REG_GROUP_ACCESS		0x3208
+#define OV2740_REG_GROUP_ACCESS		CCI_REG8(0x3208)
 #define OV2740_GROUP_HOLD_START		0x0
 #define OV2740_GROUP_HOLD_END		0x10
 #define OV2740_GROUP_HOLD_LAUNCH	0xa0
 
 /* ISP CTRL00 */
-#define OV2740_REG_ISP_CTRL00		0x5000
+#define OV2740_REG_ISP_CTRL00		CCI_REG8(0x5000)
 /* ISP CTRL01 */
-#define OV2740_REG_ISP_CTRL01		0x5001
+#define OV2740_REG_ISP_CTRL01		CCI_REG8(0x5001)
 /* Customer Addresses: 0x7010 - 0x710F */
 #define CUSTOMER_USE_OTP_SIZE		0x100
 /* OTP registers from sensor */
-#define OV2740_REG_OTP_CUSTOMER		0x7010
+#define OV2740_REG_OTP_CUSTOMER		0x7010 /* Not for CCI helper use */
 
 static const char * const ov2740_supply_name[] = {
 	"AVDD",
@@ -94,18 +98,10 @@ enum {
 	OV2740_LINK_FREQ_180MHZ_INDEX,
 };
 
-struct ov2740_reg {
-	u16 address;
-	u8 val;
-};
-
-struct ov2740_reg_list {
-	u32 num_of_regs;
-	const struct ov2740_reg *regs;
-};
-
-struct ov2740_link_freq_config {
-	const struct ov2740_reg_list reg_list;
+/* Use v4l2_ml_sensor_reg_seq as name for later conversion to v4l2-ml-sensor */
+struct v4l2_ml_sensor_reg_seq {
+	const struct reg_sequence *regs;
+	const int len;
 };
 
 struct ov2740_mode {
@@ -131,10 +127,10 @@ struct ov2740_mode {
 	u32 link_freq_index;
 
 	/* Sensor register settings for this resolution */
-	const struct ov2740_reg_list reg_list;
+	const struct v4l2_ml_sensor_reg_seq reg_list;
 };
 
-static const struct ov2740_reg mipi_data_rate_720mbps[] = {
+static const struct reg_sequence mipi_data_rate_720mbps[] = {
 	{0x0302, 0x4b},
 	{0x030d, 0x4b},
 	{0x030e, 0x02},
@@ -142,7 +138,7 @@ static const struct ov2740_reg mipi_data_rate_720mbps[] = {
 	{0x0312, 0x11},
 };
 
-static const struct ov2740_reg mipi_data_rate_360mbps[] = {
+static const struct reg_sequence mipi_data_rate_360mbps[] = {
 	{0x0302, 0x4b},
 	{0x0303, 0x01},
 	{0x030d, 0x4b},
@@ -152,7 +148,7 @@ static const struct ov2740_reg mipi_data_rate_360mbps[] = {
 	{0x4837, 0x2c},
 };
 
-static const struct ov2740_reg mode_1932x1092_regs_360mhz[] = {
+static const struct reg_sequence mode_1932x1092_regs_360mhz[] = {
 	{0x3000, 0x00},
 	{0x3018, 0x32},
 	{0x3031, 0x0a},
@@ -305,7 +301,7 @@ static const struct ov2740_reg mode_1932x1092_regs_360mhz[] = {
 	{0x3813, 0x01},
 };
 
-static const struct ov2740_reg mode_1932x1092_regs_180mhz[] = {
+static const struct reg_sequence mode_1932x1092_regs_180mhz[] = {
 	{0x3000, 0x00},
 	{0x3018, 0x32},	/* 0x32 for 2 lanes, 0x12 for 1 lane */
 	{0x3031, 0x0a},
@@ -471,18 +467,14 @@ static const s64 link_freq_menu_items[] = {
 	OV2740_LINK_FREQ_180MHZ,
 };
 
-static const struct ov2740_link_freq_config link_freq_configs[] = {
+static const struct v4l2_ml_sensor_reg_seq link_freq_configs[] = {
 	[OV2740_LINK_FREQ_360MHZ_INDEX] = {
-		.reg_list = {
-			.num_of_regs = ARRAY_SIZE(mipi_data_rate_720mbps),
-			.regs = mipi_data_rate_720mbps,
-		}
+		.regs = mipi_data_rate_720mbps,
+		.len = ARRAY_SIZE(mipi_data_rate_720mbps),
 	},
 	[OV2740_LINK_FREQ_180MHZ_INDEX] = {
-		.reg_list = {
-			.num_of_regs = ARRAY_SIZE(mipi_data_rate_360mbps),
-			.regs = mipi_data_rate_360mbps,
-		}
+		.regs = mipi_data_rate_360mbps,
+		.len = ARRAY_SIZE(mipi_data_rate_360mbps),
 	},
 };
 
@@ -495,8 +487,8 @@ static const struct ov2740_mode supported_modes_360mhz[] = {
 		.vts_def = 2186,
 		.vts_max = 32767,
 		.reg_list = {
-			.num_of_regs = ARRAY_SIZE(mode_1932x1092_regs_360mhz),
 			.regs = mode_1932x1092_regs_360mhz,
+			.len = ARRAY_SIZE(mode_1932x1092_regs_360mhz),
 		},
 		.link_freq_index = OV2740_LINK_FREQ_360MHZ_INDEX,
 	},
@@ -511,8 +503,8 @@ static const struct ov2740_mode supported_modes_180mhz[] = {
 		.vts_def = 1110,
 		.vts_max = 2047,
 		.reg_list = {
-			.num_of_regs = ARRAY_SIZE(mode_1932x1092_regs_180mhz),
 			.regs = mode_1932x1092_regs_180mhz,
+			.len = ARRAY_SIZE(mode_1932x1092_regs_180mhz),
 		},
 		.link_freq_index = OV2740_LINK_FREQ_180MHZ_INDEX,
 	},
@@ -520,6 +512,7 @@ static const struct ov2740_mode supported_modes_180mhz[] = {
 
 struct ov2740 {
 	struct device *dev;
+	struct regmap *regmap;
 
 	struct v4l2_subdev sd;
 	struct media_pad pad;
@@ -566,146 +559,65 @@ static u64 to_pixel_rate(u32 f_index)
 	return pixel_rate;
 }
 
-static int ov2740_read_reg(struct ov2740 *ov2740, u16 reg, u16 len, u32 *val)
-{
-	struct i2c_client *client = v4l2_get_subdevdata(&ov2740->sd);
-	struct i2c_msg msgs[2];
-	u8 addr_buf[2];
-	u8 data_buf[4] = {0};
-	int ret;
-
-	if (len > sizeof(data_buf))
-		return -EINVAL;
-
-	put_unaligned_be16(reg, addr_buf);
-	msgs[0].addr = client->addr;
-	msgs[0].flags = 0;
-	msgs[0].len = sizeof(addr_buf);
-	msgs[0].buf = addr_buf;
-	msgs[1].addr = client->addr;
-	msgs[1].flags = I2C_M_RD;
-	msgs[1].len = len;
-	msgs[1].buf = &data_buf[sizeof(data_buf) - len];
-
-	ret = i2c_transfer(client->adapter, msgs, ARRAY_SIZE(msgs));
-	if (ret != ARRAY_SIZE(msgs))
-		return ret < 0 ? ret : -EIO;
-
-	*val = get_unaligned_be32(data_buf);
-
-	return 0;
-}
-
-static int ov2740_write_reg(struct ov2740 *ov2740, u16 reg, u16 len, u32 val)
-{
-	struct i2c_client *client = v4l2_get_subdevdata(&ov2740->sd);
-	u8 buf[6];
-	int ret;
-
-	if (len > 4)
-		return -EINVAL;
-
-	put_unaligned_be16(reg, buf);
-	put_unaligned_be32(val << 8 * (4 - len), buf + 2);
-
-	ret = i2c_master_send(client, buf, len + 2);
-	if (ret != len + 2)
-		return ret < 0 ? ret : -EIO;
-
-	return 0;
-}
-
-static int ov2740_write_reg_list(struct ov2740 *ov2740,
-				 const struct ov2740_reg_list *r_list)
-{
-	unsigned int i;
-	int ret;
-
-	for (i = 0; i < r_list->num_of_regs; i++) {
-		ret = ov2740_write_reg(ov2740, r_list->regs[i].address, 1,
-				       r_list->regs[i].val);
-		if (ret) {
-			dev_err_ratelimited(ov2740->dev,
-					    "write reg 0x%4.4x return err = %d\n",
-					    r_list->regs[i].address, ret);
-			return ret;
-		}
-	}
-
-	return 0;
-}
-
 static int ov2740_identify_module(struct ov2740 *ov2740)
 {
 	int ret;
-	u32 val;
+	u64 val;
 
 	if (ov2740->identified)
 		return 0;
 
-	ret = ov2740_read_reg(ov2740, OV2740_REG_CHIP_ID, 3, &val);
+	ret = cci_read(ov2740->regmap, OV2740_REG_CHIP_ID, &val, NULL);
 	if (ret)
 		return ret;
 
 	if (val != OV2740_CHIP_ID) {
-		dev_err(ov2740->dev, "chip id mismatch: %x != %x\n",
+		dev_err(ov2740->dev, "chip id mismatch: %llx != %llx\n",
 			OV2740_CHIP_ID, val);
 		return -ENXIO;
 	}
 
-	dev_dbg(ov2740->dev, "chip id: 0x%x\n", val);
+	dev_dbg(ov2740->dev, "chip id: 0x%llx\n", val);
 
 	ov2740->identified = true;
 
 	return 0;
 }
 
-static int ov2740_update_digital_gain(struct ov2740 *ov2740, u32 d_gain)
+static int ov2740_update_digital_gain(struct regmap *regmap, u32 d_gain)
 {
-	int ret;
+	int ret = 0;
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_GROUP_ACCESS, 1,
-			       OV2740_GROUP_HOLD_START);
-	if (ret)
-		return ret;
+	cci_write(regmap, OV2740_REG_GROUP_ACCESS, OV2740_GROUP_HOLD_START,
+		  &ret);
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_MWB_R_GAIN, 2, d_gain);
-	if (ret)
-		return ret;
+	cci_write(regmap, OV2740_REG_MWB_R_GAIN, d_gain, &ret);
+	cci_write(regmap, OV2740_REG_MWB_G_GAIN, d_gain, &ret);
+	cci_write(regmap, OV2740_REG_MWB_B_GAIN, d_gain, &ret);
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_MWB_G_GAIN, 2, d_gain);
-	if (ret)
-		return ret;
+	cci_write(regmap, OV2740_REG_GROUP_ACCESS, OV2740_GROUP_HOLD_END, &ret);
+	cci_write(regmap, OV2740_REG_GROUP_ACCESS, OV2740_GROUP_HOLD_LAUNCH,
+		  &ret);
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_MWB_B_GAIN, 2, d_gain);
-	if (ret)
-		return ret;
-
-	ret = ov2740_write_reg(ov2740, OV2740_REG_GROUP_ACCESS, 1,
-			       OV2740_GROUP_HOLD_END);
-	if (ret)
-		return ret;
-
-	ret = ov2740_write_reg(ov2740, OV2740_REG_GROUP_ACCESS, 1,
-			       OV2740_GROUP_HOLD_LAUNCH);
 	return ret;
 }
 
-static int ov2740_test_pattern(struct ov2740 *ov2740, u32 pattern)
+static int ov2740_test_pattern(struct regmap *regmap, u32 pattern)
 {
 	if (pattern)
 		pattern = (pattern - 1) << OV2740_TEST_PATTERN_BAR_SHIFT |
 			  OV2740_TEST_PATTERN_ENABLE;
 
-	return ov2740_write_reg(ov2740, OV2740_REG_TEST_PATTERN, 1, pattern);
+	return cci_write(regmap, OV2740_REG_TEST_PATTERN, pattern, NULL);
 }
 
 static int ov2740_set_ctrl(struct v4l2_ctrl *ctrl)
 {
 	struct ov2740 *ov2740 = container_of(ctrl->handler,
 					     struct ov2740, ctrl_handler);
+	struct regmap *regmap = ov2740->regmap;
 	s64 exposure_max;
-	int ret;
+	int ret = 0;
 
 	/* Propagate change of current control to all related controls */
 	if (ctrl->id == V4L2_CID_VBLANK) {
@@ -724,27 +636,25 @@ static int ov2740_set_ctrl(struct v4l2_ctrl *ctrl)
 
 	switch (ctrl->id) {
 	case V4L2_CID_ANALOGUE_GAIN:
-		ret = ov2740_write_reg(ov2740, OV2740_REG_ANALOG_GAIN, 2,
-				       ctrl->val);
+		cci_write(regmap, OV2740_REG_ANALOG_GAIN, ctrl->val, &ret);
 		break;
 
 	case V4L2_CID_DIGITAL_GAIN:
-		ret = ov2740_update_digital_gain(ov2740, ctrl->val);
+		ret = ov2740_update_digital_gain(regmap, ctrl->val);
 		break;
 
 	case V4L2_CID_EXPOSURE:
-		/* 4 least significant bits of expsoure are fractional part */
-		ret = ov2740_write_reg(ov2740, OV2740_REG_EXPOSURE, 3,
-				       ctrl->val << 4);
+		/* 4 least significant bits of exposure are fractional part */
+		cci_write(regmap, OV2740_REG_EXPOSURE, ctrl->val << 4, &ret);
 		break;
 
 	case V4L2_CID_VBLANK:
-		ret = ov2740_write_reg(ov2740, OV2740_REG_VTS, 2,
-				       ov2740->cur_mode->height + ctrl->val);
+		cci_write(regmap, OV2740_REG_VTS,
+			  ov2740->cur_mode->height + ctrl->val, &ret);
 		break;
 
 	case V4L2_CID_TEST_PATTERN:
-		ret = ov2740_test_pattern(ov2740, ctrl->val);
+		ret = ov2740_test_pattern(regmap, ctrl->val);
 		break;
 
 	default:
@@ -849,10 +759,9 @@ static void ov2740_update_pad_format(const struct ov2740_mode *mode,
 static int ov2740_load_otp_data(struct nvm_data *nvm)
 {
 	struct device *dev = regmap_get_device(nvm->regmap);
-	struct ov2740 *ov2740 = to_ov2740(dev_get_drvdata(dev));
-	u32 isp_ctrl00 = 0;
-	u32 isp_ctrl01 = 0;
-	int ret;
+	u64 isp_ctrl00 = 0;
+	u64 isp_ctrl01 = 0;
+	int ret = 0;
 
 	if (nvm->nvm_buffer)
 		return 0;
@@ -861,40 +770,20 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 	if (!nvm->nvm_buffer)
 		return -ENOMEM;
 
-	ret = ov2740_read_reg(ov2740, OV2740_REG_ISP_CTRL00, 1, &isp_ctrl00);
-	if (ret) {
-		dev_err(dev, "failed to read ISP CTRL00\n");
-		goto err;
-	}
-
-	ret = ov2740_read_reg(ov2740, OV2740_REG_ISP_CTRL01, 1, &isp_ctrl01);
-	if (ret) {
-		dev_err(dev, "failed to read ISP CTRL01\n");
-		goto err;
-	}
-
-	/* Clear bit 5 of ISP CTRL00 */
-	ret = ov2740_write_reg(ov2740, OV2740_REG_ISP_CTRL00, 1,
-			       isp_ctrl00 & ~BIT(5));
-	if (ret) {
-		dev_err(dev, "failed to set ISP CTRL00\n");
-		goto err;
-	}
-
-	/* Clear bit 7 of ISP CTRL01 */
-	ret = ov2740_write_reg(ov2740, OV2740_REG_ISP_CTRL01, 1,
-			       isp_ctrl01 & ~BIT(7));
-	if (ret) {
-		dev_err(dev, "failed to set ISP CTRL01\n");
-		goto err;
-	}
-
-	ret = ov2740_write_reg(ov2740, OV2740_REG_MODE_SELECT, 1,
-			       OV2740_MODE_STREAMING);
-	if (ret) {
-		dev_err(dev, "failed to set streaming mode\n");
-		goto err;
-	}
+	/* Cache old ISP CTRL00 and CTRL01 values */
+	cci_read(nvm->regmap, OV2740_REG_ISP_CTRL00, &isp_ctrl00, &ret);
+	cci_read(nvm->regmap, OV2740_REG_ISP_CTRL01, &isp_ctrl01, &ret);
+	/* Clear bit 5 of ISP CTRL00 and cache old value */
+	cci_write(nvm->regmap, OV2740_REG_ISP_CTRL00, isp_ctrl00 & ~BIT(5),
+		  &ret);
+	/* Clear bit 7 of ISP CTRL01 and cache old value */
+	cci_write(nvm->regmap, OV2740_REG_ISP_CTRL01, isp_ctrl01 & ~BIT(7),
+		  &ret);
+	/* Reading OTP requires streaming, enable streaming */
+	cci_write(nvm->regmap, OV2740_REG_MODE_SELECT, OV2740_MODE_STREAMING,
+		  &ret);
+	if (ret)
+		goto out;
 
 	/*
 	 * Users are not allowed to access OTP-related registers and memory
@@ -906,39 +795,27 @@ static int ov2740_load_otp_data(struct nvm_data *nvm)
 			       nvm->nvm_buffer, CUSTOMER_USE_OTP_SIZE);
 	if (ret) {
 		dev_err(dev, "failed to read OTP data, ret %d\n", ret);
-		goto err;
+		goto out;
 	}
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_MODE_SELECT, 1,
-			       OV2740_MODE_STANDBY);
+	cci_write(nvm->regmap, OV2740_REG_MODE_SELECT, OV2740_MODE_STANDBY,
+		  &ret);
+	cci_write(nvm->regmap, OV2740_REG_ISP_CTRL01, isp_ctrl01, &ret);
+	cci_write(nvm->regmap, OV2740_REG_ISP_CTRL00, isp_ctrl00, &ret);
+
+out:
 	if (ret) {
-		dev_err(dev, "failed to set streaming mode\n");
-		goto err;
+		kfree(nvm->nvm_buffer);
+		nvm->nvm_buffer = NULL;
 	}
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_ISP_CTRL01, 1, isp_ctrl01);
-	if (ret) {
-		dev_err(dev, "failed to set ISP CTRL01\n");
-		goto err;
-	}
-
-	ret = ov2740_write_reg(ov2740, OV2740_REG_ISP_CTRL00, 1, isp_ctrl00);
-	if (ret) {
-		dev_err(dev, "failed to set ISP CTRL00\n");
-		goto err;
-	}
-
-	return 0;
-err:
-	kfree(nvm->nvm_buffer);
-	nvm->nvm_buffer = NULL;
-
 	return ret;
 }
 
 static int ov2740_start_streaming(struct ov2740 *ov2740)
 {
-	const struct ov2740_reg_list *reg_list;
+	const struct v4l2_ml_sensor_reg_seq *seq;
+	struct regmap *regmap = ov2740->regmap;
 	int link_freq_index;
 	int ret;
 
@@ -950,24 +827,22 @@ static int ov2740_start_streaming(struct ov2740 *ov2740)
 		ov2740_load_otp_data(ov2740->nvm);
 
 	/* Reset the sensor */
-	ret = ov2740_write_reg(ov2740, 0x0103, 1, 0x01);
-	if (ret) {
-		dev_err(ov2740->dev, "failed to reset\n");
+	cci_write(regmap, OV2740_REG_SOFTWARE_RST, OV2740_SOFTWARE_RST, &ret);
+	if (ret)
 		return ret;
-	}
 
 	usleep_range(10000, 15000);
 
 	link_freq_index = ov2740->cur_mode->link_freq_index;
-	reg_list = &link_freq_configs[link_freq_index].reg_list;
-	ret = ov2740_write_reg_list(ov2740, reg_list);
+	seq = &link_freq_configs[link_freq_index];
+	ret = regmap_multi_reg_write(regmap, seq->regs, seq->len);
 	if (ret) {
 		dev_err(ov2740->dev, "failed to set plls\n");
 		return ret;
 	}
 
-	reg_list = &ov2740->cur_mode->reg_list;
-	ret = ov2740_write_reg_list(ov2740, reg_list);
+	seq = &ov2740->cur_mode->reg_list;
+	ret = regmap_multi_reg_write(regmap, seq->regs, seq->len);
 	if (ret) {
 		dev_err(ov2740->dev, "failed to set mode\n");
 		return ret;
@@ -977,19 +852,14 @@ static int ov2740_start_streaming(struct ov2740 *ov2740)
 	if (ret)
 		return ret;
 
-	ret = ov2740_write_reg(ov2740, OV2740_REG_MODE_SELECT, 1,
-			       OV2740_MODE_STREAMING);
-	if (ret)
-		dev_err(ov2740->dev, "failed to start streaming\n");
-
-	return ret;
+	return cci_write(regmap, OV2740_REG_MODE_SELECT, OV2740_MODE_STREAMING,
+			 NULL);
 }
 
 static void ov2740_stop_streaming(struct ov2740 *ov2740)
 {
-	if (ov2740_write_reg(ov2740, OV2740_REG_MODE_SELECT, 1,
-			     OV2740_MODE_STANDBY))
-		dev_err(ov2740->dev, "failed to stop streaming\n");
+	cci_write(ov2740->regmap, OV2740_REG_MODE_SELECT, OV2740_MODE_STANDBY,
+		  NULL);
 }
 
 static int ov2740_set_stream(struct v4l2_subdev *sd, int enable)
@@ -1242,17 +1112,9 @@ static int ov2740_nvmem_read(void *priv, unsigned int off, void *val,
 	return ret;
 }
 
-static const struct regmap_config regmap_config = {
-	.val_bits = 8,
-	.reg_bits = 16,
-	.disable_locking = true,
-};
-
-static int ov2740_register_nvmem(struct i2c_client *client,
-				 struct ov2740 *ov2740)
+static int ov2740_register_nvmem(struct ov2740 *ov2740)
 {
 	struct nvm_data *nvm;
-	struct regmap *regmap;
 	struct device *dev = ov2740->dev;
 	struct nvmem_config nvmem_config = {
 		.name = dev_name(dev),
@@ -1272,11 +1134,7 @@ static int ov2740_register_nvmem(struct i2c_client *client,
 	if (!nvm)
 		return -ENOMEM;
 
-	regmap = devm_regmap_init_i2c(client, &regmap_config);
-	if (IS_ERR(regmap))
-		return PTR_ERR(regmap);
-
-	nvm->regmap = regmap;
+	nvm->regmap = ov2740->regmap;
 	nvmem_config.priv = nvm;
 
 	nvm->nvmem = devm_nvmem_register(dev, &nvmem_config);
@@ -1347,6 +1205,10 @@ static int ov2740_probe(struct i2c_client *client)
 	if (ret)
 		return ret;
 
+	ov2740->regmap = devm_cci_regmap_init_i2c(client, 16);
+	if (IS_ERR(ov2740->regmap))
+		return PTR_ERR(ov2740->regmap);
+
 	ov2740->reset_gpio = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
 	if (IS_ERR(ov2740->reset_gpio)) {
 		return dev_err_probe(dev, PTR_ERR(ov2740->reset_gpio),
@@ -1434,7 +1296,7 @@ static int ov2740_probe(struct i2c_client *client)
 		goto probe_error_v4l2_subdev_cleanup;
 	}
 
-	ret = ov2740_register_nvmem(client, ov2740);
+	ret = ov2740_register_nvmem(ov2740);
 	if (ret)
 		dev_warn(ov2740->dev, "register nvmem failed, ret %d\n", ret);
 
-- 
2.56.1

