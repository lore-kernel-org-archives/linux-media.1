Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796343269;
	b=zskYdiyapOlGx4TFqCtolfEV7kENug1eYywXNRw4p9dmTZ7ILRsxmFey8FzjmBN+dAE9
	 oHt+QhMLYhwlEzrwXz+KCTIzanyHJWfuNEV5lPeSwsLj4MUs7XD/VicIQS6QGmoYanVuw
	 0Xw3vpVVoL3hNS2CgSvi7y7/wmyayjoqRP7KEH0lm+WvWZ2CZriK+7uN9YgIO2PzaeX5d
	 Iowy7YhOhsoiaST0HWa/p/57y1yo6j3+sFvna3lF16Nk2sWkb+fl1jqTI2UOw3eWsNmHT
	 9MfBdZqwE6iSs2AU0es++wlO9Tp5Ajjhh4elE6jMhzdRCD3OjgFsXt72yocxoeH+i0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796343269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
	b=G9CQSu2sWk8IHvb9/ggdUqjMVQr5xT+sj2EQ9WL5DPzsQ5hXkdry843bSaRONQe1u8jq
	 /uokvfAQXcf/iFAcgnQIWDIPP5GWFHqY6VLEHbA8B0+pEzOjHii8PiE2ieOeJwUbCJj9V
	 gU5W8cJH0sB7cf1iFhEltFAA2yDXsFCztgibq3lvuADeil5jdOKzleSdvbfomCHfpMKEB
	 PJDrWs36ZSa1BHdpd64U2+zUjVJ97ZYubDe4L5lWvPHsoqK3NKM/YvJh/m491G5id+0nh
	 X87VPfXClHzvIPWi9x1V24/t0RK99sUyGXz+jQxzL0C1/bUIr5iA5tWrzVVtYIQIXOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHQHkFXq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8WtUahd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E76D606A32F
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 00:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E76D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZHQHkFXq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X8WtUahd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6Lpd449836
	for <linux-media@vger.kernel.org>; Fri, 4 Dec 2026 00:14:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=; b=ZHQHkFXqOppHdxCc
	fIFETBnSHlhdWFmVYg9mQWAymczs7V5efkiJ/XF1aHP6PKEzbVPg+d5NtecFEDFV
	RR/4s6oy4zsWaK+Fhj+Q8/om789dzERTf9JHxb9W7/ZOJkQBSn/NQtFHFOQ2dJXr
	nbWBO53015XoE7PRccXTWL5IwwMU+c9SZO/6BYpNl6TM0NJSTCT6gUhXaTafAoNN
	UTbdAi/QgGagjVb7DvpzPAaZPeoujCQyOp5awixvRu0JJjSRM8yaStMx/8CTxwQy
	rL8J7QY9cgVGMMcDTQvj1R3zC5kKhWFY4hO/QX98zDI6MnEZc1AW+nVPjKA0JIBB
	5FLqtg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg228sev-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:14:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387504ebc5cso45802eec.3
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 16:14:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796343267; x=1796948067; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
        b=X8WtUahdU+e+8uxtyVaeNA+hJH1capLCZqB9mVu0bkcKtU2aEsxjmjiut0cYdToJcI
         dHNOLW0di79mOZ+pzUajAz3yhkGI+iEsZGYBkYO/5L3tybP4KvfF9wDSuI8h4ey5cZ+g
         HN2pFXR5ZBmPkZ1Dfaso1E+JwRDnLogvgHAhxYIG+jBlDWpEcxn2RDvd/cbaoWWwlyk5
         vPq/nCjxNMFpDhufXanhNeNH6awx3CTIOGmA6jnh1zcRh7cvACRHksN59B0MPsgcfX4S
         ozBZBGSrSvCWqkX3ndkMSrZ6Cd3NXd34ZtaVNRNFj2zNuvMYYqoUdsiVHgQEemj7c4G3
         PcCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796343267; x=1796948067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vqt1JWuFeVRiZBo9t579cmfmVLNm87f81dTpWjgK3CE=;
        b=r4QRPUZEEoOFvNM0yEwyJ46ukvF1NR9dwgQ1VqO+EdLPjS27U1qwLuP34zP2zH5sdo
         wVS3dzMV7SWa5LnOh7DQL5rrhGcMItFcX+evpS+GSzb/d+v7hik5Griet60v734fmP/6
         eBd2KRnCugxN0gqjKN7s1Tpy9OFuRU8zS+oj/uPs+cdKSXu8xtDP1vrUsBFuaytz0+Sd
         3iUU21uNkaUFiXZohvoVACb/ahgaX/cR0k9HcewBmnJeCGmL6wyX4oWj7V3o91nTdclX
         RqoYjpLjhL5SJs9Jg726o/eKC7eI+GuKpZufY86MT5RktUSQG7Beyqlbs0gkjkg2Q1sS
         KxEA==
X-Gm-Message-State: APuU4Z9xzldUsuauKzzYF1G/AXpZ+vezaSWM31XXWBOI0Wpj0WCWRiMq
	z6Si9cTvUsIgjuZ5NZwjobtxdbmaWGz16E/EIwKD/KN027gkPrw7/gp2TMjAlE4WNFBc5IqFVWc
	wOb79ImNOAbaD3fzFgaeyYvq8bbeA1a+OzrXrqE6IQHpECnWX7sZsBEJhfHF44rlNRg==
X-Gm-Gg: AZFdTZdM5vcTwL5hLEerybCSTR+AZXIKjJt00/rKXVzDmpUOOSo6XZ4eOuHWMbJ2xDF
	DeWL0Uk2Xva2P4ko4jdaAUkv7f/HvSb6TY3n55yE+ZakfvbSa1WiW9wqnPxnFNz4JqJxFx4sY4M
	eTs5veuUbQWvuJpWzv+xoi4ROlxSNKnjYoDTH0nrQc/su/eXTP9mGcE8jQrYy9RqtnOqEBc4Jwq
	OLFph6I4RgmgVT6F30S/xGnK5qNC9syYKtSitGvkIRolkGTTqi/0OwNHD6QYdRQd1BZJgOODxqE
	7JoJuvbV6aCz6nae5W9+e3+jtVIxOYy31htUuI29hl6/pqnZ8tMMoUpPLASTi8/+HUo6ZfkHVCV
	lDtWRwA8wYCueLaA0HeP4CaLRF1yQey4vj3Wa65bbUy/LYWIhBct7TkoRR3TkVBvaQSCbd0RgU2
	M7gCkcHJsABafXPfCQe5HzbnDBgbk5TqqW5w==
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr560456eec.0.1796343267081;
        Thu, 03 Dec 2026 16:14:27 -0800 (PST)
X-Received: by 2002:a05:693c:8301:b0:386:a698:6755 with SMTP id 5a478bee46e88-38751e50072mr560395eec.0.1796343266036;
        Thu, 03 Dec 2026 16:14:26 -0800 (PST)
Received: from [10.110.118.8] (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm1104518eec.20.2026.12.03.16.14.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:14:25 -0800 (PST)
Message-ID: <d08f79cc-aaee-4a0b-b506-60546ff95a91@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 16:14:24 -0800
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
Subject: Re: [PATCH v2] media: iris: Fix out-of-bounds read in timestamp
 metadata fallback
To: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org,
        Birk Skyum <birk.skyum@pm.me>
References: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Content-Language: en-US
From: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
In-Reply-To: <20261117-fix-oob-tss-v2-1-8bbf753a4ee0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GWITViIAFb3aD-NboXp9h87CpeJfnQTn
X-Authority-Analysis: v=2.4 cv=Rf4FmFtv c=1 sm=1 tr=0 ts=6b1205e4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=Qa43_uogUQ6V8PjxIzYA:9
 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: GWITViIAFb3aD-NboXp9h87CpeJfnQTn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX0PYVgtEmPtW9
 +FwFT7SEcf5m03le8oN9fBLxnXu4MpkfEZZsOKZVkgbAvgEO8JS7Uxhj+oGI2WDuNhy2kHtWV38
 UJlbNT+eM2YOGKSAJM93nGkkhlb8GVA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAwMCBTYWx0ZWRfX2874rmDf519p
 UFuv2kp8Xch+o5qPasOfMw373sJLeuwsGj3QaXgZfG+9NzajsanumRLd6etBudbTQaurMcVOTBK
 ibmHyZbIgjxZAuYStybPxyP7+pJ3SS7VjIe6zavmys3cLpwclBNIoFO0bEyqu3sNehFmza1htQh
 mQ8Eijqhqy777Vs9MsAf1jaO5L2w6rOq23e1XCTYMEFrO+EY0SJJ5XsFtyvDrZmozN0pRnQjD25
 qQykeZASJNxdS/EdljFXKLRVJPH6ac8kSsLDxZ78Ulo1iFE3VMSrTHshJR56mpqB+n6Fbe5gfHX
 5aM3RpKSlNyiswBL0SGgijEJORcKZaJvDhLZIbjFV6maX0Ykf7uIRbNMfi067JY+XMiea3XxOwn
 7Tk80mcoYBPGhuReZWE3be50VtmJSFftcpGUMnuYxyxG+Iej2Ozs9Cv91DzlVXqdziIjGeQyTqX
 h+fKwdNQnT7LLo4jQbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 impostorscore=0 spamscore=0 bulkscore=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612040000


On 11/17/2026 3:43 AM, Vishnu Reddy wrote:
> inst->tss[] has VIDEO_MAX_FRAME (32) entries, so valid indexes are 0
> through 31. iris_set_ts_metadata() writes at metadata_idx and then
> increments it, wrapping only on the next call. After the 32nd input
> buffer, metadata_idx is 32 until the next input buffer is queued.
>
> If iris_get_ts_metadata() finds no matching timestamp in that window,
> its fallback reads inst->tss[32], one entry past the end of the array.
> UBSAN reports this as an array-index-out-of-bounds error.
>
> Advance metadata_idx before the write instead, starting from the last
> slot so the first write still lands in slot 0. The index then always
> refers to the last written entry and is never out of range, so the
> fallback read needs no special handling.
>
> Fixes: 17f2a485ca67 ("media: iris: implement vb2 ops for buf_queue and firmware response")
> Cc: stable@vger.kernel.org
> Tested-by: Birk Skyum <birk.skyum@pm.me> # Lenovo Yoga Slim 7x (X1E80100)
> Tested-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
> Signed-off-by: Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
> ---
> Changes in v2:
> - Wrap metadata_idx in iris_set_ts_metadata() instead of fixing the fallback read (Bryan)
> - Link to v1: https://patch.msgid.link/20261017-fix-oob-tss-v1-1-fb86f4cabf65@oss.qualcomm.com
> ---
>   drivers/media/platform/qcom/iris/iris_common.c | 4 ++--
>   drivers/media/platform/qcom/iris/iris_vidc.c   | 1 +
>   2 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/media/platform/qcom/iris/iris_common.c b/drivers/media/platform/qcom/iris/iris_common.c
> index 25836561bcf3e..2ff15edeac286 100644
> --- a/drivers/media/platform/qcom/iris/iris_common.c
> +++ b/drivers/media/platform/qcom/iris/iris_common.c
> @@ -33,6 +33,8 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
>   	struct vb2_buffer *vb = &vbuf->vb2_buf;
>   	u64 ts_us = vb->timestamp;
>   
> +	inst->metadata_idx++;
> +
>   	if (inst->metadata_idx >= ARRAY_SIZE(inst->tss))
>   		inst->metadata_idx = 0;
>   
> @@ -42,8 +44,6 @@ void iris_set_ts_metadata(struct iris_inst *inst, struct vb2_v4l2_buffer *vbuf)
>   	inst->tss[inst->metadata_idx].tc = vbuf->timecode;
>   	inst->tss[inst->metadata_idx].ts_us = ts_us;
>   	inst->tss[inst->metadata_idx].ts_ns = vb->timestamp;
> -
> -	inst->metadata_idx++;
>   }
>   
>   int iris_process_streamon_input(struct iris_inst *inst)
> diff --git a/drivers/media/platform/qcom/iris/iris_vidc.c b/drivers/media/platform/qcom/iris/iris_vidc.c
> index 05aab6e3005d5..c85626195285b 100644
> --- a/drivers/media/platform/qcom/iris/iris_vidc.c
> +++ b/drivers/media/platform/qcom/iris/iris_vidc.c
> @@ -183,6 +183,7 @@ int iris_open(struct file *filp)
>   	inst->domain = session_type;
>   	inst->session_id = hash32_ptr(inst);
>   	inst->state = IRIS_INST_DEINIT;
> +	inst->metadata_idx = ARRAY_SIZE(inst->tss) - 1;
>   	kref_init(&inst->kref);
>   
>   	mutex_init(&inst->lock);
>
> ---
> base-commit: 749a4de370409464cf8501ec5b2451df45c84eb4
> change-id: 20261013-fix-oob-tss-7d317d612cf0
>
> Best regards,
> --
> Vishnu Reddy <busanna.reddy@oss.qualcomm.com>

Tested-by: Deepa Madivalara<deepa.madivalara@oss.qualcomm.com>

