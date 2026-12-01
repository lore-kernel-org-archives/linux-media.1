Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129795;
	b=rNN45hk++5qAujga2m/w9lZTUyO1C3GeWzows+NTItJRQ8iCkrnF3X9v7enjppX4eREp
	 X4zhdKvvCSMir97GrvV2FyN8ncr7kxOqTcaCwrnuLcOQp0MhGYUDPxx1fJj/P2/OkWVjD
	 KRf05dXsuIQjDo99h8JWAmEZqWEnfqvt7EwA29hqF9r8dOHfu/v1GybTtfB5roJMbNoxl
	 kQYrwxt2fcmBr8msOXnBBpS2MZiqXUlxX947QGIHAX3D/lbfm8Qmi3UGUxakkWIXuI+U3
	 WvVAbbI18FJEctUfFWc4Q05Jh+cLNRN8GIoAlYjB4EaGex9LOhZ1FcAxS55M7gnfRYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129795;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cZSqeel/03TSKoXTN+DGqoMjoHwUX3hWXaHKXjpSB+M=;
	b=g6mGkumVm4Lb05d8Z0chwmD+0eAvI3ybAprBL5ZXnY9X9RiO5xllXH9CgGBGugW3hs5U
	 OXXNsU/KhtzqJKFrWZUsF1E+NBpTqCS4OeyeWGpB6xBOOZwenCpRKn78XHQlDiziJzFkX
	 57laT0j4RYC+6C+a9CGh2T0KAxg/ZXFuJokXrpjkWa48QbYZk3/NeeXsGZLCJkz+5Hq3p
	 YbY0bA75H13B9aRWpibuM3yiMWdpiTh6m2UEkp3sEmTq5UBg81b5B5nU4c4DGNwtUfosu
	 sjN9vpedJgR6xHYp9u21R4HyuCoa2swWVNA9vdmScoB59S4FdNP10HuOkcTqncu3rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtmNtgIo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0029E606A31A;
	Tue,  1 Dec 2026 12:56:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtmNtgIo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B61F1F000C1;
	Tue,  1 Dec 2026 12:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129794;
	bh=cZSqeel/03TSKoXTN+DGqoMjoHwUX3hWXaHKXjpSB+M=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=mtmNtgIoUdvVXZGQhOVK7XlBo9qpsacw9WVoqBIM+HrQu0nIxPG430io0UkX3tF2l
	 s60e4mCZK0nhDkg8SEkl8ah/lMZLozm/eS8uiERpS7HC1J7N6KHJhOGCL+YQY8CsPd
	 NR2b0hWttFXXLusMLwdZrjIqgXUoJQsVlXQEgemxd33Z9rbc01tpHj1rcy8uo64mhk
	 IX544o4pLRlWuJ82csyhOzmiJMIBtDukfus0wXlZp886HtHYkj89KZ7C8pV6P1ZA3T
	 rGV+c1ZXvUusQ15gnGfqQwFjp7pfjXK/DYtL5j6IFNcixO4kEUhnvrgROoee7vNCMG
	 ROyQQ5O1zckOQ==
Message-ID: <1482eb78-0306-4d3a-9ada-c699c6a32cc0@kernel.org>
Date: Tue, 1 Dec 2026 13:56:31 +0100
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
Subject: Re: [PATCH v2 1/3] media: v4l2-common: add V4L2_PIX_FMT_Y10 to
 v4l2_format_info
To: Quentin Schulz <foss+kernel@0leil.net>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Michael Riesch <michael.riesch@collabora.com>,
 Heiko Stuebner <heiko@sntech.de>, Bryan O'Donoghue <bod@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Quentin Schulz <quentin.schulz@cherry.de>
References: <20261102-v4l-y8-y10-csi-vicap-v2-0-0a4149d96dae@cherry.de>
 <20261102-v4l-y8-y10-csi-vicap-v2-1-0a4149d96dae@cherry.de>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261102-v4l-y8-y10-csi-vicap-v2-1-0a4149d96dae@cherry.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 02/11/2026 21:22, Quentin Schulz wrote:
> From: Quentin Schulz <quentin.schulz@cherry.de>
> 
> Add Y10 format to the v4l2_format_info table.
> 
> Co-developed-by: Michael Riesch <michael.riesch@collabora.com>
> Signed-off-by: Michael Riesch <michael.riesch@collabora.com>
> Signed-off-by: Quentin Schulz <quentin.schulz@cherry.de>

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>

Regards,

	Hans

> ---
>  drivers/media/v4l2-core/v4l2-common.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-common.c b/drivers/media/v4l2-core/v4l2-common.c
> index 11ab684024c54..8d5020e3d5e2a 100644
> --- a/drivers/media/v4l2-core/v4l2-common.c
> +++ b/drivers/media/v4l2-core/v4l2-common.c
> @@ -333,6 +333,7 @@ const struct v4l2_format_info *v4l2_format_info(u32 format)
>  		{ .format = V4L2_PIX_FMT_YVU420,  .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 3, .bpp = { 1, 1, 1, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 2 },
>  		{ .format = V4L2_PIX_FMT_YUV422P, .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 3, .bpp = { 1, 1, 1, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 2, .vdiv = 1 },
>  		{ .format = V4L2_PIX_FMT_GREY,    .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 1, .bpp = { 1, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
> +		{ .format = V4L2_PIX_FMT_Y10,     .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 1, .bpp = { 2, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
>  		{ .format = V4L2_PIX_FMT_Y12,     .pixel_enc = V4L2_PIXEL_ENC_YUV, .mem_planes = 1, .comp_planes = 1, .bpp = { 2, 0, 0, 0 }, .bpp_div = { 1, 1, 1, 1 }, .hdiv = 1, .vdiv = 1 },
>  
>  		/* Tiled YUV formats */
> 

