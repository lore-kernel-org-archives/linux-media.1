Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796294093;
	b=ph8sXvaU4mSlAVB8Jj2ALb8fDSXJ3kroMTGMcGPcBwtWXR3Gergh5VnUk5uzTWxz2Avd
	 4F2Su2Q/OznqzGTG8qH8idW5QnVhpQd42uufmOZAK7a8A6cvJkt9HMrFviN1lOVgUk4Wj
	 sxzC4HPML85+W9TVBinMV537pLIhEYG/80mowOb16BjGCuF+FHBL2ZTVvuwWtUd3fc+AC
	 2O6oqqKOzovB35CdWxLA33Z2yxgR2rk0xitbGiLZ+p01+/6VaikUf5C6KY57toJUNsXkJ
	 a9w8DmAS+GY/j6rCnb6qgICe5DUw7CIsUW8hMWBNaALb6rK9h2sBZP8iLjhiYBI3zyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796294093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uxJXwJf/7ZcFG9O9FROl8oAdijDHpA09EWgsEtVllEU=;
	b=E6SDTMw+JCYLnED2/TEzgb8gnf42Su71eSsrFzOSg+knsB7n9lmNL5RGVvxg7w6iZnK5
	 eHNvU5js8Iuj6U2mROdkvKr28YDd9qKDIl1ABvF6jDD15OYqVyQrwJVRElrPq8Nb1BYx8
	 8FeUavoZB7+K97RbKWt5J6r4FVBDqMaqQANLYWZWDK3negUsuaTeRc8L/bFn0EAQwh8yU
	 QRJj/kIlKH2bqhbsIn8QxJizI0Tzs1CkW8X8rXnZZp23J3PZcGQ0tF+1L/+QOo0oGAPhR
	 2gYS5t3G/tIovBiLc26RxrX34SxBkWpwYZp2IFhBqeZbctKxDiE+EOZqP3RjEheoxZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XATKQDsH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PPKHU2NY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17DA3606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 10:34:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17DA3606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XATKQDsH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PPKHU2NY
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGSnA2692246
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 10:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uxJXwJf/7ZcFG9O9FROl8oAdijDHpA09EWgsEtVllEU=; b=XATKQDsHpf/c576U
	3+OGo2Agmy3lK7SRtblvzdE83jyjw0t594cscw2TM75cegD5JcmD1ZGHsUuNNU3r
	xJ6ue30p6o325NIzquQMv/KwSZeFPoqka/+1gE2Vdhd9zrWoDIHUhAItNMYdmi5n
	HFLCdJ/F96QUsIdjwOSqsVNpHePH1YVsdv3CCjH9UE59IXbFeS/TfjXQIqBt4y0/
	4Y1FBWpUhIVw7mqAKKkdUGBArkMK1vreIIQGfDrJlc7faPog91a14WAgtMNFZCwz
	EbPvraidD9bg5RsEaL9krknZ2vyEuE9NOFv+HeAj9aaZGMxv1ryM0nSSUD7uAxAv
	Su2f7w==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9abs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 10:34:51 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-92134f1eb00so191451496d6.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 02:34:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294090; x=1796898890; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uxJXwJf/7ZcFG9O9FROl8oAdijDHpA09EWgsEtVllEU=;
        b=PPKHU2NY1g5ONExpqQHYU4FGcyMTyAQywYXgL3TfFoi3yqVDt6O8fEvZFXH6UBlmAy
         uCFRFS2LlYNkQ34MMvrc5QQqRD8FwGxFHuH08uW0dDm3jLuoXtx+CMIoyHClfU35giW3
         jdYMybnCKCrdOmSjsE6lflHshRhTyU17+lcheanLjzzykIgeB0S+5X/SSfGUkiivatt+
         n4Wqc2XrAVhhx7t4qJXvQRxk2c1hku+38ubPK52443s9so/6xpO6IFq7PEpgr2nopVFP
         r9/7P7u8C2SJXF/O9MlDVahKXmSxi2hasHJ5hc92pKZWaLRBQFFzNhoZ4U/Q7hLXEZOV
         L6Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294090; x=1796898890;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uxJXwJf/7ZcFG9O9FROl8oAdijDHpA09EWgsEtVllEU=;
        b=IsqwlC9lsl54RxUmiUk/NnD6R6IqqUXpHYG/bwGQCGexsvdJqfYW77l3Z3oMFqCwgG
         +6WPiOolXsYHxwJKKRjS0dl1MWv0BzVITMFZPQ1XnufwLq70WyEvytVrWorBocuucvU0
         OTYMK32A/pnyw/oi1azOvSA7jy6hSkUH7ffy3BL/0mFU4N0Nm12hpDqLLtcDJDKPzobT
         rSJ1DQRInHdVxsEKyLxanLtJLnaQtRYGXBKNQD4y2URO7iUa8DwHqEAnBTuM0kr0VqiT
         sYYymlWgGOepZobcOiDMoqamOBRjgEvyU7MOlzQrwDlK9M9P0X+xmbQZPTyDrCxRsbqQ
         omEA==
X-Gm-Message-State: APuU4Z/NmWNtcOOWSXAT2ZzEZq0O1g/JQV4Cibf1TavWr1as69k+QHaL
	sfGOVau9pwWenKYentsccHcDgnh/28KzQ5IFWeiKQDbbcnRWWPubyHc8mGcts7a0ga1LAzrQmjA
	G6eSfMOl9zl5TKIOHKwpWmCrx9bn4Rvx846xnt8rHAu7GffhajSUij14W48YVg6rGpv+zntAxQj
	nK
X-Gm-Gg: AZFdTZemjk+E3d6h/rv8OBa+9KXpGxWVUR+77AMODBG4L73d+aRoriKQdZqBSWG/ACy
	5hagGdrSpIIAzRol0QMiGluiqayNMnezP56rbk7EWI+ejcuLj7ruHVu2elnZyxGz3MgT5gAwDx4
	+BPdp0jZd0M1Lt+fOANZ1zskePGXbqeIs2KSK72+7DYQggrlihl4AqlGWyGoaUYpJ1tUXJyIBhh
	OTnet0dBWyTa2hh86+uSz0R9cZHZ3mBEIIRSM9QQSqRODfRnbgV4qkxjc5nEMx3OyjMPqj5zTPY
	xPdOGgPZ34Y6DjAzmIagaKea1rI2DAKEzMp6i5tvhz9VnEU84EfPl2tCb5gjOzOCUOU3/1Moyx1
	4FeEGf+PAFUp5/0f3sw7UM9A1ia/XnVFltnpw/Vc88r0fFDzUwzlfr9mSZPVeRhiK8gLqBRfR5m
	GMcJNliQ6ktQ1Fm8M16HsXenBN1MlrdC6DgoLA/hEx
X-Received: by 2002:a05:622a:1f8b:b0:535:e5f1:393b with SMTP id d75a77b69052e-55d7690b5b1mr776376931cf.4.1796294089959;
        Thu, 03 Dec 2026 02:34:49 -0800 (PST)
X-Received: by 2002:a05:622a:1f8b:b0:535:e5f1:393b with SMTP id d75a77b69052e-55d7690b5b1mr776376741cf.4.1796294089394;
        Thu, 03 Dec 2026 02:34:49 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm359578881cf.21.2026.12.03.02.34.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:34:48 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 18:34:34 +0800
Subject: [PATCH RFC 1/3] media: qcom: camss: vfe: gen3: Describe the
 register layout with a struct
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
Message-Id: <20261203-camss-vfe-v1-1-d306e66476d4@oss.qualcomm.com>
References: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
In-Reply-To: <20261203-camss-vfe-v1-0-d306e66476d4@oss.qualcomm.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294081; l=13610;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=L8yBPlNARXkwopjuXQHXegex8x1gFMd1kipMWX8Pzkw=;
 b=xVyMzwp0V8vZtrE2wwWUzjJy1Jc7mxsZQgRzQsazff04sFE7KwwN9xHixgrmUDGmZcWmp4lKb
 VhHCzNXfpGeDNtoZuit3QCHcuyK1oLzi4GWnfBhrNdfmVkcMn5HpWaG
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-ORIG-GUID: 8OoKOb_pI4kW4zosIawVUAouotUKt1lt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX/8mW/FsH+Jy7
 W253c60eFqk2gHiRbcH6JkwjQ4BaJ4W1vH7VnD+T0JAXL9b8Gzx7gG+Uh7KpX1duA+6f92hVdTG
 cPEiwRklFFdt5YxQefoceTjMBe3k1ofWehD78k9qJ1523H7tt07iwoHd0/VgFOr80RbSnVgQrzR
 cMqpcvj13gSPZtF8Tg06YUR8oTHVSGiSntMUgO+JnReJQGbTaaxGfcz0tTo80NziLm4efSMYwOH
 TN5bq0Y3RXzN5iXrrwwlmt3gwgQ//NX+Xe3dmOoI6nNwNSlMb4KdZo7ZX/ZpcZrjDTmT9h8Jkf+
 VUP819jcfY9Wv4/W0AB7VcToILXEd3DpqS2HTBQT2N94sVSUfpaZvQCGYRtoYvTp7evzvOty+0n
 SvnkGl5kj6c/6lSwuSRYXXVe6mevniVq4b6yiMIyLUnOtPbRnbZZ9KH5qEGR0CgzjwV4xrP2H4f
 xUZ/9jCxZTjXkC48bDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MSBTYWx0ZWRfX8+bTzQVQEj/B
 RgNyfifaYAWj4v7fUKRUq2tLm2evDJJ46EoZxLl95d8Ef7gNMaeO/K50D/KtYlTYdPuBaEEHfLe
 XSYhwAZtp6Z6185VThMOSorXv7taoi0=
X-Proofpoint-GUID: 8OoKOb_pI4kW4zosIawVUAouotUKt1lt
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b1145cb cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=AelhhiFrdE5ItQlALf0A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030041

VFE 690 and VFE 780 only differ in the bus register layout, the RDI write
master client IDs, the address units and the downscaler configuration.
Describe them with a struct vfe_gen3_cfg referenced from the VFE
resources instead of checking the CAMSS version.

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 101 +++++++++++++--------
 drivers/media/platform/qcom/camss/camss-vfe.h      |   6 ++
 drivers/media/platform/qcom/camss/camss.c          |  17 ++++
 3 files changed, 84 insertions(+), 40 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index 22579617def78457d057e5ba413ae481843a18ad..afbef045ed91b11277895b5a38e0f2576a77b33f 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -12,26 +12,36 @@
 #include "camss.h"
 #include "camss-vfe.h"
 
-#define IS_VFE_690(vfe) \
-	    ((vfe->camss->res->version == CAMSS_8775P) \
-	    || (vfe->camss->res->version == CAMSS_8300))
-
-#define BUS_REG_BASE_690 \
-	    (vfe_is_lite(vfe) ? 0x480 : 0x400)
-#define BUS_REG_BASE_780 \
-	    (vfe_is_lite(vfe) ? 0x200 : 0xC00)
+/**
+ * struct vfe_gen3_cfg - VFE register layout
+ * @bus_base_full: bus register base on a full VFE
+ * @bus_base_lite: bus register base on a VFE lite
+ * @test_bus_ctrl: offset of the WM test bus control register from the bus base
+ * @wm_base: offset of the first WM register block from the bus base
+ * @rdi_wm_full: WM client ID of RDI0 on a full VFE, it is 0 on a VFE lite
+ * @addr_shift: right shift applied to the image address and frame increment
+ * @disable_ds: disable the DS4 and DS16 downscalers
+ */
+struct vfe_gen3_cfg {
+	u32 bus_base_full;
+	u32 bus_base_lite;
+	u32 test_bus_ctrl;
+	u32 wm_base;
+	u8 rdi_wm_full;
+	u8 addr_shift;
+	bool disable_ds;
+};
+
+#define GEN3_CFG		(vfe->res->gen3_cfg)
+
 #define BUS_REG_BASE \
-	    (IS_VFE_690(vfe) ? BUS_REG_BASE_690 : BUS_REG_BASE_780)
+	    (vfe_is_lite(vfe) ? GEN3_CFG->bus_base_lite : GEN3_CFG->bus_base_full)
 
 #define VFE_TOP_CORE_CFG (0x24)
 #define VFE_DISABLE_DSCALING_DS4  BIT(21)
 #define VFE_DISABLE_DSCALING_DS16 BIT(22)
 
-#define VFE_BUS_WM_TEST_BUS_CTRL_690 (BUS_REG_BASE + 0xFC)
-#define VFE_BUS_WM_TEST_BUS_CTRL_780 (BUS_REG_BASE + 0xDC)
-#define VFE_BUS_WM_TEST_BUS_CTRL \
-	    (IS_VFE_690(vfe) ? VFE_BUS_WM_TEST_BUS_CTRL_690 \
-	     : VFE_BUS_WM_TEST_BUS_CTRL_780)
+#define VFE_BUS_WM_TEST_BUS_CTRL	(BUS_REG_BASE + GEN3_CFG->test_bus_ctrl)
 /*
  * Bus client mapping:
  *
@@ -43,32 +53,31 @@
  * VFE_690 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3, 4 = RDI4, 5 = RDI5
  * VFE_780 : 0 = RDI0, 1 = RDI1, 2 = RDI2, 3 = RDI3, 4 = RDI4
  */
-#define RDI_WM_690(n)	((vfe_is_lite(vfe) ? 0x0 : 0x10) + (n))
-#define RDI_WM_780(n)	((vfe_is_lite(vfe) ? 0x0 : 0x17) + (n))
-#define RDI_WM(n)	(IS_VFE_690(vfe) ? RDI_WM_690(n) : RDI_WM_780(n))
+#define RDI_WM(n)	((vfe_is_lite(vfe) ? 0x0 : GEN3_CFG->rdi_wm_full) + (n))
 
 #define VFE_BUS_WM_CGC_OVERRIDE		(BUS_REG_BASE + 0x08)
 #define		WM_CGC_OVERRIDE_ALL		(0x7FFFFFF)
 
-#define VFE_BUS_WM_CFG(n)		(BUS_REG_BASE + 0x200 + (n) * 0x100)
+#define VFE_BUS_WM(n)			(BUS_REG_BASE + GEN3_CFG->wm_base + (n) * 0x100)
+#define VFE_BUS_WM_CFG(n)		VFE_BUS_WM(n)
 #define		WM_CFG_EN			BIT(0)
 #define		WM_VIR_FRM_EN			BIT(1)
 #define		WM_CFG_MODE			BIT(16)
-#define VFE_BUS_WM_IMAGE_ADDR(n)	(BUS_REG_BASE + 0x204 + (n) * 0x100)
-#define VFE_BUS_WM_FRAME_INCR(n)	(BUS_REG_BASE + 0x208 + (n) * 0x100)
-#define VFE_BUS_WM_IMAGE_CFG_0(n)	(BUS_REG_BASE + 0x20c + (n) * 0x100)
+#define VFE_BUS_WM_IMAGE_ADDR(n)	(VFE_BUS_WM(n) + 0x04)
+#define VFE_BUS_WM_FRAME_INCR(n)	(VFE_BUS_WM(n) + 0x08)
+#define VFE_BUS_WM_IMAGE_CFG_0(n)	(VFE_BUS_WM(n) + 0x0c)
 #define		WM_IMAGE_CFG_0_DEFAULT_WIDTH	(0xFFFF)
-#define VFE_BUS_WM_IMAGE_CFG_2(n)	(BUS_REG_BASE + 0x214 + (n) * 0x100)
+#define VFE_BUS_WM_IMAGE_CFG_2(n)	(VFE_BUS_WM(n) + 0x14)
 #define		WM_IMAGE_CFG_2_DEFAULT_STRIDE	(0xFFFF)
-#define VFE_BUS_WM_PACKER_CFG(n)	(BUS_REG_BASE + 0x218 + (n) * 0x100)
+#define VFE_BUS_WM_PACKER_CFG(n)	(VFE_BUS_WM(n) + 0x18)
 
-#define VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(n)	(BUS_REG_BASE + 0x230 + (n) * 0x100)
-#define VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(n)	(BUS_REG_BASE + 0x234 + (n) * 0x100)
-#define VFE_BUS_WM_FRAMEDROP_PERIOD(n)		(BUS_REG_BASE + 0x238 + (n) * 0x100)
-#define VFE_BUS_WM_FRAMEDROP_PATTERN(n)		(BUS_REG_BASE + 0x23c + (n) * 0x100)
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PERIOD(n)	(VFE_BUS_WM(n) + 0x30)
+#define VFE_BUS_WM_IRQ_SUBSAMPLE_PATTERN(n)	(VFE_BUS_WM(n) + 0x34)
+#define VFE_BUS_WM_FRAMEDROP_PERIOD(n)		(VFE_BUS_WM(n) + 0x38)
+#define VFE_BUS_WM_FRAMEDROP_PATTERN(n)		(VFE_BUS_WM(n) + 0x3c)
 
-#define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
-#define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
+#define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(VFE_BUS_WM(n) + 0x60)
+#define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(VFE_BUS_WM(n) + 0x64)
 
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
@@ -82,12 +91,8 @@ static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 
 	writel(0x0, vfe->base + VFE_BUS_WM_TEST_BUS_CTRL);
 
-	if (IS_VFE_690(vfe))
-		writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height,
-		       vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
-	else
-		writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height >> 8,
-		       vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
+	writel(ALIGN(pix->plane_fmt[0].bytesperline, 16) * pix->height >>
+	       GEN3_CFG->addr_shift, vfe->base + VFE_BUS_WM_FRAME_INCR(wm));
 
 	writel((WM_IMAGE_CFG_0_DEFAULT_WIDTH & 0xFFFF),
 	       vfe->base + VFE_BUS_WM_IMAGE_CFG_0(wm));
@@ -96,7 +101,7 @@ static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 	writel(0, vfe->base + VFE_BUS_WM_PACKER_CFG(wm));
 
 	/* TOP CORE CFG */
-	if (IS_VFE_690(vfe))
+	if (GEN3_CFG->disable_ds)
 		writel(VFE_DISABLE_DSCALING_DS4 | VFE_DISABLE_DSCALING_DS16,
 			vfe->base + VFE_TOP_CORE_CFG);
 
@@ -123,10 +128,7 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 {
 	wm = RDI_WM(wm);
 
-	if (IS_VFE_690(vfe))
-		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
-	else
-		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+	writel(addr >> GEN3_CFG->addr_shift, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
 
 	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
 		wm, addr);
@@ -174,6 +176,25 @@ static int vfe_halt(struct vfe_device *vfe)
 	return 0;
 }
 
+const struct vfe_gen3_cfg vfe_gen3_cfg_690 = {
+	.bus_base_full = 0x400,
+	.bus_base_lite = 0x480,
+	.test_bus_ctrl = 0xFC,
+	.wm_base = 0x200,
+	.rdi_wm_full = 0x10,
+	.addr_shift = 0,
+	.disable_ds = true,
+};
+
+const struct vfe_gen3_cfg vfe_gen3_cfg_780 = {
+	.bus_base_full = 0xC00,
+	.bus_base_lite = 0x200,
+	.test_bus_ctrl = 0xDC,
+	.wm_base = 0x200,
+	.rdi_wm_full = 0x17,
+	.addr_shift = 8,
+};
+
 const struct vfe_hw_ops vfe_ops_gen3 = {
 	.global_reset = vfe_global_reset,
 	.hw_version = vfe_hw_version,
diff --git a/drivers/media/platform/qcom/camss/camss-vfe.h b/drivers/media/platform/qcom/camss/camss-vfe.h
index c37526caf9a6fc052c3f4ab4215e635167f6da95..159a7c4f5ceb3b57f26a0e03e515776a158a7b7c 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe.h
+++ b/drivers/media/platform/qcom/camss/camss-vfe.h
@@ -98,6 +98,7 @@ struct vfe_line {
 };
 
 struct vfe_device;
+struct vfe_gen3_cfg;
 
 struct vfe_hw_ops {
 	void (*addr_update)(struct vfe_device *vfe, enum vfe_line_id line_id);
@@ -143,6 +144,8 @@ struct vfe_subdev_resources {
 	bool has_vbif;
 	char *vbif_name;
 	const struct vfe_hw_ops *hw_ops;
+	/* VFE gen3 and later register layout */
+	const struct vfe_gen3_cfg *gen3_cfg;
 	const struct camss_formats *formats_rdi;
 	const struct camss_formats *formats_pix;
 };
@@ -255,6 +258,9 @@ extern const struct vfe_hw_ops vfe_ops_680;
 extern const struct vfe_hw_ops vfe_ops_1080;
 extern const struct vfe_hw_ops vfe_ops_gen3;
 
+extern const struct vfe_gen3_cfg vfe_gen3_cfg_690;
+extern const struct vfe_gen3_cfg vfe_gen3_cfg_780;
+
 int vfe_get(struct vfe_device *vfe);
 void vfe_put(struct vfe_device *vfe);
 
diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3a5b7c665d3a913e06489e985348b38af97c2f39..7df72ed72959fcf08041d9ff990a98e334d2440d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -3560,6 +3560,7 @@ static const struct camss_subdev_resources vfe_res_8550[] = {
 			.has_pd = true,
 			.pd_name = "ife0",
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -3584,6 +3585,7 @@ static const struct camss_subdev_resources vfe_res_8550[] = {
 			.has_pd = true,
 			.pd_name = "ife1",
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -3608,6 +3610,7 @@ static const struct camss_subdev_resources vfe_res_8550[] = {
 			.has_pd = true,
 			.pd_name = "ife2",
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -3629,6 +3632,7 @@ static const struct camss_subdev_resources vfe_res_8550[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -3650,6 +3654,7 @@ static const struct camss_subdev_resources vfe_res_8550[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -3936,6 +3941,7 @@ static const struct camss_subdev_resources vfe_res_sm8650[] = {
 			.has_pd = true,
 			.pd_name = "ife0",
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -3963,6 +3969,7 @@ static const struct camss_subdev_resources vfe_res_sm8650[] = {
 			.has_pd = true,
 			.pd_name = "ife1",
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -3990,6 +3997,7 @@ static const struct camss_subdev_resources vfe_res_sm8650[] = {
 			.has_pd = true,
 			.pd_name = "ife2",
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4015,6 +4023,7 @@ static const struct camss_subdev_resources vfe_res_sm8650[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4040,6 +4049,7 @@ static const struct camss_subdev_resources vfe_res_sm8650[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_780,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		},
@@ -4352,6 +4362,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.has_pd = false,
 			.pd_name = NULL,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -4380,6 +4391,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.has_pd = false,
 			.pd_name = NULL,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -4406,6 +4418,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -4432,6 +4445,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -4458,6 +4472,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -4484,6 +4499,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}
@@ -4510,6 +4526,7 @@ static const struct camss_subdev_resources vfe_res_8775p[] = {
 			.line_num = 4,
 			.is_lite = true,
 			.hw_ops = &vfe_ops_gen3,
+			.gen3_cfg = &vfe_gen3_cfg_690,
 			.formats_rdi = &vfe_formats_rdi_845,
 			.formats_pix = &vfe_formats_pix_845
 		}

-- 
2.34.1

