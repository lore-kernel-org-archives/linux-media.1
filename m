Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797886546;
	b=pLfU9ZmhydEWLGzDE9vs7uQ1Vghcr2tqMVM8+0Xj6mYAK/8bR3M0oNiHUJqg/AaaHdGq
	 vpIGKWY2nkLwsTti0XJNneEuGm3V3JwjKOVd+rIB23wSL2A2rS4O+mnSXcWh994b5gZTd
	 3oJEsH6mzWPqP0i0++KFJlNqOyU7/x1Hu0qMNAl8NJnIbjvsoL37BXjSrzdDVdiTqJ7+7
	 rMH4ER6250PV7fnD5PxcEvhHExhjt+a3TudxIut955FTu3dP1FmXYUyK5C6UU3FVy8J5h
	 exVsaIwp4AFQynr/iOklRWFOjVmZOi7mxGsfTA5QY72yYnEpfb5GTGH/iihmphclCKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797886546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+tHR4cQ6CI0VOWO48vrLZpkIbkkXTNg+ZezGrlgiECs=;
	b=H/jG2FiH6IeBlKH94FdzeqQlA3pPDV9GQGqqf4ApD7Bch0aGGHumOqfZEMVr89f4HKWf
	 mzNpA7qvpBfMRzM6aPISivtqbg9oMEapvlmu6sK7tqcIp9/CRL6S30Pfv/ec/LnIYH18z
	 Hf1CW9n4XxKpi4Oq/mqW6A6qS7BZvM95JEXAJX2iPXmOr/p5VxG4yj5ocwzlIjTdoNdcR
	 kdqHj5dfcnmhcjRwr1pqzh0rwB5rHZxlUjC1bt+SfC9vvOAru/WOSLw+Li4a6op9ohnRh
	 jefmtRhDk6paQAEdtjvE8+JFAVGYEE+H+E5wGBP2HXVvGEPF0ABg0T1pS5VZ0ul1Dbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d0O74gpb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SDq8b9hG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2416D606A330
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 20:55:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2416D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d0O74gpb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SDq8b9hG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLJc8584029414
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 20:55:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+tHR4cQ6CI0VOWO48vrLZpkIbkkXTNg+ZezGrlgiECs=; b=d0O74gpboHv8GPCq
	3Av4JFzjpuqROhCsS6OxoOofqoZl3ECFL3rniu/FwWMv7jKbdoeMGArWrWIzZ0SQ
	X6CW8jHW0l/vQPn9NNW4S7+g8uiRyf/vGXuk8hV9ymznE1xk0NrDs/9jYpi2r4Lj
	yufeMg+hBk+mdyuESuLlHRWsNJ/Fs2Ygz8Kz0vKxJHvcmWvyyobsaW6jMzDn7cyD
	jxjEoXsrjB3tvH8eDS5WYiEyfDnZXsWDqdl4hYo1RrcQm5dF1dqmkjckhU99mohs
	GM4m/MSeXE7WM+eC1T/O1I6AKTJGZivgr0i1JWk4fMbHgLikGLm5Ph9aFxAzzQuo
	svaESw==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3ju2mg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 20:55:44 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b5d5f27b91so49376c88.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 12:55:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797886543; x=1798491343; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+tHR4cQ6CI0VOWO48vrLZpkIbkkXTNg+ZezGrlgiECs=;
        b=SDq8b9hG8b7kmLARFzZu28g/urhZhke2ODzJPRA4tMNTI1gyFjOI4FfHX3xF2WaeOd
         2yUkw4TbrUQfgwzCnfDZNG6sH/I3Wx5N5mE0posnzD3veJYTS5U3jEpNwMSARWSPa3Gy
         4UJt9xleqmYZ2DP1CMaT1qK1Wfyb+dVkO9NnHXikt2c1R+Vu0lrd06y7FlV4wShg0gO6
         DPd+ZBQovrpyupjFrhbS7NXgIC808kJMr6Pn+P3BPkRcWCfET2qaD2Pvgd83xdWNpIxo
         bClx5hYamhqpUM/snclTsHsbR7GKdWpLFkb1jloqh/0lf+wngsoj1t3C7UhpG48ft27y
         cw0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797886543; x=1798491343;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+tHR4cQ6CI0VOWO48vrLZpkIbkkXTNg+ZezGrlgiECs=;
        b=vXaOGylOKk/61Y0cgOO7yofzYKzviA/ocQZcZEA779s+yJ8cAJPp1E4Vlk1O3umP7h
         lGGWmmDaYgB0I3O74rVGaNRsFB3aPWi9GxSTgFybU3YlJAsfQU9HyK0qntr+LHDZQRSL
         ixjyanN4eRLO2pZTJHGmKDRVg3eU5c5wHePMxtMM5vvXXQvx2ei9yub9GM2PcFW4ripu
         nMCtmvfJpArWpzb+CMffdDKHNZz+zL4HTChq5gpyFgVtXQ5TnRvSV47yDgx2AJly+85m
         6M7No7PmoTfnY/Gx0J+17ONpnUeV4mMD7oY+snYMc+0/WBtEO95z2KC7FQfmqGq7Y+2l
         M0LA==
X-Gm-Message-State: AB4q+uHCX2IBEuvoOFVc5xIq57x09iW1NE5FSR+Vv67uma8aTCNqGdhk
	NUFjflx4/ksVo6LwEUlZ518++3i9MR86X4Zg355QuNysfRpj/T4lILTf1xcsfXUZdOaFtJuZ9nE
	/PD2kbbAkQNUd9UudCcowI/fyyZUXbKPskosrROkaBW3PxHwHCI8PJXYH+iaWgi98RQ==
X-Gm-Gg: AZFdTZdiXB3YYiFnvGZJkF0P5++K/OHk0503Kx5GaaaxVWmmpyorHqCUfGkx28Rkptw
	5poSmcvoIFrMXiU1aC15p118P9eKdrmqGVWXA9MA9lCN37kJ4a5Ya1f6JhaKVoGgeGXStnDmcGF
	vmh9s6fAKOtVoItv87X5U8FGhVBrISIy1cS1+4MmBVijuwYD7TOyX9Yvv5cliWzWMuEokfKE+Yk
	m22Bn6q3fddMI81O14DJ1qL+6GwAKWhQ5kUrYNyl0aChghIyIbUKRH0AoG3853XKBd+8OyCHI/J
	pMh85FHOrTR/GfeFF5VTbcxTtVzrdNACpKHtnkTa3/NamuhmU+oDudJBal0+LKLrR0+jYDVMm4v
	m0FpDNDtIyp4B/NjnesWHbQvT78UwAf1OZvv58DS3qnaIyLxnI3QvwXoiI9a7jpnBhUniQ3O/VP
	zZ6R3M3zJ9rLSlvpfp0hUPkKHAhFa4TtNQNcyuyrw=
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c1c3519bd8mr7843456c88.19.1797886543329;
        Mon, 21 Dec 2026 12:55:43 -0800 (PST)
X-Received: by 2002:a05:7022:b052:20b0:1b5:f642:c9ac with SMTP id a92af1059eb24-1c1c3519bd8mr7843429c88.19.1797886542726;
        Mon, 21 Dec 2026 12:55:42 -0800 (PST)
Received: from [10.62.37.63] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb45204sm26811486c88.6.2026.12.21.12.55.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 12:55:42 -0800 (PST)
Message-ID: <7a3f240a-2cdd-4f65-80dd-1d532ba51f4e@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:55:41 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] media: qcom: camss: Fix frame height clamping for
 line-based video nodes
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov
 <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        stable@vger.kernel.org
References: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261221-fix-camss-height-clamping-v1-1-08f4bd28eec4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OK_9l3dnO_uk5Yjy7Bj4h7FoA38Lg6ue
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDA1MSBTYWx0ZWRfX769Q3LCLlOyU
 mFZllMx0qrpnjTGPPGyAacD+bx2ZZ7G4c7g1eUFzOTy2z5mDXHDuKrAPFAlt/BSZXd/AP/NhsT1
 lkjKJuH6XHWZsgFP+XKXl5tTDlP8C5c=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b299250 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=o6_F7G54ZOg0XrE7OcEA:9
 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-ORIG-GUID: OK_9l3dnO_uk5Yjy7Bj4h7FoA38Lg6ue
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDA1MSBTYWx0ZWRfXwSm45kDCiIz7
 cw9OXOwoxT7MmHrn0eNUVc40idgdPf2ACXakKDYby/NYpynW759eRIXL0SBWqwO5v46Iqy0uLBv
 uv+vHwJvm4aqYRYYxkGmQ28wZufmvfc5WoB0rd0TpaOlCdQB8awgLECOrRUxNq0ZUFRQ3RGwQiM
 qSfcgxf38mwmq0wU+wYVZOYzbPJqaOCnZlrIYVW67oh8qOmgI+0NgcGANB9D6bk1a8R+sdoURXP
 NbZZGVQLd9foXA4QH5JxJDlTMOkWM1l5hL9eM7WkwcMTy6RndriYl2ImbCbsryj7Ty4x9UzpywE
 dE9Hkne3WSOWlV8KKwiTLBOfu/TkB96HQedxlX1nTYuvZiYBn55mbO7MMG6i5L9+eMFkQuySqPW
 kWbh6SD2EYhj3RSB6IhM390Csa/g64LlEKq3ZWOqksSTaC6IPGk2Zw1D4RXm+nuzZ94UvDpMLrR
 Kpd04nc6p+rufP3IxIA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210051

Hi Loic,

On 12/21/2026 7:41 AM, Loic Poulain wrote:
> __video_try_fmt() unconditionally clamps the requested frame height to
> CAMSS_FRAME_MAX_HEIGHT_RDI (8191), while for line-based (PIX) video
> nodes the plane sizeimage is capped to CAMSS_FRAME_MAX_HEIGHT_PIX (4096)
> lines.
> 
> A line-based node can therefore accept a height of up to 8191 lines
> with buffers only sized for 4096 lines. As pix_mp->height is later used
> to program the VFE write master, the hardware can DMA past the end of
> the buffer and corrupt memory.
> 
> Compute the maximum height once, based on the node type, and use it for
> both the height and the sizeimage clamping.
> 
> Fixes: 7b4aff6f8104 ("media: camss: vfe: Support for frame padding")
> Cc: stable@vger.kernel.org
> Link: https://sashiko.dev/#/bug/linux-3a25c105-f8a3-4839-9583-7899449acf5a
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss-video.c | 8 +++++---
>   1 file changed, 5 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-video.c b/drivers/media/platform/qcom/camss/camss-video.c
> index 678d1cae8dae..02f339ace4a3 100644
> --- a/drivers/media/platform/qcom/camss/camss-video.c
> +++ b/drivers/media/platform/qcom/camss/camss-video.c
> @@ -476,6 +476,8 @@ static int video_g_fmt(struct file *file, void *fh, struct v4l2_format *f)
>   static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
>   {
>   	unsigned int alignment = video->bpl_alignment;
> +	u32 max_height = video->line_based ? CAMSS_FRAME_MAX_HEIGHT_PIX :
> +					     CAMSS_FRAME_MAX_HEIGHT_RDI;
>   	struct v4l2_pix_format_mplane *pix_mp;
>   	const struct camss_format_info *fi;
>   	struct v4l2_plane_pix_format *p;
> @@ -494,7 +496,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
>   						  1, 65528);
>   			sizeimage[i] = clamp_t(u32, p->sizeimage,
>   					       bytesperline[i],
> -					       bytesperline[i] * CAMSS_FRAME_MAX_HEIGHT_PIX);
> +					       bytesperline[i] * max_height);
>   		}
>   
>   	for (j = 0; j < video->nformats; j++)
> @@ -515,7 +517,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
>   
>   	pix_mp->pixelformat = fi->pixelformat;
>   	pix_mp->width = clamp_t(u32, width, 1, CAMSS_FRAME_MAX_WIDTH);
> -	pix_mp->height = clamp_t(u32, height, 1, CAMSS_FRAME_MAX_HEIGHT_RDI);
> +	pix_mp->height = clamp_t(u32, height, 1, max_height);
>   	pix_mp->num_planes = fi->planes;
>   	for (i = 0; i < pix_mp->num_planes; i++) {
>   		bpl = pix_mp->width / fi->hsub[i].numerator *
> @@ -541,7 +543,7 @@ static int __video_try_fmt(struct camss_video *video, struct v4l2_format *f)
>   						  1, 65528);
>   			p->sizeimage = clamp_t(u32, p->sizeimage,
>   					       p->bytesperline,
> -					       p->bytesperline * CAMSS_FRAME_MAX_HEIGHT_PIX);
> +					       p->bytesperline * max_height);
Is my understanding correct that pix_mp->height represents the image 
height (i.e, number of Y rows only, in NV21 for ex)? If yes, this image 
size clamping based on that looks incorrect, if this is a V4L2 memory 
plane consisting of all the image planes (Y and VU)? Do we need to do 
the clamping based on fi->vsub as well, like this function is doing 
above? Btw, this seems to have existed before as well but we could 
consider fixing this, if we intend to fix the buffer overrun fully.
>   			lines = p->sizeimage / p->bytesperline;
>   
>   			if (p->bytesperline < bytesperline[i])
> 
> ---
> base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
> change-id: 20261221-fix-camss-height-clamping-4f1dadacb4fe
> 
> Best regards,
> --
> Loic Poulain <loic.poulain@oss.qualcomm.com>

Thanks,
Vijay.

