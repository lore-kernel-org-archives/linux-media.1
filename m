Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796579305;
	b=tT9hjFMi4EZAynufLifAz2IHtVXj+I/4Md/YjzXHKkNk7E1nZw9hBKikYuqBHSO+Ytad
	 zINyby8LP5V58pWmB/bO8Wx/3DWXBX5fLkG9+CKWG/BIV+8jf/vaU1NygLpViHKQIvRZi
	 +leNKYvfvZCfli+8W1EzrMmHq1htMtkkmM/GfaVa11HKdc7RLcuc/4eFzazqa146HERyl
	 ZhOktEdGq/NTUIvJPLfyFaC5tRPmpKhevuhkKu7Z/3ipKJ6G3mjDJ9Rb00EhPDTs5R8Sk
	 NIAWKhHpazvcK+62muTHiWRi2KOedTl2TO1N0j2QxUwBAZJn5oee7AK87KD4nY9yylg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796579305;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=TxgkrVvHqMfv5qDj+nCB3IPhTfEYgPIEc4V8AzJh8KI=;
	b=Zt5ys4SQscP7w0HGHQahtNW6vjqX9iuNP1kmwoGMbinFGFyFvnkBnsMiYyeKC2MmUPwQ
	 IIqd4AV+4bD6/yCRIwLi0VZgcG4LS5rrEJ1pfjg9Kty3WX81mzhSxlfwRFNZtLJgjuvci
	 9vC3NkHYNO83MfYkM1tNqUxNagj7+zEhXFdySSD+xqDSQxKEOinhTPGPzbOLlaynPsEZT
	 4Z9UWofDtqvMsLAWi2toF5tBw1GhKIioBb62pMCC88ajAdbFXuux5BJafx83U04vnhlyF
	 6hafktfYkuhOLJgjYWVc2Wb8yLxF3/kCmSMzH+krwrH5oPg79kija0dlNGHtRvIeNpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ragnatech.se;
	spf=pass smtp.mailfrom=ragnatech.se;
	dkim=pass header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=WllOS7xc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZmQOBUVo;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F45A606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 17:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F45A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ragnatech.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ragnatech.se header.i=@ragnatech.se header.a=rsa-sha256 header.s=fm3 header.b=WllOS7xc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZmQOBUVo
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id D52AD7A0190
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 12:48:24 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sun, 06 Dec 2026 12:48:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ragnatech.se; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796579304;
	 x=1796665704; bh=TxgkrVvHqMfv5qDj+nCB3IPhTfEYgPIEc4V8AzJh8KI=; b=
	WllOS7xcZZlCjE8moQX18J3pCqMnhTSXJS+mcOelbu12F6GFRRy0YeCvHMhqrEbh
	Pe9sn36MvHpEtLpQG6hgiHGKxFybDA0aoSG6645dMyDfvSNLd5qknVpnx5KFYKsL
	6TlhAnm23A+VyfuRdw0fXkPHTCJ5DLwidF5p6c+6SUfokJVfa7seB+1OzLYfyrO+
	ZswHR4Zba/Mf3JMHiVz8Zu53cI/cnKRH8FuR4lpJaFlmrjjcyiLOt0ItXkc2KLAE
	z7i9JwT+yuSMAgWUbTWm1DeV9p40VkL1Cq1qUTFyR41u5cBCZI4VeffAhfgKR6Bg
	v3aZcKzp0wDIQz402qhOdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796579304; x=
	1796665704; bh=TxgkrVvHqMfv5qDj+nCB3IPhTfEYgPIEc4V8AzJh8KI=; b=Z
	mQOBUVoJqtUZk1oys2jY62KRIfEBPwkP7tehDZIimsK7rmfcG+0664ng7AVXK8hc
	Iroe5SEhTs05sY+UlWqq0bLIkrRwAAJJBACGAXHbXverMS3RuUAEQjsdPjoWJWN1
	zv5Dpl76BeQJuULnJwGhvEnAAMW87Cu8/Dq6mWE2mJH57aiCldvprHa+nQwEZ8Pj
	Lrjt0Tz3wS27R/qfbwmPmrnQNu5kBR0J2mMizcTYTI8Kk2t5Ntet+jBkKwEtBiDB
	orHDHcRQBashpMbVv6RJvpQPF01VCEpgRhS6pWqUU26Cxi4RWoMarfGJISv+zulU
	9iLxbJ2d+wdhO8mONSkpA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=ragnatech.se a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796579304; d=ragnatech.se;
	mf=PG5pa2xhcy5zb2Rlcmx1bmQrcmVuZXNhc0ByYWduYXRlY2guc2U+;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm3:rsa-sha256:xdoIB2af1o/R3Ojdgwu8r7I5nkHfJy6BJrmwdauteOrqgkw
	jy1lI/OLW5x/qDIFfYL2XrrWP2XlvRUYLcPfA6dOSSjO5sdlbGGhmGIjKKQ2/IB3
	3yAvD+JlcE2c1u7BIMAiatBaaAyhKDcdPMFwR8vpndmyRtlEJRZX1v1o3awhmUxS
	GIdr0A7YNqM62GUBQhfVTsfg/ababLrboDLHJ4od/z4dl8Zo7blGgn0RlJJEWD7i
	YimACw4fxOKU5PjbQ3/wz1iwYk1X+uVW6r82SpCeoFIEdTjBhxJnoLw5C5jRrOeQ
	pKo1BlEJhuA+OXTpGrXsrONMBPK+qVYOvLjhQVQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:LgrLisW5jLaeZN9Esd6bmwOOdLW9jJi7NLj2eh0uoOg=:F5Ja7+KNlP4Dz2ASaCb7SA33dois16VCpnkxj6H1lbs=;
X-ME-Sender: <xms:6J8Va94aVHBR0S4TFfoVUFLD3wCz-bIOW2xiggNL9b0nxvBUXrvMUg>
    <xme:6J8Va8YOPDLrlqBrOTxfRAzJ-PkkktHtBQZdgFd5-zZSmTX84_lEC0Vr2ixJiOJ0F
    pjsnlk5r7RT2BjVBXqHEdUaCXYdIhkX0U2ErKWeuZ_VGf0c43V0ML0>
X-ME-Received: <xmr:6J8Va0jrdeA9nx9p4D4Ue5ehFfHm3TQtsUptIW3JuITipl1VcsgcLblPi9EPe1bzWBh0ebS0Uk_ltMLDDmAhUFC3JmcpIUw>
X-ME-Proxy-Cause: dmFkZTG3EKmZS/rb5Xpff27QAjskwsHLWxfFdgQ8nlQd1DtSuu6gzXRM/XMLidabJ0lVBz
    9ZKodJE1dMXK2X33PQ8jqjUxImt/bfHDkcUX1H7tmNZenPoDFlzBsIhwuD81tlU4EqQFK5
    +wIq1hdSYdRZZ4ah4NynCodsojoLb1nLAt7Zxjz6XDde13TO8XFyxwPn8vLSGikgT+o2Bl
    3STT4XqNP7lVXC+aPlmytThtIIDgH0uQaI8y0oGXotfeP4TqErqSD1zox6RIP/LtNqXW+c
    M5/mDGjeggDQpJbNFAT8bUkuqTRgVCSC0m3Uurm3fOXioFaZnqAw1VaiYLBnmC4aA2vjNs
    htNEoNLu/k9xiIyQlb2ok7TPc6hdgH03k2L0ERuaEwiz1l7fIj2AdqdBxD7px1w2CG/NpK
    FaeXNMywHvJngFtmWlOtit5akeocBY5t6DGCbsYNQrjarrcrbKKS1w9EFJyQwhdN2ekbOO
    1HA5ZTb0MWXih2uyMu40TkvRzK5KNaFZq5O1aNRi5okdez7tljchMaMm4R0ILcr46L4m95
    Xj45PEeiwnVozX5TYr3HxtLLbbCk9DUNYE4JDyOEl7DYDAkQpFJnhY8OgredzF7ZFsZ2IQ
    T49rm6itiitslG0qUd6/aa9kD6Wcp1dHdBa+LmwQDNsVnBBnqhPy3J1F4Wxw
X-ME-Proxy: <xmx:6J8Va1839N34LujSg5Qk0ddLx8fg8Sy1y6EfWnMm8UgIYkanE2zN2g>
    <xmx:6J8Va3o1iK6Pw6HXwlOfjFgnqs9oiTOgurEWVnCd2fm-KBBFfOrS-w>
    <xmx:6J8Va1Wi87_0J5KldmaeSgXOM71nHdRV9F1Lx130gc1_FTCpE2jCzw>
    <xmx:6J8Va-DWs0PJnatk2WYUC_ZmEEz-lT-8FgiqIObSE-MU-uk88J4enQ>
    <xmx:6J8Va9BtnnD-IxBp-FRGX1rjmPZO1vuBH8GrtdZL8IGTnmF0gq-o8llV>
Feedback-ID: i80c9496c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 12:48:23 -0500 (EST)
Date: Sun, 6 Dec 2026 18:48:22 +0100
From: Niklas =?utf-8?Q?S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
To: Giulio Benetti <giulio.benetti@benettiengineering.com>
Cc: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>
Subject: Re: [PATCH raw2rgbpnm v2] Fix sign-compare warnings on 32-bit
 platforms
Message-ID: <20261206174822.GA1344126@ragnatech.se>
References: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
 <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>

Hi Giulio,

On 2026-12-06 17:43:03 +0100, Giulio Benetti wrote:
> On 32-bit platforms long and unsigned int have the same size, so
> comparing the long file_size with an unsigned int value triggers
> -Wsign-compare, which breaks the build as werror is enabled by default:
> 
> raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
> raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
> 
> Check the value returned by ftell() against UINT_MAX right after
> getting it, and store it in an unsigned int variable, so that the later
> comparisons are between unsigned values and the casts can be dropped.

This is reworked, and also addressed, in a series fixing NV formats [1].

1.  https://lore.kernel.org/all/20261021191551.2975000-4-niklas.soderlund%2Brenesas@ragnatech.se/

> 
> Assisted-By: Claude Opus 5.5
> Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
> ---
> Changes in v2:
> - check file_size against UINT_MAX right after ftell() and store it in
>   an unsigned int, dropping the casts, as suggested by Sakari and Laurent
>   on Paul's earlier patch for the same warnings, which I missed:
>   https://lore.kernel.org/linux-media/20261111012621.1701729-1-paul.elder@ideasonboard.com/
> 
>  raw2rgbpnm.c | 13 +++++++------
>  1 file changed, 7 insertions(+), 6 deletions(-)
> 
> diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
> index 0c71be3..fcff6a0 100644
> --- a/raw2rgbpnm.c
> +++ b/raw2rgbpnm.c
> @@ -159,8 +159,11 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
>  	if (!f) error("fopen failed");
>  	int r = fseek(f, 0, SEEK_END);
>  	if (r!=0) error("fseek");
> -	long file_size = ftell(f);
> -	if (file_size==-1) error("ftell");
> +	long size = ftell(f);
> +	if (size==-1) error("ftell");
> +	if ((unsigned long)size > UINT_MAX)
> +		error("too large file");
> +	unsigned int file_size = size;
>  	r = fseek(f, 0, SEEK_SET);
>  	if (r!=0) error("fseek");
>  
> @@ -182,11 +185,9 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
>  	if (!line_length || UINT_MAX / line_length < *height ||
>  	    line_length < *width * bpp / 8)
>  		error("stride %u is bad", line_length);
> -	if (file_size > UINT_MAX)
> -		error("too large file");
> -	if ((unsigned int)file_size < line_length * *height)
> +	if (file_size < line_length * *height)
>  		error("out of input data");
> -	if ((unsigned int)file_size > line_length * *height)
> +	if (file_size > line_length * *height)
>  		printf("warning: too large image file\n");
>  	if (file_size % *height == 0) {
>  		padding = file_size / *height - line_length;
> -- 
> 2.47.3
> 

-- 
Kind Regards,
Niklas Söderlund
