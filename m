Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=92.243.27.206
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902790;
	b=3nv9bptI6iTrGAcwsb9LbRF+U0BNBwHPtaDogZfGpVlraAoElYyh+1N4lc4Yro4UWmVz
	 bMVT8u+sTgAsq0pt61KbpIlm6Q5igpftyaL2MmvQ3PJ6jLw02cs0Raw9ENqXj5om36vl+
	 Tw87Cr0AsRpIt19155XLwL30IUynVo0z2Xj8mzux/eOUDGBJ8CqLUVOqF9QpPaE4oFauR
	 9/uFBRUvGj/KxxLx/nxfMrduGr8rhwW4DF8a49/kuM+BkQQHyG5iu1GUv/C//E40upsE3
	 YAB+0DaeIYZ/+lY2r/hT3jTO78F1psTA1QO1y/QX5FfCQc2VAtXhsF5hQVmzXKgzmVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902790;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=pVGKNq4DCAb5XBk4psKjAdd1eACsUWl6IfS7u6Sbmjw=;
	b=bke1OjA9in58hPTmobZm3zYW/B/jbODrdBdR9czp3xD69f57yWMqte22yXzzrPbNxJjq
	 iM27bZa2isXCN3mQudrFmQtuVSa2yb/+wq73iJfooR3QgSzFnYpfoOv1EXsaXI5mIqrIs
	 veeBbt6rbuPE5vx0r0BXv6h8I3ZR/90HuRZmPGNTtWOoFvZD0GCMSLVhpf7BFT207Gana
	 mb6FZUfYSuEHDRblBXpP56bCLoD2ZHIOMbrLYE8W8HwZcPBlQv/28/YJMjGlnBsPXYLKS
	 sXFphQWif+CdaH0mS5RJbkwUZC8e05zV5THz2Q9wjx13rHgUriPPW3qLJyLuYDudLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mess.org;
	spf=pass smtp.mailfrom=mess.org;
	dkim=pass header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=t69IiTrQ;
	arc=none smtp.remote-ip=92.243.27.206
Received: from extorris.mess.org (extorris.mess.org [92.243.27.206])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC84E606A31F;
	Sat,  2 Jan 2027 15:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC84E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mess.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mess.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mess.org header.i=@mess.org header.a=rsa-sha256 header.s=2020 header.b=t69IiTrQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=mess.org; s=2020;
	t=1798902787; bh=aa6zwFoKnK1lF7j2vzimqOWmbPTh4S7wSTrVJGNiH0w=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=t69IiTrQTMmIerrohcmdMsedLmBk0cSS5Zm7waqweWQpHYyg0FWwbTp9c09CuoBTr
	 hdfkL/4A0Znsx/d9ryJgvnU5F0GZWO06PmVMQMqaODoPmvT2cuWsxpCH8bWYBTnlV3
	 IefWXoRsxha4kf8EWPg5n7KB+f3UxL+NLgt2ZkdrblPD7WSChxFpAToqGKwOmiioHD
	 nZsvxy8a1rjGuujgUc+GaOdaix7OXvRRxAfCNq+UAmmTIMvfKoyqtqwtfgm23rNRaf
	 2MWGcZIXZPS1JogWgA9KnlecmZsJpNSNkTO4WD6Ssb+FIbVIg1pnefkBlqexqNVTco
	 eA242P5bFdRcg==
Received: by extorris.mess.org (Postfix, from userid 1001)
	id BB352409E1; Sat, 02 Jan 2027 15:13:07 +0000 (GMT)
Date: Sat, 2 Jan 2027 15:13:07 +0000
From: Sean Young <sean@mess.org>
To: Vansh Kasera <kaseravanshnsut@gmail.com>
Cc: mchehab@kernel.org, linux-media@vger.kernel.org,
	Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>, stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rc: ir-xmp-decoder: fix divider left in
 nanoseconds
Message-ID: <azkUA85vYjZ3T4CV@extorris.mess.org>
References: <20270102115658.588-1-kaseravanshnsut@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20270102115658.588-1-kaseravanshnsut@gmail.com>

On Sat, Jan 02, 2027 at 11:56:58AM +0000, Vansh Kasera wrote:
> From: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>
> 
> The XMP decoder rejects every frame, so no key is ever reported. Infrared
> durations were changed from nanoseconds to microseconds, but the 2000 that
> is subtracted from the divider was not converted. This makes the divider
> negative, and the decoder drops any frame with a divider below 50.
> 
> Subtract 2 instead, which is the same 2 us as before. Tested with
> rc-loopback on the Raspberry Pi 6.18.71 kernel: 0 of 30 XMP signals were
> decoded before this change and 30 of 30 after it. It has not been tested
> with a real XMP remote.

The xmp decoder has been unable to decode anything since 2020 as commit
528222d853f9 broke it.

I am wondering whether we can simply remove the xmp decoder, noone with
real hardware has complained about it and the issue was only found
recently with LLMs.


Sean

> 
> Fixes: 528222d853f9 ("media: rc: harmonize infrared durations to microseconds")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>
> ---
> v2: wrap the commit message at 75 characters, no code change
> v1: https://lore.kernel.org/linux-media/20270102110851.1436-1-kaseravanshnsut@gmail.com/
> 
>  drivers/media/rc/ir-xmp-decoder.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/rc/ir-xmp-decoder.c b/drivers/media/rc/ir-xmp-decoder.c
> index dc36b68..69ab688 100644
> --- a/drivers/media/rc/ir-xmp-decoder.c
> +++ b/drivers/media/rc/ir-xmp-decoder.c
> @@ -87,10 +87,10 @@ static int ir_xmp_decode(struct rc_dev *dev, struct ir_raw_event ev)
>  			n = data->durations;
>  			/*
>  			 * the 4th nibble should be 15 so base the divider on this
> -			 * to transform durations into nibbles. Subtract 2000 from
> +			 * to transform durations into nibbles. Subtract 2 from
>  			 * the divider to compensate for fluctuations in the signal
>  			 */
> -			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2000;
> +			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2;
>  			if (divider < 50) {
>  				dev_dbg(&dev->dev, "divider to small %d.\n",
>  					divider);
> -- 
> 2.53.0
> 
