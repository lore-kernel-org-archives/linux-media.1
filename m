Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954513;
	b=H2mAXWspo4rOdT+q9Zzwj86vw+nVJE9etFkU/+kEsr0J9cHtVqetFxMwsQYw4SWKzaMY
	 FJz1ihPGj06VwSdtqysS8RPqmlbyhXs2ffR5s2a0Qww5yiZ8YKfJ1Z4nmtIDAW6VJt8yl
	 rjrlRXHd6VvYtctJ5ywjZewj2WQ/p+t2OzGHGZSF+S8aXOSx4QxXBIkSGt08/ZtYWcwzg
	 Bq2w/61rV6b8Ijo342RXQXtuNjXVVcHxTlnzZnOS+zsQ74Rvc050CmyLhvXedQbOrCAdk
	 rCPisMwn/qeaZGnRikifbAcxiuhtynMAywgAKjuW95OpTNn66Xhfgg1EW2kCBTBU1PQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954513;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6lJQW3ifR09Gwbks1bjUiuAwOVsXEfd9cgFFqfv5afU=;
	b=oiD4zMn6YXV7WnEFZ02CHxYGC5t52fsSxHaBi3BoPkLf3SwLA6CTaZnsvI8aCYexrdiQ
	 vDRmdV4HXC2VnMim0ZEtyzt7OCOJbfqfEhThdmP+++Dt/JrNGvkrICfw+WWN1pi53jn/V
	 d0iNClvIBDKh83GzbBCUqmTqtzSvDWOugFZddSyaIdzIU8+YyOYX2nJ0dEku66EE+gTET
	 3pheAQIg8rG782TGpk1W++CXyv56piWqyk3ahgkqfi+bB5+mSi1mNsXiTVN+yXK4M3k5Z
	 xTFvBxsJrPBjHEnGhdrSLN5+JX2Zts0SrSPi3iLEbup9F7zU27J4ErLKXjUjrQFQusg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fspq2MD0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8mzflrJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF01606A693
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF01606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fspq2MD0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M8mzflrJ
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF76xi2820551
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6lJQW3ifR09Gwbks1bjUiuAwOVsXEfd9cgFFqfv5afU=; b=Fspq2MD0d7G9jlNF
	bhasv49p6zjOfRsay8Baf82qYT1La/VpPWGXNpqMPT7/UclsgsmAafwxEVTYr/r0
	5b7UsdJPSFJWAp/nkW7r+CP4lbYxoPBQvfmwPhLrEDAj520Fg8WCvvzxzPq6elZl
	MpteO6ohwObKUF0GtQavSORz78SHzFlsfCopqiKwa/7h3jeF1MD/wohs6ls61Ph3
	Ny2a/AhD6HEjbkvjSoSoSRbDBzm3gs21Xg/d5kI2zCdV5l/TcEOON4RMWrn6NuhY
	OaJ2cgz/swNsjdbll5SjuRlcxJmRQcUui/b0w89KZ6yhn+Fq7PapZ8yejOJHX5PJ
	ahCwXg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj053u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 15:48:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9545d18b186so231970985a.2
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 07:48:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797954510; x=1798559310; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6lJQW3ifR09Gwbks1bjUiuAwOVsXEfd9cgFFqfv5afU=;
        b=M8mzflrJHoJwEbyUywsfWiQ9X7lCa5jku4+0gQ3WjD1cdu3CEHsU9LqHp09MquW47m
         odp9hlmtIkMIFVM9eqSnWy+i6awpnCMwSM3LTcp5riv/ErkBkCwhb8kfycHAAPpkvEIF
         3x3oDAv/9F1dEsfaoWLg1iZ0/98WVDrKu8XYk7PA3bFFkpDSb32XRooBAoyTgx4BGywr
         YMAT4YnZzl8HoBVh2VlrJOK/27EAkxcSPKWHSVNpW7WcWdHkfU/73U/FPJss4oC1X8t7
         yzg7sUN+D0idoaY2XOHV0ksFw/oJ/KOm0ypCCy7q6b7rJ1HPyYhYv7kStxQH1SDe/Sd9
         0dHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797954510; x=1798559310;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6lJQW3ifR09Gwbks1bjUiuAwOVsXEfd9cgFFqfv5afU=;
        b=UXhZPbdWu4KeOm2ErJfLCiJVmHamZqy+J/RKLA+dEy3E/DwBCCfooSrxUr7v53xvkQ
         CZWp+EkydBgJ+j2aK6ttBL2JqCRjDgSgAakkoDgOLrvtgOMyyPtl5pN5L75e/fR8OHRX
         YJGa3NyLp0c76kzbXERh1BJsxF2nvDMAs3ARz7ARPB3WHnNCQxEc/fDOR9MhuD79U57n
         A0HU37FzmFJnaa4ZwDx1psIhgVwaPhM4beFIxsQYBfY2mQRdw849BZ/rTYEZCbj0HTFy
         93iyBRfnKY7D7XXn2+sEx3rEi7RAs1IMGGlCMZHQ98VxH+qPGmc5clLGxWNVXjvWavCO
         GYtQ==
X-Gm-Message-State: AB4q+uEvcj1h++DuS56C14HhqvzUySj13kE/gqTryosv3lYZU80S27d8
	hvacBCf07M4ee1hdtpShMW/EsvcO+ylnTg5cKjWR21xDwZ/2/hjE0BMwW6URO++K/5DMEYilBJs
	Gy+nd65swV/DWYSoNah05h2LngdBCOPPX7RTmpkaxmw/Mv9mpiigAjvPx1s0F6GDCtg==
X-Gm-Gg: AZFdTZfGzOCn5bzl3C+SzpIQFo68UBdez0dNedzN7v6WS3TekNFvNa0M9ZtLRsmwruk
	69frMTqi23nfxqbITzEj7rrb2frx9nlCI7LBx60UIZC5wn2j3TOoazseugwV1uM643KzPWvSVUA
	IAvjRVzfGmq0eLXuaAaviC83QY9jzc+XYC8wrg/Rn028LQub2bbk33Oeje2w9yuuyq5iWVIkRs/
	5I6CB4F7SBVGnTT9uPqK59kyNgBUvCcCOeecbdPaOEIS/z+TW9pIayNbnUEuMBCTOBQ6rOx0EuG
	x95xzuxix3LRwEh4KxAFWg1CPnc9a5LG3EtJEPVUErKIeViVnJhmSN6Qg4lI3298bYlWul9E5T0
	PLrnPan+WOYiPXoY3+51YYCwR/rEeRr4m8hinsXJmAR4xS145DOENQzyMqukFsyCGZbBKG/hOy9
	oNCsegQnvZW2eOvPX20PQle0E9yDJ0MXCQ4jGbS3VBtJDzVJSGyL9lA7+nY2uii2QkIDlQ2uaa5
	SX24D8Ce/ss/w==
X-Received: by 2002:a05:620a:294c:b0:952:77e1:1d8a with SMTP id af79cd13be357-9562c003dbdmr396590685a.78.1797954509975;
        Tue, 22 Dec 2026 07:48:29 -0800 (PST)
X-Received: by 2002:a05:620a:294c:b0:952:77e1:1d8a with SMTP id af79cd13be357-9562c003dbdmr396584885a.78.1797954509445;
        Tue, 22 Dec 2026 07:48:29 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:830:450:b245:c39b:c5be:3ca9])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm256357305e9.1.2026.12.22.07.48.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:48:28 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:48:23 +0100
Subject: [PATCH v15 3/8] media: uapi: Add CAMSS ISP configuration
 definition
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261222-camss-isp-ope-v15-3-ad8c9aa52cef@oss.qualcomm.com>
References: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
In-Reply-To: <20261222-camss-isp-ope-v15-0-ad8c9aa52cef@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Kees Cook <kees@kernel.org>,
        "Gustavo A. R. Silva" <gustavoars@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bryan O'Donoghue <bod@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-hardening@vger.kernel.org,
        Hans de Goede <johannes.goede@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a9bce cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=TRsm40BarjwPlrPL6hgA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: jVtBMeNni37vgln3veJJaeKdIopxAmBQ
X-Proofpoint-ORIG-GUID: jVtBMeNni37vgln3veJJaeKdIopxAmBQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfXyncsJNboOYIK
 XfV7AoULSesWxofqW8lqlY+kWVKcQC29YIl0TV9wscCcvcNxy0yDcFPQ8OUt/YeFF4vSB3oi1tn
 TCRMPDdxHBzcKRohJWXFRh79bNcVOew=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NiBTYWx0ZWRfX4qH4GhTVi/01
 A7VsKnoZIc2A7m9dPgL6hrtaxN1KjyDGZYfTMW6x2RNLx9iFUk1SVeE1Qe435ebtfUy7b8u7xaV
 AQ/PvqSw9ETu3JxVXkCEmjPiShv7Zj7RfoaOv/kmjfWTj5aigu/3YV00aFRhGrUXIZCXiG3Wjgi
 pvIt9xEVCf4aXALJBc1TOdJ9XjDN2C1lhorIouNiTvwj5HR4tRyqMlCq0MNrPemNYLNDlemR3Hp
 t4FggNtfj93n/Ym05fxzntufcGrX1p+C+8pVNptP+muKTlnzkdHOvhVXUb6m+SokP+0oVfmRETF
 pQrqjQJ2Qt16GGNeuS2JyYZFCneKBd+YUu9ZNH9hutq1o31uZ926TMPMxSI5X5qYBixxkkYen50
 Bj0LoP/08rPuF4PRaRGb1j2uvrRfAv5pjbvJPgYVp24zEuzQDvmnerPD8G8/zPjsIwdSJ2iN/R8
 PvWBp6jAxyhU03YEASw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220046

Add the uapi header qcom-camss-config.h defining the ISP parameter
structures used by the CAMSS Offline Processing Engine (OPE) driver.
This includes structures for white balance, chroma enhancement and
color correction configuration.

The block type enum is shared across CAMSS ISPs so that userspace only
has to deal with a single set of block identifiers.

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Tested-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 include/uapi/linux/media/qcom/camss-config.h | 226 +++++++++++++++++++++++++++
 1 file changed, 226 insertions(+)

diff --git a/include/uapi/linux/media/qcom/camss-config.h b/include/uapi/linux/media/qcom/camss-config.h
new file mode 100644
index 000000000000..9f317906f5de
--- /dev/null
+++ b/include/uapi/linux/media/qcom/camss-config.h
@@ -0,0 +1,226 @@
+/* SPDX-License-Identifier: GPL-2.0-only WITH Linux-syscall-note */
+/*
+ * Qualcomm CAMSS ISP Driver - Userspace API
+ *
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#ifndef __UAPI_QCOM_CAMSS_CONFIG_H
+#define __UAPI_QCOM_CAMSS_CONFIG_H
+
+#include <linux/types.h>
+#include <linux/media/v4l2-isp.h>
+
+/**
+ * enum camss_params_block_type - CAMSS ISP parameter block identifiers
+ *
+ * Each value identifies one ISP parameter block layout. The value is placed
+ * in the @type field of &struct v4l2_isp_block_header.
+ *
+ * The name suffix is the generation and revision of the hardware IQ module
+ * the block describes, as reported by the GEN and REV fields of that module's
+ * HW_VERSION register.
+ *
+ * Blocks are keyed on the module version rather than on the engine embedding
+ * it, so any CAMSS engine carrying the same IQ module version consumes the
+ * same block.  A module revision with a different layout is a distinct block.
+ *
+ * @CAMSS_PARAMS_WB_GAIN_V1_4: white balance gains and offsets
+ *	(CLC_WB 1.4), &struct camss_params_wb_gain_v1_4
+ * @CAMSS_PARAMS_CHROMA_ENHAN_V1_2: RGB to YUV colour transfer matrix
+ *	(CLC_CHROMA_ENHAN 1.2), &struct camss_params_chroma_enhan_v1_2
+ * @CAMSS_PARAMS_COLOR_CORRECT_V1_3: colour correction matrix
+ *	(CLC_CC 1.3), &struct camss_params_color_correct_v1_3
+ * @CAMSS_PARAMS_GLUT_V1_5: per-channel gamma correction curves
+ *	(CLC_GLUT 1.5), &struct camss_params_glut_v1_5
+ */
+enum camss_params_block_type {
+	CAMSS_PARAMS_WB_GAIN_V1_4 = 1,
+	CAMSS_PARAMS_CHROMA_ENHAN_V1_2 = 2,
+	CAMSS_PARAMS_COLOR_CORRECT_V1_3 = 3,
+	CAMSS_PARAMS_GLUT_V1_5 = 4,
+};
+
+/* Number of entries in each CLC_GLUT 1.5 channel curve. */
+#define CAMSS_GLUT_SIZE_V1_5	256
+
+/**
+ * struct camss_params_wb_gain_v1_4 - White Balance gains
+ *
+ * Implements the CLC_WB 1.4 pipeline module. The pipeline applies three
+ * sequential operations per channel::
+ *
+ *   1. Subtract sub-offset (black-level subtraction)
+ *   2. Multiply by gain    (colour balance)
+ *   3. Add add-offset      (output pedestal)
+ *
+ * Gains are 15uQ10 (15-bit unsigned, 10 fractional bits). Offsets
+ * are 16-bit unsigned, normalised to full input scale (65535 = 1.0)
+ *
+ * @header:   block header; @header.type = CAMSS_PARAMS_WB_GAIN_V1_4
+ * @g_gain:   green channel gain (15uQ10, 1024 = 1.0)
+ * @b_gain:   blue  channel gain (15uQ10, 1024 = 1.0)
+ * @r_gain:   red   channel gain (15uQ10, 1024 = 1.0)
+ * @g_sub:    green sub-offset, subtracted before gain (16u)
+ * @b_sub:    blue  sub-offset, subtracted before gain (16u)
+ * @r_sub:    red   sub-offset, subtracted before gain (16u)
+ * @g_add:    green add-offset, added after gain (16u)
+ * @b_add:    blue  add-offset, added after gain (16u)
+ * @r_add:    red   add-offset, added after gain (16u)
+ * @_pad:     padding for 64-bit alignment, must be zero
+ */
+struct camss_params_wb_gain_v1_4 {
+	struct v4l2_isp_block_header header;
+	__u16 g_gain;
+	__u16 b_gain;
+	__u16 r_gain;
+	__u16 g_sub;
+	__u16 b_sub;
+	__u16 r_sub;
+	__u16 g_add;
+	__u16 b_add;
+	__u16 r_add;
+	__u16 _pad[3];
+} __attribute__((aligned(8)));
+
+/**
+ * struct camss_params_chroma_enhan_v1_2 - RGB to YUV colour transfer matrix
+ *
+ * Implements the CLC_CHROMA_ENHAN 1.2 pipeline module. All coefficients are
+ * signed 12-bit fixed-point Q3.8 (range roughly -8.0 to +7.996).
+ *
+ * RGB2Y - Luma (Y) coefficients::
+ *
+ *   Y = v0 * R + v1 * G + v2 * B
+ *
+ * RGB2Cb - Chroma (Cb) coefficients::
+ *
+ *   Cb = a x ((B - G) + b(R - G)) + KCb
+ *   with:
+ *     a = ap, when (B-G) + b(R-G) > 0; a = am, when (B-G) + b(R-G) ≤ 0;
+ *     b = bp when (R-G) > 0; b = bm when (R-G) ≤ 0
+ *
+ * RGB2Cr - Chroma (Cr) coefficients::
+ *
+ *   Cr = c x ((R - G) + d(B - G)) + KCr
+ *   with:
+ *     c = cp, when (R-G) + d(B-G) > 0; c = cm, when (R-G) + d(B-G) ≤ 0
+ *     d = dp when (B-G) > 0; d = dm when (B-G) ≤ 0
+ *
+ * @header:   generic block header;
+ *	      @header.type = CAMSS_PARAMS_CHROMA_ENHAN_V1_2
+ * @luma_v0:  R-to-Y coefficient (12sQ8)
+ * @luma_v1:  G-to-Y coefficient (12sQ8)
+ * @luma_v2:  B-to-Y coefficient (12sQ8)
+ * @luma_k:   Y output offset    (9s,  0 = no offset)
+ * @coeff_ap: Cb positive coefficient (12sQ8)
+ * @coeff_am: Cb negative coefficient (12sQ8)
+ * @coeff_bp: Cb positive coefficient (12sQ8)
+ * @coeff_bm: Cb negative coefficient (12sQ8)
+ * @coeff_cp: Cr positive coefficient (12sQ8)
+ * @coeff_cm: Cr negative coefficient (12sQ8)
+ * @coeff_dp: Cr positive coefficient (12sQ8)
+ * @coeff_dm: Cr negative coefficient (12sQ8)
+ * @kcb:      Cb output offset        (11s)
+ * @kcr:      Cr output offset        (11s)
+ * @_pad:     padding for 64-bit alignment, must be zero
+ */
+struct camss_params_chroma_enhan_v1_2 {
+	struct v4l2_isp_block_header header;
+	__s16 luma_v0;
+	__s16 luma_v1;
+	__s16 luma_v2;
+	__s16 luma_k;
+	__s16 coeff_ap;
+	__s16 coeff_am;
+	__s16 coeff_bp;
+	__s16 coeff_bm;
+	__s16 coeff_cp;
+	__s16 coeff_cm;
+	__s16 coeff_dp;
+	__s16 coeff_dm;
+	__s16 kcb;
+	__s16 kcr;
+	__u16 _pad[2];
+} __attribute__((aligned(8)));
+
+/**
+ * struct camss_params_color_correct_v1_3 - colour correction matrix
+ *
+ * Implements the CLC_CC 1.3 pipeline module.  The matrix computes::
+ *
+ *   Out_ch0 (G) = a0*G + b0*B + c0*R + k0
+ *   Out_ch1 (B) = a1*G + b1*B + c1*R + k1
+ *   Out_ch2 (R) = a2*G + b2*B + c2*R + k2
+ *
+ * The @qfactor member selects the fixed-point format of all coefficients::
+ *
+ *   0 = 12sQ7  (range ~-16.0 .. +15.992)
+ *   1 = 12sQ8  (range  ~-8.0 ..  +7.996)
+ *   2 = 12sQ9  (range  ~-4.0 ..  +3.998)
+ *   3 = 12sQ10 (range  ~-2.0 ..  +1.999)
+ *
+ * @header:  block header; @header.type = CAMSS_PARAMS_COLOR_CORRECT_V1_3
+ * @a:       G-input coefficients per output channel (12s;
+ *           a[0]=Out_G, a[1]=Out_B, a[2]=Out_R)
+ * @b:       B-input coefficients (12s)
+ * @c:       R-input coefficients (12s)
+ * @k:       per-output-channel offsets (typically 9s effective)
+ * @qfactor: Q-format selector (2u), see above
+ * @_pad:    padding for 64-bit alignment, must be zero
+ */
+struct camss_params_color_correct_v1_3 {
+	struct v4l2_isp_block_header header;
+	__s16 a[3];
+	__s16 b[3];
+	__s16 c[3];
+	__s16 k[3];
+	__u16 qfactor;
+	__u16 _pad[3];
+} __attribute__((aligned(8)));
+
+/**
+ * struct camss_params_glut_v1_5 - per-channel gamma correction curves
+ *
+ * Implements the CLC_GLUT 1.5 pipeline module, applied in the RGB domain.  It
+ * holds one independent lookup table per colour channel. Each table is a
+ * direct (not segmented) map of input level to output level.
+ *
+ * Each table has @CAMSS_GLUT_SIZE_V1_5 (256) entries of 16-bit unsigned
+ * output. The number of significant output bits follows the width of the
+ * engine's internal bus; the upper bits are ignored by the hardware.
+ *
+ * The module maps a 12-bit input to an 8-bit output: the top 8 input bits
+ * index the table and the low 4 bits are used to linearly interpolate
+ * between adjacent entries. Entry i therefore represents the output for
+ * input level i/255 of full scale.
+ * Output range: 0x00 = black, 0xFF = white.
+ *
+ * How to fill a curve (same on all three channels for pure luminance
+ * gamma; different curves per channel additionally shift colour balance)::
+ *
+ *   Identity (pass-through, gamma 1.0):
+ *     lut[i] = i;                                // i = 0..255
+ *
+ *   Encode with gamma g (e.g. sRGB-like, g = 2.2):
+ *     lut[i] = round(pow(i / 255.0, 1.0 / g) * 255.0);
+ *
+ * @header:  block header; @header.type = CAMSS_PARAMS_GLUT_V1_5
+ * @glut:    green channel gamma curve
+ * @blut:    blue  channel gamma curve
+ * @rlut:    red   channel gamma curve
+ */
+struct camss_params_glut_v1_5 {
+	struct v4l2_isp_block_header header;
+	__u16 glut[CAMSS_GLUT_SIZE_V1_5];
+	__u16 blut[CAMSS_GLUT_SIZE_V1_5];
+	__u16 rlut[CAMSS_GLUT_SIZE_V1_5];
+} __attribute__((aligned(8)));
+
+#define CAMSS_PARAMS_OPE_MAX_PAYLOAD			\
+	(sizeof(struct camss_params_wb_gain_v1_4)	+\
+	 sizeof(struct camss_params_chroma_enhan_v1_2)	+\
+	 sizeof(struct camss_params_color_correct_v1_3)	+\
+	 sizeof(struct camss_params_glut_v1_5))
+
+#endif /* __UAPI_QCOM_CAMSS_CONFIG_H */

-- 
2.53.0

