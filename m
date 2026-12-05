Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434222;
	b=jFv2Rmc2KK6MLN2FjDIThRt7XWLUd9774/ckre0WgrXSAOn0CEb7hDClbLj5zb5FYMS3
	 h8kGHea/Ow2IPrU3QfFi8z9HCvvgRYvNzy1aqPscsdfcD1kj2sg81+yyWMjq9xoHsChiq
	 oAWRDBp6q5GEblwOTAKyOfC9dCGzeHz1TqPDeE/j4yBCAK+7A56hKsTSVlZwzWd35SI1A
	 m9NJLJFApFJ7FkqaWkDZLZl8Fy0Qj/3XGhAWwxsQ5MufISFqj/RxtmbErZUuNkWETywW/
	 pYgIywpkkv+BAl07L1nfh4KiSXKHnRJNJRzRAGYeouoY1IvxAoYHK9TK8L4BpRZrqNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434222;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
	b=wrKdbha04QUEQ1ENqbzoZn3FrXLEDUyT58aTu/MEafWOaHaXDqr0+FFk4IltPYy6Bq3R
	 Z/4Mkybd6LyRy7QvJUO0F9QM8JWXeFMBfPTQZP89w7DDodP5NcTta3+8pb/JtYNftczXa
	 DsaaK7xFkk3O6cpqXCNviRrw21yKQNY07+NdkVgxBU3JVPUB2C2RdJy8yoaFuw/x+hXUM
	 GHzR2XV7IQKE4Eq2yLeJVyGvFuo7MzijKCGeq1KRn4teRKIkMVey0ChGRcghlFmjusdMS
	 oVWR8u+wkCws2Ba9EjM8+Es3pB2Hhbz8B5zXUXH63o2AblK6hcUXdg8GyI83mjkKACA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wi6wnbot;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC3FB606A32D
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 01:30:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC3FB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=wi6wnbot
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so13955625e9.3
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 17:30:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796434220; x=1797039020; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
        b=wi6wnbot8Bycw5YGKwpD5Amou7qfO3VY0ZZSdgkIfXrn6Q1zVo30A/d5Gs8890tBYp
         vxt6PRrabhiG5cFBu3BEiGX+1N74FVr+R7ig1+eJbqwbgkVcWhhwZO6C8xXygWS9LqLa
         zwNIl9IYZkMTCQvc6HtUVp8lBQii3GhghOk6ClAjQer0zTlwShk23Rw//TT8rCx1rFPu
         R1l22N7fUoPiDGV6DPLaRP+VM5xF+SMfCL55jsgHa9vRPo+drAQZYBuOiGyjConUMr5H
         EqTQx+nzdppWnnkHNovHSEd3U1QFVcW+N3mB11II8RqKSL5dVg+KoQnrmqM0EACTTwhV
         bXJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796434220; x=1797039020;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C1qJeZoHw7OBK79fsDrNOxVUe4CZTkvf3dVUMwKDog0=;
        b=KccBxH8TYQnGb0Qptqn+J/eZ19+2LbL8lQkxKIzm2z9og+I7ePiPcGsRd0rcTlIEo5
         PtCGdSDjLb9V2RgAS7aPdumdRTbJD/tCsCNetAGyW09ImQrKpBslTvBwqBPQtVYo0FpS
         uGo6Od6GzMFzDek4BM0VVoJ/LsbPADdKxnek1jL3pvCcMaG4YzAOpmyhGotlStEsNFiC
         EmxKv6eR31/ZZenVu22AuQpt19XZcZShGuoObiElie/VwhwduLNCK4JMgEG/RhBQG/bK
         9u6ZgVCAIcUiSqDRaAB7Uz5oUMOENSlnvrgzacK0dIoW7Wp41yODPaL3x2F99faTr2JZ
         B2hQ==
X-Forwarded-Encrypted: i=1; AL+hErFha0orzOy+QYLRehv9sesuFMU2Msgoni00RmmkZ3Y0U6T4VP1ESCS19BpdRwZVgFmCxPHV9ksMm9nYKg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/tWCHYfX7OLbJllQeFlce3V8ElXW1wnpB99ygcqgt1JHYKijxZ
	SW65vz37IpJBQLDYfZk9khvU19zYio1Do+Yn7E6gO3SXSYPyreo5gvMFgNvx18SQ/o0=
X-Gm-Gg: AZFdTZeBF9NOM0UXqGRh4Gr9im8VfbHTfwN9wcNendhvNT5VxRN5tiyIDlU+b4TmZel
	BYV3HSCG7e20kPzLdUQEYwre1DdOAvia2toWJuURsOWCm6t9VPTIGNDZ3jFtx7oSBPCrhJhDdm4
	jUWg1RwNSXICZQG6A+pRLqlOD5WqJMaHXpCrv2j1iDZ5hiaQC9v9FQkn+TF0/ZlPWCD0Tnv5uWR
	5qhBFIh0LxgZicVpbUeVVrERtuvKpLr9u/G1k0oTc7ChUE4MM7WATPVJBSOt9e7Y9+ifTmZLDGh
	tKro1lLxsRa4c35r6zkkh2TQh1nUeogeCH4v414BIsQJqTLGSPBV0AmnJWfMBd21pO5ehlLUYyI
	VXPq7wAfmmuwO+CVLULxGpb+yXoUqMVXjBAFCtFS8fJ8yeLVSjnwOMi/Nce6f4CxMMeJ+DWj656
	DZwVHqrZJUzeQy5PoIOSmi4nhVwFIwbW7mz6p2h8FLvJEZVCQ6cmfCynLYfnTAMeK21FXHLSTRr
	gxMNgr4pvUMlSA9yiwbfLrMiBt4NasuIGM3XDv6Pl1+NKGSG0sXt2y7adWEZwZh42p/gra7L8C7
	E1cVw9669dAkr+wDE0FGyUOToLe+3PbLTdV9sLtx1A==
X-Received: by 2002:a05:600c:4692:b0:4bb:a5e1:7257 with SMTP id 5b1f17b1804b1-4bbeb8d0d50mr64142825e9.33.1796434220244;
        Fri, 04 Dec 2026 17:30:20 -0800 (PST)
Received: from [192.168.0.167] ([51.37.159.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2ac2afsm96579745e9.12.2026.12.04.17.30.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:30:19 -0800 (PST)
Message-ID: <0686e307-54c8-479a-b31c-452c08ce91ec@linaro.org>
Date: Sat, 5 Dec 2026 01:30:18 +0000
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
Subject: Re: [PATCH] media: venus: venc: avoid modulo by zero when computing
 B-frames
To: Shirong Zhao <shxzhaosr@163.com>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Cc: Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, stable@vger.kernel.org
References: <7yK4V_5w_GpbM68N3qSQIxr5uIGt0iGRwvrEeUhsQeCvlpB1I2KIcTgCumLlmmJwavDsk-AhtEqCkPEJckTYzw==@protonmail.internalid>
 <20261205012440.140-1-shxzhaosr@163.com>
From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Content-Language: en-GB
In-Reply-To: <20261205012440.140-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 05/12/2026 01:24, Shirong Zhao wrote:
> venc_calc_bpframes() computes half = (gop_size - 1) >> 1, then starts
> b = p = half and runs
> 
> 	for (; b <= gop_size - 1; b++, p--) {
> 		if (b % p)
> 			...
> 
> p decreases by one per iteration while b increases.  For small GOP sizes
> p reaches 0 before the loop bound is hit, so b % p becomes b % 0 and the
> kernel raises a divide error.  This happens for gop_size 1..6 (e.g. gop 3
> with conseq_b >= 2: b=1,p=1 passes, then b=2,p=0 -> 2 % 0).  Both
> V4L2_CID_MPEG_VIDEO_GOP_SIZE (0..65535) and
> V4L2_CID_MPEG_VIDEO_B_FRAMES (0..4) are user controls, so userspace can
> trigger it through the V4L2 control API.
> 
> Stop the loop once p reaches 0; no valid B/P split can have p == 0, and
> the existing !found path then rejects the configuration.
> 
> Fixes: 8fc58186bb41 ("media: venus: venc: set correctly GOP size and number of B-frames")
Cc: stable@vger.kernel.org
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>   drivers/media/platform/qcom/venus/venc_ctrls.c | 8 +++++++-
>   1 file changed, 7 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/media/platform/qcom/venus/venc_ctrls.c b/drivers/media/platform/qcom/venus/venc_ctrls.c
> index 4d36c44..49f3d62 100644
> --- a/drivers/media/platform/qcom/venus/venc_ctrls.c
> +++ b/drivers/media/platform/qcom/venus/venc_ctrls.c
> @@ -40,7 +40,13 @@ static int venc_calc_bpframes(u32 gop_size, u32 conseq_b, u32 *bf, u32 *pf)
> 
>   	b = p = half;
> 
> -	for (; b <= gop_size - 1; b++, p--) {
> +	/*
> +	 * p starts at half and decreases by one each iteration.  For small GOP
> +	 * sizes it reaches 0 while b <= gop_size - 1, and the modulo below would
> +	 * then be b % 0.  Stop the loop before that; a layout that needs p == 0
> +	 * cannot be satisfied anyway and is rejected below.
> +	 */

The commit log is enough.

> +	for (; b <= gop_size - 1 && p; b++, p--) {
>   		if (b % p)
>   			continue;
> 
> --
> 2.53.0

Once fixed.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

