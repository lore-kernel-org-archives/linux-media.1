Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070741;
	b=2HojVwqIFrUONUwVVUro4+Ht87fGcQNH6eJOmRj1p5bxaU6Wja+MIHCljqhwhlzHcgcn
	 4o/44n1i630qSya3bAlh1iTgy4KYvAcDvYa3yMrSdfZRXDgHzskdY2NVhGfgzf+GqCg35
	 CZtfdUrA02fjOgr3r0m9wjUtheuq95QjoUpvfBoBVmc1Uka/NH26CeFIi/Y1rtPwZHFYt
	 LNdIml8IuR7mXncFEnQzGgpIxy5LLVxCwuahV0JwnibBZNThZh1c73WQzaUEdlbUzmILb
	 fIUZ5cbVmn9FVaQN6t4nxzYsXOEEXN8Qf0QlGohQCufW8In520eYbOj1KZ/KynQyA/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
	b=3+2em7sXqqCAJc1MgZnL/72C85RPyJChEC9gbNg8S0xwGDSyntEGrxJaAzHBWy3iNz+t
	 aVx8w2bKdOAibPTFblh6D47e+IuJMJjvWYPNXB6BTMpH8yJ/61Eit1L//CbudksLiXJNv
	 kLBWAQzDJKlPp9LiQfSdsA8LAelyRqfWb6yIeQLLXF2ywjfGFXhXgq3tG79Aix/r1uBEm
	 rM4vynryNsgRWcb/qh9YJN+0ibHNsuwVk7e4vMH/8R1T/3JgZfmJcNfAw+3I9DvTdw30N
	 c6rbG1HwROacGwXdDub6cjCpxGSJMTZvaF5/qLwg2EXB/7bVRnEUmSzEewZZIbmZ/Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uH3vm64K;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459CA606A31D
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 10:19:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459CA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uH3vm64K
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso1943170a12.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 02:19:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070739; x=1797675539; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
        b=uH3vm64K5cX5OpcePzACWWEDiBkpV2vcwLMbn8EfJSAc84UYvyjb5aOOgjar3lBxam
         N3/PrdbvDIx+oRkB6u1RHSUX0kjss88ZtHzO85ci5z0l/N0LgnrtPChTPLQBTtjGYpdW
         KWx0CKDdgOM1yln2IfEnlsSEDBcDzinMp0pmsKj4yPOBBEJbxbvqrWhatnhHYw2Ow/x1
         w76J3o6XnH3dzQvLD6CYT0non2CAgL1yzEOC9eA+ygxL/kGugFg9ZwWH5tBMwkg3CU4n
         4DKdo/OvAxgbXDOqLpRYwyB1BFdWq6zmsPGxgV6Bgyx5nbBhZcyiH26S/zi0q9RatrGb
         zsoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070739; x=1797675539;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=edT7oB4x9rpBedjL2Ew2/zcqpwkweHJtgBxKCEMmEp0=;
        b=qxZ6KrWY34iwIZSubq5NXQ2BGGPIwLKUnEC8Op6gW1ag0jn6EOJ0RdqcZqjDH71yGw
         gziqUAX10PTPAZcY37lK29ahsZfXgtaCcdo/RqJ7CHWKfZ0YlSi4nM4sASP8c7J5I3ew
         DHtSikMuvdw4At4Lr7UKSOnntnUGCfGP7jUfuzsDZSW1VvaHXxBxZWPGUcyM7RpIqsSB
         1xdyX8IpjxRqeUAOl598i77hxHLkyfO6E4ylu7gSxd5YS0xrBpqHIx0gILvHvl1OveQA
         mcpf+GaBAeOSV0wAghL1I/KkTrn6Qd8EnwWbvHdwl5Mv8E+WGOyMXtMaqlSe26A5KeMe
         r27Q==
X-Forwarded-Encrypted: i=1; AL+hErHw1b8YHojsHwWxLlgX/t/Q7kt5Qw3q0hHrVZJr9OamfvzE+iJhN6dR43l2x9KhOX4lXstVJ7X+vVYSVw==@vger.kernel.org
X-Gm-Message-State: APuU4Z/LyyR0XUG7jhoYI7XJRTJx26baPRGUqN87unbycJrru2zipfm5
	2E0l2sDczMTS+GkJ2uhEWxcvIe2Snu/JIRST1V+NyUKplRFPEZdY7icJ
X-Gm-Gg: AZFdTZeH/6zsCRo493QrLMBeCKoVIT3+3a/VpN8gz0AtXBalMvrh3vPBerJO9aE8ZWa
	/MDoBB7k8fy7jQYAJHmIftfAt8zyknW0uOeDjIoZTWxJP8ahhADi0ScGcO5HaMoF9qT8l1zJgkg
	mCcHm+x2vqlxnszM1D9k+Voh/KTLQyWyMeXGbAVsUQ/Zdn0/Uo3Ymu5O/iONLUcIGEKgaP+dheL
	B2Pbdnt5eBthwc1A1bhvj1Ms3YbZ2QtMOZfrj5FdYyVKL5TglymjfpfhYUYN6Kq0rEE4fqueaIO
	mPnSOf1EkT2Dco+O9aK3mBJwpyWeaMGNvknL1Dty6gcV8gzqywZRjfGnhMbNzWElAwqGB0Fgork
	B0wY5emUOJcWp/V2O5tS742SQW84x+y4ovdgGqUEk8TkfFXN1xlMgM0YxokrgV9e3+USN8UkpUS
	5IpMNHAhUEVcWNqyYSPLc6wLqQV03mUx2dqYJ4snkbpEvokx1f9rNLEwT6aW/5bFqOvX730fZ5t
	38xfcFzvkuZmqc0AtxlanivePF0yLS2VJMOneqFK8QUjbDsXspf/Nv7HKoj325DQoFJNwvphfNS
	JAPahYgXA8HV028LdtjCF74/QmO39OCXSjqYjsFdHun7jOIeynTF
X-Received: by 2002:a17:906:9c86:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c55eddca0c7mr85755366b.42.1797070738305;
        Sat, 12 Dec 2026 02:18:58 -0800 (PST)
Received: from [192.168.15.130] (94-240-0-2.lukman.pl. [94.240.0.2])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm180404066b.23.2026.12.12.02.18.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 02:18:57 -0800 (PST)
Message-ID: <2dbd8850-2917-4c7c-a368-9782ead5f5be@gmail.com>
Date: Sat, 12 Dec 2026 11:18:56 +0100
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
Subject: Re: [PATCH v2] media: s5p-jpeg: reject zero-sized compose rectangle
To: Shirong Zhao <shxzhaosr@163.com>,
 Jacek Anaszewski <jacek.anaszewski@gmail.com>,
 Sylwester Nawrocki <s.nawrocki@samsung.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
References: <20261208011652.353-1-shxzhaosr@163.com>
Content-Language: en-US
From: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>
In-Reply-To: <20261208011652.353-1-shxzhaosr@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi,

exynos3250_jpeg_try_downscale() is called from s5p_jpeg_s_fmt().
Please make sure the latter never uses a zero-sized rectangle.
Perhaps there should be a per-3250 variant check right after the -EBUSY 
check. Then at exynos3250_jpeg_try_downscale() call site it is already 
known that -ERANGE won't happen. IMO it is important to check early to 
prevent any changes to the queue(s) state in an unsuccessful call.

Regards,

Andrzej

W dniu 8.12.2026 o 02:16, Shirong Zhao pisze:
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
> v2:
>   - Return -ERANGE instead of -EINVAL for an out-of-range rectangle, as
>     suggested by Andrzej Pietrasiewicz.
> 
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
> +		return -ERANGE;
> +
>   	w_ratio = ctx->out_q.w / r->width;
>   	h_ratio = ctx->out_q.h / r->height;
>   

