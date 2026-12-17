Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797537379;
	b=G9BAHj3wN0U2JEwNPbSNPj/w7zdCS5gxHnJ6SHZomLzND3wUvmlmtzo5GT5S8PdOm4cn
	 7/CgHDrB9VVf3+BC/riDjO/gs35mU9rBJ7pd2rHlx0wc1PXY43tbjbszd1/7Mm9kz4Noy
	 0jjy3dBcPQYZjcu1aDcXowNHeOjRowl29LEsxK0d9MbIoj19WJuq3OhGRRpp5pdRg5fZV
	 DDzLUunWT6Dk5ElsUls8TGn9ORjXayZTMoawYjha7VxVehjLn9nABsGjj4EkDchDOfn+H
	 XQeEChZh+UVgn20Z3+uH7bzrlD6/WxFcLNHtYJqIut7mxNcbiNWlSChnHLlX3sqWNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797537379;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=60Raz8t5Y0mZuTWPjjWmmfUgGX/JRO05kb8Xs1v1TfQ=;
	b=Bc/HV/3ZntXbC5TOL+PkU2o7S6QDxIIR9shPYb3Xs8qqosHL8QWbURh7BFpMvxFZsW4g
	 8Otl3lrLiKb6lgcFj7mW1f86E4BJMeLacQikkXU+l08Dge3/iC8UBB7ye64uQ8Ru7wOvt
	 dMl9648B7x9cmcOw0kxFgfn7l0vH2AysHtEQP8oeuCMImKOvFC2Psn1+jp8KQqXDPNaeh
	 cMNnKEroZQ19ue10IiVfW/vas7sOZcIIdt1BTM5hjusIJm35dIFf/7c269zLfYuXhBt/i
	 B3/uLu0MADLNkzPbeJAHlZn9jBfN4DcCWO1tOIWYsPwUMAU5hsxw0uSxTHSxuewXXIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4sTecAT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHZ1Zyck;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90C25606A323
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:56:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90C25606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h4sTecAT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aHZ1Zyck
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJaaqI224344
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:56:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=60Raz8t5Y0mZuTWPjjWmmfUg
	GX/JRO05kb8Xs1v1TfQ=; b=h4sTecAT07B+nxY+8TEaRHqNdy8Ay8ky89pC7Zf+
	+ybIN7m/UlayjYAvYhdWi9IxZjCVyJ33jGTflPMfM/9Z6vXeVYX5ZpRP1nq+P+ew
	X/64bm/wnQSKwr2T7iYn8aOYV9Semap44v7CUOgX/KzbZFn16GVtwFxw3ds0Xb+s
	vWS3FNMnbDnKLbyqUfCd0DQ8eIxDlzgKE74lPqxCPlckXWoVaS3teFBFo0SoESRm
	AcQQZpf1KtdYacpcrtutt0He/tfO3/4sCyvskBJ7/TRPWMslFfZWIito11BH9sn0
	Vq+TabZGX+z42IDVDFbI4f49OIqnlWFgv8cTWjpxdtxQNQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhq69e60-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 19:56:17 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94960131b4eso224712985a.3
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 11:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797537377; x=1798142177; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=60Raz8t5Y0mZuTWPjjWmmfUgGX/JRO05kb8Xs1v1TfQ=;
        b=aHZ1ZyckfolDq39YJLAqU3+9RL5cHawYI5HDvh18BIPM4X1A8N4NK9/ixmu1l8Fo08
         /Q8s5jDrcIzXUt2oM0SjbVIBBCvUlk0Js8o9ztiO+Mnf7AbthdYMAireHaIrZ8Nl7IKX
         pZvuQN8DS9SKhkBz3fbui1bL0g9R2n9trHWLBAqsEUQwhVmBGnAF18ollgrLLcCUqlQz
         JAUCaw8gpQX4vMDYlJG17kEnf1fBkT6OhRc9J9mG/tCLsuaBngj4zXaL+sYiDpqTnqnR
         u9+Hsf1wG5XRvQTd+TSQOXbkcR1pP5IjqXV7suUDxO5MBXYsAQTQ5z1yaFai3WjD7lhY
         Fu4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797537377; x=1798142177;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=60Raz8t5Y0mZuTWPjjWmmfUgGX/JRO05kb8Xs1v1TfQ=;
        b=2TrW7Ey6WLBCuoarEKRe2/q5U7urFfrAYSATcfNKRtVR/wAB3S2KBmFDA57+zR2BM4
         wpXFV1/RBTwPkeRM9xxBYExnJPXoKCRCfAlvCYwmCq+eAI57IwJaV3ELc0YG1+CMJHTw
         D38+428jBm3tKWbS6FTONrffkM5vYZ04XaV4q7Q6hysqCo/PMNByp5RPOlSV0wrwesBb
         4AodqY7ko54mq761ysLILamhCvLQqT70KK6SZ6Y8LGDvKe+u+43r71mXC3LjM7llzYs1
         154ZG1K8s49VC9ZG8I7t2+KOr+hz/a8CahCo5ouUQ4GKabWe065Yrmni6pgQwvyI5crf
         spfA==
X-Forwarded-Encrypted: i=1; AL+hErEQFOzMdEQPhtIK7eBEN72jH7dZybUKDbQ1wSBPzvAqBq5jnHv2x1INXRrKRQcX2uj1x9hNPauF74ILtQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG68qvUhdQkV+moY8BGh++g0A1T9CDsX9OOqAVnLEDgMoSPun4C
	6S2Q1j7HgEsbuyllWXLavVEaV7Abe52Boe0vCgc54p4O6EDmGLET7ecW6JUAuGnDjOgajW61NlX
	Z5uRY9ho9dznom57W/bie3MYB2ETYHpxA7TDD1zQgdL7wXDKrkpBSjzA4frJWAwcgXA==
X-Gm-Gg: AZFdTZc5+msBF6Wq48GqcCcIcN2xejcBFrJbkyoFn76DpmX3mABGszVF/M6yQUvDw3t
	nwW/kAdFQc+Aj+GfXHNiWOGH/UHmWG1wDj1wNCpo4A8jGq0S3CHxFij68F1so8J0bRwzGfqa5XX
	sNuzoq7r+S/v1WQtpH1HajuUDFlgbxwMGzJMBRwySwHw7nYaaDVum/l4eDDpsfa57iaDnBMg35L
	9RXthmzS78CkJeDEH7ccKw59uxPdMfllp7ag9HL/u/Si+ld6JipryS4neh/r5MQ1EZ9msRkqZwa
	Dhm7pDXi1qxbiDJ1u6RssOiemwVjX5Gr/FhUN7oURsDM4lN7d/2Sce1mI1g/qyAw5f+5xraL8OJ
	L/khr2Smc2/pSmgD8yMj4LBTek/9yXxf8HAH0VWJqX4zlGxc0nmAowussP5EGJC+MvcCdv7Y71s
	7vzs6EEChTfnIkvyXmBu8BL2Y+thQrHDrgjxKM3snf2mzDmtqBm2y7k2ByVbOTc02nnV7g5fTE
X-Received: by 2002:a05:620a:a705:b0:93f:dea:3b7e with SMTP id af79cd13be357-94f11b00946mr422703985a.24.1797537376578;
        Thu, 17 Dec 2026 11:56:16 -0800 (PST)
X-Received: by 2002:a05:620a:a705:b0:93f:dea:3b7e with SMTP id af79cd13be357-94f11b00946mr422698985a.24.1797537376043;
        Thu, 17 Dec 2026 11:56:16 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm2006540e87.28.2026.12.17.11.56.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:56:14 -0800 (PST)
Date: Thu, 17 Dec 2026 21:56:12 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Robert Ijtsma <robertijtsma@gmail.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] media: qcom: iris: add Iris 1 (VPU 1.0) hardware and
 SM8150/SC8180X support
Message-ID: <4oikpiwwg6mmma7egfbhjq42zwjblywhlxea2qlzpqxolf4gxc@lfevq77pxgsy>
References: <20261207-qcom-iris-sc8180x-v1-0-cea59ec42c95@gmail.com>
 <20261207-qcom-iris-sc8180x-v1-2-cea59ec42c95@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207-qcom-iris-sc8180x-v1-2-cea59ec42c95@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX+Pg4Ie9uA8Kc
 R15vKBEKfo8EsLu16LbXPsWzl002QLWsmgIo87+yPYqo6bwM1v4hIcUxP8edZXN4mUKCN2OqGub
 4qh7aVRonFSd4uiYf9DVAxQMRhQ/UmAymrmWDZUb0merYHtrk36j/sdvehtFsneD95SlcKIO2I2
 0Pey7UNVlJcx6SPX1vCZlxUEcNAlJ3sh7FDWAd+pnJD2u9E6dXPdWwXoC8AQrGAz3vj0C4OB38r
 h4RO8r7GTBQBUJesEMRUE382zBWgU7i3z4bnghuFLb/N9NgDFsYjo8D2+yb40FfsgxBH5nfaS6F
 Ytb5I4zG2MO0GIaylCDnxjpaUDiyfU70PKXEYA5Jmmzgz+/7zx54QuQTnouwp3hHV88hLeX/jwJ
 VZ6n4SDQU+/DoOtV7aboq/x9jUf0azStUWSVnIH7rcyzknstP4I+Acx06Ew3PNNoSnb88eV6v8V
 HEA0jlJGoGYQHdNlOSg==
X-Authority-Analysis: v=2.4 cv=fK+sTpae c=1 sm=1 tr=0 ts=6b243e61 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=pGLkceISAAAA:8
 a=fncJcGorSRmko83gZPUA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OSBTYWx0ZWRfX7C6ePEFUAUBj
 bEdgF7YFBhH0mpDc29MoCn4q/62dbL4hrk3fs7cIE4eptIaNI73/j/Rn2W3LP1GeK0phS0Zl7JT
 Wc9kz9fxaaDczcN3bUWsRIA9HbvbEZI=
X-Proofpoint-ORIG-GUID: YbSaYcfuAY2fhJSNmZ4N5dW-8EC6rvni
X-Proofpoint-GUID: YbSaYcfuAY2fhJSNmZ4N5dW-8EC6rvni
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 suspectscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 spamscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170079

On Mon, Dec 07, 2026 at 07:58:48PM +0100, Robert Ijtsma wrote:
> Add hardware and platform support for Qualcomm Iris 1 (VPU 1.0,
> HW_VERSION 0x5010002f) found on SM8150 and SC8180X SoCs:
> 
> - Extend struct vpu_ops with optional boot_firmware, raise_interrupt,
>   clear_interrupt, and prepare_pc callbacks so pre-VPU2 register layouts
>   do not disturb VPU2/VPU3/VPU4 code paths.
> - Implement iris_vpu1_ops for Iris 1's ARM9 controller subsystem
>   (CPU_CS at 0xd2000, CPU_IC at 0xdf000 with H2A softint BIT(15) at
>   +0x18, WRAPPER at 0xe0000 with A2HWD BIT(4), WRAPPER_CPU_STATUS WFI at
>   +0x2014, WRAPPER_CPU_AXI_HALT at +0x2008/+0x200c, AHB bridge sync
>   reset at +0x64, and ARP disable via CPU_CS_VCICMD at +0x20).
> - Add iris_hfi_gen1_vpu1_data and sm8150_data (2 VPP pipes, H.264/HEVC/
>   VP9, up to 8192x8192 / 138240 MBPF / 3888000 MBPS, firmware-queried
>   internal buffer requirements) matched via "qcom,sm8150-iris" (which
>   also covers "qcom,sc8180x-iris" via DT fallback).
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---
>  drivers/media/platform/qcom/iris/Makefile          |   2 +
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c   |  27 ++
>  .../platform/qcom/iris/iris_platform_common.h      |   2 +
>  .../media/platform/qcom/iris/iris_platform_vpu1.c  | 117 ++++++++
>  drivers/media/platform/qcom/iris/iris_probe.c      |   4 +
>  drivers/media/platform/qcom/iris/iris_vpu1.c       | 328 +++++++++++++++++++++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c |   5 +
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.h |   1 +
>  drivers/media/platform/qcom/iris/iris_vpu_common.c |  21 ++
>  drivers/media/platform/qcom/iris/iris_vpu_common.h |   5 +
>  10 files changed, 512 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/iris/Makefile b/drivers/media/platform/qcom/iris/Makefile
> index bbd1f724963e..42813c6d02e7 100644
> --- a/drivers/media/platform/qcom/iris/Makefile
> +++ b/drivers/media/platform/qcom/iris/Makefile
> @@ -12,6 +12,7 @@ qcom-iris-objs += iris_buffer.o \
>               iris_hfi_gen2_packet.o \
>               iris_hfi_gen2_response.o \
>               iris_hfi_queue.o \
> +             iris_platform_vpu1.o \
>               iris_platform_vpu2.o \
>               iris_platform_vpu3x.o \
>               iris_platform_vpu_ar50lt.o \
> @@ -24,6 +25,7 @@ qcom-iris-objs += iris_buffer.o \
>               iris_vb2.o \
>               iris_vdec.o \
>               iris_venc.o \
> +             iris_vpu1.o \
>               iris_vpu2.o \
>               iris_vpu3x.o \
>               iris_vpu4x.o \
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 1f87cef986ef..d00123bb8737 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -849,3 +849,30 @@ const struct iris_firmware_data iris_hfi_gen1_ar50lt_data = {
>  	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
>  	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
>  };
> +
> +const struct iris_firmware_data iris_hfi_gen1_vpu1_data = {
> +	.init_hfi_ops = &iris_hfi_gen1_sys_ops_init,
> +
> +	.query_buffer_requirements = true,
> +
> +	.inst_fw_caps_dec = inst_fw_cap_sm8250_dec,
> +	.inst_fw_caps_dec_size = ARRAY_SIZE(inst_fw_cap_sm8250_dec),
> +	.inst_fw_caps_enc = inst_fw_cap_sm8250_enc,
> +	.inst_fw_caps_enc_size = ARRAY_SIZE(inst_fw_cap_sm8250_enc),
> +
> +	.dec_input_config_params_default =
> +		sm8250_vdec_input_config_param_default,
> +	.dec_input_config_params_default_size =
> +		ARRAY_SIZE(sm8250_vdec_input_config_param_default),
> +	.enc_input_config_params = iris_hfi_gen1_ar50lt_venc_input_config_param,
> +	.enc_input_config_params_size =
> +		ARRAY_SIZE(iris_hfi_gen1_ar50lt_venc_input_config_param),
> +
> +	.dec_ip_int_buf_tbl = sm8250_dec_ip_int_buf_tbl,
> +	.dec_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_dec_ip_int_buf_tbl),
> +	.dec_op_int_buf_tbl = sm8250_dec_op_int_buf_tbl,
> +	.dec_op_int_buf_tbl_size = ARRAY_SIZE(sm8250_dec_op_int_buf_tbl),
> +
> +	.enc_ip_int_buf_tbl = sm8250_enc_ip_int_buf_tbl,
> +	.enc_ip_int_buf_tbl_size = ARRAY_SIZE(sm8250_enc_ip_int_buf_tbl),
> +};
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_common.h b/drivers/media/platform/qcom/iris/iris_platform_common.h
> index cddab9a9c375..1891b1b28d8f 100644
> --- a/drivers/media/platform/qcom/iris/iris_platform_common.h
> +++ b/drivers/media/platform/qcom/iris/iris_platform_common.h
> @@ -55,6 +55,7 @@ enum pipe_type {
>  };
>  
>  extern const struct iris_firmware_data iris_hfi_gen1_data;
> +extern const struct iris_firmware_data iris_hfi_gen1_vpu1_data;
>  extern const struct iris_firmware_data iris_hfi_gen1_ar50lt_data;
>  extern const struct iris_firmware_data iris_hfi_gen2_data;
>  extern const struct iris_firmware_data iris_hfi_milos_data;
> @@ -66,6 +67,7 @@ extern const struct iris_platform_data milos_data;
>  extern const struct iris_platform_data qcm2290_data;
>  extern const struct iris_platform_data qcs8300_data;
>  extern const struct iris_platform_data sc7280_data;
> +extern const struct iris_platform_data sm8150_data;
>  extern const struct iris_platform_data sm8250_data;
>  extern const struct iris_platform_data sm8550_data;
>  extern const struct iris_platform_data sm8650_data;
> diff --git a/drivers/media/platform/qcom/iris/iris_platform_vpu1.c b/drivers/media/platform/qcom/iris/iris_platform_vpu1.c
> new file mode 100644
> index 000000000000..91e6422a2781
> --- /dev/null
> +++ b/drivers/media/platform/qcom/iris/iris_platform_vpu1.c
> @@ -0,0 +1,117 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * Copyright (c) 2026 Robert Ijtsma <robertijtsma@gmail.com>
> + */
> +
> +#include "iris_core.h"
> +#include "iris_ctrls.h"
> +#include "iris_hfi_gen1.h"
> +#include "iris_hfi_gen1_defines.h"
> +#include "iris_instance.h"
> +#include "iris_platform_common.h"
> +#include "iris_resources.h"
> +#include "iris_vpu_buffer.h"
> +#include "iris_vpu_common.h"
> +
> +#define WRAPPER_INTR_STATUS_A2HWD_BMSK_VPU1	BIT(4)
> +
> +static const struct iris_firmware_desc iris_vpu10_p2_gen1_desc = {
> +	.firmware_data = &iris_hfi_gen1_vpu1_data,
> +	.get_vpu_buffer_size = iris_vpu1_buf_size,
> +	.fwname = "qcom/venus-5.2/venus.mbn",

qcom/vpu/vpu10_p2.mbn

> +};
> +

-- 
With best wishes
Dmitry
