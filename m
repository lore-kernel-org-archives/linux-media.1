Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630298;
	b=EiqPIk0XxInoEMsbyJ9P0rgYo1BxhACzsZNNf/UURDK6QU0h6CIo7hJYBkyrJA2+mucX
	 N9BV/4n8M4PlCHSw5rq508nQ/1gO8Skhn2n086dy6brOf82E0yfHaViwPLYZ727lEwsqJ
	 P0c68880Eqeh4DuhFhilZhhjinLeoARvEq22IuExxOkor/urifovVykLoJSx2vH6RVuTC
	 9Y1kf02+sz16+o58c99TlA80ZcW/CotPOqCoAvKh5H0ioCQyAOWh3ofvXJsI9UoZj5tio
	 K/3bTkSn0slq2Lre9Lo9TVdnb5KVJ8kLLD9rYeVH7ZaqVnNCM4eyipK/3LZmfXh8h6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630298;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
	b=W8exiVKd2h4wSMhk+dhA6avFqQYKDKGNmqKH06FqK/mFTRU60Ll8xGHhDIYja80+oop4
	 W2sOWi/wH3aNQjxZLtrGhZRwRFqhphN7rTlMfsuW48qiIp8EGmU+zuQ4HsV1v21bicHBl
	 kuQfBtpYs/ctVYEiSzpX4isjS58EpFteoifbfBBvWntcwwo2H/K92AnvKiymSCEngHX/f
	 p+KbwdC+YWZbL3trvO850gvsk4nCGkx9OhxxnzY5hfcbpNkOqapsdtcuMTlE6gX7cCoEA
	 vxiNjF7HrZs5Lu7o7B/bgxi0hUqxk4XbOh1pEOPC0KksE0eWe7blEZfCSob5daccycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITEAoNw7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMUJ2diL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CAA4606A322
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 07:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CAA4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ITEAoNw7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KMUJ2diL
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76k1tw2372999
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 07:58:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=; b=ITEAoNw7/lFLdgjt
	slNDkBuYf1Dw/iky6mIrrTnjJyKBj5DU7K6da0t64GS3dkwi1uhOJalov6paJf9A
	mKezdLdirZzDp9FS1roFn8k1PJ23rYNlbxyOHCyiuKtSpJEj/b+9G4egb1RSEoeq
	GKuX4/pE10cTAhP8ArQUxAQNBj3U29t+MxAIYMZ4JYilwCW+8N1lxQsQ1sO83bI1
	MYq/2zzNRSCY+6mv0a4mbognY+R9S3G9Kh4RJxHTmZsGQB+80YS0KiAgI86qRrC0
	KsD4eUCzDMQmF7FLh1B1UXkYpcmQ3+4l1AsJbkK+ksJm1dFIK8aUHtS3u9aa9o5/
	Zq+kcA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbnj6bvf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 07:58:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso4224123a91.3
        for <linux-media@vger.kernel.org>; Sun, 06 Dec 2026 23:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630296; x=1797235096; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
        b=KMUJ2diL8xL5glgBX/cFbT0l1KsQs7lWQWY685N/islwcXmTRJgOFxHXIxpncvHVYT
         PhmBYb0T2j1N8LsJkqRGAaoi6K7mGjamWfErKbwvuOyF7/QWyWzAqXtjYlDYTjXvoS8j
         GFuMLIRsgv/92SXy9/6VqPzgxdCXDHrrw7FribEd/u92n/9FZHf0DXp4h33faLRUfIl9
         f+ctsvDsaHvE/i2LhpIQcFATNmpW/lVN0TH54U0DCqwDr9FmlSVXNZ7AlH6fsV1ZVg3w
         8fBAUoJUeV6aZfTG/6OhFjfIbaP2VzFknyYComYwM+j+DxHAr0JvM5B3h5ZDUE1ANOyR
         39rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630296; x=1797235096;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdG0yvrxzkIzlvP532VdQVTlmKnyINb9MEpJdJ13spQ=;
        b=EFkrAejkKOsufUxpqJBzi165iM154i2rJcFZO3KAZT+EqYA2JmteCdgklJ89Gasvy/
         8GUzTR+Ic7TrHgFro3zKzecDQOEqnaZKEm1eFdhGiVZrxnSPUWJki+10Y5+Chg3lZcYK
         BfmEODKyjUDh7EMmli6ciXtj86Vg9XYyr5DvkfqNJgZJSMF2L+C/YGsL69ASCA4JUgYh
         6eXlLgoxGwKMOobUdbhEf0TfkGoFImJXhr/To+jVWwj2x59v4gZ8/mw71YRPJAkZF9F6
         fHbiu0+iu9AdxB8ajJB5egUoU9vv3JfG3ldv97bMh8uhRSEqJd5b8tMIPVza8at4jVC3
         JjVA==
X-Gm-Message-State: AB4q+uGPSIgyjFRJ+D7vXgjmqy4nIxvI07BSCVt8h2qYG9NJbQFEmCrc
	/3AcuG7iTjakSx+Lkd6R/9YuOKJujZbzXvViPDxGWsk/cDBbm0L9f+t0EXrT67uuYJIKmeTOPmJ
	PAVLnrJ3YmRl3aBWM2n4OMHY0GCQjB75xDYbp7AwwhlOq4WrVoxb2wEg6i1KlFwu24Q==
X-Gm-Gg: AZFdTZeqEgUO7ykGWo1AI0cd3lytRrBUEWRQA/qPOtBHrvW77J23cqJ9DnqZtjwD9h/
	ABuK7acWMeQG2rrG5k8n7LqxuW8xkW7047JLbmQvK4Lm7QHhRnNAxGKO2jGujEEKDfzPN3jpCkk
	cbT8zZV/D5GbNXP1qlSTyNe2eXxEHgelLLs1loQSOYsWIE1V8hcYhpJSpxqyVKCOad5uCfrt16q
	k0o66xsWlQrrhjKRL0hLXgVA0rcFcNhd8+cIHzDhAnoFW7h/lD8URzTsIu96wyd1LQscVNuOJ3u
	Cx0bK+JyWyPUa8j4XsEIjZdPs5gVKgeD1Qxq/+es6P93nPLlH3+e9ydmHkU7klg7aUjwYm16mqb
	6F9lh0pbzbIl9GCTixE01chvXv400mDgdeZ10MYC1X8BuhKE5ViATXTqGGrENWVI1HYM6TrP9UV
	07t7I=
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id 98e67ed59e1d1-3b5f366c483mr5773363a91.51.1796630295903;
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
X-Received: by 2002:a17:90b:240f:b0:3b5:f366:ad70 with SMTP id 98e67ed59e1d1-3b5f366c483mr5773354a91.51.1796630295458;
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm20635942a91.14.2026.12.06.23.58.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 23:58:15 -0800 (PST)
Message-ID: <2fafcb87-dbf8-4526-846e-88f30ae7cf65@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:28:10 +0530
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
Subject: Re: [PATCH v2 01/13] media: iris: apply the capture buffer minimum in
 queue_setup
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
 <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-1-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfXym1ozNeVlUAg
 +Zc8Pj63fydMRQ09DVHcS0/KsE5E/eQB801cQbm7wc/lSlMBBaJ6ZemTV3hk2BCG7l009M4lsVg
 cl9zWNjaf7yk58It+P2d0ETyqxZn9Sw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMSBTYWx0ZWRfX8lzAnnTVdu3T
 X/re7z+MnntoJucKqhyDGrDLUOox6dc7OZIKQCKfm07ntEZv9f0BEfWrMgF6TpfroVMT5OywAWX
 wWgCY6u4kO/pSRolBErPQNPM25MI52XYMvxSo53umE8Ymy7d5epBzjQkT79RatZ/pPgYYHEMcPY
 bywBpjwyDHgLuvYKuXIS9cMfl2Y3+mBeUwkBd5xi7rLgQ0mR1eo/pmxrxSVBM/nkfha+KBi8ydm
 ND/P6hkUjheHYj4n853cEqVwD4a4QrIl7L8oGrTz1LbQHTWDPoxN/eXkGuUmxAGILv2cWl2qzOc
 N9pk9pW357+hppEknnaSozf3NfLc84rK2Tb0fxFemBLkj+HRQ0xv4O2R7lSPOdBmf/clBU2G7ho
 wTzYkrVbP1Y2MJK0PeBWkwzjVclIohvJurMXrCbKj6+XNHNXQAuHIrpVxay3iLqOoEP9nPUuYe4
 r0XhKukOOkihUIcOk/Q==
X-Proofpoint-ORIG-GUID: K2ENTZJJPqXrwW_0MLjht6n_SYOODy2E
X-Authority-Analysis: v=2.4 cv=LJbz05W9 c=1 sm=1 tr=0 ts=6b166718 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=BffKWXVFPMAA3CPP8gkA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: K2ENTZJJPqXrwW_0MLjht6n_SYOODy2E
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 phishscore=0 spamscore=0 suspectscore=0
 impostorscore=0 bulkscore=0 clxscore=1015 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070021

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> Decoding a small VP8 stream with FFmpeg fails with -ENOMEM from the
> first VIDIOC_REQBUFS on the capture queue. The sequence change handler
> sets min_reqbufs_allocation on the capture queue from the firmware's
> buffer count, but it runs from the HFI response path without the queue
> lock. When the event arrives while REQBUFS is in progress, vb2 sizes the
> request with the old minimum and then checks the allocation against the
> new, larger one, and fails.
> 
> Leave min_reqbufs_allocation alone and raise the requested count to the
> firmware minimum in queue_setup instead, which runs with the instance
> lock held, the same lock the sequence change handler holds while it
> updates that minimum.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 3 ---
>  drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c | 3 ---
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 4 ++++
>  3 files changed, 4 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb..a1167ce524ff 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -32,7 +32,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	struct hfi_bit_depth *pixel_depth;
>  	struct hfi_pic_struct *pic_struct;
>  	struct hfi_framesize *frame_sz;
> -	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
>  	u32 full_range, ptype;
>  
> @@ -162,8 +161,6 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> -	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> -	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
>  
>  	if (event.bit_depth || !event.pic_struct) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> index f0782c4b1e6e..69d5f0639fae 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen2_response.c
> @@ -532,7 +532,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
>  	u32 video_signal_type_present_flag;
>  	struct iris_core *core = inst->core;
>  	u32 full_range, width, height;
> -	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
>  
>  	subsc_params = inst_hfi_gen2->src_subcr_params;
> @@ -660,8 +659,6 @@ static void iris_hfi_gen2_read_input_subcr_params(struct iris_inst *inst)
>  	if (ctrl)
>  		v4l2_ctrl_s_ctrl(ctrl, inst->buffers[BUF_OUTPUT].min_count);
>  
> -	dst_q = v4l2_m2m_get_dst_vq(inst->m2m_ctx);
> -	dst_q->min_reqbufs_allocation = inst->buffers[BUF_OUTPUT].min_count;
>  }
>  
>  static int iris_hfi_gen2_handle_src_change(struct iris_inst *inst,
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 8faf709c26c1..2d5052782975 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -145,6 +145,10 @@ int iris_vb2_queue_setup(struct vb2_queue *q,
>  			goto unlock;
>  	}
>  
> +	if (inst->domain == DECODER && !V4L2_TYPE_IS_OUTPUT(q->type))
> +		*num_buffers = clamp(*num_buffers, inst->buffers[BUF_OUTPUT].min_count,
> +				     q->max_num_buffers);
> +
>  	*num_planes = 1;
>  	sizes[0] = f->fmt.pix_mp.plane_fmt[0].sizeimage;
>  
> 

Reviewed-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
