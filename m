Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592273;
	b=POKU+9zqmDLirCLnRrQXL/SnlHRk2BV9BAsFzxPCPLHSp/WlhnnTouco0GwLBxBzezZ8
	 NEiG30mX2P38foNo9d1rapkOUfACawBfcQpm7i7DLjFIdxH8R0M+iBBYKBRTOnapu9ivv
	 QSQqStGz0auJbkLlykUHD3fg4mrIGkHsY2gNxOaefJH94zmuAeMw9CdcGkpqY0nAGP04Y
	 Nb/azB5Ne9uJqrmLyZ87tXI5VQHlgLrcp2x4eVyuluKQVy9EKa1nB4mrJvy0ySznpv1B7
	 ekW2XpWqzt5TBL/2//NYdg1rj476X1PdIARIdmWN/3rBKeE5FuYKBpvawDN9yQISYEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
	b=fzDbZM+Ibvw8QydARBR8r/k8c6k4HScClWtgaz3JDcpkJgIV6n9phKr8fUtgxbo/s3T5
	 zGPVq62JOAVhztLCQ0UFz9m9/djIcNkUl/1dMQJY0BzJvbPk2xsICpmUfTIna+0OORW8v
	 HaW97zXcifhPOFcExFWjiJFKTBKpDL1e9lhu5g0zkMgOlFFRgrACTK7gKYhFyEZNVJlYG
	 bAt5Q1ZpKbQbOxNUYe2ZhH74KlDCRgC7Y0q6eanSleta6IIGx71c5Df3oj39fqraFwuC9
	 Uc0xMUBp0PT2FxsqPBRbAqHA69C7jvcITDN/ZbtvupJVi/iazXuZtVom7Kt3GQh6M6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yG94XJkL;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5885E606A32F
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 11:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5885E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yG94XJkL
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd84544573so14054815e9.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 03:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797592272; x=1798197072; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
        b=yG94XJkLPPnL9NjYqK4NLPxYrejlgq1LGXU5iQNvouk86hZ+u8judnZtpW6oDwNrTl
         Qdwr2S8dz0QU4GJ3SKE57jfseoA18PvQ6u9lwTIkQAbJ2BKpcoeo2J35mtCxgoBwEg8C
         nfuvh53q/m/AvV0iuvB6Jw2jdyRcTZhhdjL31otm58qU6nGQtw4pFUfIciTG4Ujy1vPc
         QvdwgQ9lUhXXft+AaA/ulkGkb2179mZH1UnIyj5/9FR9UDn2056kL4Kr/p7rOJ/jft6f
         0io0KbSCZ4VKFWxA+q3lwmvuKrDgxTcagbDqCZdE9lFA2do7OAbephNxL23slMEE+a0k
         pAvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592272; x=1798197072;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ASn+wdvEBw0i1eAMi1ChHNkgNVWWsCYUVtP0DT1P7NQ=;
        b=G//HlZH2qnWc+Y+EbJwfZCA+bqPrN9lsmEKVX2tV8xb1OVajViEGybfbMKbs1QmYBz
         UyTTG+4E7qAz663GY83WPA0FVPRKE8L3gzq6l+s/UMl578ihv3LFbxeUYs8rEX/xuQXo
         pVz64wwvgEMcKE2acoiQnZebkzr1ONuzF9GOFCSBTmHYn0GwCNi7imrFAtWN80WM9uwa
         u9vCHXxJ4e+EyTatSjA+wntTrb9rcFDQJNSUSyw+Bam5Vj59tnZ0CQiT7WHXsTCdvv1r
         8F2bMldtXdelwsdAW4rQwLkoLM9D/JvVKM+cGBKL0e9VEj6Vgvl3flLQLF4GlN0DqkzL
         0SjQ==
X-Gm-Message-State: AB4q+uFOko04Kg+E2j3CfDbHAOyQwAqubpETVfM4YF6RBnaQqzO4FQCf
	GpCeTjd8ZynlKUBzdGr8w7cRyeqtUSFv+i1w4Ag2nGVpaLCPmv4tVownOepIa9yNm08=
X-Gm-Gg: AZFdTZd+dL8o3TKzRyNSwpGc5jyIgVbjeUXvbhGk0Y15a/fRkuivL4bNmH4Blu93sGU
	CSDToEghzHA3AL9drx+gCwE6+JB7Jc42apdNgr/ss0Ya4FsYw85x0zJO8t9Pazlk6i7FwcrG/+4
	VxFNlz6c4USmAo7kTPkaMFUDOioR6bZUlgpMNZfdc+dv7s2t07CGfvRsDzGBJCxLQWMxjEicnsk
	RTDRNV5XijQFMCkVeNDEOmBvPSkvU9ASYQiJQRkCrRcXcT3PZ+6xPJUhbiuKFLPpFHhThS7mu8t
	f9Vm+XmIHJdRCJimRt87wvoR/fQJTSV1B8iGf1I+1jwF9drYJD4x8QLHpXaDiL0dbJ7B7eC0slC
	3F/3Df+nlu0sC1Wb0ngxEpeL5p9T8kENkhW03i4LfRnEVw/CbO3Ed/haZfpj1ANGFBP2LwK+IxT
	7MrNJPScztSaajab+d6H7GtM4axHKWUkwBNsYZvDLT+aKmMtfyOC9Kgro1z03tF912awhrhTeNE
	7xB4qfR5mKGT4SE6PVH+2BPydUv5bpVJOoiHhCSMoCEuQwKkKCmKCQECYepYZAl2QrihRcaNmKY
	S4dnZgY/b1DTnufgy6r20usaG4M9Duwj7aD8T6Xym6Qqv98UUp088bVIs/c9BA==
X-Received: by 2002:a05:600c:a46:b0:4bc:39e5:cdd1 with SMTP id 5b1f17b1804b1-4bd9e0ad8bbmr84073835e9.5.1797592271518;
        Fri, 18 Dec 2026 03:11:11 -0800 (PST)
Received: from [192.168.0.167] ([109.79.27.44])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb38a70583sm14897079f8f.15.2026.12.18.03.11.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:11:09 -0800 (PST)
Message-ID: <7459fb78-5e65-4316-bc62-2d327763190e@linaro.org>
Date: Fri, 18 Dec 2026 11:11:08 +0000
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
 Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
 Loic Poulain <loic.poulain@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Hans Verkuil <hverkuil@kernel.org>, Depeng Shao <quic_depengs@quicinc.com>,
 Robert Foss <rfoss@kernel.org>,
 Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 18/12/2026 09:14, Wenmeng Liu wrote:
> Hit the following crash during stream-off:
> 
> Call trace:
>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>   camss_buf_done+0x48/0x60 [qcom_camss]
>   csid_isr+0x230/0x4e8 [qcom_camss]
>   __handle_irq_event_percpu+0x68/0x2a0
>   handle_irq_event+0x4c/0xc0
>   handle_fasteoi_irq+0xfc/0x1a8
>   handle_irq_desc+0x3c/0x68
>   generic_handle_domain_irq+0x24/0x40
>   gic_handle_irq+0x54/0x140
>   call_on_irq_stack+0x30/0x48
>   do_interrupt_handler+0x88/0x98
>   el1_interrupt+0x38/0x60
>   el1h_64_irq_handler+0x18/0x30
>   el1h_64_irq+0x70/0x78
>   cpuidle_enter_state+0x294/0x518 (P)
>   cpuidle_enter+0x3c/0x60
>   do_idle+0x158/0x2c0
>   cpu_startup_entry+0x3c/0x50
>   rest_init+0xf0/0x100
>   start_kernel+0x7c4/0x7d0
>   __primary_switched+0x88/0x98
> 
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
Good work.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
