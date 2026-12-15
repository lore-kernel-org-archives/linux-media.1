Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330325;
	b=J0B85tqDYJf1fBZgvNZN9+0V8uJ8Z5S8eVr9ec4hjMPPVwns/5DHv4ksjgCPF004UZum
	 sZfec7xAtx2yYFf/8vFSaSGiVQcxjvx3V7VLaeLNKUXKAzTOTpbuJ6RV9GbcX3kp5R4Ai
	 ee+bEgoeZ74OX1414NfE2ON7f7IBouJEjzWp8kZ12YkEmeBEyKjd3cyYGPS9bntAW+0uM
	 pdGC2KXbQGLEGulcpfGZDZtq02SyflfefR/5oYrKg4Yzcy5N3udleLAZjksZI48C5eyW1
	 AzjYdWcI8eD4rpfbOiGnjY4ngwpQlmb6BvdVSoKRUMAK4669PLuA9rnygr+DzJNDcmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330325;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
	b=dWJpxN728gsEY4pUQNCLvIh2ozGMJOQuyrN3LY+nT+UBSKx7q5s2vkE4/MEjAcgfvUfV
	 r8xddouj4g+7IcRTm7QaWQYpZEeGjc/2gc95y6YlJqBzDh4IqByXmBnfRdgdmbEg4ynqL
	 7GT39HSjMaOay7XRfPbdvw7ElVsAbcr9zWHvQCPRs1tVvCatQEqIdtN7skDQTNotaae+8
	 rRTY2wBGlC4698waP4QhnbLfwBTPN1AYFZkJBVoaOFKsudK3wll4UAgOdLAJmYB85NbMI
	 Kt0r8kyM6g84MZimK4zc91lWSqAF+XxL2Ci+4mtKFkwucy3Hph6NyGkfTYkDJCsvrFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGYN0x7+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi0D+b8r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6367606A696
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6367606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NGYN0x7+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gi0D+b8r
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFA3uFW1465427
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=; b=NGYN0x7+UjM03H+I
	sehfT3J1cVRbSlgdCJc4pMvoG2LTsrUVtaepQca/Qeji/R6eiCWmuaTw0ZGmi8NP
	hyAQu9JKwyM57IJ5z2anik+MPSIV21x5zmHvY8YDKkB1+25CO+lOeSex6lftPWpt
	YyWmvYGjxr6Sd2SHVtMgTycqAYh07MbZF8EgukhW62UqIGUXdMLRMZYq0bFYa7iC
	X3waY+FU5HsObJd+rp8AenN+wQN6q8Dosnjx04WsIDUpV9r2MBIq5hxsYH2b/E9O
	r4vWQvXdWp1OesCB3yH2kJlXhVNms3f4xVBQi5iKIVLmkmKJ9I0B8LxknmcAIGaY
	3zlm/A==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjxy41bcn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:25:24 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55db3f05536so8786351cf.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 02:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330323; x=1797935123; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
        b=gi0D+b8rb5HK7GktrZvTNYb1i8deiCDim1kijQLTOgGuftakt5XnVuS1CW7QRPqMMw
         afIoe6x7f4hGKudRe/i1RTGSztHy+/Niol0hiCJC0aqjNRMloMVQuShvlExkqMRUdlAV
         eLkpsxqjLW42U5FOYif0pa3bSzv4JpFWz+g/h+Q5nONzqckWFmA0eMZUBTncyOvbICGi
         d7iq196r4EXYbq5xhmbT4vySHvCy6FQgmfdb20FMxzLW+w94p8Ezr3/qcP+e7wjMHPlN
         GNQ7ePRtOHURtRr6wWbiaVbKwc6/3u8t4YA0S89YPTI8qCG4mkybKuqI91hC+aDJU205
         Kn5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330323; x=1797935123;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sncVQRL7TbbjVI4uDZtOhOsbj3mtiBFLUEkdT2I0bAU=;
        b=ZUUHRsHzw9JqBkyuxGej2ipJaJCMl2shlxLiwx345i5KgaTEJF20nWGJICs0F21y6N
         oYZqdY2W/wYFuHSEHooAU/l89f+L9xmeZ0ZQsNbFBBvh+7AolDF9hEFEnbg17uihffVh
         XiAXe8ZwHRwmvljYzEcZxxP8n42+w14PKVFCG8NX8MwIkyIouYPyLq5fU2AmMn37/Sqc
         jNh1fg6Bmvg25S6v6MyMEEuGNDSe9y3Qtny3HQRwwnp01XEZv/KatqPV3Uc/eGi0Tf0t
         xqLDQnp2D4PwfYAZiaTi6Xp3lLmWlSAu8TZS75m+s9G5kw/1HifpJbxmkxzCtW/28hfN
         f/tg==
X-Gm-Message-State: APuU4Z8EnbvlauzsNYVzS5ALFLGOVOv8Oyu/n6B1Gb6Qto+spIHSgkyO
	+3P6n9JEysD89RafmT8K1TI1IPd4TzpqbegmGQrOrD+qN/ElDT4s2uP861R5pEnZ31pK35BtfLc
	cuzesObdRLDS8eFaoXliM3JNZiERUewJtzr5uPflqUKSoMUYLIUNwxO9jxEXqUGmwEg==
X-Gm-Gg: AZFdTZf/QUWnvY4MhvBds4bSiHg371h7Kh8mmsGXUU4NwHBBQ+99fARfTb6xz+jneeL
	yx58tOhkn0bBT/WHiJCfCkuD2VQdEj+gwplyw1mVjK6JzGBmJSpoj4YXJKGHFZd9vhVRmfaq17m
	0LfQWg93kyD920ZnPepE1hTsnwxF4RP4Y+iSeIXPhen7ChcKOj1CeIrnJO3ro/2UP6gIyeRtkWI
	gMXe/3XLCUBMpyxjXh0r2DL9WTB3WXLu/WtlumVgh/1yrwbZTAunMQNRFhE1Aq6tdrUPEDgrMv3
	9jEsB5HTvBUFBtY2FkqU5gT+Z3EH2wO/rhIKLOb2mTk1Lf9TFaYK1UpayefVZvECOyfxzEPC3gh
	Md5BAvi5Vlmk8lF+keYsBikS71XynDRI5FeUPeI4EMkIKaHCI+NcImu7VESIb05AVIU0W6m5u/T
	a5iymheZF8iqH2dL+qr+Onid2/u9C+z8Zsa0mNEtWe2qYMTyRr6a0f2d59w/a6e6VxPEaxh0Lhs
	3LBD4i9HnnczrKJzov/qEjQLfLneM/MS8/px+I=
X-Received: by 2002:ac8:5a05:0:b0:55d:8136:2260 with SMTP id d75a77b69052e-5602fe280e9mr29917981cf.74.1797330323059;
        Tue, 15 Dec 2026 02:25:23 -0800 (PST)
X-Received: by 2002:ac8:5a05:0:b0:55d:8136:2260 with SMTP id d75a77b69052e-5602fe280e9mr29917751cf.74.1797330322527;
        Tue, 15 Dec 2026 02:25:22 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:21 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:25:04 +0100
Subject: [PATCH v5 13/15] media: qcom: camss: vfe-340: Report the address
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
Message-Id: <20261215-camss-hw-ts-v5-13-122f2ea5108f@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=c4Y+0h9l c=1 sm=1 tr=0 ts=6b211594 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=gyVf6RCMiO2D4750RKcA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 3kBynbhN_yuHKtsCn0NhKHXkS1qIDkp_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX38GOo2mVZ5PI
 YG0JpUwlF9Q2LUPphhw+ydFgFkSuLpIZeQGKJKZmvCCbVt2ciUJ61/KEj6iQ65iFTZx/G6Ye5Wu
 QSwJcrDKcTqp40uHsVRNRH7FIuQlkSj/POMNrXzyMVRksEs7i3LzEzsIQXvNVFJW4D0ecg4hbEU
 0ObIkl/KqcrsVJ7E8TmWprZ4jNYHpSzsRMs3UmzFRu8NCSELZ2kMOWQR6+chQyoJwm5nwqUPYWF
 5kX25hhdSWokfZjGmsNHapM8M+aq2yADpj0A5cgpccOjBRMQEKQbYaqtBDUCQ6WM4KYfI9z4CQ3
 mKf6hwfDSzfNgvqv2T1uTSFXd13sD/TzP0i1S3ETjofkMBLHGqcv7k4zgxrTFia4kw0Qaavd0Bb
 ZDN9yjQdw3KrOVRoCDc4v5ERf4Da2ChsNIyR3OBAWVE3Gi8m/1frDqBH4EFJJoKKdt4B4AyPF4q
 WovdoWJCpMQkXNvMrkA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX9xr0MXLk+5gw
 9WPOwxvxSlLMAM4OTiXSGIPPahwvMnC1f26ByEyO+sv7Bbb6AW7kORe+vqFnr0VEUCaJSgUKsnp
 dN9NaLdL/+MN+W5szdpyvBJH1CV9WSk=
X-Proofpoint-GUID: 3kBynbhN_yuHKtsCn0NhKHXkS1qIDkp_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0 priorityscore=1501
 adultscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

TFE write clients report the start address of the frame they are writing
in their address status block. Implement the operation reading it.

Documentation for this TFE revision is not available, the offset of the
block is taken from the IFE one, every other register of the write
client being at the same place.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-vfe-340.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-vfe-340.c b/drivers/media/platform/qcom/camss/camss-vfe-340.c
index 2526d568686db06a233f0aabe4bc176e4c440ea5..00bdcef55cf2afa43c4dc829c918ce43fea8b9ec 100644
--- a/drivers/media/platform/qcom/camss/camss-vfe-340.c
+++ b/drivers/media/platform/qcom/camss/camss-vfe-340.c
@@ -72,6 +72,8 @@
 #define TFE_BUS_IRQ_SUBSAMPLE_CFG_1(c)			BUS_REG(0x234 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_0(c)			BUS_REG(0x238 + (c) * 0x100)
 #define TFE_BUS_FRAMEDROP_CFG_1(c)			BUS_REG(0x23c + (c) * 0x100)
+#define TFE_BUS_ADDR_STATUS(c, k)			BUS_REG(0x270 + (k) * 4 + (c) * 0x100)
+#define		TFE_BUS_ADDR_STATUS_CURR_FRAME	3
 
 #define PP_CROP_REG(a)					(0x2800 + (a))
 #define TFE_PP_CROP_CFG					PP_CROP_REG(0x60)
@@ -257,6 +259,15 @@ static void vfe_wm_update(struct vfe_device *vfe, u8 wm, u32 addr,
 	writel_relaxed(addr, vfe->base + TFE_BUS_IMAGE_ADDR(client));
 }
 
+/* The address the write master reports for the frame it is filling */
+static u32 vfe_wm_curr_addr(struct vfe_device *vfe, u8 wm)
+{
+	u8 client = tfe_wm_client_map[wm];
+
+	return readl_relaxed(vfe->base +
+			     TFE_BUS_ADDR_STATUS(client, TFE_BUS_ADDR_STATUS_CURR_FRAME));
+}
+
 static u32 vfe_packer_format(struct vfe_device *vfe, u32 pixelformat)
 {
 	const struct camss_formats *fmt = vfe->res->formats_rdi;
@@ -378,6 +389,7 @@ const struct vfe_hw_ops vfe_ops_340 = {
 	.vfe_wm_start = vfe_wm_start,
 	.vfe_wm_stop = vfe_wm_stop,
 	.vfe_buf_done = vfe_buf_done,
+	.vfe_wm_curr_addr = vfe_wm_curr_addr,
 	.vfe_wm_update = vfe_wm_update,
 	.reg_update = vfe_reg_update,
 	.reg_update_clear = vfe_reg_update_clear,

-- 
2.34.1

