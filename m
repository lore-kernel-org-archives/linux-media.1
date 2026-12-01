Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127193;
	b=O3QUkqZTpTnoNeFzfkWNdzP/xko7OR0BpQMjSsfe600KmDcVItMqD+m9GMfDdsTKz1vk
	 JHfh8itWp99pHbX4IQYjigGaokLgggz/+sKkKM/tqYyboT3JWfdjm71sVFrY2XxdWvIkj
	 4BAcVA+HW/PeKSClHVg4bnvFXi2yaBBgqCqTU4DqMREKz9CACqfk6L9g4JgAoW2KUPtP5
	 eLmwSbeEo9VF/cOIVnz4AcvKJa5GVtXBwzJJnNjpl8XnUzY43jJdG9d6O1LtHXJDMLaid
	 9B+5j0r3J/2QvfJw5upqEyq0fDpCna7OtQU0RP59WMqS+6EBXgA5aNk3KyI5ZGjuMSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127193;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hTV62jp9+uYUFTgqz2c9eWcuWSooFtprQ6/rKxK+Bbs=;
	b=QM3nAiQlwEhDGnL6N5Jwzp7qpDiC5/nR8TOIBB1H22Ta5fapz+lU6c7Fbus2w5aQ529f
	 qKXai2jTJmtJeo582ahgi23H6r95ZK734UKp2mFA89qKeUJivi7A9xMkJFWow/ghq2yZd
	 9Eur073rlGm/K3ffSMHjHeBaQ/XrXyKyXhOofGPTVVaS3cY59Tb1zH9+BPBpCn2OnSi+X
	 6wTyS3NFFabRUVkLStHdEt1riBiMCQ3VFG3Gl8RWQTrelWewgGblc94ulRzniiAis75vu
	 CNl3JlIkq6iMoXSBZpGxQzBNVFr2AmhqxQjMbiZ1VLw77o1kY6ryxMH4kSMl0WUpuAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkID+RhK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEDB8606A31A;
	Tue,  1 Dec 2026 12:13:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fkID+RhK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD4FE1F000C1;
	Tue,  1 Dec 2026 12:13:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127193;
	bh=hTV62jp9+uYUFTgqz2c9eWcuWSooFtprQ6/rKxK+Bbs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=fkID+RhKyF09xjgZdY2YIfVJta3QUoQJ65b99VDAa6BZIKaFEZFfOGcWhfoAtxlTX
	 a9sluMQd6eX+EfdsGX3qBI+VvpKMTxl2QzuHQirQxV078JbjaJ/EHc8i9FMSbJMId0
	 2mXemh5qTsItIfKbCAwmfXnrTLhAnUpBRKvJJBD1HW19cfAdkp3lCb+rslw4Ki6gUL
	 k7ac+5BFnUC8EwTY/3Qps0kuURAbK2ICG+HRZ/InV9+6wbVFFashoyc3vne4tsQz63
	 3uAb9Wu4ewyX2Sk8Ysi96dwFiMCR2Zq25p07mT24iQGIyQ198fV1Ng/470ErpDyyI1
	 Ad6mx03zf7Zbg==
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
Subject: Re: [PATCH v2 3/3] media: iris: fix out-of-bounds read in gen1
 sequence change event
From: bod@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: vikash.garodia@oss.qualcomm.com, dikshita.agarwal@oss.qualcomm.com, 
 abhinav.kumar@linux.dev, bod@kernel.org, konrad.dybcio@oss.qualcomm.com, 
 mchehab@kernel.org, hverkuil@kernel.org, stefan.schmidt@linaro.org, 
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261126212904.27207-4-dennylin0707@gmail.com>
References: <20261126212904.27207-1-dennylin0707@gmail.com>
 <20261126212904.27207-4-dennylin0707@gmail.com>
Date: Tue, 01 Dec 2026 12:13:08 +0000
Message-Id: <179612718871.1465785.9639799348758757254.b4-reply@b4>
X-Mailer: b4 0.17-dev-cdd92
X-Developer-Signature: v=1; a=openpgp-sha256; l=5666; i=bod@kernel.org;
 h=from:subject:message-id; bh=umW7xS9PciXfE2f+KBwiac3u8ZkKLJixWNqJPGciIfI=;
 b=owEBbQKS/ZANAwAKASJxO7Ohjcg6AcsmYgBrDrnUEQyHgzXRM1yiFMxvb4lVYOdpa620Wo616
 kS3sMUuG+OJAjMEAAEKAB0WIQTmk/sqq6Nt4Rerb7QicTuzoY3IOgUCaw651AAKCRAicTuzoY3I
 OuofD/92M8aVS2wSVn2c8mqAyh6S/3hOlW1AInA77XN9nj6lSfJHrosJc+PGQav3WcEbMR6Wnwt
 SrkHyn+yd0WbvaKOZlpq2YoAQWgPDqK1DPW07eFL8HNsrx3OURqt6XTn7egfsM2WWp/vOd9uMws
 RAxoPfgZFXIaQ2+gYgo78kHyVp/vTfU5EbE0enhcqp/ppfS00e0UO7tXzu3WZ7yDDq94leSRKaA
 9rECY9c4cV/t1NwMrTO7DHFWCCzLvkdgzy7+u4CssbB7WPOiJneCkW0pH6u78y024ae4RnS+irT
 OE0DEajZPu09tD2z9XpEmjL9ps3fY7ScsKUe+Wl+rOEpg75Zx/05hPN1hmiBegz7nW9w45b95qm
 lbuVv94u4AdQ6CNXuHatsFkXe/a5CwrtP710pwfGK9C1fS1p1d6HQ1LuTBXErN8ai+LrfnHf2dF
 /Eca9rETYohM4bcZ7XSbXLVtqeCIKAcJufCcY0TaIyFDcagI2eK79L0yeGpNF9KyjqHFI6eUGXO
 j20hyFdtdq+7FUtKRb3eKY0FWRnTkFQv97L53EfgledDcyo3xisFgvb31lYtbzrRq4hr5e/QZxI
 pDXJ3a93Saoh+LFxMEOerZrQIXLUhHdaWJrs/OeStuh8ceUSzeg9Of/ABMVICj1DdxKnKgggw4b
 WWqGkNtu9j1kbgA==
X-Developer-Key: i=bod@kernel.org; a=openpgp;
 fpr=E693FB2AABA36DE117AB6FB422713BB3A18DC83A

On 2026-11-26 21:29 +0000, Hungyu Lin wrote:
> iris_hfi_gen1_read_changed_params() walks the properties of a
> HFI_EVENT_SESSION_SEQUENCE_CHANGED event. The number of properties comes
> from the firmware in event_data2 and the payload is never checked against
> the size of the packet. A count that is larger than what the packet holds
> makes the loop read past the end of the packet and, if it is large enough,
> past the end of the response buffer. The values that are read end up in
> the formats and in the crop rectangle that user space can query.
> 
> The same code in venus was fixed by commit 06d6770ff0d8 ("media: venus:
> Fix OOB read due to missing payload bound check"). Do the same here: keep
> track of the bytes that are left in the packet and put the instance into
> the error state when a property does not fit.
> 
> Fixes: 84e17adae3e3 ("media: iris: add support for dynamic resolution change")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  .../qcom/iris/iris_hfi_gen1_response.c        | 73 ++++++++++++++-----
>  1 file changed, 54 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> index ffa98139f0eb..a5b43a408e55 100644
> --- a/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> +++ b/drivers/media/platform/qcom/iris/iris_hfi_gen1_response.c
> @@ -34,72 +34,102 @@ static void iris_hfi_gen1_read_changed_params(struct iris_inst *inst,
>  	struct hfi_framesize *frame_sz;
>  	struct vb2_queue *dst_q;
>  	struct v4l2_ctrl *ctrl;
> -	u32 full_range, ptype;
> +	u32 full_range, ptype, rem_bytes;
> +	u32 size_read = 0;
> +
> +	rem_bytes = pkt->shdr.hdr.size - sizeof(*pkt);
>  
>  	do {
> +		if (rem_bytes < sizeof(u32))
> +			goto error;
>  		ptype = *((u32 *)data_ptr);
> +
> +		data_ptr += sizeof(u32);
> +		rem_bytes -= sizeof(u32);
> +

This part is obviously correct a good reduction.

>  		switch (ptype) {
>  		case HFI_PROPERTY_PARAM_FRAME_SIZE:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_framesize))
> +				goto error;
> +
>  			frame_sz = (struct hfi_framesize *)data_ptr;
>  			event.width = frame_sz->width;
>  			event.height = frame_sz->height;
> -			data_ptr += sizeof(*frame_sz);
> +			size_read = sizeof(struct hfi_framesize);
>  			break;
>  		case HFI_PROPERTY_PARAM_PROFILE_LEVEL_CURRENT:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_profile_level))
> +				goto error;
> +
>  			profile_level = (struct hfi_profile_level *)data_ptr;
>  			event.profile = profile_level->profile;
>  			event.level = profile_level->level;
> -			data_ptr += sizeof(*profile_level);
> +			size_read = sizeof(struct hfi_profile_level);
>  			break;
>  		case HFI_PROPERTY_PARAM_VDEC_PIXEL_BITDEPTH:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_bit_depth))
> +				goto error;
> +
>  			pixel_depth = (struct hfi_bit_depth *)data_ptr;
>  			event.bit_depth = pixel_depth->bit_depth;
> -			data_ptr += sizeof(*pixel_depth);
> +			size_read = sizeof(struct hfi_bit_depth);
>  			break;
>  		case HFI_PROPERTY_PARAM_VDEC_PIC_STRUCT:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_pic_struct))
> +				goto error;
> +
>  			pic_struct = (struct hfi_pic_struct *)data_ptr;
>  			event.pic_struct = pic_struct->progressive_only;
> -			data_ptr += sizeof(*pic_struct);
> +			size_read = sizeof(struct hfi_pic_struct);
>  			break;
>  		case HFI_PROPERTY_PARAM_VDEC_COLOUR_SPACE:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_colour_space))
> +				goto error;
> +
>  			colour_info = (struct hfi_colour_space *)data_ptr;
>  			event.colour_space = colour_info->colour_space;
> -			data_ptr += sizeof(*colour_info);
> +			size_read = sizeof(struct hfi_colour_space);
>  			break;
>  		case HFI_PROPERTY_CONFIG_VDEC_ENTROPY:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(u32))
> +				goto error;
> +
>  			event.entropy_mode = *(u32 *)data_ptr;
> -			data_ptr += sizeof(u32);
> +			size_read = sizeof(u32);
>  			break;
>  		case HFI_PROPERTY_CONFIG_BUFFER_REQUIREMENTS:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_buffer_requirements))
> +				goto error;
> +
>  			bufreq = (struct hfi_buffer_requirements *)data_ptr;
>  			event.buf_count = bufreq->count_min;
> -			data_ptr += sizeof(*bufreq);
> +			size_read = sizeof(struct hfi_buffer_requirements);
>  			break;
>  		case HFI_INDEX_EXTRADATA_INPUT_CROP:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_extradata_input_crop))
> +				goto error;
> +
>  			crop = (struct hfi_extradata_input_crop *)data_ptr;
>  			event.input_crop.left = crop->left;
>  			event.input_crop.top = crop->top;
>  			event.input_crop.width = crop->width;
>  			event.input_crop.height = crop->height;
> -			data_ptr += sizeof(*crop);
> +			size_read = sizeof(struct hfi_extradata_input_crop);
>  			break;
>  		case HFI_PROPERTY_PARAM_VDEC_DPB_COUNTS:
> -			data_ptr += sizeof(u32);
> +			if (rem_bytes < sizeof(struct hfi_dpb_counts))
> +				goto error;
> +
>  			iris_vpu_dpb_count = (struct hfi_dpb_counts *)data_ptr;
>  			event.buf_count = iris_vpu_dpb_count->fw_min_count;
> -			data_ptr += sizeof(*iris_vpu_dpb_count);
> +			size_read = sizeof(struct hfi_dpb_counts);
>  			break;
>  		default:
> +			size_read = 0;

This will treat the payload as the next type though which is not what you want.
---
bod

