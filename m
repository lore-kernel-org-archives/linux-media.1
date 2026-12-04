Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386491;
	b=N7ifZscYgxRgzqbXSHDrayUKEoHgFk7Uh5E4/1Rki9o8YrUaRW8j1XTSvXZDngodUX8C
	 SaHV31hF744pk/iEWi2voVDEqHrppZaJMNmvgd+MlNbriMBmAuz0SSxivdQrTZOBgtnOC
	 2aOBoiRXckFaxIKzfx8UV4M7RyT7ZXUIwbPg0vLtPEHJskuD3BiZ9wHlyDemTGDLE5mNy
	 bA4BjwDeWlsO9nRhWCZ8RBNwM07eU21iKsUFo+T8eWAZxofkIKlO6eoMdoxTL+QFKCKqI
	 76J2W1D+6nAmqK5gWz/PSqCZclRP+7hcUWcrvD5X42r+LvP+odZScyGfsvjm3EIEuJA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386491;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=SYO1m8dG/JTPYs/u7F0BbKSA5oQ6ucQcIe80asH3l00=;
	b=eVnIfHx7ME/FjKJgaC2X3+tf3oOaN2pNA5c0t8u8RYPFnWy/NOWpHCqOZgFkXJlQIn+n
	 PbC756s0RcUTa5z2rmPf6N2vtLUwKwyeUoAJViSuClck1WbN/ZG5VRcy4mwlmV2uX/0PV
	 08HnJZFl/mzjnZznYWcC6arWxGFXGyF3ls2yXmnrU8JXXM1XTqLrdpz1am+UNDr4zgx7y
	 Bf0ULELU8N65dhfJCbVEtPWhooAy6Of10iyBEA6f8LDPLrVoS1lA2ivP4zM6moF+S+crR
	 sb3XJ2Q9ZxddmMOLwfZXai/DJHnP0GPnX2v2iy8Ic0z37Eo2jhkpjEp2AgUeIILVF2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=LhNbZv0j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F3E606A32C;
	Fri,  4 Dec 2026 12:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F3E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=LhNbZv0j
ARC-Seal: i=1; a=rsa-sha256; t=1796386467; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BPgf4aEufvaUmUnDX89Hyp67L6l66JNfO0SJW7yboFCirEp/A4Zac4FFz/bO0oKhE9LbzfnmTHZ20wt5HP3xGc6FI4yjvf89BgXRaqYOvqQ4xVmjnKjALG8q9x+WKxpVQNiprIaECXNuK//KBuv0FiUWQX4jN9vALC0+i3sJwpY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796386467; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=SYO1m8dG/JTPYs/u7F0BbKSA5oQ6ucQcIe80asH3l00=; 
	b=exxyHJt9kgSkgJmHUWt+qp0wVuvA+vMcDzAzAK+OswVxpYr6rP+QWs4B9NJwPWMBDmw3mbHBtbmUIyk0Sx8bCQCViGJSP9C3UsxbRx1XnBA88iatV5dxDTJOsUnW1gUhQCiCAZbUzUarzG6mGLDfiMiociElJjYD0J8K6E4vUTo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=benjamin.gaignard@collabora.com;
	dmarc=pass header.from=<benjamin.gaignard@collabora.com>
DKIM-Signature: a=rsa-sha256; b=LhNbZv0j5+F35W1lM2hg4tsUW+EsrDcu6icoy95mogifsHzKGkjeGhutmPvmg8bhwOQ+NyVZt6EZvPFYBms+pXSfE8Pu7MIuDJEbvNbhIjL8WVtSFPqmwvQNthtF02pif/P3OnHX2F9kTfYlJNM6pI0PkIzjaJTGPKGk+hNdLYg=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=SYO1m8dG/JTPYs/u7F0BbKSA5oQ6ucQcIe80asH3l00=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796386464892587.6615686504001;
	Fri, 4 Dec 2026 04:14:24 -0800 (PST)
Message-ID: <21efedff-6370-4372-b295-1b3b93185f3c@collabora.com>
Date: Fri, 4 Dec 2026 13:14:21 +0100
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
Subject: Re: [PATCH v2] media: verisilicon: AV1: Discard none supported
 profiles
To: nicolas.dufresne@collabora.com, p.zabel@pengutronix.de, mchehab@kernel.org
Cc: linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, kernel@collabora.com
References: <20261204120909.118989-1-benjamin.gaignard@collabora.com>
Content-Language: en-US
From: Benjamin Gaignard <benjamin.gaignard@collabora.com>
In-Reply-To: <20261204120909.118989-1-benjamin.gaignard@collabora.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit


Le 04/12/2026 à 13:09, Benjamin Gaignard a écrit :
> AV1 hardware can only decode YUV420 pixel format. That means
> that only profile 0 is supported.
> Discard all other profiles when receiving AV1 sequence control and
> inform userspace about hardware capabilities.
>
> Signed-off-by: Benjamin Gaignard <benjamin.gaignard@collabora.com>

forget this one v3 is the correct patch.

Sorry,
Benjamin

> ---
> changes in v2:
> - Add control to inform userspace of the hardware capabilities.
>
>   drivers/media/platform/verisilicon/hantro_drv.c | 10 +++++++++-
>   1 file changed, 9 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
> index 56cb67846526c..bf6eba62ed70e 100644
> --- a/drivers/media/platform/verisilicon/hantro_drv.c
> +++ b/drivers/media/platform/verisilicon/hantro_drv.c
> @@ -305,7 +305,7 @@ static int hantro_try_ctrl(struct v4l2_ctrl *ctrl)
>   
>   		if (sequence->bit_depth != 8 && sequence->bit_depth != 10)
>   			return -EINVAL;
> -		if (sequence->seq_profile != 0)
> +		if (sequence->seq_profile != V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN)
>   			return -EINVAL;
>   	}
>   
> @@ -615,6 +615,14 @@ static const struct hantro_ctrl controls[] = {
>   		.cfg = {
>   			.id = V4L2_CID_STATELESS_AV1_FILM_GRAIN,
>   		},
> +	}, {
> +		.codec = HANTRO_AV1_DECODER,
> +		.cfg = {
> +			.id = V4L2_CID_MPEG_VIDEO_AV1_PROFILE,
> +			.min = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
> +			.def = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
> +			.max = V4L2_MPEG_VIDEO_AV1_PROFILE_MAIN,
> +		},
>   	},
>   };
>   
