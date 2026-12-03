Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316839;
	b=dB5yCb243ZL1mLuHvphZMWUriI6fHvtwOU9DuBtPy8L6rEVQ79jhbEbiGIkQvPUm3QwQ
	 BMN0XrDw/7qcvu2yY6PduWvpdQZvGlgCLmPhGJQB7ZFZd4B8rgcYFAb9y6QB4L8tib5HL
	 bprs8fCn5D0IEKSCHBGE7DyrrKXnj8Zb8fFrtmzhh4K4o9sllcacSnBG9XWAI0D6NGhe+
	 z/jGuIWODLnuBdKHnSw6OLW9Z5B2YbC+4qISTEqecueLvjUnhEoSLOlcjT7hJFZnlCbL8
	 v68omSsyW+/BLvIuOUJy0Z6oK9iQlIUCpTVdriuYEGJS7T2Ocx6v381v1wbpLw9NNFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316839;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
	b=ZG1IAhGihIGXredmqfX9tovp3zwZEI8XKdxYJHomsGvYz4tUE4iXE/OOho90tSgSQs7Q
	 juhUfjOvH0d8zeUBrg+gnaP1MRgDXjBv2ZQXRtHTIFx3NDYdBHIHxu7PsAJPgb1RRD0cr
	 NfZH9D4Sb1ZQvjDEpw6vY/ouCVWnXg7X51GCHidmBwK2N7hNe++sK9B0aSTq0FjPTb8yU
	 02B0iH9EIO6U9YJ6AqRv/kCoddPfH8RWhExfWqRRSjwKT1nq5EJ3ewQtugywpe+Zsrykc
	 roL3k4sMD2ArcX0PqC28gDib3EoC45hFdw6XXdDshVdSP38WPIhK+Ybfw7gT79RDSXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GYotfP+C;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pdz19ys2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E3660A3835
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:53:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E3660A3835
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GYotfP+C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Pdz19ys2
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3GrPEx1992914
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:53:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=; b=GYotfP+Ctx7zKFBQ
	NSgVzvzGaEb2c7gOMRkSv0ylXcM5wtyDtroM5pj+BUT2Z0yCfzTwNJeAvJt2TA8H
	rnPeVMFYxO/+dNFvh0L0rN6+ngVPN5LfP6D9GU3i0icDA4VY5Oiv0Zx+hD3HMDE1
	sZREENJdBaVKyBCTpfTSzI7Yw4VEAhowfr3txe7mISPEIUDJM3abq5KJWOdgQAlM
	oNP+QkkrR21hdRBhsgXJzdi2bkTEjl19nqwAKix5/6j64+zjxTiBb0awQdE1OB0g
	2jWWA5Y0cUWfvzAvz7Oe7U0THuXPj9GdAuU9RpcLojd/bePcf6LX5/JBz84kdq+z
	u1pN2Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbcbc004b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:53:57 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9907539aff7so9755890241.2
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:53:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316837; x=1796921637; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
        b=Pdz19ys26ovBazrHrATUmPizqwsWh0C7X0+FKhVhlJSe1ElhDnoEJAmtwVQa9vbil3
         AKdLp0Qph9HnPLxnR1UqO3QaLnxioOKXAVkCITejbdNiZecq73cipKcccWA4n82vlu5n
         BpVQfD3SH8noz0HnC1WswXvP5OntANeJH1uE7pO4aYP1yegjE9TCMSwDkYq2X2wsSNKp
         K7EAu+FV2GLv7gS30l801U5xhVg+XK5Dm2zS9ysvN7waoP/GxJB5o/XFQNciJeazWa3a
         Rx1V+Ol1DbJ2F1JKbR63xYjVEMUM1OtDqVaXrXBxSyFSfrjqkR6/smBMMWvAuBw5JjUb
         kL9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316837; x=1796921637;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XPMEuhnbb3l0OvckDt4G3LXWZahf/Lmg9TPD3qOqJ9o=;
        b=TErHHE//8cbdsZCqVB9XK7c9DNeWhcneWf0eK3FEtLKl2DxkxVLtkVNfzE1c2n582r
         aH94n9xI9zLMbzCIFL4LM4JrEC2wwGAXGsLEiySKJnQ9Dav/ZGJdmmDIqVOfDi8trLKg
         FKmDuhuknJTEgsDfJpyI3d76Nh36v8AND1t4Oxq4rI8Z03dajTE1V5eoeGV3dfH/xINl
         qleZb4kG7YOvHY1D7OgjjfSkzy73q2RGiYsREGgRPZVilI2jDD9yoPQKhFtDjDZuh+/0
         SayF+uvoY3/yu+eg8DNwtFnqfTPWGwI2WOUJl2btR+V9vVQ6SuQDj7Pofjm39XTecgQe
         inTQ==
X-Gm-Message-State: APuU4Z/7Q+WyRRmNAhzEoya+1nnXtYzpteIauC5ws7s60NjHDiY/pnQj
	R1LKu3Ecjht3o6SqMBZe/BzSCX8AHuYJNzrtdFa5P5yQAyZmCzKn9UviSWD3+nypsCwUdB7OvYS
	sYXPb2BUqISRHrRZB67zOyZf9uADP9Dxj/dtauGhLyt2AV5UgOR8J80wXrvWJsIM1IA==
X-Gm-Gg: AZFdTZdXWy1D88LI4RzBKGS/VgxmJRh3oSwQF5WCBjqShh2vs3/CSBJOI8yvSlrps7R
	48pGC07ujOjtVFNhMrxQ+dIb489K0L1upkew5TjVnDEgrkJS/XdZSYLUG1x4H5ANnGsWu+mPnfr
	K4Q3beouOkW3Bn1G23LrXmhcrrJnC+yABcjz9Lyd14FU4Yk6inawbosErKEo6NjDzj/DWCfM2w0
	jKy7XZBOPox+muOHXhZ3J2A/8zU2xeE7qLnxumCdqbZUHt5FOH2mvtFfNqHHXhchoGEGXqgaYSQ
	Q+imSsUEuMWofuPRdgFHI6TGYnXp+/0t9a7td3Wfy1iEcXfulttxPrxG+vQHlNeky5n80hv/iMz
	bFl9SzkA5ExoxFIAeQ7n/bbB/mVKlLs9jliWGuE15/MxlyqvCfI4C4Crq2FlN6ncVv+3krlWasG
	LC8wECY/O1o43H6u0tVB+gC9ZeSRqJlXQHQwyQY8ixZIWBdmo0G58aLH0cTniFcyY7VSBOUtb29
	llb9ImC2CHkJHn9bscl4Krq7+TC
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7d73961ffdfmr24502137137.25.1796316836636;
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
X-Received: by 2002:a67:e115:0:b0:7cc:115:ddf4 with SMTP id ada2fe7eead31-7d73961ffdfmr24502115137.25.1796316836125;
        Thu, 03 Dec 2026 08:53:56 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:55 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:47 +0100
Subject: [PATCH v4 12/14] media: qcom: camss: vfe-gen3: Report the address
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
Message-Id: <20261203-camss-hw-ts-v4-12-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: eckFdM30IkdJJBpNeDP6hvmtGp6x3uwB
X-Proofpoint-ORIG-GUID: eckFdM30IkdJJBpNeDP6hvmtGp6x3uwB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfXx2Y52regsvqX
 2fLTI8BKlobZmzLZHNn/KJm/JYUdFfrgmHs88p0qwtU+oH0UVhnJZomOC+QlieqKhVaZ5uJGGNw
 vqm6NAXKrM3etz4J9N55xbXhOdWcDiw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX+SvdE7pe4/Xr
 LGPFhSd8bzh7oJrwywWpnmCo/3wzUdOSPxulmhcLdurBDctmCRiB1kLlTCzPivTR3tiqCUL4T/k
 mDfPEcOkcHBp+QIgnf6ZDq5kLX5BT41knCPu/hC6FcIu82MXxeSIc0mRv/XXwXOsGEvBOJKryhu
 gTqYnCkJUkoWUm0LjQgf2HHLQzF5ygjnLadiuhWbQ1XMEmv2J/IMA+iBg2PJdkI9CDvbWFFvoMl
 0snumKeEpd3a16Ci+iJZfKVPxYGNb7uRnB8x3jMmsl7c8HN1GzoMBHjyq6wSp2WcNAuL5Hy3L5o
 CMSrvJ90/wr2Vt9gJu0NQoDzIANi2TZK5ShvBGfyRkbM8bZXaqFE84rb54C37gG5IJnrKGTwMwo
 gFOP76WMViu+bawAV+tBLtvf1hch5aJtjbxxhWKof5ErZ+RqWBJOYFbi6xbb3dE4fd8B/So1Dsv
 f2RGrkK8wXse1l0WI6A==
X-Authority-Analysis: v=2.4 cv=F+/C5ahN c=1 sm=1 tr=0 ts=6b119ea5 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=X4QFdrT7htE23z50KzsA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 suspectscore=0 phishscore=0 priorityscore=1501
 malwarescore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

Titan gen3 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

Extract the shift the write master expects on an address while here, so
the readback can undo it.

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-gen3.c | 36 +++++++++++++++++++---
 1 file changed, 32 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
index 22579617def78457d057e5ba413ae481843a18ad..34e4af8cf471703653afdc6d5ae33150c27011fa 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-gen3.c
@@ -70,6 +70,16 @@
 #define VFE_BUS_WM_MMU_PREFETCH_CFG(n)		(BUS_REG_BASE + 0x260 + (n) * 0x100)
 #define VFE_BUS_WM_MMU_PREFETCH_MAX_OFFSET(n)	(BUS_REG_BASE + 0x264 + (n) * 0x100)
 
+/*
+ * What the write master reports about the addresses it is using:
+ * 0: Start of the frame it finished last, written at buf done
+ * 1: Same for the frame header
+ * 2: How many addresses are still queued up in hardware
+ * 3: Start of the frame it is writing, written when that frame starts
+ */
+#define VFE_BUS_WM_ADDR_STATUS(n, k)	(BUS_REG_BASE + 0x270 + (k) * 4 + (n) * 0x100)
+#define		ADDR_STATUS_CURR_FRAME		3
+
 static void vfe_wm_start(struct vfe_device *vfe, u8 wm, struct vfe_line *line)
 {
 	struct v4l2_pix_format_mplane *pix =
@@ -118,20 +128,37 @@ static void vfe_wm_stop(struct vfe_device *vfe, u8 wm)
 	writel(0, vfe->base + VFE_BUS_WM_CFG(wm));
 }
 
+/* How the write master wants a buffer address presented to it */
+static u32 vfe_wm_addr(struct vfe_device *vfe, u32 addr)
+{
+	return IS_VFE_690(vfe) ? addr : addr >> 8;
+}
+
 static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 			  struct vfe_line *line)
 {
 	wm = RDI_WM(wm);
 
-	if (IS_VFE_690(vfe))
-		writel(addr, vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
-	else
-		writel((addr >> 8), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
+	writel(vfe_wm_addr(vfe, addr), vfe->base + VFE_BUS_WM_IMAGE_ADDR(wm));
 
 	dev_dbg(vfe->camss->dev, "wm:%d, image buf addr:0x%x\n",
 		wm, addr);
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u32 addr;
+
+	wm = RDI_WM(wm);
+
+	addr = readl_relaxed(vfe->base +
+			     VFE_BUS_WM_ADDR_STATUS(wm, ADDR_STATUS_CURR_FRAME));
+
+	/* Inverse of vfe_wm_addr(), so a programmed address reads back as is */
+	return IS_VFE_690(vfe) ? addr : addr << 8;
+}
+
 static void vfe_reg_update(struct vfe_device *vfe, enum vfe_line_id line_id)
 {
 	int port_id = line_id;
@@ -189,5 +216,6 @@ const struct vfe_hw_ops vfe_ops_gen3 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 };

-- 
2.34.1

