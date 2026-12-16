Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797457372;
	b=WAFq6D4jFg+S5BGRlk2BV32WbvLfbC6G4F78UbW7KA0AUZFu1DqRxPpJ1T7R3hUVxJku
	 E6SbjejvAr3XGlaIK4zMLfHtKnOILnw7lXppEh0rUuBvraE2BUsyn3YzG64jVDV6gQsIu
	 NIpNu6nT+2cVeXpTORKNzd6X/sHLeni5MJjNPUMBcF3GXUJctzgGlokpVraZszaa0K+Tm
	 DlDl7vJu9xyTqsrnj07g+Geg+SVO6syug9BjSiKzF3ZZ1UITpC77I1/5ReQefVG+jL536
	 Km0lxHVB1hameEwe0Iea99eYNkL4I6Mldgjl+n+aOu8uHewu+P7gv8uvO04v/WEDFqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797457372;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6lXGkCiI55ZFtQ8yHzW+RtdcD3aB7P+zBU0CKxNAdeg=;
	b=DVKBLfM/2n1hpYyZdSxbfiIXrVxDsTxzen8+FW3R4ziGmLgE7d3We2EJjrniIciwLDsR
	 XRFgtsdKhqibvVLlerCKyEvhhXyanltwgGRDxCFkafASnw3h5R7YC24oOI8UpqfYoG84e
	 d0j/4mSp/yUhDHaCGQk+lPos1cajauPIRbw3FUOpiV91OG3wL8OFuFywQOqUahHeKAD6f
	 UMINTdWe/aIdkxWgWS9wcqzMJluGGMNxpHaqdalwto1SeP/3cpOi8kBqKV5FMlKNHXYx/
	 QFM83zZsJ+k8/4gkWEljYAaJs198tyf0nph1FSm/GNtRcW8eL9kEUk89TTGy1ZyMhjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHJnMoUG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="DXrLL/X1";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E847606A327
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E847606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nHJnMoUG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DXrLL/X1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGK6Vsj3467099
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=6lXGkCiI55Z
	FtQ8yHzW+RtdcD3aB7P+zBU0CKxNAdeg=; b=nHJnMoUGvx6qjYWjDFPMWfDoPvr
	kIvdMvWFjJBt3M0DqtlZoFvQ22GX3MO66djCDr4BOm68cV7bhsuxP/W7URLB6Dxu
	Lsrp+anOfvJHFRiuzu52PcBoSBpGpn3wzrD05IyNo9cJlI0czpIPaOFbYtTr7lWe
	m/oF2TTnUcTtYeNF/aZSVbC2FAuJQGfL8ekzSVML21M9BDwlyH4UXQpZG/rcNERE
	X4Bjuhs/rO5LPnm9uwITfaGGxgdrBBOhtSAhu1tKUWL5VWCjHCGZ6yMSmo8toAez
	PgigHonWJ6TLyPRP0rhzIznRpRjBm4p7m7hYKMTT/AotSrdx6U0E0ucrhxA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9csvjh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 21:42:49 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9243262d34fso8986166d6.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:42:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797457368; x=1798062168; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6lXGkCiI55ZFtQ8yHzW+RtdcD3aB7P+zBU0CKxNAdeg=;
        b=DXrLL/X1A86U/6xKgR3HhxsxaX+jGTtu3FdxV3D9Zv4InLQBVNUtNqu4ucfBITdi9o
         aQkJgM7X4kBzdxT9f5zI7M1avH4a21R30SJbmevf3aPHYOG8rMSVcO9G0CMawqlogxRF
         VBJqYpy8xArvA4ry0RvbM38OISBkFH5dQXLeYn87qeUNXiHVFkY3FFvxO4pKY/Mj3Bgy
         S8uLONdWtVIqtfcNXYF61UNuDf5DB6pY3353PPnk8iKyeEt+IpAjYpTm++zK6f2zzOy/
         9NWY6YHYBpW80ClLCS53sBl0oGXTCcSFjb4k7UH2Ymr/DP8ft/qguv6s7oKB6skgqmGX
         T2qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797457368; x=1798062168;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6lXGkCiI55ZFtQ8yHzW+RtdcD3aB7P+zBU0CKxNAdeg=;
        b=xu8prEtRcNlMfbkM2O26S+hOKs4VaodNflFJcpRpOIsHww3MpSXCV9GylSeGANbe9H
         lNwba2VHSJbPjyYuxQM/FcOrdDIAcLhVLEmOXuMWmO7LpEb5Qc0G5p3CcbQeZJY0WmKC
         zf1gRykYjEsNo1yoW1pPaj4ct9ya9AACThj9Lsx79abWZn1HTIGLKmft29G5rDuw8lkq
         QpvIgku2P3ImtV7bvTY/UqNUIcSuvMJJ4Nl44UJUCWsBOU+JbvpKBNHF9s2pxN6nHLyn
         npTJrUVrjPA5zR05aVB9OIOVD/EY/dBeojpFxkPwK5MkwJ7SdJ23P0WZ5DOqxDQv49VL
         JlLg==
X-Forwarded-Encrypted: i=1; AL+hErEZIY512E7xE9OtFAo/YnbSIWQLwRy4ZKEfCkl+p7WULYamSJUnDhmT16rAa5xONFXttlUXvGsa+KHM6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGXwepHQTnN+62QYc2tOPhSKNQHKHcAYV2yEEZIpmhH/nNDW0zj
	7fbMrjvIz/0f7U5U38QeSXg6scl2mVj1/t26DlG6/XiVCOpJov/QWDUYAbsYJ4sy3cfz3qdQsYN
	biVRu95PM/uv5+tpdrJ8MqUV/Y9lv4Br74p6RvRM8hB4gpbgFm2UM9DfjnvtnE7XWGA==
X-Gm-Gg: AZFdTZf0qqbtav1aVCvS+37O1qHJ0JjU77fODFpiOjoGdeNrMls9qNvjMD0PrTE2hxq
	aQLDHzm/2D7YxJ2xBsCLA1b4q1Hu2zoUn5LxIE87czSnhCLVj1onMty2zlmPkAQgJ0CsQXmaByT
	TYrEL3EjGVf6UHhPNZUYx95vp84JDQUvLdBYuqDlYaqll1U5zPHKIzCaRoHlNXdV+XCJ28gLdyX
	Xsc/hAQeag3Zo0JDE2j1iONXJ4jY7cY59LEmjo571cTDT0PIKeRRafdWq/JK2UqC4HA0q3WeyjQ
	I7ObCTE6AxcI+LbtQNr1hmtkg1IiEbsJevnhdT6gqB9WOZcEXwH+HIAg0MFDfrjznQlfCY0yZHS
	cg+O4erdtE/MH3K3oJClvoJWlUIsbscgzjgELxRGzhndf/zLGMDww0kbswQsXbjxfAnyUaSldiF
	4v1aNxESpr08T6uYaWyH2LUa+2XNBfRzRnpxra4EOir6NxCc7XSEGFcod8eBESbPyDAoPmf427c
	uC+k4Sfy7N952/+GOjl8Dwg
X-Received: by 2002:a05:622a:2292:b0:560:2a0d:8a28 with SMTP id d75a77b69052e-56048c79d60mr24446321cf.2.1797457368380;
        Wed, 16 Dec 2026 13:42:48 -0800 (PST)
X-Received: by 2002:a05:622a:2292:b0:560:2a0d:8a28 with SMTP id d75a77b69052e-56048c79d60mr24446031cf.2.1797457367809;
        Wed, 16 Dec 2026 13:42:47 -0800 (PST)
Received: from shalem.dynamic.ziggo.nl (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed2c26sm112628266b.64.2026.12.16.13.42.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:42:46 -0800 (PST)
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Hans de Goede <johannes.goede@oss.qualcomm.com>,
        linux-media@vger.kernel.org
Subject: [PATCH 05/14] media: imx471: Use pm_ptr() to set driver.pm
Date: Wed, 16 Dec 2026 22:42:24 +0100
Message-ID: <20261216214233.420672-6-johannes.goede@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=G+aJgNk5 c=1 sm=1 tr=0 ts=6b2305d9 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8 a=tmyCKSxh1GuUoPaQDsgA:9
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX+k0B2WTvzK/B
 LJAM2khCOsC6Co1lq2XHOevStF2S4KecPKyY8zc2FPQmor1sXwTrlKeAiis5stzk1G9rC1zKfPc
 lPJuYS8j0ONiABxWkepqPNCUuKv2F3s=
X-Proofpoint-ORIG-GUID: AAyHtK0BJmrgBo3bx_hdI543jnaLxVYD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA4NiBTYWx0ZWRfX5ph0n4J/2UYD
 0lNxHPVv9+A/u9MYZymMi4+zmVJy5p3v0EIS+C06FNN5F8w9C0xK+rvPFYxXi0dLa7eXaXGo8Cb
 /W+dMZoEZYp1D4QdQPwfUeMuAaOfzgt0p/SexzgghP35p608/L6us/Af3l96iLbgO9vGSBbP90a
 34dT2Mr0lLF9paeNJm2rBqdSE1nOx2mRwNy6GOmcZylwt8BB/MujY4Z4fvv7w9HqbnBlaLENUQY
 T3c6LVT/Dl/rzk2paE26oyxxTHIVbaFfd27GUEpV0Lt04vqAU4F0zys8k6i4FiNZRhcPGVwH1dm
 8x6uMUzqCqJP/MRN1ly+QgMibANDVYKHWLIXMJqb090lkDUqY965LKjw5ZRA5ZsRvsZFi3pUwGf
 WR8icItyvZblm++/+NECFSjMOeZ2JXZ8SI/OhD7pY94JdCOLyXhJGokvSGU65fUB5fAzSJvr9V1
 KGpy0LWVVZ3Jcb9ypAw==
X-Proofpoint-GUID: AAyHtK0BJmrgBo3bx_hdI543jnaLxVYD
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
 drivers/media/i2c/imx471.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/imx471.c b/drivers/media/i2c/imx471.c
index a6994192eee7..c4a49bf29a40 100644
--- a/drivers/media/i2c/imx471.c
+++ b/drivers/media/i2c/imx471.c
@@ -982,7 +982,7 @@ static struct i2c_driver imx471_i2c_driver = {
 	.driver = {
 		.name = "imx471",
 		.acpi_match_table = ACPI_PTR(imx471_acpi_ids),
-		.pm = pm_sleep_ptr(&imx471_pm_ops),
+		.pm = pm_ptr(&imx471_pm_ops),
 	},
 	.probe = imx471_probe,
 	.remove = imx471_remove,
-- 
2.56.1

