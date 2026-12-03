Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316841;
	b=wLbWmYso0P53LK07aJ18QxJJEnGTJbSxl5jrD8g8kdBVzgLkpIatY6g2eht4bi0qsUCN
	 5lsdKFfdruD3U6zsMm9JQD8F0gKwZMhLJvl4vDJq8hZXDXtUljPW/aJniNR+DPmjTwKHm
	 Lt6IJoqJKUo3at4dpYeQ5q9T1lRYmNO41dzf6OvJsK2d7ocexaR1HPMqVTOIHjou1B8hp
	 PUSBiRrZtixNMG+7+/r4lg3O0tV93JYF9RhVyTAKVu6IxcaIJQKtPXOvkE2TqFgE94gvN
	 wYoXp9MP7N671bes22VUGbW89be84qlUqNBRPbtuN2fEa8NijyGH/8Ps8156MfnltBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
	b=IkmjPUZZx6hsNa3nJDRAR/BPd8CNCtY3Xat4d2DJer8OUwxZ0gcDVZzrjN1MVNpoS+Fd
	 annHEfDZpYDZtQGNhXPke3YmIBEPqRbJR6isJC/1ubrxsC0jaGIeJ5AzyTcUqTyr2tXBS
	 ufYxn/0+OINtQWTCXUUIo7Hr9h8k4p9u+IXUWICL4sVjsXn2FOmJ5FrkakxYxPHI9u0SG
	 D+XyhNGCBcIV9iFVVx5D8uyd43NgfjXq1QxgC0tj+2oIYogA491ALfIj1vIVPIQCHAsCJ
	 nIVpmNS525byjt9DDc1zmLNEw+oLtIIj5uu9UqgRxkMdovcst/xHQm9vQnUS9G+9SIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwKJcud2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5QLin9l;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBD860A5BD7
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 16:54:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBD860A5BD7
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MwKJcud2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Z5QLin9l
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3FmdoV3830639
	for <linux-media@vger.kernel.org>; Thu, 3 Dec 2026 16:54:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=; b=MwKJcud2kuLjoZGE
	sFxzG9WEhlDtzW7yLXrWpoTahIf2tFNaFvST/QM6hLfYhk4zD/s33pmSgzDIm7Ab
	n0hb8RreGoIbcyF1RWj+WkwEIsWyh4UmoSWvKM9awdrYy0gTlkj8tc/hgQ0DX/Bn
	fgG7FoBJg76dzWMa05UYh3gB69/GOKOFYl1HaSJhyxocBkM+QooUHK9EoL9nMz+z
	Z67OYZ/C9KA3w3Kkp5ipHfvej+IzaJIWJEU90Tm2Yz8aVvmfEnxnv8A0SwhzsRW7
	HaOAdStis5nDoE/1BZ33OKl+WPxcDGDMpZAs14RK9Ny3FZNcoVuXiq6G3JQNu7+b
	SW5QcQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb3g42ke9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:54:00 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-948d83322f6so1669116885a.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 08:54:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796316839; x=1796921639; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
        b=Z5QLin9lo2twz5DFojNQbVszd9ORTFA2Glg5eTssY3Kf92OmkqN8/yK0vMUR1KsOCH
         CZqOvxwmu3CfEDGcBAOHwYo617fftrSKeqKDM0qX9GSFsBbJcpBECCGPQhOkKzQxIFm/
         VuSgJU1gz7m6wZW9rItSMx2wkWSLCg5lfaphTMrbeGcSKrlbgaXP07bJO9oGRC0lYdhm
         0CGwaeIideYPziU51nyDwyAJxwNLl+uAfeqUOuo1YYej1ByJcS+ogARoXNH5WZA90E7p
         HmnSVe+9dWzQ4UOH7Xh5DMm1bpEzZU6uYTwSK/gZedemG7n2O/kP9w5nl04UdOCBZdvn
         4UgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316839; x=1796921639;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+8vnqoBlXiZutiK+xCMcDIXI7tUk7xbkIRhT8HXZzpE=;
        b=ypEvS+C2plOWWQGA5xcj2W2mqXsAk5SyE9pM2nzGqYhjZ7WbjbGTBrlSJhzlPW0YJL
         1BvefqDFIKXbKxkPgtped6tLPJIMrRk3Rme4GSGX9a54l2b+Av+IdcmuBZWXXYfqM3f2
         PTphg20LLbyeqO5IOd3kVVpWhlZ8KEPPEHxdS5wUFP4mcHjtP7YkKzvmJPzw7kcUqCR9
         nOFJNJpwSr9VnrafeRWP4R5S1AOQkEN6vVyNJwGAkImK/YfHW6/TrISuDMQL7xREn3TZ
         ODYsd9HCH9ZM/dJQJI6h33ck+WSf9vSvy/wWYGEO6WJbu52rEnVqaGlIQJ0RRnUeYhkO
         /7Kw==
X-Gm-Message-State: APuU4Z+Ca9Rs9JfGVftcnAkPJNWtz2C6WQ2aUQD7CP0UPlJ0xMM3Frm/
	EbkFMWt6yvZbMADRY95hnPQzqYqWWLC4EWjcz4FDwPCFons+N5Mx9MP+mQ865cIa6IvAZRwbzZ5
	Zusr5JRx339Me9M0f9FC8gAwnIo6Lxa7z4qi7163bN1fqNDwzEyOpK387ArrmBxIi9A==
X-Gm-Gg: AZFdTZcJFDcHZjGp+ADeBEtSxSVpxzYb89zM1IdGfAoZLuA8u8BwKx8ENCGkJJO78V6
	LUraFOXz2NHtIJBbbAtDhh1ZwlG6/SbvxpQZsf/Uav9noybZpaPHy3qq/FQ5btf5vFGU9uW//gt
	pzm6CY4V43WMMqEU85VxHVzkH5EINGLfCI+I4WackoFgr98WvXGl/UZpby0b4eZYRkr4KXpRQSa
	GkF7eQArDnVw1t8r6FGj/IW/aSwciJJXWczss0VcPsyVx+E6UDSpJ7sYZmymBC36uLewrxWLa9Y
	Cnj+B45Ck7mwnHW9bUKLoxf+0H/DRVStlyCnrSmJm6nhQFBbbJGIUb7pzVIEJOd7rOfBAhl0Sj9
	t6drjvwwk7nvOUf5Gaqv7SBo32SZmTO8tzpPF2v/E+NnBmjle6YFb6gmkapfgGAuMj3FJpOUTYK
	XteoTpM3/1nzodtnwo4dAV9RkXw8W5smtrShccOxxFMgY/fszMX9ToXjxuWYrB4a5SM8byjDo1k
	uqPeCOmcoDXyWb3LTVJ0TmZ4FpP
X-Received: by 2002:a05:620a:1b9b:b0:949:6898:2e4b with SMTP id af79cd13be357-949bab47043mr7506936485a.66.1796316839317;
        Thu, 03 Dec 2026 08:53:59 -0800 (PST)
X-Received: by 2002:a05:620a:1b9b:b0:949:6898:2e4b with SMTP id af79cd13be357-949bab47043mr7506933485a.66.1796316838873;
        Thu, 03 Dec 2026 08:53:58 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8d7csm179348f8f.41.2026.12.03.08.53.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:58 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 17:53:49 +0100
Subject: [PATCH v4 14/14] media: qcom: camss: vfe-340: Report the address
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
Message-Id: <20261203-camss-hw-ts-v4-14-c271022b4b0d@oss.qualcomm.com>
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=OaENnRTY c=1 sm=1 tr=0 ts=6b119ea8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=gyVf6RCMiO2D4750RKcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX8wQfN/do20k7
 38fLmM+gNA82A23wnCDiHd8BmSzQMalJRvaUsHZh/aE8x23UCuSRzRn0FsexhycVhbFi6XVd1lm
 nfigqVo82LXhbHIn5zrjND+A/sgvNoB20Z94L9KQj79xcAkSgAnnDKxb4SvvVdcRiSMzs+QeP6x
 A5Sh3xjUgnAQNfL2zVmmXGl0/d136Pr6ZtzNH4Vb/3MJwwW3SRPV2Psma5yvF6ZuIdUhB2XCIhK
 cgeItRJW3sX9P+SrzeO2UYI0qF846RVmfjqVBUR0HiJunalSPhU1ZC9VZn93dzP5tDuLDkmuxt2
 RZE1+saHZWopqNVDweCD8BYB8BPIbWD6zTGXkEg8qfImYZ1SRtVCpRcJe/mGvnF+2ZfisbUfQvz
 uIbdgvIuc7l80hchvB0502A2ABt/jnOZuSHO7TORQg3Mq3cN7SpMPxKAEO7BnEixLpxZ3MSfpaZ
 om63J1hBdRkUsEqQIbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NyBTYWx0ZWRfX1fqPSWAhHgw+
 v65j5KkYIOlUZ6uWlkqEswkeOakHIYoomlWNAsf1QHIFDLTwMjBInWDVTH8foE4zT0CwgKJ7/jx
 M+V7f7byaArahj4LyDA6I72sBP/lLug=
X-Proofpoint-GUID: v3SRcf6ScVxSvd41DKEgDMgOooJM9POj
X-Proofpoint-ORIG-GUID: v3SRcf6ScVxSvd41DKEgDMgOooJM9POj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0
 priorityscore=1501 impostorscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030067

TFE write clients report the start address of the frame they are writing
in their address status block. Implement the operation reading it.

Documentation for this TFE revision is not available, the offset of the
block is taken from the IFE one, every other register of the write
client being at the same place.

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

