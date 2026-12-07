Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630918;
	b=XqY4hnj658NyrTP5zkig2kM7EbKHr3cWKjFanL/nC0Bl5lVlxmNCYKTjkB2X/nW9jMCG
	 EyFpJvvLhmL0CdUIhKD02ZHRS62wWpFbQgn8pIPkPPMTNiOWKSe8xwmUsGltbdsw/sz1m
	 C3rltXUi9E3zhn2cXQTI87X7gGodaDeJlS1xW80WA9AKL6OYhThdnrdgzrId3sibtSEuS
	 wgQoSSPNlXLx2XUINMnG4PMGAA851O/0NrB8UH5eEgR3rwbqd0o8gDpw2G3gZRPnBSrdM
	 ynNumuGFmYiWqEhzM0+SgSHWmPwR31bi/ShMSylKJopEk00X3wfuRqZpuV3bSqU9K9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630918;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=;
	b=4Lsoxk8Wl4nmz2W7zKNEpVPklXwvfRAvqNCJcJq8S9jQHKJ+8xKKUR8QDo0RhCjDCUGS
	 gAPPLDK2ZiD+OMxngoiQ10NnUk+6DPEg1zHt+ZI7fUxw3vn2QecaRfwaVC7Qa0836qQIQ
	 3yESwgp2SuWTLCGedxgazL9UaYCS0myX1PsNtqW3VBPoCI6ZDfyq7gXMNrvnZoh8+CbWM
	 NUxLe5NILAOksReCJI8M4nEyTI1eIGMD4yr5nD3KICbwm5h5o2qECpd6O34f5u6hynWRB
	 UgPsl3IRfW+09TmoG69FUiSJga6/wxmiD5EK2XpODmy5W/OIZWZpLL3WUhEtuZoUpgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CnLwnXX6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FUNl28Xm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04B4C606A322
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 08:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04B4C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CnLwnXX6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FUNl28Xm
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jtMI2933015
	for <linux-media@vger.kernel.org>; Mon, 7 Dec 2026 08:08:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=; b=CnLwnXX6sIDSvr6e
	qjQEeERHzQs8s/1fZYybf71c/6Mgy3oU0brHxYvJ6yJpOF49Zy2HsQjpe10XjD32
	F1IrlAqiNUuxjkYBabpjkxBQUQK0GFhlOGgQGc78E8RsSXB0nkFr8obA19HqGuKs
	uYYUquM1f+trORt4Pwt79t+tFfKCNbRgIpZ3Eyh9gvTOzrmvdB8oa2yJrTCA6fEW
	cPKEH3NHojTGzCJLHcy8elIzbrt6SDpJ+2zwwJA24wUrGVv6CT+KSa8ql7qwm/5A
	Y7dF+sUN1AQ2x95PdH9o7McTpr76mkDzhL51oxCwT2KbcbpLew35Qqubj+d1Fh/B
	N3Hnsg==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpc6h20-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 08:08:36 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f03aa5ff3bso39406865ad.1
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 00:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796630916; x=1797235716; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=;
        b=FUNl28XmjT9xo9/h74G3Tnm01ql/DGm5oDjarYBpfhvvsGxAf4/h8srvhJ+p0M+AhN
         mukq7I0TqIEJFrwS0eYfyT5UVeG/UnGhShCwNl2kpHNq+Y3275aNIy0Xy0pttSabSmOn
         CRrTv/9WYN9oCHeFtj3WFi644MGEOs+VOqiUwwHsGD/mKL3+64dMmCViuJ06J97bF5Ao
         5CHnnRpIxvfV21HqClmUsS6EOW6cc5IWdamlbbXrVzltQF585/nAG/5BaHS1HySToi4v
         NiA3AUHfKvv9VKYF9Q6ptzt27M9pD5nHOpCBSId60VN/7l9tkcVAyoFo04tbL4bxgXdv
         0eYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796630916; x=1797235716;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SQff/Ri4w0ZwvH2XYnvcD9Tm2jNVVoBjHny4YxkgUJo=;
        b=Wtc0z750h8lA965qyp7dYbU4EYHXQubJax6HY+LI1mHvVqiU68XSNWLYoqAeMBHu2B
         mf8NxxwpUC3BvGXFW9M3PXIUcgdWpvV0oYFa48Bnh2/yJPI8o0ob83/6eiV1Ck0pDL3z
         Zm2lIY80FCxs45yC4CjH24AiqZ1nCsLnrlSWzvfHDp7Udomfc+tFjw/LbAoZiYb8IkeC
         t7tkg2hzkmJo9Ea4a/1+wSJdmzBYVBgaqDCtvmPL8XbuURFke1Jq8wk3kEwhQ2AICzMb
         XY0nQeC4O2E6Kek3paYm3cqrGOG46DAp+zqVv3mtCaao51BKM+HZ1+f1ai0eudv4wVKJ
         NpYA==
X-Gm-Message-State: AB4q+uGhqADgYl7CY/zprQS4yPNlog25yPIcOx3tuBrXTRzFEN/bX8MG
	jla6uHGcAOa8zjg9mHit/8NJMdVe5wjaa0V8iPSLEnc6hB+HkvvYftq4/MHZqa3EJJVL84qjaTx
	sRtn2lZzFffyyjWMc4O/29SNfO50jTuGNkFImJEHeJXYZtRNN9x/fBBZkWK2duPe6XA==
X-Gm-Gg: AZFdTZe+wikdOgFOm9mkjv32ElLoQOfJYPemnFZ5Kdwj0B3Pt+uKKQd6IJ1qWyyACi4
	WFdsz0qLK9Wkq54MtXzK+wQSGLDpRxLJ0ZB7MOacvLOY+EXkeSVvwunCU7qA4vgOfNX196uS5Dt
	jKmrHrbcACHf5VdQMILRE/7nPGncEAqdAdQlC6Vsywg3iUNvFTjYtAAkbfpXEALBSMKV1FFG6d7
	qxGdRVbNPHg26ljNM1rloCbei0//eS6tdvbrPlsZRWIl6Nk2EVFWzqoQoM+moH74vpPSvGF9dee
	JNLTD0uUMCPc+k/Ufq/uXHLd/ywucug+n7Bb714n++WQPlN4iO53rEOzoCKUi5wYjcjmY4VtLvr
	BGpC6Fd7zB3Es3mZ/RmM/ddSGq7wTR4eUbnN5xx+GE8stweEEqxfV23c6jEJQXU/sdvcN+WDdpt
	teFAM=
X-Received: by 2002:a17:903:2f87:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f1ba20f6d6mr95007915ad.51.1796630915786;
        Mon, 07 Dec 2026 00:08:35 -0800 (PST)
X-Received: by 2002:a17:903:2f87:b0:2f1:8f60:3b8e with SMTP id d9443c01a7336-2f1ba20f6d6mr95007775ad.51.1796630915303;
        Mon, 07 Dec 2026 00:08:35 -0800 (PST)
Received: from [10.204.101.118] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c626sm43173555ad.35.2026.12.07.00.08.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 00:08:34 -0800 (PST)
Message-ID: <fce1fbe1-dc13-4b71-94d2-32bf26a2926d@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:38:30 +0530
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
Subject: Re: [PATCH v2 10/13] media: iris: support interlaced MPEG2 content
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
 <20261204-iris-vp8-v2-10-462f9b48d246@oss.qualcomm.com>
Content-Language: en-US
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
In-Reply-To: <20261204-iris-vp8-v2-10-462f9b48d246@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX8173HeUR4PEe
 ecrvl9hPM54f9CXJELRs3SvXx88fj+uuhroj3lbAGp5cZ5OER+7cu+QycXQcfCDAhAR/9SMRHmb
 xE6WjXA0Wnz2wxlIworDHLYF+GkVppk=
X-Proofpoint-ORIG-GUID: lV8lGn8Np7WTvTziX6lZUpp6dkvgEgMx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX8AShEdEo02HD
 HBmvDfppJV8clHbCtovnroG/VqfiJNNBe/bP8RIcr1vjmM8M4Xdf1yI+Sb9pBbshkCQvL98aoBg
 kIIT/QvZi57RoY6ZYXQblBXZ9btPEicrLrUmekcg2XHtjZ7Vrz/DaPsWKhtSWPu5Oy0MAdmYtUc
 8/2k5oj5SQV1Hbn6lnMgorn8JMRKh22G7bCIbUPymupzo2UgmLSL5hu5ACCehIEcwISB0IvyrgF
 EvadVJIE075uWZQi0DMo9eiq5M7D0ncw7YsbiJYf3eLZ45ML3YJ53OJtwo67yk1GwjjEu5jDldv
 bC5mVvg+KGN150jZs0/5B4jTPMPUqxY632K/K7kkhw+iiw7CHxg6Gcq5n9sdixHnlTLYj7/YJyA
 hytCg3sue4r1sghNeVVKwDYS6iVBfl/ghEpfj/4xnNVMJT0InUvbrjQZJJE4d9kfP4w7U6IMyfG
 vPvpEgXWBGIQi9eXEBg==
X-Proofpoint-GUID: lV8lGn8Np7WTvTziX6lZUpp6dkvgEgMx
X-Authority-Analysis: v=2.4 cv=BI8mP1QG c=1 sm=1 tr=0 ts=6b166984 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=Sc_smjBC6LLSHEax-LQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 adultscore=0 impostorscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070022

On 12/4/2026 11:54 PM, Dmitry Baryshkov wrote:
> The Gen1 firmware reports whether a decoded stream is interlaced through
> the progressive_only field of HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT. The
> driver treats any interlaced content as unsupported and moves the
> instance to the error state, so interlaced MPEG2, which is common, cannot
> be decoded at all.
> 
> Accept interlaced MPEG2. Track the interlaced state on the instance,
> report V4L2_FIELD_INTERLACED on the capture queue, use a single pipeline
> stage and skip the bin buffer, as the downstream driver does.
> 
> Keep rejecting interlaced H.264: streams mixing frame and field coding
> (MBAFF and PAFF) make the firmware fail fatally on both SM8250 and
> SC7280, even with all internal buffers sized as downstream does.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/iris/iris_ctrls.c             | 5 +++--
>  drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c | 7 ++++++-
>  drivers/media/platform/qcom/iris/iris_instance.h          | 2 ++
>  drivers/media/platform/qcom/iris/iris_vb2.c               | 2 --
>  drivers/media/platform/qcom/iris/iris_vdec.c              | 2 ++
>  drivers/media/platform/qcom/iris/iris_vpu_buffer.c        | 7 +++++++
>  6 files changed, 20 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_ctrls.c b/drivers/media/platform/qcom/iris/iris_ctrls.c
> index b8414c6da2d0..5efbce4383c9 100644
> --- a/drivers/media/platform/qcom/iris/iris_ctrls.c
> +++ b/drivers/media/platform/qcom/iris/iris_ctrls.c
> @@ -554,8 +554,9 @@ int iris_set_stage(struct iris_inst *inst, enum platform_inst_fw_cap_type cap_id
>  	u32 work_mode = STAGE_2;
>  
>  	if (inst->domain == DECODER) {
> -		/* The two-stage pipeline cannot decode MPEG1 or MPEG2 */
> -		if (inst->codec == V4L2_PIX_FMT_MPEG1 ||
> +		/* The two-stage pipeline cannot decode interlaced, MPEG1 or MPEG2 content */
> +		if (inst->is_interlaced ||
> +		    inst->codec == V4L2_PIX_FMT_MPEG1 ||
>  		    inst->codec == V4L2_PIX_FMT_MPEG2 ||
>  		    iris_res_is_less_than(width, height, 1280, 720))
>  			work_mode = STAGE_1;
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index 3195cf0ffda7..8de6d86e7c66 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -170,11 +170,15 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  		num_properties_changed--;
>  	} while (num_properties_changed > 0);
>  
> +	/* pic_struct carries progressive_only: 0 means the content is interlaced */
> +	inst->is_interlaced = !event.pic_struct;
> +
>  	pixmp_ip->width = event.width;
>  	pixmp_ip->height = event.height;
>  
>  	pixmp_op->width = ALIGN(event.width, 128);
>  	pixmp_op->height = ALIGN(event.height, 32);
> +	pixmp_op->field = inst->is_interlaced ? V4L2_FIELD_INTERLACED : V4L2_FIELD_NONE;

Only the format gets INTERLACED.capture buffers returned to userspace
still have field NONE, so G_FMT and the buffers disagree.
buffer field should be set to interlaced as well.

>  	pixmp_op->plane_fmt[0].bytesperline = ALIGN(event.width, 128);
>  	pixmp_op->plane_fmt[0].sizeimage = iris_get_buffer_size(inst, BUF_OUTPUT);
>  
> @@ -231,7 +235,8 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  
>  	iris_hfi_gen1_update_profile_level(inst, event.profile, event.level);
>  
> -	if (event.bit_depth || !event.pic_struct) {
> +	if (event.bit_depth ||
> +	    (inst->is_interlaced && inst->codec != V4L2_PIX_FMT_MPEG2)) {
>  		dev_err(core->dev, "unsupported content, bit depth: %x, pic_struct = %x\n",
>  			event.bit_depth, event.pic_struct);
>  		iris_inst_change_state(inst, IRIS_INST_ERROR);
> diff --git a/drivers/media/platform/qcom/iris/iris_instance.h b/drivers/media/platform/qcom/iris/iris_instance.h
> index 771269e705d9..fe702ebc4409 100644
> --- a/drivers/media/platform/qcom/iris/iris_instance.h
> +++ b/drivers/media/platform/qcom/iris/iris_instance.h
> @@ -56,6 +56,7 @@ struct iris_hfi_session_ops;
>   * @metadata_idx: index for metadata buffer
>   * @codec: codec type
>   * @last_buffer_dequeued: a flag to indicate that last buffer is sent by driver
> + * @is_interlaced: a flag to indicate that decoded content is interlaced
>   * @last_buf_ns: start time of received input buffer for current one second FPS window
>   * @frame_counter: input buffer counter for current one second FPS window
>   * @frame_rate: frame rate of current instance
> @@ -104,6 +105,7 @@ struct iris_inst {
>  	u32				metadata_idx;
>  	u32				codec;
>  	bool				last_buffer_dequeued;
> +	bool				is_interlaced;
>  	u64				last_buf_ns;
>  	u32				frame_counter;
>  	u32				frame_rate;
> diff --git a/drivers/media/platform/qcom/iris/iris_vb2.c b/drivers/media/platform/qcom/iris/iris_vb2.c
> index 2d5052782975..6638a899ea31 100644
> --- a/drivers/media/platform/qcom/iris/iris_vb2.c
> +++ b/drivers/media/platform/qcom/iris/iris_vb2.c
> @@ -268,8 +268,6 @@ int iris_vb2_buf_prepare(struct vb2_buffer *vb)
>  	if (V4L2_TYPE_IS_OUTPUT(vb->vb2_queue->type)) {
>  		if (vbuf->field == V4L2_FIELD_ANY)
>  			vbuf->field = V4L2_FIELD_NONE;
> -		if (vbuf->field != V4L2_FIELD_NONE)
> -			return -EINVAL;
>  	}
>  
>  	if (!(inst->sub_state & IRIS_INST_SUB_DRC)) {
> diff --git a/drivers/media/platform/qcom/iris/iris_vdec.c b/drivers/media/platform/qcom/iris/iris_vdec.c
> index 737ccad68314..8ef3aa068c0c 100644
> --- a/drivers/media/platform/qcom/iris/iris_vdec.c
> +++ b/drivers/media/platform/qcom/iris/iris_vdec.c
> @@ -241,6 +241,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		fmt = inst->fmt_src;
>  		fmt->type = V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE;
>  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;
>  		inst->codec = fmt->fmt.pix_mp.pixelformat;
>  		codec_align = inst->codec == V4L2_PIX_FMT_HEVC ? 32 : 16;
>  		fmt->fmt.pix_mp.width = ALIGN(f->fmt.pix_mp.width, codec_align);
> @@ -280,6 +281,7 @@ int iris_vdec_s_fmt(struct iris_inst *inst, struct v4l2_format *f)
>  		fmt = inst->fmt_dst;
>  		fmt->type = V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE;
>  		fmt->fmt.pix_mp.pixelformat = f->fmt.pix_mp.pixelformat;
> +		fmt->fmt.pix_mp.field = f->fmt.pix_mp.field;

It takes field value from userspace without any check, so G_FMT can
return value which driver never produces (e.g. ALTERNATE or garbage).
It can also overwrite INTERLACED, which driver sets after source change
event from firmware, with whatever userspace passes in a later S_FMT.

Could OUTPUT always be NONE, and CAPTURE always follow the interlaced
state of the stream, instead of userspace input?

>  		fmt->fmt.pix_mp.num_planes = 1;
>  		switch (f->fmt.pix_mp.pixelformat) {
>  		case V4L2_PIX_FMT_P010:
> diff --git a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> index e4add2bd05e2..e74746d73ea7 100644
> --- a/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> +++ b/drivers/media/platform/qcom/iris/iris_vpu_buffer.c
> @@ -1001,6 +1001,13 @@ static u32 iris_vpu_dec_bin_size(struct iris_inst *inst)
>  	u32 height = f->fmt.pix_mp.height;
>  	u32 width = f->fmt.pix_mp.width;
>  
> +	/*
> +	 * The bin (scratch) buffer is not used when decoding interlaced
> +	 * content.
> +	 */
> +	if (inst->is_interlaced)
> +		return 0;
> +
>  	if (inst->codec == V4L2_PIX_FMT_H264)
>  		return hfi_buffer_bin_h264d(width, height, num_vpp_pipes);
>  	else if (inst->codec == V4L2_PIX_FMT_HEVC)
> 
