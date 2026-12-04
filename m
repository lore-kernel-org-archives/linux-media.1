Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796408733;
	b=ghFoltYp5onibGS94kcwDRWzG+gEM85dCl/Mz64YsSc+RQM39XH1pHvcnxCnnpskxnrv
	 EAmbeJEU75g6Ws1SJgJgw2jZ8eBfmWc5PT0LkFnSJdqXlvIrLIw5iC88ht4r09WCGlWhQ
	 EqLubXwsjQknfxrdZpQFZJ88ySS7OePV+9LEYfCRxmSKUQy9NNUGJdpTtLNtmJ+pXsLWU
	 8pje9unf/ZyGeEZ1a71hWPfKzgUxFbM4rh9bBtD3ltS3zI0c5tsHNg29wixmAx48waZfO
	 MkTIJugkKkur2p2+qADlfnZsQbssquIu9+P9joUolOuXkaxqx68pEsQJrrwgGYTZ68w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796408733;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=;
	b=Yz5NhUJc5dH7wVbPxxEKJTH3BHAjqfkALmyBWqocV2N9KaFUEjc9oFEox9BK1bQGJIuu
	 Aa0vpruH0mYZO0ZnwRvGG4M2JcIq98Q3jjPCrSTXQlB2FAfkGj8wYneLq169DwA2TUAGS
	 NmdajJxq2CytBl+hr9M84X+TmXw9p827s36jlCkQdn1FazjB3DOGxycAR12vwtXpRfeFW
	 Td1X6MAhnDATbzq+e+KHDmCP8CNXERKFcNbYyhwU97GCyRf74Xgdm1IvmqAnm+rVDcnck
	 Zt29JCa/sFICSh+GAoJ4f8DBa4CWiplFYn6pIoZt5mo8Imi40IBMvMIOnHUUCsHTvBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwkaDAPI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZiFJleiG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A51606A681
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 18:25:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A51606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lwkaDAPI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZiFJleiG
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4I6vJo245994
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 18:25:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=; b=lwkaDAPIrnW6iere
	U2NgYLfQ3eXt1kZHcBY/dN2vCD3BddyKuayesljAy8F/HHEDum2oBwVkb863F4+M
	FlxJFZEcOGROZTm7U9DESWhC8KMchNlj12p2OR2L1lZQQSsRaJu/1UV2Us5i/tLr
	4Otx4yT2xDMmNpAynvr9hABAXHYpFV6YLRNMvmmHQ5U9UziX+hcLmtfV61LSHVZZ
	lrYojpjuOtkfFNR/VIiPdtAVipAOIBY3OsOxB7SWmv6WKu34otkXearsFoaFH/Wa
	d3fn9oCBB/kBTnKO5obK0TrIksM/HLhkFfzq557qO424XV2WcUxY0nrqeGH5zuRh
	j5IjyQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s2gm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 18:25:31 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94a75bc3ba8so185259485a.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 10:25:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796408731; x=1797013531; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=;
        b=ZiFJleiG8udBelgzDyBXr1O30sO93LLWWn5y/oSMMoBxXjgQHZNv1dYb5xlRGqntxc
         LH7rmAnrpm6fHH58OUBEQ9sRD8h5S9vJpbugMVC60thpdiTOqBvsIkvLenZRC7I+5QLu
         wd6yFh7D3y30sg/k5P+WUeLr7UlRHGLN2Fpzp7nJC0++cMb14lxSAE9ljLzniyv6YAg0
         gFr61xbhK9PLjSMV6/dGOtRcNWY3F5i9515ODmAG1wS8n6YQ6Br6u5QGc42xBc+reGxS
         Su4wecQhty7vif/8du6VcCvC/Y4h+GX3IIPddLUFYE379suTIm0wmJFqC8aQe4fmk87y
         h9qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796408731; x=1797013531;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IC8FhbTguYEFWAlzLZrqKAmWFuNRyeLXIRC1tMFQwlg=;
        b=U/1O/1EByQMVFG33jYsRbPA37BtEetX4NQYQ8i2Yca38RId9uyInyWfLznSOdfxKxN
         IwyDE8Bp/JNlJyxXftuLnUEKm+pwmXsco/sAhzieA4h/KMcB7YLy7tmGNSxXGaL5mcuR
         sG3/m9bGAzQynOh58iVLqNBovDyH6vslBMNLS1ap4kRpUlNySdDrM3XzZPOIaUcNYdqf
         CisHhxITidXc3VTrlz8TGQPv64459yA3qeLieBcxFrcRXeP6vFEEyNPrv/eAwBSYP0Je
         x358b7sRcg3JOypvET1Y4DN59SH46c29zRWhBCH3TriIwFZ+IlzTtNS6sbrQ10cYlJQ7
         Xcpg==
X-Gm-Message-State: APuU4Z8u3E6x+BQZWJ2IBwvo/+F6xJy6vAfkOzPr0TTFQxyJDexJStsy
	ORuVn2CLrJmlM9EpQsHng23iRYgUnXKCmYdkNVVswnbWI45L1eHyMMzCrOajlHuiRynOYfdsS7V
	7CBbhwqzoorF93SWiZSZRGp9ZS/1x3hohu8xgi9iDaHAsGkK5DJJeDCRZwX1xk8wz8Q==
X-Gm-Gg: AZFdTZfGQRGUhklg7vd5XqAhQoTn5qYM42VhHwpV4Lo+2q1qX5CQAvB9o2zQbkC4Iq8
	ukg5vng/MUZR5na99PPyj36GgdR/+qUJ49jf+LNRgtTrpCc0xuKWROe5X3DYdnXY9yxJTEON/UT
	hPJpy2T7awf0ufybxEqnk5ZR1iV+MVJe1GExnnWJE117i1HWTly7t5nMsIzfGLU4FgE0g2gjjv9
	Z2jN0NtSkuAT0yhqqe9hNBP0h/R5VXdPA3Iup2j2O8c1KXvc9ZYOlJavGyD6S2xAY/Mbyf61NAV
	mbLBucH8hNJfz8PRv9XwcVh4fldDBMU07aSs7hfHw+GRcyVO0EAoK4qDTR2/LzBB5yhui53rE9Q
	3HOPTfjy8hcuHHVEnDRgQoITqiAoV0u5FKKsAgmv3/eKs5O0SwiOKZUCABaaFoR9h8HIUwH5obQ
	JHJc79ymW272z0mLYIj8GFuDSCJ7q7y48Z1GnSmrqLdtBDQWhf3PPebrOXFgtJfQ==
X-Received: by 2002:a05:620a:130f:b0:949:7b40:5678 with SMTP id af79cd13be357-94a82ae8372mr440191185a.53.1796408730563;
        Fri, 04 Dec 2026 10:25:30 -0800 (PST)
X-Received: by 2002:a05:620a:130f:b0:949:7b40:5678 with SMTP id af79cd13be357-94a82ae8372mr440185485a.53.1796408730005;
        Fri, 04 Dec 2026 10:25:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037ac7fasm9647221fa.25.2026.12.04.10.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:25:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 20:24:52 +0200
Subject: [PATCH v2 11/13] media: iris: move the encode format list into the
 firmware data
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
Message-Id: <20261204-iris-vp8-v2-11-462f9b48d246@oss.qualcomm.com>
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7190;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wjnFGnh5QlW2VeWPDXboc4yfvHVy40UehKCfHmYGwHM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrEwV3IbbHSKWOpoFoTdDyMyYfQRHjUOTfX0T+7
 4WnhaIbLUiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxMFdwAKCRCLPIo+Aiko
 1Vd1CACxbh7whl/LDhsdM6zALGrsXtDl/CWqjB9hq8GpxECyi4ErgzMTHlIzihleGwDjQlqn1PD
 H/XUieMGQHGecmBPkVyjdiLvrr7VUqNs7gFAvj/PPNHKogtMtsErlltCwa3M8vuEtJIILONgJN/
 Tv8ZXvRKma1P6PuialprkgH32SfM4vpFrsYHQwpCCQdLQFOO7A4Eg2wHjBXY5tpQ1sjBqC/lpf3
 sIrmIregJ5oAfFPDWtIB5dwO4TbQmE/gPMCHwWqsxKBGkooRI3lDaYxaLynTey87q5oX6T2ONY4
 dPhsnSpj84hptA82NVvcXX9MbYYLqLhoHP4FvDM9hdPOKbUf
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfXwMsdUKF5QP0+
 XzknvvHAgO0tgUw2Yq3DbAMLYCI+dWxY+8iIVj0TFXyE13TSDOAQVVe1PXVl7NuZdv9VdZvuJAo
 WINtrp0Y/RikbNKJf+47ppATWLNM+9Eg1NIqOL11A/5oFkUm6YzTQCXRyEsGWwPYilHFuD0RPfV
 wfUlDuWs5ByzIYsj+C2iyhWHqNDx+uvGYmp4vvDbT6GvswCA9fJAkIwVb6Fa5WcctkQ+FIrYXJP
 mMy6WEjG4wjUY6RPSGfno2cw62z5QCGutCfGZw+Q4KS6ncNYeoiItqXLOvCme6mqWUJNEmID99r
 FLUVZyF6qZcY204bdUEGqlHX1qHXVNXU0jPbHnOxRJthUThWoAXCMsGWHWH7wD58Yic0EQrrxJM
 D78BDgT/YH6X6wTsx2EJhkCHhd7f98vzFtl83lWzl0rYCfgyQY4wKxzlHgpIPa9UGGR+i+GUOK7
 9+HyT1/3LCprxyuEM6g==
X-Proofpoint-ORIG-GUID: riTHApXh6rrUG_gadU6z2xOjFzVit4WN
X-Proofpoint-GUID: riTHApXh6rrUG_gadU6z2xOjFzVit4WN
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b13059b cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=HL6VEwRMo4r7e0D8wfkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA3MyBTYWx0ZWRfX0bTV5HF9AMZb
 WGZufusHEyAlfjqUWU7DDB5DXLrbZgRGuEq7lKafygYwufHiFk4bMWmfKmhBrzTic8u1XQWj95x
 NhZ1nGUu/OEiwQJhKNcy+mShx9e3iPI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_04,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040073

Like the decode format list, the set of supported encode formats depends
on the firmware generation, but it was kept in the encoder's built-in
iris_venc_formats_cap[] array. A single static array cannot describe the
different format sets the same SoC exposes depending on which firmware it
booted.

Move the encode format list into struct iris_firmware_data next to the
decode list, and drop the static iris_venc_formats_cap[] array. Each
firmware data instance now carries the exact set of encode formats its
generation supports, so the formats advertised to userspace always match
the running firmware.

No functional change: every SoC advertises the same encode formats as
before.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_hfi_gen1.c        |  9 +++++++++
 drivers/media/platform/qcom/iris/iris_hfi_gen2.c        | 13 +++++++++++++
 drivers/media/platform/qcom/iris/iris_platform_common.h | 12 +++++++-----
 drivers/media/platform/qcom/iris/iris_venc.c            | 13 ++++---------
 4 files changed, 33 insertions(+), 14 deletions(-)

diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
index 613ca0497716..d3f579f43153 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
@@ -467,6 +467,11 @@ static const u32 iris_hfi_gen1_ar50lt_dec_fmts[] = {
 	V4L2_PIX_FMT_VP9,
 };
 
+static const u32 iris_hfi_gen1_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+};
+
 const struct iris_firmware_data iris_hfi_gen1_data = {
 	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
 
@@ -477,6 +482,8 @@ const struct iris_firmware_data iris_hfi_gen1_data = {
 
 	.dec_fmts = iris_hfi_gen1_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_dec_fmts),
+	.enc_fmts = iris_hfi_gen1_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
@@ -884,6 +891,8 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
 
 	.dec_fmts = iris_hfi_gen1_ar50lt_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen1_ar50lt_dec_fmts),
+	.enc_fmts = iris_hfi_gen1_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen1_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8250_vdec_input_config_param_default,
diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
index 539e5352763d..604f172797a9 100644
--- a/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
+++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2.c
@@ -2126,6 +2126,11 @@ static const u32 iris_hfi_gen2_vpu2_dec_fmts[] = {
 	V4L2_PIX_FMT_VP9,
 };
 
+static const u32 iris_hfi_gen2_enc_fmts[] = {
+	V4L2_PIX_FMT_H264,
+	V4L2_PIX_FMT_HEVC,
+};
+
 const struct iris_firmware_data iris_hfi_gen2_data = {
 	.init_hfi_ops = iris_hfi_gen2_sys_ops_init,
 
@@ -2138,6 +2143,8 @@ const struct iris_firmware_data iris_hfi_gen2_data = {
 
 	.dec_fmts = iris_hfi_gen2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -2207,6 +2214,8 @@ const struct iris_firmware_data iris_hfi_milos_data = {
 
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -2274,6 +2283,8 @@ const struct iris_firmware_data iris_hfi_gen2_vpu2_data = {
 
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
@@ -3165,6 +3176,8 @@ const struct iris_firmware_data iris_hfi_gen2_ar50lt_data = {
 	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_gen2_ar50lt_enc),
 	.dec_fmts = iris_hfi_gen2_vpu2_dec_fmts,
 	.dec_fmts_size = ARRAY_SIZE(iris_hfi_gen2_vpu2_dec_fmts),
+	.enc_fmts = iris_hfi_gen2_enc_fmts,
+	.enc_fmts_size = ARRAY_SIZE(iris_hfi_gen2_enc_fmts),
 	.dec_input_config_params_default =
 		sm8550_vdec_input_config_params_default,
 	.dec_input_config_params_default_size =
diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
index 5709f6dc2996..a949feb6202f 100644
--- a/drivers/media/platform/qcom/iris/iris_platform_common.h
+++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
@@ -283,14 +283,16 @@ struct iris_firmware_data {
 	u32 inst_fw_caps_enc_size;
 
 	/*
-	 * List of coded formats supported by this firmware generation, used to
-	 * advertise decode (bitstream) formats to userspace. This lives in the
-	 * firmware data because a single SoC can boot either firmware
-	 * generation, and some codecs (e.g. VP8, MPEG2, AV1) are only supported
-	 * by one generation.
+	 * Lists of coded formats supported by this firmware generation, used
+	 * to advertise decode (bitstream) and encode (capture) formats to
+	 * userspace. These live in the firmware data because a single SoC can
+	 * boot either firmware generation, and some codecs (e.g. VP8, MPEG2,
+	 * AV1) are only supported by one generation.
 	 */
 	const u32 *dec_fmts;
 	unsigned int dec_fmts_size;
+	const u32 *enc_fmts;
+	unsigned int enc_fmts_size;
 
 	const u32 *dec_input_config_params_default;
 	unsigned int dec_input_config_params_default_size;
diff --git a/drivers/media/platform/qcom/iris/iris_venc.c b/drivers/media/platform/qcom/iris/iris_venc.c
index 2f2c56bf9122..91749e580d5b 100644
--- a/drivers/media/platform/qcom/iris/iris_venc.c
+++ b/drivers/media/platform/qcom/iris/iris_venc.c
@@ -80,11 +80,6 @@ int iris_venc_inst_init(struct iris_inst *inst)
 	return iris_ctrls_init(inst);
 }
 
-static const u32 iris_venc_formats_cap[] = {
-	V4L2_PIX_FMT_H264,
-	V4L2_PIX_FMT_HEVC,
-};
-
 static const u32 iris_venc_formats_out[] = {
 	V4L2_PIX_FMT_NV12,
 	V4L2_PIX_FMT_QC08C,
@@ -111,8 +106,8 @@ static bool check_format(struct iris_inst *inst, u32 pixfmt, u32 type)
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		fmt = inst->core->iris_firmware_data->enc_fmts;
+		size = inst->core->iris_firmware_data->enc_fmts_size;
 		break;
 	default:
 		return false;
@@ -143,8 +138,8 @@ static u32 find_format_by_index(struct iris_inst *inst, u32 index, u32 type)
 		}
 		break;
 	case V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE:
-		fmt = iris_venc_formats_cap;
-		size = ARRAY_SIZE(iris_venc_formats_cap);
+		fmt = inst->core->iris_firmware_data->enc_fmts;
+		size = inst->core->iris_firmware_data->enc_fmts_size;
 		break;
 	default:
 		return 0;

-- 
2.47.3

