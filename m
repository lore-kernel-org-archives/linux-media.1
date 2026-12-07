Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630346;
	b=yvt9sxa4P5sTpu7fulJWxzCAObo6trOJqEK9r+3Km4Wm2D/lg3xNvuGrnJuidxLtIltS
	 3hIXR2GdqsLsrjt0x+vRKc8aVlfUYxtMvpORHGUYmvQBNMUiXqCh20dZ7lpVWs9QKQ/96
	 SGOsE6pdFAARfpusQJbhzAq6wAWG2AVvSaXX06EILMnOzBr6GuTwL35e1QdKLGrGseG5R
	 +tG4ra1pw1YEpLYjCt3nMs+jmh7RKwMYWpo7qajG7PH86ICSWP3pYrOsqCe5fOOdhC9iE
	 2VN/A2yBDWmTIElXWbKGCFIMrl1tm0G9j5fKcqEMnWEuSgt4aaBeFydqRtBFimjHc3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630346;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=;
	b=iM4aQ9KjYUjaUDFUOu0Sm1dn9wc+IHg0a4W9ZLhaJx6jJik1lbIWSOExdueEUYRMkklj
	 +1JGLL6jemc0ZllwK+9zi1ZvAJfGjJDL/1HPFqSXkU52Qx/IqJyTMbUYTqSWTInhH42vQ
	 fEfExWKLN09XdiHuMA2oKuxMrggKiR9VeEUr/qbzJj/467FiIdyVL1Qai5xKP/j/FFKcz
	 SGNd2nynL4WK9DdNrQQyv/HTTuHmuEHEHvUiFBWoGwnnbhbQLsqXsooTMNDSyi2e+l6hj
	 zZul7oQfBQhh7WZmQonlosEgBlosEBjA3mAVbit9gUE3jzt0JjiYMMf6F+lMpbjmXZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BI7DUgk0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNRrYB3U;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD398606A321
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:59:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD398606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BI7DUgk0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hNRrYB3U
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k0c82839653
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 07:59:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=; b=BI7DUgk09o5uKfBt
	HApayvvIt5pTHfqUrGRP+CMgjcv8AvTVhGXv2v4GMGSsNPIZUPLC9JV7TCUnYopf
	lfwECEjBIxjs06BZZCUxiz1NvsL5ZjjVJ4dgvYOeVQfNJfzBI5r0RUoQLI8FoD2I
	lyKoaFpKRTui2F56TQG1xsgpQN3+2x7w0548EoGouZ64hT0IQlRdKaU4aw/FENOK
	D/6PEa16K0Z4dgV4r6+O/yJEOpZIxTd0fZXhg4IeMVyTFVreCcjCVo5eT4vAy+lC
	t7VmOL4eq4Mbls6iISgQWfCoPHHiJmOsgK8WcjzPguT+SaCayqdTYFBRnfoIa4kt
	U6JN1A==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk56aam-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 07:59:04 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f09a37f41dso31327995ad.3
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:59:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630344; x=1797235144; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=;
        b=hNRrYB3U9xb2wy3WgATAU8gMBQjUWjwzhSPzgkFNTHlt9WpQtDXR03PlsoDWYNP5+9
         g6KJQsGl/pj7YtmICAeig/DsbncGDqnTo802mpSq/Hi2iQE4IJJJmAXYu0ZNZxRNHzqq
         yVyK9d+MF5UT39q1+rJS5NYImxTEhqOm/+0xsQZdyMMWobZMxNYyrAmpCLxcVjwdT+6J
         vH483fxlmDg5jTOoQRFd18M1PcMtAH64fvqO4jOuJGEU/QI56KtbLCJUQvtQZqBBHJ7L
         +f4SStohUwKurKOrYg2QFecWI97zY7oo4ERopLd0StpikA6eNoQfaGLr/mmrrvCQQ9Kk
         wYJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630344; x=1797235144;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IH/1iOt4Pz/ItBtX/qVzIl4rtJJxN4PpopsCMfMkx7s=;
        b=uL8Y352ItoQbzwcOsaaNoYn6PF07BzDegfjBz5Z3pZSYDUkoCHLv/1g4/NuCw93h67
         1ceubXfNc9crfmEWNMnf06A37nHcy9pLDHwRMtiBG+LSz3ZDMjJ+zaH2GhMTCfXqZSE0
         15Ej4meCYbWU9yK9RNiO+FIemZK0QEYVrKiSIR//Wxs1UohHaJeJja1UKHwrPXwYCKXc
         vqQKnww8MVe8HoIEw+kzQdo50be3hMWtRpIIjxbq/PT4LrO7RkIAJij+c5dylc97c1yh
         F3j7qIM6i2AAzjELS5sLZf6WojZpTCII1cMiJRiRyWF/9fmnLSy4QCdIOIpXXZLSp315
         PYsw==
X-Gm-Message-State: AB4q+uF4hUjJslX53pwSUtZLQOm+ks5IpC9LFg9/9JhDcrrGVusrCAqB
	H+QziMUC2CPMvFFfJXa/Ilv3LKVNKAMrMsHIM3Z60ZI1oexsxhILV5/m8F8+7jI0G+VsXUDMZcD
	yKQkBkH96CevaA11QQy3ayCYF/NtZGDchTyUXdF3QflLTexUnnSLDOktMOshae4HiMw==
X-Gm-Gg: AZFdTZeMr7QlqpjLVHmUU42REiBjoYLCuSupHptudeegAnCh21GUDGgtWkPudbz2mvE
	oKTQD7b0r4O5OBf2bhfgqqhQxfsTuFeFLVYbGSd0mAE7sKOseJv27dy96ED1IC9jgOyFCjjr6G9
	oZjV14fzQv5zDS7qyFD6G0YglU7R9zC9wR0TJOu9TBp0kGvMiadQKDCVIgdmEjTU2Ufq0b7JGEh
	50bJYYhxOQd3cxN4ydrGwRTYj+vf92Se8O+D0Rk77ZBYmSJ/AGYbw8Zv2OYGChHboBQjDGXGrpm
	2mjP8feDDXh0mR8y8bsJdWp39jJtom0Jn0lS5Z4tbwctl/g6PxvWD7q9NzAkU30Lq4dikjzXaLC
	aPR2f7L4ACD8Ff21MZpwv9ZtSYexmTE5SFVDVx7llf3J600x0D+ujvGpuh/9N/hvd59r4iOMw1g
	Ge5cc=
X-Received: by 2002:a17:902:da86:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f1ba199e91mr100115285ad.36.1796630344099;
        Sun, 06 Dec 2026 23:59:04 -0800 (PST)
X-Received: by 2002:a17:902:da86:b0:2f0:6a92:721d with SMTP id d9443c01a7336-2f1ba199e91mr100115165ad.36.1796630343613;
        Sun, 06 Dec 2026 23:59:03 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b79405d5sm45099065ad.47.2026.12.06.23.59.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:59:03 -0800 (PST)
Message-ID: <c697f6d0-b289-4aef-8288-997eb0f4d2d4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:28:59 +0530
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
Subject: Re: [PATCH v2 03/13] media: iris: default the Gen1 encoder level to a
 usable value
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-iris-vp8-v2-0-462f9b48d246@oss.qualcomm.com>
 <20261204-iris-vp8-v2-3-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-3-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX63TXYOQQdUdN
 lkRQXVL9KPaLZhDqjZeApqUNyaoQtXoPivyyLCgQ12ukGujfxDWGg0Uv0IZsa8OmFg5YidOEtRP
 5Blsr2QkaXlTuqOtc4e15FJy+k3Ar10=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b166748 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=q5VOe21QsFlbSjWKM2MA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: 2ETsT8psztDVCeqXoaHkuZFQgA8MfUXY
X-Proofpoint-ORIG-GUID: 2ETsT8psztDVCeqXoaHkuZFQgA8MfUXY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXxfhvugTwKhgn
 DY0jogpI3AjRi7BMT2c9aMR34u6oZ+W7NJoUtFL71/UUEwZiqjBpg+LQZSf9yiXsBrhA/ggOc/C
 rvKjoee8PjWwZp1y7XkeKAzv5hz2L9nQONzQ5nDQ7kWpmp11/eH5YQoIaPouer6KGOZxr/DIlHw
 JftJVg22v3LOCoBhLNYRrL1dfDq0GOjyeLBpANwc7dalF6WuNstuzsgfff4wIi/6+LNhfzKutQ0
 D2XbThuiD5dKBSY/RJdJY0YRj5co9hpslKPkgLieYaZvETWfKirYhGmXXIrWwr+1dllZnyCiLkg
 dTgYOGw/ZU4VBjlp0cWGJqOihiBKhid2LQu5nD8gSJmJ2bawx2T02BcKPIjwQCohwHILS+ngoHc
 bkUt5G4AZ0urdNx7nG3b9NrAc0QTJcmQwsk1EyzYeotlUKgbOmnvwko85fhdYdktIGJzMdfonkz
 NEF4b1M24zyQT/EFaMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 encoder H.264 and HEVC level controls default to level 1. Now
> that the level is translated to its HFI value, unless userspace sets the
> level, every Gen1 stream is encoded as level 1, which only allows tiny
> frames (176x144 for H.264): a 1280x720 stream claims a level it exceeds
> many times over, which strict decoders may refuse.
> 
> Default the level to the highest one the core is meant for, as the
> Gen2 platforms do: 5.1 for SM8250-class cores, 4.2 (H.264) and 4.1
> (HEVC) for AR50_LITE.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1.c | 8 ++++----
>  1 file changed, 4 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> index 1f87cef986ef..c377ae1f84db 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1.c
> @@ -89,7 +89,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_0) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_5_1),
> -		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
> +		.value = V4L2_MPEG_VIDEO_H264_LEVEL_5_1,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> @@ -111,7 +111,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_sm8250_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_1) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_6_2),
> -		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
> +		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_5_1,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> @@ -512,7 +512,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_0) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_1) |
>  				BIT(V4L2_MPEG_VIDEO_H264_LEVEL_4_2),
> -		.value = V4L2_MPEG_VIDEO_H264_LEVEL_1_0,
> +		.value = V4L2_MPEG_VIDEO_H264_LEVEL_4_2,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> @@ -528,7 +528,7 @@ static const struct platform_inst_fw_cap inst_fw_cap_gen1_ar50lt_enc[] = {
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_3_1) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4) |
>  				BIT(V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1),
> -		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_1,
> +		.value = V4L2_MPEG_VIDEO_HEVC_LEVEL_4_1,
>  		.hfi_id = HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT,
>  		.flags = CAP_FLAG_OUTPUT_PORT | CAP_FLAG_MENU,
>  		.set = iris_set_profile_level_gen1,
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
