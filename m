Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798889510;
	b=gG9tpapAg8bB5woh8ibC/+1Lf/lZt7vgO+KbDF9Og34J0kmDd+2sVV3K25j4djmrV5Zg
	 dtyRvvGl0POg4MrU8EOG1TjDjzZjGGEDQmR5lukSO6HOOf5hmObAk0h0Mj1xNNZgutI1A
	 A6tSXkGfc0eownR27qC15AiqWh1Me8bFLi6SODzwFPJh4aqQEJiVauSitkbhT0WtItuI6
	 3wgqqB79FwNGhzLsQcxYiw3/+STX9SI9A4fUhIp7eg3R7GXFDJe/Ksx8rWcGRKWwYcj3e
	 1TzUUYxSuyxRMK+nJmll6FV/QcJWOGrF4SZmlIQwMrGd0VLEHF26TQr/qNCSqg5iuJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889510;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=W4UD6vrRPYOq6ME6IJPVo5zs/Wzh2flCrPMukYMpkqE=;
	b=JXy+FnBYNloodECl1ILH/1I5RviLTksfnmT7dDZg/LX8A4663Li9A5PtOWhzhMAL00kg
	 74vDTQQW93X3pcXW9B8n4aAf0b13MhMz+uaeTSUTNWvqDvmBxvUoNw3+Z6lCAWXKKlAAI
	 biPXafpwP7ysRtKJEENM+ZIPK691/h0OmJRJ7Q2vTw+QWrlzlj4QM7oYwqz/5DFukXd0g
	 RGo2Z6vn9iie976G9+hDLipeZ4RzX3BwLPt6o+P7Mr5JOrn7eBFH7e7j59SBtr+IUzEBr
	 pWQIsB3tHew2w5vG+Zdci7RXRbmcB5Pn6c6vyDxrO3lhk6Ivp7dhM/OXfi9As56uGTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="b/VFwNaH";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6F8606A31F;
	Sat,  2 Jan 2027 11:31:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b/VFwNaH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 051FF1F000C4;
	Sat,  2 Jan 2027 11:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798889510;
	bh=W4UD6vrRPYOq6ME6IJPVo5zs/Wzh2flCrPMukYMpkqE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=b/VFwNaHnunGlKS3Bh8Lrub1222PmoyetLGy4SzlycGGyxbuKgrLFT5QnWij/rC0Q
	 NOMMR+45x7iT3z8Fi4V+BbdiPZNIOxXUhTqFtljPj2fR8+ODar5hFyx2MRTKZdgv8C
	 47fYx7Ii20LN/Cdig2Otd1Z/syndnPZWzqZDIxY5bFADPYeUsQuu0ZHa0CZuLp+R3P
	 FM/5X9kEOUv9FltFdK66g9tAizC2CeeMVO73CVm0Shq30zQwT45cyLT8xavJ4BXKR5
	 0j3cnBG1BjZ7f6v3epZwpUdi7eVHs635fZ7zd3FSXAH3bepi2rw0WkscaMzsoJerPX
	 9kacBfTs++Yyw==
Message-ID: <13b6729f-0e95-46f1-a1ae-caf246b4c01c@kernel.org>
Date: Sat, 2 Jan 2027 11:31:45 +0000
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
Subject: Re: [PATCH v4 1/4] media: venus: core: reserve full CP IOVA region
To: edwardjessen@gmail.com, Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Vishnu Reddy <busanna.reddy@oss.qualcomm.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Stanimir Varbanov <stanimir.varbanov@linaro.org>,
 Hans Verkuil <hverkuil@kernel.org>, Tomasz Figa <tfiga@chromium.org>,
 Alexandre Courbot <acourbot@chromium.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
References: <20270101-venus-hfi3xx-v4-0-b5321827f598@gmail.com>
 <yIcZHJRLBNGdDZecvOFwo1J7K-iibynVpBrBMjKKD156yPpbA1-9zJzOWgEJq8Adb5q58MWmiq8csAU-7g0UCg==@protonmail.internalid>
 <20270101-venus-hfi3xx-v4-1-b5321827f598@gmail.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20270101-venus-hfi3xx-v4-1-b5321827f598@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 02/01/2027 05:06, Edward Jessen via B4 Relay wrote:
> From: Edward Jessen<edwardjessen@gmail.com>
> 
> core->res->cp_size exceeds VENUS_NP_RESERVE_IOVA_SIZE (0x25800000) on
> both HFI 3xx (sdm660_res: 0x79000000) and HFI 4xx (sdm845_res_v2,
> sc7180_res, and qcm2290_res: 0x70800000). Because venus_boot() protects
> cp_size via qcom_scm_mem_protect_video_var() when core->use_tz and
> res->cp_size are set, leaving the upper part of cp_size unreserved
> allows non-pixel DMA allocations to land in the TrustZone-protected
> range and trigger SMMU faults.
> 
> Reserve max_t(unsigned long, core->res->cp_size,
> VENUS_NP_RESERVE_IOVA_SIZE) only when no video-firmware child node is
> present (matching venus_firmware_init(), which sets core->use_tz in that
> case). Non-TZ platforms such as sc7180-trogdor keep the existing
> VENUS_NP_RESERVE_IOVA_SIZE reservation without losing 1200 MiB of
> usable IOVA space. Resource tables with cp_size equal to 0 or
> VENUS_NP_RESERVE_IOVA_SIZE are unchanged.

Reading this log its not clear where cp_size comes from nor why that is 
the right thing to constrain the size too.

> Tested on Motorola Moto X4 (XT1900-1, SDM630 / Venus 4.4 /
> VIDEO.VE.4.4-00060).
> 
> Fixes: 953439251b59 ("media: venus: Fix iova allocation from restrict region")
> Signed-off-by: Edward Jessen<edwardjessen@gmail.com>
> ---
>   drivers/media/platform/qcom/venus/core.c | 12 ++++++++++--
>   1 file changed, 10 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/core.c b/drivers/media/platform/qcom/venus/core.c
> index ad10d9746d1d..8b748d923197 100644
> --- a/drivers/media/platform/qcom/venus/core.c
> +++ b/drivers/media/platform/qcom/venus/core.c
> @@ -430,7 +430,9 @@ static int venus_reserve_iova_region(struct device *dev, struct dma_iova_state *
> 
>   static int venus_probe(struct platform_device *pdev)
>   {
> +	unsigned long iova_size = VENUS_NP_RESERVE_IOVA_SIZE;
>   	struct device *dev = &pdev->dev;
> +	struct device_node *fw_np;
>   	struct venus_core *core;
>   	int ret;
> 
> @@ -472,8 +474,14 @@ static int venus_probe(struct platform_device *pdev)
>   			return ret;
>   	}
> 
> -	ret = venus_reserve_iova_region(dev, &core->iova_state, VENUS_NP_RESERVE_IOVA_START,
> -					VENUS_NP_RESERVE_IOVA_SIZE);
> +	fw_np = of_get_child_by_name(dev->of_node, "video-firmware");
> +	if (!fw_np)
> +		iova_size = max_t(unsigned long, core->res->cp_size,
> +				  VENUS_NP_RESERVE_IOVA_SIZE);

