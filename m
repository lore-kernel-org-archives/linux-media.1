Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796677352;
	b=w6A18ZtjTqG1GuN0bXf2pyaSPh3X1iDxKvp3fO0M7F0JjSpAFccXIQTDSW7OwNLJfsNp
	 jBo+fVkiBKsE08LYT0Gtvn/dvS4YO4OOT23UihFVctHa/PTT4UC1VnQT/Uo+AbvzuQ3xX
	 /g6FzO2HhR8jzm3213e0Go93YyS1hfz2ajvGGi+aNKRn1lP+XURR/AQiR4jZINkssbe9L
	 aybzK6LoGgnz9HNOOBYd7FrrdSSQLfVe96GlS+WU9xp4FuF+rJ+q6TVucwo8QNBLaWVQr
	 eW14ECuGoJbtagbysXZBTzE/fikdqmrNG15pTOwikDzFzJk6Z9mkBKaAJNw76UnZvUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796677352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=QPWe5vqXVRkT9DMwEr8OpibR4unoCmqHypONYP/GAoo=;
	b=2hoNj0+wUf9HmAbDA0JROD9BQYLAVN0QtzFPj8i3wfyvC/+a52DBzxZsAqORIOGVMp/s
	 ds9+j26JVBjUvIAPKHccfG0UBJL9XILon2qaieThuWEA4BTQmAGxu+2P4yOeLWp3KMLqQ
	 rbZm/ihEA+dzzwc1m/98LHmI7HJ+7e1XqB0N+7oLmDanLE+jk4YoKtQOgVXJ/byRmsi6m
	 mJyOFAC+sN75tzjGrPRTG6ItUpeVRVYvewIqyf9aoUcn5MGqnJOJj0n2MYFyUcd1GU1nG
	 cXjJs93YnR8eE4uIu79Y0W3NWYpVX3uA5xYGRLDIKCscmnwU9j2lBS2Y/Saf6Vbz8sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy3f8GQ3;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A2D606A32F
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 21:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7A2D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xy3f8GQ3
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so4258059a12.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 13:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796677350; x=1797282150; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QPWe5vqXVRkT9DMwEr8OpibR4unoCmqHypONYP/GAoo=;
        b=Xy3f8GQ3jAZ/9BXGygFBlMMEGzdR1auF4l+cnA1XuNTq5qIjYcv4RyB+Zv2yTXF5Tk
         PLbhjp4cisq+rLwjVmSNJPZcG8gXxcQ+vus95luYBklm/mcWKyrfmYagtvRYMfjHy6Jn
         XWFSW+WUtAiy2rVt4qTD81VqgA+NcaWmhmQq9rdvRarWUhk6kDjfbLzDKw+lIXY/dzkk
         hod9YdaKPxyVgVgYmrVB15tB5GDy1wfGmxEFGoz2QODPvUEmi2RNxLFMJacptN5TAfrR
         Ag1WR7RAnZ4sdudo8wa5BAFCivrqd4a/UZveUyZ6nMSb5XMJDqkZYziw4em1HozKpnlH
         t5Mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796677350; x=1797282150;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QPWe5vqXVRkT9DMwEr8OpibR4unoCmqHypONYP/GAoo=;
        b=GrJ+K0TJ3Vj/uWsnbNFPn7fHL/UyWegH780hQZeYZJjjyQ59rRjGXGN+6ivzDDYh8n
         2PiL7l8AQCVqpzmxtQUWH/BKWr5MaClK/wOgRAnAbYNJPmJg7gHQ2XfYg/NHFFGPEDzA
         pdHfm1QhqPNXnFtqVScjaFoU9R12yk/3E0B7Ubhx9XnT9Ub5PXUWcNJNkErPbITJuyEP
         KT9rqp+/TU9SnWP/p7r4EJncJFpPAt4dDT7XRsVGgMy/Is4J07k4ZV0srxd/Jb6uIPCN
         YvSddEH36iIX347ozEQgIpFJ4jLW6iOQzoeiItIqwj88POWmvhqv3y3Pyi5+oLv4HYXl
         O+wg==
X-Forwarded-Encrypted: i=1; AL+hErHdpimhCpJZJgjJZ6ALm0ARvonWsP3jhhAMGQS3GmI1lxwpAGtZIOsVyaKPqb8hzIDbM6rZtKFLOLcdzg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGqq6Zilpp16NeLMGGU816S2eNV6XvU/qrpK8WPWuhJOQN4N/G6
	z5yw8/pvFfPD4Ax4swfsikHLpOVB9nRO6gxmeyaBCJDHWT2WX0iDcSQ1BwJHUQ==
X-Gm-Gg: AZFdTZeOBMhtqkBPSWVIY0zvtl/LDEeaxca6jKx4K+zN6PawWpdltqHqODwjWZWbSwA
	V/8/T9r89aX4AW4LcJs7wJPvHrZ0flm7DHcHmNjafJ62QM8PFaCvFsgboDwEI8MTFAlBDMaGFYM
	wb7Mf1fBexj6nyWpiehgJUnSUEvIUBf6KOTimzkTt3dkU2BKwmDOrq+UGfQadaDUl9TT4uphVcM
	tWzR7zYDecTVSPp2Jry5FcejQ74urw5QjmhzCIqjPST5MPzjM21N7xnVYpYny6emC4zB3bJJ6Pc
	95GNmgXO0ft9WB9/VfHpY6Re7E1vLc4SvgGAYumPMmju/Z20RMJ/J5JqeZk94U/FDGctXnN1GF0
	MfYwMffkvtSQorWECf+2xdR0EOVPQ8YuKIj+bS+mqEioQiuTQ2VIbmdptetu1LnId5//aALOXoX
	7baVr4lLH0POMkj3+xxKQ8q9YPTdlODbjjvsCCZoZfzODmy5RtizKiORfJT+2+u3Ek80+HF3lpo
	oQPAsVYH28rok7CJ2nVKFKOKppAOvMRndEGDZImzfb1ruxXHCXLBv1XY/0oREsijW/snI2naBYj
	TbnlzdmiJnQzOx3LMALhG0u6F2vSXomo1dzYxKN0XEi5WCOJC7SO
X-Received: by 2002:a05:6402:5188:b0:6bb:ea98:5111 with SMTP id 4fb4d7f45d1cf-6bcc0c622f6mr7018825a12.28.1796677350054;
        Mon, 07 Dec 2026 13:02:30 -0800 (PST)
Received: from [192.168.15.130] (94-240-0-2.lukman.pl. [94.240.0.2])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfa2167sm3334930a12.11.2026.12.07.13.02.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 13:02:28 -0800 (PST)
Message-ID: <11086147-d0d1-499e-a943-e56d66ffedf5@gmail.com>
Date: Mon, 7 Dec 2026 22:02:27 +0100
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
Subject: Re: [PATCH] media: s5p-jpeg: reject zero-sized compose rectangle
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>,
 Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 stable@vger.kernel.org
References: <20261205012452.160-1-shxzhaosr@163.com>
Content-Language: en-US
From: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
In-Reply-To: <20261205012452.160-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Shirong,

W dniu 5.12.2026 o 02:24, Shirong Zhao pisze:
> s5p_jpeg_s_selection() passes the userspace-supplied V4L2_SEL_TGT_COMPOSE
> rectangle straight to exynos3250_jpeg_try_downscale(), which immediately
> does
> 
> 	w_ratio = ctx->out_q.w / r->width;
> 	h_ratio = ctx->out_q.h / r->height;
> 
> A VIDIOC_S_SELECTION with a zero width or height therefore divides by
> zero in the kernel.  Nothing validates the rectangle before the divide.
> 
> Reject a zero-sized rectangle up front.
> 
> Fixes: 3246fdaa0ac2 ("[media] s5p-jpeg: Add support for Exynos3250 SoC")
> Signed-off-by: Shirong Zhao <shxzhaosr@163.com>
> ---
>   drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> index 7670cc7..2e8e13a 100644
> --- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> +++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
> @@ -1703,6 +1703,9 @@ static int exynos3250_jpeg_try_downscale(struct s5p_jpeg_ctx *ctx,
>   {
>   	int w_ratio, h_ratio, scale_factor, cur_ratio, i;
>   
> +	if (!r->width || !r->height)
> +		return -EINVAL;

I think -ERANGE would be better here.

Regards,

Andrzej

> +
>   	w_ratio = ctx->out_q.w / r->width;
>   	h_ratio = ctx->out_q.h / r->height;
>   

