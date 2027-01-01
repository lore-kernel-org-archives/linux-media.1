Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798765656;
	b=x8WL2n31mb1weQ0UDoDsBPtpBmFBr4IjGoffwuiJo7TM4uPJRuE0lVOPQaPO2s0t6I7Z
	 PZnOPrlmqJ6ywlKZuPuIoW2Y3QeJfgK7ZA4nx0iEqDBTjlPiGUq6nkg2VpirLuY+jUzfD
	 kgicMJcddADP7pd79OMEFRwgzjtKGqbzjq+LHasfuMkLi+FQBKvSssmHoYunwtkvaWt72
	 Fes1AGAHLw06ZUtcEq7UoPDGE49T34QZ67JfO7AyLINMOcsJd5PY96bscsToh5a56merQ
	 nhGKKF1KppWNyuOjnptO6k+aMM9kTjrHeeQnxEHLRasDIx4KJIHi8Yz4v1cFYo/5DMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798765656;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fCNQ4s6Uc9kB3C5V746EC+pxDFvIi9WINrB/B33MalA=;
	b=vj6GrlfmMfQLqYF5JcKghrisSGUfh3cCrWSn9WvejgWS/SWxg72+yg8DM1A9GRrrGFZu
	 41LjgwQlSXTDsEAou299wDIGQ//JL70boLF2/dQvwSquAnQ8XLONGxdZke7HTbXDa1FZ1
	 rVA1ZWHKVDXbV2PyDIZ3ddcexRSMn7kSSs2sGONuHvZEQYgc74iyq89OcWM/KoHKw9KxV
	 2sZe0DJvWZ4T1Zm1WW1v2xcIAXPGMrzdjblGJRiPHzmwvDYHvvFt0u36wS8Hg2wVAFFww
	 OISFNYSslsKQJt5Ubp1C47flIoEUNaRPgHBXOJPhpSAbRJ7+uF8JMjm8De0d+m8cvuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDcK7DYB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnhTEATY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD57606A683
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 01:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD57606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JDcK7DYB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FnhTEATY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVNIRCN2522543
	for <linux-media@vger.kernel.org>; Fri, 1 Jan 2027 01:07:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=fCNQ4s6Uc9kB3C5V746EC+
	pxDFvIi9WINrB/B33MalA=; b=JDcK7DYBY9ZigYCHizY+ZonPbB7AkjyQji16a9
	9pOGJ+ESiN9xaOresvMndH5DZyxCL4Ymh12PiTAPoCz6As5JW6WqJqrcSgiOgozF
	YS5P0FRE4ByrTY+0Poul4BaVyKVsDqGsrLvE8wvxN8BHOBsE4Wk+OqjiJpqJBnYs
	StCKDB5H4fFvx3ad4wB84kVg1oDECedJYEbx8mNeyCyPmZxohTI8J2ZwzYnt26b6
	Ng38S2XHzr/i84T98k8e5u0XMsFIbVCsAfpsQBc7ozg0x61cyRMEGg6hV0SQ/7Ke
	HIuMvP31rNjMm6v6AzzGCCtsC/8wfDWZf5+u74QQw1xh+oww==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwpkf1f8u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 01:07:33 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-949b0d322fbso1211192185a.3
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 17:07:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798765653; x=1799370453; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fCNQ4s6Uc9kB3C5V746EC+pxDFvIi9WINrB/B33MalA=;
        b=FnhTEATY2WiNuGScbWVXjqLEkb/eBZTP4DJKvB0KsJEbstzkqjmc3WBq6jklg89x4T
         ruQIbHG+mxTJlxb182jAUERWj1ovFPOlXOjDSIzyD2F4vMaCqGCWTo53zFRdvBASdtcI
         938gneHRr4PPHip59OQzHDZeAU1PQtyWyFxD9u9rpcAuBah0ckqpWafCThbBo3bkjmOa
         CsNc37vCz/VjKQF/1Z2eKXpvQcSRoTbXBv8tWB8GDdCNd+kh4pGjS1zUJCjLM/MUOYZC
         JeqZ0apCBy6bef0nD2Z759z/y8M/tuBd/Qb7Cot6OlDcm3fWBN/WyFWKXrdrPN89NteN
         hZsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798765653; x=1799370453;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fCNQ4s6Uc9kB3C5V746EC+pxDFvIi9WINrB/B33MalA=;
        b=E6j7Yy4dG80g900qfHP1ZEI7DXjiyz6yDmmkPtidngozj/GVa1hA7dM26umJJlFs3R
         ZvSVU78HnJpYO+5a/n73q25whW69OQ1yBbZCK7og0S/7e3lMqtCKYh9xecX+k567KO2u
         nVkVRHgMxpNlB2+xb8l6WqtmMv9I5TO468pttiLXRfqfAqByRuZ8QMzU4oV58qnjwdNP
         A4MFnBZ7OpePWFcnhUSx45uF24qC6HH8wAk+Skw/he3Iu3tatAl4TK7AfbPSjHs1yxGG
         6GcVWSkk+TNZixIUjFpP8lEp8167dO41YiDV2cvte0xU4GteHmppCcB+Xqiu6D0HqVQ+
         hB9w==
X-Forwarded-Encrypted: i=1; AL+hErFFbAEuh9ds/V/WE55/UVpGk/O61xG2lOrmm7PDOE0GQVccK+nKbOaJYv3iwmDQm8H/oMaj+CDhA0E0uA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHba3pF38qzZhlDdNx2TqCsyIqRVb2nhmCXmjjM5hLffAmdh7U5
	UeDa6T92H1jeyCV5Oj0k9BrEg6+eZA1YRDT7+HzSEdtEuoSH4wi0DVUUWnxS2IhHPl5Nop4L7Gz
	ek9HeRPh65YWAGYQAKfGR0GJbRhgjuNmlZJoiiqmDJ82PFBkaWPAqEFItqZPN3JEE8w==
X-Gm-Gg: AZFdTZck8rlzZQXMvBbPA3gWe8gamXLwlFKZ0pCM4ylC3AXSHcChclpHQUCfKEQwIGt
	uv3HCpHEJ+9+sLZQReREkjSCgExmw0UdiLE+Zb5H8lUFoIl+OvVqglJxjOYSw5VMct+MFAmqge8
	DNcZBDpCrC9TvVmdsme93j36Gb3tIVpZpffPIbKjNcYQW0i5+I0Rg7hLRnvhSzZsNlaO1XFnIeb
	3ISlowPqal2W9U2hZWNSuQpboRvFEVUWqGIOoc2AsIbmcfkCpwDv5CEuuDN3IPkBqvgkRPiyl9X
	cxPfNikg8Lm5B1n1kovvPw7DmNJKfaT8mdrhwGO+fZk941QMg1aP8TLbgHLfnNawbOB7uJa7iLx
	+SEquNq2M7xNRywPsqOVKeLhcRm5K1mjcgJoUfN7u+XJdA3lwIrXgdQYhYfWPKtdZLpfDlYgaw6
	BwQ/GRSkHw0qLtqzaELZ2vLtblEw66j2FYY1IrRICffzS2vMFSqS3HUZneapqt8nvTyW6C7WmQ
X-Received: by 2002:a05:620a:2903:b0:954:c91f:cf84 with SMTP id af79cd13be357-9562784237emr5526687885a.12.1798765652987;
        Thu, 31 Dec 2026 17:07:32 -0800 (PST)
X-Received: by 2002:a05:620a:2903:b0:954:c91f:cf84 with SMTP id af79cd13be357-9562784237emr5526683385a.12.1798765652318;
        Thu, 31 Dec 2026 17:07:32 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5d8c376f4sm4026931e87.28.2026.12.31.17.07.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:07:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 01 Jan 2027 03:07:16 +0200
Subject: [PATCH] media: qcom: camss: add test pattern generators of QCM2290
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
Message-Id: <20270101-camss-tpg-1-0-v1-1-e953ae1c9fcb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAET8NmsC/yXMTQ5AMBBA4avIrE2iDYKriEXVlJH4SQeRiLsrl
 t/ivQuEPJNAFV3g6WDhZQ5QcQR2MHNPyF0w6ETnSusUrZlEcFt7VJig7VxZtK6gjHIIzerJ8fn
 96ua37O1IdnsncN8P+YqK9HEAAAA=
X-Change-ID: 20261224-camss-tpg-1-0-cdf98bf8e5e6
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=11597;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lCXnQNB2sf9Z2cIclWuL0KgCvKUz5pNumbxU0PkZjro=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bZH1fdgNKGafl9t4/wn7rUdkzAzU8mddHrj7WNT4/1L
 HggOCWsk9GIhYGRi0FWTJHFp6Blasym5LAPO6bWwwxiZQKZwsDFKQATmeTK/j3N6sUBw4ZjiiJH
 Hmx6M23Jtz9iVgZ7Of7/+7kl444qV2Bb7dGGBbdWBMxv3c5vb1uzW5z7iVj8RM46R0Olah794FC
 3qp43AtxaFv7qnppV+gfYyoPlRUN0tmVI3fh0M3KFkcRJ5T7mUzpxfxOVBLqPn92oIDuhrU3HZ8
 XheGfBrDeuVrJhHAJf7jHq2kx6EcUVW125r/D4wlehgkafv0859uL4ldmONx89jXdijTjqljo1P
 y90+3u2/ikGD6un/p7lqFDhynVXeInc92ymfs5nt8U38tqE6W/SEWdeLfNOZNbJhMoNzn2CUqXb
 diw/d1qN3Z5TMy3QKDjm/uWvETUfUgqu/dHI5z/+iw8A
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: kcm94pkT7biWPuT3jlW7SH3Qareso2MQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjcwMTAxMDAwNCBTYWx0ZWRfX03PzlQDyEOKl
 A+OG4SdR2gw8arIHj90zGrIprXVgG1beXvKPdSk3Y4CbAvn53kw7eTIn1EW5FRJa85LegznEr/u
 hkZJofbtHJg4ASh/WYyQPd627r1k7gLtZJbGiUTvjUoqfIt2S77x7xW8DYyXUx72simvCneke/3
 bm4dmtqdrmQrQdZIMfKYLJ7T+7GTjlvIVL2vsGUHlwyX+niiCceaJi5pJFtwa4bKtxt1/VW4jrR
 h2SwEC5WzOvXZLTO6c1be0I2BLFQW0zkuhLVGN6RJ4R0bLjlztDYpR9Q7lB42u31mFCX4nhcQ0h
 exeppxdA2ufkaWLMqzz5senK/5f9moXbkvyo3RX8R5gp+OGIXi4C2KC5voi44ARsAofCb4cswMB
 v4O3ET/ZsQ02u2JW5Dsu5bxTc7KSZgs4aPKHHvok9qrYsJ7HIqxLVuge0XYrn3drQS79wxaJsmS
 DZPL8NEnz0YsTzc/RxA==
X-Authority-Analysis: v=2.4 cv=Nc5zRGD4 c=1 sm=1 tr=0 ts=6b36fc55 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=YY_-XKmoFe4A:10 a=s4-Qcg_JpJYA:10 a=6gVrcd9FczAA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=NxD80E8Q017t-G6BUU8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=NWVoK91CQySWRX1oVYDe:22
X-Proofpoint-GUID: kcm94pkT7biWPuT3jlW7SH3Qareso2MQ
X-Proofpoint-Spam-Info: AW1haW4tMjcwMTAxMDAwNCBTYWx0ZWRfX57Ut+FLtYC9X
 fA/HxQaBdVurSHjDZTyKBVLPYCsJbyneqT0b1wIJD1fsz2TJntW/5V+MCaDOHaGgJJex/IFH/Hd
 3s1SxjlwKxm1yT6hLhLaorqEYpvfTrc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_07,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 adultscore=0 priorityscore=1501
 spamscore=0 phishscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2701010004

The CSID of QCM2290 has no test pattern generator, unlike the earlier
generations. The platform has two standalone generators instead. The
device tree already describes their resources, the registers and the
clocks, but nothing drives them, so the capture path can not be tested
without a camera sensor.

The kernel already supports newer versions of the block, but doesn't
support the older version (v1.0) used on QCM2290. Each generator replaces
the CSIPHY with the same index as an input of the CSIDs, which is
controlled by a mux in the "top" region.

The register layout and the start and stop sequences are based on the
top_tpg driver of the Qualcomm camera driver, cam_top_tpg_ver1.c and
cam_top_tpg101.h.

Add support for this version and use it on QCM2290. Shikra, whose CAMSS
uses the QCM2290 compatible as a fallback and has the same generators,
gets them too. Use a single lane: with all four the data of wide frames
arrives faster than the VFE can accept it, and the capture stops with an
input data violation.

Name the new file after the hardware version: the existing
camss-tpg-gen1.c drives versions 2.x.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/Makefile        |   1 +
 drivers/media/platform/qcom/camss/camss-tpg-1-0.c | 212 ++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss-tpg.h     |   1 +
 drivers/media/platform/qcom/camss/camss.c         |  33 ++++
 drivers/media/platform/qcom/camss/camss.h         |   1 +
 5 files changed, 248 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/Makefile b/drivers/media/platform/qcom/camss/Makefile
index 42a14e8fe1b7..5edc23247b33 100644
--- a/drivers/media/platform/qcom/camss/Makefile
+++ b/drivers/media/platform/qcom/camss/Makefile
@@ -18,6 +18,7 @@ qcom-camss-objs += \
 		camss-ispif.o \
 		camss-tpg.o \
 		camss-tpg-gen1.o \
+		camss-tpg-1-0.o \
 		camss-vfe.o \
 		camss-vfe-4-1.o \
 		camss-vfe-4-7.o \
diff --git a/drivers/media/platform/qcom/camss/camss-tpg-1-0.c b/drivers/media/platform/qcom/camss/camss-tpg-1-0.c
new file mode 100644
index 000000000000..f4cf2179353d
--- /dev/null
+++ b/drivers/media/platform/qcom/camss/camss-tpg-1-0.c
@@ -0,0 +1,212 @@
+// SPDX-License-Identifier: GPL-2.0
+/*
+ * Qualcomm MSM Camera Subsystem - TPG (Test Pattern Generator) 1.0 Module
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+#include <linux/bitfield.h>
+#include <linux/io.h>
+#include <linux/kernel.h>
+#include <linux/spinlock.h>
+
+#include "camss-tpg.h"
+#include "camss.h"
+
+#define TPG_HW_VERSION		0x00
+# define HW_VERSION_STEPPING		GENMASK(15, 0)
+# define HW_VERSION_REVISION		GENMASK(27, 16)
+# define HW_VERSION_GENERATION		GENMASK(31, 28)
+
+#define TPG_CTRL		0x60
+# define TPG_CTRL_TEST_EN		BIT(0)
+# define TPG_CTRL_FS_PKT_EN		BIT(1)
+# define TPG_CTRL_FE_PKT_EN		BIT(2)
+# define TPG_CTRL_NUM_ACTIVE_LANES	GENMASK(5, 4)
+
+#define TPG_VC_CFG0		0x64
+
+#define TPG_VC_CFG1		0x68
+# define TPG_VC_CFG1_H_BLANKING_COUNT	GENMASK(11, 0)
+# define TPG_VC_CFG1_V_BLANKING_COUNT	GENMASK(23, 12)
+
+#define TPG_LFSR_SEED		0x6c
+
+#define TPG_DT_0_CFG_0		0x70
+# define TPG_DT_CFG_0_FRAME_HEIGHT	GENMASK(15, 0)
+# define TPG_DT_CFG_0_FRAME_WIDTH	GENMASK(31, 16)
+
+#define TPG_DT_0_CFG_1		0x80
+# define TPG_DT_CFG_1_DATA_TYPE		GENMASK(5, 0)
+
+#define TPG_DT_0_CFG_2		0x90
+# define TPG_DT_CFG_2_PAYLOAD_MODE	GENMASK(3, 0)
+# define TPG_DT_CFG_2_USER_PAYLOAD	GENMASK(15, 4)
+# define TPG_DT_CFG_2_ENCODE_FORMAT	GENMASK(19, 16)
+
+#define TPG_COLOR_BAR_CFG	0xa0
+
+#define TPG_COMMON_GEN_CFG	0xa4
+# define TPG_COMMON_GEN_CFG_PIX_PATTERN	GENMASK(2, 0)
+# define PIX_PATTERN_RGGB		0
+# define PIX_PATTERN_GRBG		1
+# define PIX_PATTERN_BGGR		2
+# define PIX_PATTERN_GBRG		3
+
+#define TPG_VBI_CFG		0xa8
+
+/* Feeds the CSID inputs from the TPG instead of the CSIPHY, in the "top" region */
+#define CAMSS_TOP_TPG_MUX_SEL	0x1c
+
+#define TPG_H_BLANKING_DEFAULT		500
+#define TPG_V_BLANKING_DEFAULT		600
+#define TPG_VBI_DEFAULT			0xafff
+#define TPG_LFSR_SEED_DEFAULT		0x12345678
+#define TPG_USER_PAYLOAD_DEFAULT	0xbe
+
+/* The other payload modes generate no data in this version */
+static const char * const testgen_payload_modes[] = {
+	[TPG_PAYLOAD_MODE_DISABLED]		= "Disabled",
+	[TPG_PAYLOAD_MODE_INCREMENTING]		= "Incrementing",
+	[TPG_PAYLOAD_MODE_RANDOM]		= "Pseudo-random Data",
+	[TPG_PAYLOAD_MODE_USER_SPECIFIED]	= "User Specified",
+	[TPG_PAYLOAD_MODE_COLOR_BARS]		= "Color bars",
+};
+
+static u32 tpg_pix_pattern(u32 code)
+{
+	switch (code) {
+	case MEDIA_BUS_FMT_SGRBG8_1X8:
+	case MEDIA_BUS_FMT_SGRBG10_1X10:
+	case MEDIA_BUS_FMT_SGRBG12_1X12:
+		return PIX_PATTERN_GRBG;
+	case MEDIA_BUS_FMT_SBGGR8_1X8:
+	case MEDIA_BUS_FMT_SBGGR10_1X10:
+	case MEDIA_BUS_FMT_SBGGR12_1X12:
+		return PIX_PATTERN_BGGR;
+	case MEDIA_BUS_FMT_SGBRG8_1X8:
+	case MEDIA_BUS_FMT_SGBRG10_1X10:
+	case MEDIA_BUS_FMT_SGBRG12_1X12:
+		return PIX_PATTERN_GBRG;
+	default:
+		return PIX_PATTERN_RGGB;
+	}
+}
+
+static void tpg_set_mux(struct tpg_device *tpg, bool enable)
+{
+	struct camss *camss = tpg->camss;
+	u32 val;
+
+	guard(spinlock)(&camss->top_lock);
+
+	val = readl(camss->top_base + CAMSS_TOP_TPG_MUX_SEL);
+	if (enable)
+		val |= BIT(tpg->id);
+	else
+		val &= ~BIT(tpg->id);
+	writel(val, camss->top_base + CAMSS_TOP_TPG_MUX_SEL);
+}
+
+static int tpg_stream_on(struct tpg_device *tpg)
+{
+	const struct tpg_format_info *format;
+	u8 payload_mode;
+	u32 val;
+
+	format = tpg_get_fmt_entry(tpg->res->formats->formats,
+				   tpg->res->formats->nformats,
+				   tpg->fmt.code);
+	if (IS_ERR(format))
+		return PTR_ERR(format);
+
+	payload_mode = tpg->testgen.mode > TPG_PAYLOAD_MODE_DISABLED ?
+		       tpg->testgen.mode - 1 : 0;
+
+	writel(TPG_LFSR_SEED_DEFAULT, tpg->base + TPG_LFSR_SEED);
+
+	/* One data type, virtual channel 0, no limit on the number of frames */
+	writel(0, tpg->base + TPG_VC_CFG0);
+
+	val = FIELD_PREP(TPG_VC_CFG1_H_BLANKING_COUNT, TPG_H_BLANKING_DEFAULT) |
+	      FIELD_PREP(TPG_VC_CFG1_V_BLANKING_COUNT, TPG_V_BLANKING_DEFAULT);
+	writel(val, tpg->base + TPG_VC_CFG1);
+	writel(TPG_VBI_DEFAULT, tpg->base + TPG_VBI_CFG);
+
+	val = FIELD_PREP(TPG_DT_CFG_0_FRAME_HEIGHT, tpg->fmt.height) |
+	      FIELD_PREP(TPG_DT_CFG_0_FRAME_WIDTH, tpg->fmt.width);
+	writel(val, tpg->base + TPG_DT_0_CFG_0);
+
+	val = FIELD_PREP(TPG_DT_CFG_1_DATA_TYPE, format->data_type);
+	writel(val, tpg->base + TPG_DT_0_CFG_1);
+
+	val = FIELD_PREP(TPG_DT_CFG_2_PAYLOAD_MODE, payload_mode) |
+	      FIELD_PREP(TPG_DT_CFG_2_USER_PAYLOAD, TPG_USER_PAYLOAD_DEFAULT) |
+	      FIELD_PREP(TPG_DT_CFG_2_ENCODE_FORMAT, format->encode_format);
+	writel(val, tpg->base + TPG_DT_0_CFG_2);
+
+	writel(0, tpg->base + TPG_COLOR_BAR_CFG);
+
+	val = FIELD_PREP(TPG_COMMON_GEN_CFG_PIX_PATTERN, tpg_pix_pattern(tpg->fmt.code));
+	writel(val, tpg->base + TPG_COMMON_GEN_CFG);
+
+	tpg_set_mux(tpg, true);
+
+	val = TPG_CTRL_TEST_EN | TPG_CTRL_FS_PKT_EN | TPG_CTRL_FE_PKT_EN |
+	      FIELD_PREP(TPG_CTRL_NUM_ACTIVE_LANES, tpg->res->lane_cnt - 1);
+	writel(val, tpg->base + TPG_CTRL);
+
+	return 0;
+}
+
+static int tpg_reset(struct tpg_device *tpg)
+{
+	writel(0, tpg->base + TPG_CTRL);
+
+	return 0;
+}
+
+static int tpg_configure_stream(struct tpg_device *tpg, u8 enable)
+{
+	if (enable)
+		return tpg_stream_on(tpg);
+
+	tpg_reset(tpg);
+	tpg_set_mux(tpg, false);
+
+	return 0;
+}
+
+static int tpg_configure_testgen_pattern(struct tpg_device *tpg, s32 val)
+{
+	if (val >= 0 && val <= TPG_PAYLOAD_MODE_COLOR_BARS)
+		tpg->testgen.mode = val;
+
+	return 0;
+}
+
+static u32 tpg_hw_version(struct tpg_device *tpg)
+{
+	u32 hw_version = readl(tpg->base + TPG_HW_VERSION);
+
+	tpg->hw_version = hw_version;
+	dev_dbg(tpg->camss->dev, "tpg HW Version = %u.%u.%u\n",
+		(u32)FIELD_GET(HW_VERSION_GENERATION, hw_version),
+		(u32)FIELD_GET(HW_VERSION_REVISION, hw_version),
+		(u32)FIELD_GET(HW_VERSION_STEPPING, hw_version));
+
+	return hw_version;
+}
+
+static void tpg_subdev_init(struct tpg_device *tpg)
+{
+	tpg->testgen.modes = testgen_payload_modes;
+	tpg->testgen.nmodes = TPG_PAYLOAD_MODE_COLOR_BARS;
+}
+
+const struct tpg_hw_ops tpg_ops_1_0 = {
+	.configure_stream = tpg_configure_stream,
+	.configure_testgen_pattern = tpg_configure_testgen_pattern,
+	.hw_version = tpg_hw_version,
+	.reset = tpg_reset,
+	.subdev_init = tpg_subdev_init,
+};
diff --git a/drivers/media/platform/qcom/camss/camss-tpg.h b/drivers/media/platform/qcom/camss/camss-tpg.h
index 7fb35a97dd06..3bc31cd691cf 100644
--- a/drivers/media/platform/qcom/camss/camss-tpg.h
+++ b/drivers/media/platform/qcom/camss/camss-tpg.h
@@ -114,5 +114,6 @@ void msm_tpg_unregister_entity(struct tpg_device *tpg);
 extern const struct tpg_formats tpg_formats_gen1;
 
 extern const struct tpg_hw_ops tpg_ops_gen1;
+extern const struct tpg_hw_ops tpg_ops_1_0;
 
 #endif /* QC_MSM_CAMSS_TPG_H */
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 189f4bada15a..1dd8ee929527 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -951,6 +951,36 @@ static const struct camss_subdev_resources csiphy_res_2290[] = {
 	}
 };
 
+static const struct camss_subdev_resources tpg_res_2290[] = {
+	/* TPG0 */
+	{
+		.regulators = {},
+		.clock = { "vfe0_cphy_rx", "csiphy0" },
+		.clock_rate = { { 0 },
+				{ 240000000 } },
+		.reg = { "csitpg0" },
+		.tpg = {
+			.lane_cnt = 1,
+			.formats = &tpg_formats_gen1,
+			.hw_ops = &tpg_ops_1_0
+		}
+	},
+
+	/* TPG1 */
+	{
+		.regulators = {},
+		.clock = { "vfe1_cphy_rx", "csiphy1" },
+		.clock_rate = { { 0 },
+				{ 240000000 } },
+		.reg = { "csitpg1" },
+		.tpg = {
+			.lane_cnt = 1,
+			.formats = &tpg_formats_gen1,
+			.hw_ops = &tpg_ops_1_0
+		}
+	},
+};
+
 static const struct camss_subdev_resources csid_res_2290[] = {
 	/* CSID0 */
 	{
@@ -6023,6 +6053,7 @@ static int camss_probe(struct platform_device *pdev)
 	camss->res = of_device_get_match_data(dev);
 
 	atomic_set(&camss->ref_count, 0);
+	spin_lock_init(&camss->top_lock);
 	camss->dev = dev;
 	platform_set_drvdata(pdev, camss);
 
@@ -6255,11 +6286,13 @@ static const struct camss_resources qcm2290_resources = {
 	.version = CAMSS_2290,
 	.pm_clks = { "top_ahb", "ahb", "axi" },
 	.csiphy_res = csiphy_res_2290,
+	.tpg_res = tpg_res_2290,
 	.csid_res = csid_res_2290,
 	.vfe_res = vfe_res_2290,
 	.icc_res = icc_res_2290,
 	.icc_path_num = ARRAY_SIZE(icc_res_2290),
 	.csiphy_num = ARRAY_SIZE(csiphy_res_2290),
+	.tpg_num = ARRAY_SIZE(tpg_res_2290),
 	.csid_num = ARRAY_SIZE(csid_res_2290),
 	.vfe_num = ARRAY_SIZE(vfe_res_2290),
 };
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe..b748bd3c01ae 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -137,6 +137,7 @@ struct camss {
 	struct vfe_device *vfe;
 	void __iomem *csid_wrapper_base;
 	void __iomem *top_base;
+	spinlock_t top_lock; /* protects the registers at top_base */
 	atomic_t ref_count;
 	int genpd_num;
 	struct device *genpd;

---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261224-camss-tpg-1-0-cdf98bf8e5e6

Best regards,
--  
With best wishes
Dmitry

