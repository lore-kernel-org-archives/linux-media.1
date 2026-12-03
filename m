Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316840;
	b=CrhRn+Qe7xHQIQwFww0Z3mcIwKTJ6DvP03G149XOOcb4/6egeI4StweWGdxCnbcYPR1L
	 asDc+7OUvOdoT7dj1+/3cSlxufpWRl9IpMfIEyx+8PIfoi5AcOwb165062WkKt2cqoZDt
	 MG+rlgspd6WEWkUfPR4w99/4eqRzq8KRfHSv6DqiQPJrgeZMJI2RjPvsx3Ovs0XVUCUGK
	 GSX3qJP7SgvQ8EdsKD6FNeGqyh27XnjbJWk1qf1iZOyx795YYc2+NGCTEiWvekRa34cKY
	 EAmMwy4PvnanpeaUkmAr659Jryeu6Us4NxCdrGt7t40O8ERNRqq08MLShh53yTpekLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
	b=C93m4InANi9X8s9HvAPsVMSN9NOLwORj81Pwbirq9LKlocOWMug//Urp10lBbpKN/2Bi
	 HgSV0J+zauhSPWB/JWqD2Fzs9Pock/f13d5lchPgMyNvTJMqUMEgfE81k4GohJ2I9UUio
	 uWXG6QldAGN3vHJu1w5IcR4X3P0p2xFNI/7yVZg0iEl+ZzDstexjbPdU5vNd18RMugNu1
	 UXyAyqg8+jGJOvSDD34Ri9E2Ey2PPXJic3kjUFxzfyzGOYuMMwF0pAj1oerAw3lGcYh7S
	 ZHV4lki+EPlz5D0iqcff17rk0nBh4+i86kx4QDSCCycLg99KCUvEdViTBxpc2hssdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW018YrW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao6dCTIp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DB2060A261C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DB2060A261C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MW018YrW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ao6dCTIp
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmR8F4074271
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=; b=MW018YrWk/4KeDFg
	e3XwwMB+2G+IYHN4rObAygKSxzOYO9JXK44JpHjBxKnyik7Q5RFkshCcTSc1JVdp
	wc5H4ZQb6uHNxhyQKjim3eS45CDBOAViqaJ+1Lvls3MBMlFPfaqeKUcJTl954XjD
	ox8v/nmvvdCNohdnNGTKnvSoN3WQwHtpLxB0cWgXk8CJTYFMFKFaPkK0jdg2rB0E
	RywRe+a6IbHNij2QiZrbHRP4ozPy8RPeF48C1rABkLxLqpO2/jgQ1XqfQpSvpO31
	ZXo0w3l1NJYcoec8G8jJ/4rpFtx4JIbkK8h1J3iCMc+/SejNBs1jrG+WipMc/Mz9
	zNq6PQ==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb1y7aybb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:58 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e6e78e025so7244654241.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316838; x=1796921638; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
        b=Ao6dCTIpsq+Ec2m20cjZ2EdWlUWTwnye9bSHwZDHkYZLbivRRNwFFemxyCik1+GaFT
         KS9rIt99Mokx9cQxXfD3hNnjnVN+XEUjRCm2sxlUgRpOYYCbKVor05zuryVycXuZDYwj
         7rKNhWR1eI8SYrjwESN2UGzqb08zWzh3c+AJYa97xFAUn0ayzUjfQyY5mhMzlGFnhMq5
         DQyFy+z+A+RuZwMeNdxS9RUqzQIrW9v8m+vbdMQIrtlKNqCkJ2B/Y4driwRcoaWe1t7/
         ipcw2DWPxsFiuyQjoN2jI/XuzWqTJ//eY55a1BBSRbQQWqpZHQa951s6rkTiGaYjyQeZ
         7/og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316838; x=1796921638;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NiqiKWn3ieqOT4fnJ0ulQNXchezxc6ACgS604+CBz/k=;
        b=WNB1skf8aARXGgPygukTmEwOfqu23uzj+iot+jQWOzD3qmHpwFKx+Hfxpbx+PDAtS6
         CfLJkc5ZlOiPu14fgu3X2/UaIBD4TSreQJxUyoMh9NxQLqo1R/SYFtH5WKS9QAojcUzH
         FUkW/87Nk1gA1XUjnY4SLRb+UPSncMZcsEkRL4TOtL+ShlWXW0Fjy0ZKbu5g8BpXi7x9
         L5exye5ZiC6An25iPY9kDZQkw2fDp6FM5GpQ++DEXBW00xrshmilWVNq5+em2S9Sjpzw
         181Pv1sHcpZQEZxX2ckFbdhOpNChOMyVHbNkWCVT10rFk8homC0EgQ6kZpnmLRNplV2s
         g2Eg==
X-Gm-Message-State: APuU4Z8aGYOJO3UTrqapce3dYOMjj8bJ0JT32QIdjk3hN3xJgfGBVVa4
	nhszjqVF4eUdvhsMeGwlnjEyKv4+SfCIjfazIyJcioUr3KGR7+AhFPuvr1Hp4IeOJF7TfQf6ZV2
	W2WzajR1VBVEz12AfzDNFFwB1grkuOs1PbsOj6tm96tXuzsH3zbiEp/SZDFqIZaKEaA==
X-Gm-Gg: AZFdTZdpAtMIfr/bgfYDP4SVwIX/xR0MQQVn0d3BsbQ4kvN2nOHL7KYypbAU6z3DK+Y
	zV7ZjjSbiKPcuRfcgmKpuEGT7+KmNHPwMPFH59H/yDsEJZ5J+B351irJBREKb4DJybxXRsgIZ46
	VT0gELcHHAoUq2kmbrmQRyxMPTgqAFmTu69PzjSHeisI6yfIbQgHmQXE7k2fUQG2dagSgGBdauK
	qVNWf1UMxCEQUC9fGxviUuHRz5KStbL1AeqGjMbGHIeGOpdzJBkZRNlADApaWLX62WmCGAGPDhb
	kVoVh73iikCkdGTV2Ntoy+VcX54mOmAmBd3A4LIes74PiQRl60AGs1hlJ3zktKMcW9GYC49ZXPj
	41kPrlN6VEYBpwKOdOyOTYsUhNNwDv8aym4NLcvfKZQXQ/hveHxXBBugBPjb8VwJFIZybInxXXm
	QCE2/yFCOkW/kKgXG3xqz6aFQDldW2Lo6IlQQsJLWWSYQTR4kMA4TQgHzO43axy5toUxR+ph72L
	YKoi2rqZCGuaNieOEi2V3rvKyP+
X-Received: by 2002:a05:6102:548a:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7d7393ff5a1mr29743260137.12.1796316837978;
        Thu, 03 Dec 2026 08:53:57 -0800 (PST)
X-Received: by 2002:a05:6102:548a:b0:7cc:2cef:b330 with SMTP id ada2fe7eead31-7d7393ff5a1mr29743244137.12.1796316837500;
        Thu, 03 Dec 2026 08:53:57 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:48 +0100
Subject: [PATCH v4 13/14] media: qcom: camss: vfe-680: Report the address
 of the current frame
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
Message-Id: <20261203-camss-hw-ts-v4-13-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXzFWzwG2xmmwk
 gfUBbjchmbtoONmY7tbhQbfz4ggpjuTHENJiTvRJNdTqHdb11V9QKwzsPepsjIeDNRUEcVy0KpD
 N9DC1B7fBqAn16TlU7GPacOmdp5CmXSmJroZSoZiZlbK2E4DKKQD0UKByXJisObwNQOCKKAi1b+
 Ea19Y30cfS/yBiDP/9jJg7rZ7FG+4DlRgM7IMpA1a4koKg3IAMcMJIwpcZtW0ZdirZv0XOsyJZL
 M5GJRaodCP6LUYTldPPYNDa2HYbdJmACCNpOP3qooRj5zluAjK2WFOs/TO67NBGzHvqZd8LQE67
 Ec6e3LOUgpPxMxUhziTay3aV7+1BbQvNu8NUIVjYZ2EhU8ixjlII4RBsmplgfA5fIkeuFB8oisL
 ntwXNAWkzG1k9u7sPmS27GSWmGQu+8wM0YTybernqoAo/HBAJc3HJANNnPyhcH4QprSovYQiq6Q
 9I7JGI9gu6Qt1wPh5fw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX/bd3feXYVo/2
 I7aRdMMZAnkX3AcLQVQoeLhnPtButlm+pGNSOtubkp1uPzHUIP56JP9kOtGtT6LBM9k3StLGxfj
 ZqMeEa8+uSMGhomqLJUc93txmUiyBOY=
X-Proofpoint-ORIG-GUID: jotZaVlv24DtSBt2_SLb3py_XRr0NMgF
X-Proofpoint-GUID: jotZaVlv24DtSBt2_SLb3py_XRr0NMgF
X-Authority-Analysis: v=2.4 cv=a+elZkSF c=1 sm=1 tr=0 ts=6b119ea6 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=qUNMMjP5CtFENEkIioAA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 adultscore=0 suspectscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

VFE680 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

The block was described as a single register, with the wrong offset for
the lite variant, whose write client has one more register before it.
Nothing used it, replace it with an indexed form.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-680.c | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-680.c b/drivers/media/platform/qcom/camss/camss-vfe-680.c
index 99036e7c1e763a07c077e4ce024f3da2575a95e2..984621c1ac5e9083fc1a0581faafbd5772f5e5d0 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-680.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-680.c
@@ -54,7 +54,10 @@
 #define VFE_BUS_MMU_PREFETCH_CFG(vfe, c)	((vfe_is_lite(vfe) ? 0x460 : 0xe60) + (c) * 0x100)
 #define		VFE_BUS_MMU_PREFETCH_CFG_EN	BIT(0)
 #define VFE_BUS_MMU_PREFETCH_MAX_OFFSET(vfe, c)	((vfe_is_lite(vfe) ? 0x464 : 0xe64) + (c) * 0x100)
-#define VFE_BUS_ADDR_STATUS0(vfe, c)		((vfe_is_lite(vfe) ? 0x470 : 0xe70) + (c) * 0x100)
+/* The lite write client block has one more register before this one */
+#define VFE_BUS_ADDR_STATUS(vfe, c, k)		((vfe_is_lite(vfe) ? 0x474 : 0xe70) + \
+						 (k) * 4 + (c) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME	3
 
 /*
  * TODO: differentiate the port id based on requested type of RDI, BHIST etc
@@ -152,6 +155,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 rdi, u32 addr,
 	writel(addr, vfe->base + VFE_BUS_IMAGE_ADDR(vfe, wm));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 rdi)
+{
+	u8 wm = RDI_WM(rdi);
+
+	return readl_relaxed(vfe->base +
+			     VFE_BUS_ADDR_STATUS(vfe, wm, ADDR_STATUS_CURR_FRAME));
+}
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 rdi, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -238,6 +250,7 @@ const struct vfe_hw_ops vfe_ops_680 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

