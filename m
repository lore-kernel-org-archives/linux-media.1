Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796808849;
	b=TtelVOPKV3w84gagz9EYme7xll9WfBA5lqSBbzEN1J9rGoBZU1i5YXZzVTDQqmqOHnCU
	 cO3uaETFLia0edKuuudM3BsGH3t7ALyRntWn4XtpnOWNTlacBppKal77ftoI/jXUrxt7z
	 axo6fVXIImxaIaGjptNfh5j0oL0M3APUFURK6BH+ZRP2M7e0O7kBb4WPEnbrxBEjkl1N4
	 dIUm3FICMXyxy1ufNQ0jBmvJDksXYe9w3FNMhvKVvHKZioLd3lfBH0I6Exxt4DaTeYvmC
	 CJjHs/DXCiCXi9xLB3tbPT/j4Pi40P92BqlC0RFhmumjJJ+E+UAALCZMrAlXXgBteZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808849;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=yEq7Pi2FAPvCYnhrUNb+T2NziEL1luiZFmuYm0H1wNM=;
	b=IIfHEsX3jGn1dFeh75adfbiejshYTuPxF5hxBoqhFskfZyNxLZK2pSkn+Cg7kV3wIflP
	 ox5mGs/OnCC2VtGr0eTMdmLdL/DxBvjqcJDiDpX8KtM6k2TMFRe+610jVqivyyUdZWdEs
	 qfI2+D5dDVr1esP252jQ+YC4oSjRimA5kZleGNmVLnfcgRnMBmiClppeXxXsRLW6l+whm
	 BByki9lXz2Hh4fev0v5sh7n8mX4R++5EHBPHOmIFMHwRunFxwV0ZQPE14B7Q42fsitEss
	 mVZtbDFSlRVpqDCsufmlajJIzIHvifk0AwpzNfNV9CDofIsTvBXV6+Tc6ExpadVGusQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=OQmhPKtF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC5C5606A31D;
	Wed,  9 Dec 2026 09:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC5C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=OQmhPKtF
ARC-Seal: i=1; a=rsa-sha256; t=1796808806; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=mE7mex6pLj2h9/y3qSfofMoOzxsS9OuE0+j8PgEKkNViLgCNsPvcywjILXJ8ZkiL5lPxBaNpkSivf80HQBbP0Wm3HMq5xPV26j4BC/bkvqVlwKbQrVEdx9frK1gS9t/NyK+0/ml/tvi1cMlN9KaknmCXluKh//wc/KfwZPh4W04=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796808806; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=yEq7Pi2FAPvCYnhrUNb+T2NziEL1luiZFmuYm0H1wNM=; 
	b=ilR5av6KVX3l4f3iw84h88DMo5rr8ol1HrW1BD48KsZDZ3r8T5FROsLGnpBdGpNvhpHUUjnwrxpk2zl2yCiLJRul13mxSHrdDHzvKm3eVWnE+A0b+x5B3OFGIUvVOCoUIAFPTws0eX6UfOGQTmRdymgl6wnarO28pdwClxFvruU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=michael.riesch@collabora.com;
	dmarc=pass header.from=<michael.riesch@collabora.com>
DKIM-Signature: a=rsa-sha256; b=OQmhPKtFDcEeiQwo1I1lbfpg3qbEWF9lnb3TyiYXWB/c95TmDAQP0hA5+Umgq4ltGk8xX+4PdwDqbJQ2HoFys+a3h4PMm82xIeeryKjh7IwC8W3q8JGBSkGAIBPBun6K3e4YyuaUe2L24N5i/HoD64nC+Yy4tEB0pmafozu86ac=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=yEq7Pi2FAPvCYnhrUNb+T2NziEL1luiZFmuYm0H1wNM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796808803253520.9337724659307;
	Wed, 9 Dec 2026 01:33:23 -0800 (PST)
Message-ID: <fa6615cc-fd73-4918-8b3a-70759459e636@collabora.com>
Date: Wed, 9 Dec 2026 10:33:20 +0100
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
Subject: Re: [PATCH 2/2] media: rockchip: rkcif: fix capture width for 16-bit
 RAW8 MIPI formats
To: "Alex A. Mihaylov" <minimumlaw@rambler.ru>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, linux-media@vger.kernel.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261209075211.77450-1-minimumlaw@rambler.ru>
 <20261209075211.77450-3-minimumlaw@rambler.ru>
Content-Language: en-US
From: Michael Riesch <michael.riesch@collabora.com>
In-Reply-To: <20261209075211.77450-3-minimumlaw@rambler.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

Hi Alex,

Thanks for your patch, but this does not seem the right thing to do at
all. You are right to point it out, though. There is a bug in there
somewhere.

On 12/9/26 08:52, Alex A. Mihaylov wrote:
> Packed YUV422 formats on MIPI CSI-2 use RKCIF_MIPI_TYPE_RAW8 (WRDDR 0x0),
> where the VICAP hardware counts crop width in bytes rather than pixels.
> Scale the width by (depth / 8) for RAW8 formats so the full line is
> captured instead of being truncated in half.
> 
> Signed-off-by: Alex A. Mihaylov <minimumlaw@rambler.ru>
> ---
>  drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c | 5 ++++-
>  1 file changed, 4 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> index 7619a0405d3..137d70689d2 100644
> --- a/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> +++ b/drivers/media/platform/rockchip/rkcif/rkcif-capture-mipi.c
> @@ -741,7 +741,10 @@ static int rkcif_mipi_start_streaming(struct rkcif_stream *stream)
>  	if (match_data->mipi_ctrl0)
>  		ctrl0 = match_data->mipi_ctrl0(stream, active_out_fmt);
>  
> -	ctrl1 = RKCIF_XY_COORD(width, height);
> +	if (active_out_fmt->mipi.type == RKCIF_MIPI_TYPE_RAW8)
> +		ctrl1 = RKCIF_XY_COORD(width * (active_out_fmt->depth / 8), height);
> +	else
> +		ctrl1 = RKCIF_XY_COORD(width, height);
>  
>  	int_mask |= RKCIF_MIPI_INT_FRAME0_END(stream->id);
>  	int_mask |= RKCIF_MIPI_INT_FRAME1_END(stream->id);

Let me dig out a patch that is supposed to fix YUV422 formats. I'll Cc:
you, kindly report back whether this fixes the issue for you.

Best regards,
Michael

