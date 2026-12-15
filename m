Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330322;
	b=sFRQ+vpRmZPoceWT6oCYVlR4jtW+7P9os/f0FtAEtfIYSna5gNtklRQbbbcfk/C3ri8j
	 0fgg2JUOsHOChAiCw7D1EspsWxWiq4s2O0Ofslzaz1YoBlQgoQwmXDSq2PP5tDw9hf2KZ
	 Q8tRUBB0D4g6c4m/CKudMwKLgWZQLVLGBfNqetRHR2Fz2PkbdS9vqn4PBDzx2yMv7OcRb
	 qpnrX2SB+MXFivr6doqXtiYDwxHg0L4olgBTnLJou5uvc5RXa+hkX4hHi7OYWkWwUZEga
	 G5zuft5VGLvG7qPOyFvYk6nD6+7Fggp60Tzq/8RpGPn93uoG6PiNfV1JoEq/Ajo6BNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330322;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=;
	b=5shz+TcM79k+OpM6KAFaDIy6Eud5fAIF/soUKZvZrpPg76JjN5Rko85HbM9ZIT6Z+YrZ
	 26tTJhciL3L4myoeuAYSho2stLqYN24lgrbKiMyyE8vI+tJrp0MoQMVr5/FrV4j9Ffgia
	 m/UTy5wmcaJNZaD5xO53phuxn1ANFwzdYKcXV28crz+m9ineL2kjPSb9ykt/EBY8WV7eY
	 TO7swBKK1PBoL4pyx6QhO2oNGtIBNsf22QmZ/U0ofoatdVBZceHfFKAOt+1mlNlvAcRGt
	 rHQ82iFzi04WkjMYltl5L9zDHYgOfWB2wqyj3vOqti4abZ/F7jDE0HVuKGh+vsP17DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CqM0KQKl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQIlX6+z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 749AA60A260A
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 749AA60A260A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CqM0KQKl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iQIlX6+z
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9KYnY2932270
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=; b=CqM0KQKl+yv087Ro
	twpJF64SaipZ/mpdETygrkesJhzw7UOVBLLbpjesxiNTu7h9zImXeiEiljzKdok7
	iaBdsYWtBY26LlC8xFJFqfWrhLCeJXvOqFYzAz6Mx03ipupvjkaAD4MMpPpDh5pW
	2ppirmcrE3UhNmtbqaakuQromkdl++QTP+SzR8s1/fDBrSD1FX8nolr4e1DzHw7N
	amq5dP28HfQeJWU3bdcTMwQ7MEvp2LfDGGI9J2PZ9pE4bB7VF0WtFmTKI9VV2MfS
	7bMzAYmCRu994AeNEh5eLT5T6N/GmbHwH2bKXu3LPz0PO7SiV5IB6PeE3E/Qmje+
	aOZq8g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd51q0q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:20 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56022179fdcso9537271cf.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330320; x=1797935120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=;
        b=iQIlX6+zCt+jT09Vq0ufLFrMYCZfX5rIg035jb4ERo6aPTuH+iFiSCtAUNJqOJSoR7
         G2Fpgyhu5j6890tpe9QKJUkCiu0KCuvqePXjsATJUtUszYaRu1jBa1SJr48+gJg9oHGW
         hh8wfcM+R+YnF+QY2GvPdCswwcnuBJiJfxndHWNc33Z1ERfHJFhddk44ioMb8NWMiWkg
         gkZ0hbtduYiPllZIQOMUpG1gGtkSgRO+p1HRy+KIfw6oALQZtS9na7szd8Hrn9sZ669T
         ub+piA27H1eO6SuVCc3UbPn+zhWQgZxzitvMSoaNIkgDTjS+7G8XaTj+pwgV8MXciWg1
         D/cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330320; x=1797935120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rQ1EqcKV1RRGLoHpRvzfLxjKDnbfZ4VTItrB45dOOKw=;
        b=ROYDaeDvxpTJE9HaQWuaJXB63sTaZEs6D6wWSrT7IN5mUc2uuQv2RXCF59GUEhiovd
         ajHq5oJ9I631Pypl6ueVwbo+Kf359nngWZm0eDvozgRucme/HC5MM6IpAGBlgoDTwM7w
         J66Fugp70x0+cXtw2Zn5alwroE/P0J739v0Il4EIHxTHt65ihKVRva+NUimXP+ioW9x8
         GTjf3TJ/nIaofxTH5f4xyglwbkSZnNGxW33p09s2Oy+HbYuqSlxpTxyhsuqOOoFFyzRx
         X2VspWeDLe4upbx1bbYJTIhK768ZG8f1/TWrHCvIvi0bhOX7uxuq8cWUca01aDeqHGwy
         RS+A==
X-Gm-Message-State: APuU4Z+BVEClqjehv1Vm3lHCnMqMWJ8sQNvL5i87LQoUz7+fdSXfqheJ
	PbCcvJ+t3EillVrriTNeI60mfZr4I/HhROetaJKkjI7vk9LKnTcdDZwXfaPeL7TEL8Dk+jsScel
	zZM+o3ClpXyoNmESbOSjI8gILwUyqx820snVr9yK+jh1dEzGRNcNjdpXRZXfJWTPuDw==
X-Gm-Gg: AZFdTZctg2KVEB32Vkn3mUf2ceR2D9GQdvESK42TQhlr7YSIA7BhIBswhjrt2EKhVAl
	CLwFwEaVBQpdN633GtcEiQKHAb58Xl7IwPWOVdNDpFPq0QO8PTvdjffdgGdCa2cna7vALt+M2D0
	cRIM2lX3s7+jTqx+voB6FohHYqIMlUpl3tNjQXG9xr2dWgsJdguwM4tNMSkBuIDZTQmCEjL67bA
	GLZQqJ2BIZWSo/skMZm+Hi/LdU+jfG5i1H7nNswP4uoXmsnxcdozyMUba+1tMGw9q/zQXdI/6Dk
	t7QH2F9fn3aJ9Wv04Bu1qWDT32mORHp4JPklJs5B1smwyZFK87jMdJanVebdlk6l45R5mvp1+bD
	1uyDlMVX+V+TdBlNnx+CZ/QdU30A6vHCBE0IuolscohEqray9pdritld+fyuFNcW5oXAVBTsjOp
	XfmdeVZC/N90nxXMO22DWyg/66pWE7F8KrEq6gyTZDSYie77lJeYnsWuQjnKaotAzElzjuOCwzR
	0FE3CFnCIdq36suqK8EZKzdF/O0/tiChBnN+tQ=
X-Received: by 2002:ac8:5e53:0:b0:560:2b42:6530 with SMTP id d75a77b69052e-5602fdffb0fmr31950281cf.21.1797330319681;
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
X-Received: by 2002:ac8:5e53:0:b0:560:2b42:6530 with SMTP id d75a77b69052e-5602fdffb0fmr31949891cf.21.1797330319083;
        Tue, 15 Dec 2026 02:25:19 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:17 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:02 +0100
Subject: [PATCH v5 11/15] media: qcom: camss: vfe-gen3: Report the address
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
Message-Id: <20261215-camss-hw-ts-v5-11-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b211590 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=AFpWEeHPgrG9LB-NEt4A:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXzmvMrPCRo/Qi
 Ux38T5dYz5s1CSWqhy6Bw/D60sxyDqNDyS25kN5PxZb2IQsmi2iVy1im4VZt9edW2Ppuw1qgqIs
 4plQCqo3ScD1RNQ5kqxUlduijF7oNIKsn/ZHyw0OiSQS8UmsEj5mAgndBrWkswFkPXRElp0RXXw
 dMYomjpj0vzhTmyI3kQ0R9L5xtiyZmwCQs6PMkUsopmH99HFUFs2yUDqPv7hZXWodtOjplB6zc4
 CjbdRdNyXLGxk0pmRJjFyrwFBkXyoWomorf3GLd5fG4KJmLWV7KfAAn4E8LqhtFuLEeQ97o8ZGe
 zmR2BrjzfZ5xZEkdtcHH+p0b9fwlgAAtqILo3f+tS36kVOXkfWQpVYXJaE4ggJEWCt5GhymDzgH
 AwMOpdvxe/+z7YqX98WdVUIds6MkTnEuvnHl5JBo5PkCB5nFzWbpbLEnZW7qt8m5d3nOyMTCHfp
 U1LDUrIlhjNMp8tGdcw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX/8SFsqofF0ip
 giBD7qQ2ChmLqObMCLEYN5MPylquH6Lrs5GWPH1TdtgCv0oPiuHMdJjkqxBgqR/jcHn54gjYzu0
 RMoh5BRYXvDRs2ipaMdaPz4dKs47ME4=
X-Proofpoint-ORIG-GUID: y5b7L8EDWECfiNT6hhdMdM-ujrkPN41s
X-Proofpoint-GUID: y5b7L8EDWECfiNT6hhdMdM-ujrkPN41s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

Titan gen3 write masters report the start address of the frame they are
writing in their address status block. Implement the operation reading
it.

Extract the shift the write master expects on an address while here, so
the readback can undo it.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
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

