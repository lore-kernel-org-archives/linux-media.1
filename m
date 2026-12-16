Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403428;
	b=yE7qpV6umpcrofrh2NDLpTn9ma1dKIrkPP8sBPCwl0fuRAtF1y3vXJUiPuD6u9P0zsb9
	 uSjrmCuCXsgxN7TAwIAFoNY8kgtHig3pATngBYzQ/zB1JG0zY6jvxd8RSQw2xpy25Bnhf
	 CNLC9/slZo4rvDYZdsoO6EF6QxMddirNW+fBxbOWNJy9z7FCQLoHCmLbDiH9TLw6PfXDF
	 jQr9ddRBG8xD1zFV0xUKLroZDAHbcQKs6swF3jcVlEx4XMBJ81W15KynMdhnVa3O7vtnv
	 ZFsltXADOrNrBa3t39+4c1wyUPlALwUTJVV55DKKuBRN0x8BVJf/2bHyIJIoqhf77gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403428;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
	b=iKdnmQBmQcKpxsU8lW/fCw1g5CjU+qkce9j2nLj7JqJETysnQCVOkFh48aSV8yNV6UjN
	 vqqCzaVz/B2BNkFdohtFfSRNyNQky9gJudwU0kj9yddPl1LF3ZSzJheoYiv/m6a2FlLKR
	 s4J3RYSgxV+x2bCN48FDb7fJeorGhgrz2zlJUgDvxs/NhJtnxTrn5P6izPoDba6iM5Q3/
	 LEkx1gSAo4lMGtcjeHNj0U3OPc9NWkQYEmesC/lryRXOKVBExD0z6a83wQ290LEu3SVEF
	 tubD43q9A8yCU3rTOuIpBP7NSFGUsc5U1mLWXiGFSfkp3PyK5/1bjpx1g0TONqhhNLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRhA9eU6;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D237D606A31F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 06:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D237D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DRhA9eU6
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso14186745e9.2
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797403426; x=1798008226; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
        b=DRhA9eU6ZPyLYwnScqIdklxwk29oTSLxnTgdbCCC/J7bVYOCNFOKdcy4fDMfQWMad3
         eBYeWrp2AXd7t/l6UjT4pxhNK7C9TRkr8a1AO3ReK1cQCE1Ro7hfTMTzU6DpHXnvcySM
         chlh/bKQXz6+iFZoitgZ6ckX70+Chx9+HzuvGVOZ/I14toT9C5tVZoUlpjauyEGO4xgp
         Gzbd5B8tWkQVDJs2FixvX2ngjmTxXfo504qljqwYxYztD2WPuRZ5PMx/UdTfZukJp5I0
         4tAv5yt/uFC48U1QC78PyRY3PmpJcB6EqRrmf7EpH2DcQTMLf62jBdtxfJgU6lCuC8yW
         a2Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797403426; x=1798008226;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vatYM2DaT9SQakyeTG82ksvlJcOfsd/L00iOciLOYUs=;
        b=YxqrH6WHTAhAU1fhRwFgQNSf1bFb2gHdnTwY+NLGRRdcJo0XDwMB8Tjs6HXbg6FP9G
         2+5uujDqIU2bQheptcIDBZe1RNqEzzeN/1G5H/FsqGBfjVhXhQLy47NzoGaZ6LJyubGV
         MxDaD9gZzecM7kWdttKB3C+bUj/xE7jU2uOH1EIMns3A6tlhJPrcQt2A9PhQCRe3bMX+
         4HBi777UeWHuD5fViVWZK/hoBhKNm7hGPdMw2FO5kq3zce8Zt3l695ak6fbBE0PaisYZ
         MPdgm/aywQFGSsXFrNnOBUYTkaqsSloyMdj5G4MO5ZvFMyMidjjIWDNic+abov3hieWU
         VOnA==
X-Forwarded-Encrypted: i=1; AL+hErEUnomyXSojRhsRTf1oVQgQcGjqbdBncmqlaTbjNNvdLM8e5JzYhzcw97MgPMv7SzdmxR3aOlBWuz2xyA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEJlXv7Yd5OQetGSO/ePLR3YTzszqt7aUJTWWS0tNyjaJ25BrLu
	HSZhcLf8Yzyn7bkZ833c0izuvMFb4waOJzvdwrGP+LozSlrpYD3rRkmw
X-Gm-Gg: AZFdTZegaOAmqGJmLZVDAlTS2h5kXn7IlQTV1CpNGqDkLIm3qwzblIQOii4OSA1s3Up
	UB+PomRVvDwKDwMoFmFhLmD725Dxz+RexgOSN02jQT8IkEKC809ekearA2QidNGLu/L4ouzO91N
	xIfEb7LMx9TmDbe5xQVwuGl0C3kNvI82aGHRoimjITGwi+Es7m5fU3IjFwRCXd9WPtus8wqYt06
	6L6v3HZ86lMVSfa0xrVL8LcqOEEIg9a5AwP1eVaWjEr8QH5gIRZ9hNS/0fwOG7tHeHFD7UCLteF
	TAzEoykFSmfm1VXhj5lM0wDjz1+bkBMdwCDrG7uyEQFXiS8us7tZ99k7qtmExjJ5nemafDc8w5a
	o+uqNFnEFk+V5ujt3s07mBbRoxfmC9Ye42jr0UT9EbsX9Q8QuUF86oBmzLvO3aLkQhmduzoJouO
	neaynFSxV+lkT2h+J253vTxL5WetlmUMqu3Vn2q9uBJMzrJ04mixiQEZJD7HxNyrHQje1Fprsi/
	nunEE60xfv3FLjEbTIZahZ4JSRuCYp0/S6w+ot+N7LWful1TGwwS4zh8/lYVlVlII24NH92yY5c
	ZuZkXDmu49DGja0FFA+bW+wTftllGh+tFFxGK/xmcOLUCDTKeNNAg0i28LEziXSP7ggFdFyEExn
	kKN35R1ejhruG9LO8pRP3LUkGhkVhuCjOygwuyshwV3dTxSztWeqCSola1SKLCNGqVlkd7MgWfU
	qyn9db1rBr6lcQKg==
X-Received: by 2002:a05:600c:e556:20b0:4bb:db77:2a5f with SMTP id 5b1f17b1804b1-4bd92d3a055mr19506895e9.28.1797403426110;
        Tue, 15 Dec 2026 22:43:46 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm111505875e9.2.2026.12.15.22.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 22:43:45 -0800 (PST)
Date: Wed, 16 Dec 2026 09:43:41 +0300
From: Dan Carpenter <error27@gmail.com>
To: Guanxin Li <202635561@mail.sdu.edu.cn>
Cc: andriy.shevchenko@intel.com, dawei.feng@seu.edu.cn, hansg@kernel.org,
	mchehab@kernel.org, sakari.ailus@linux.intel.com, andy@kernel.org,
	gregkh@linuxfoundation.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-staging@lists.linux.dev
Subject: Re: [PATCH v2] media: atomisp: Fix scaler descriptor leaks on setup
 failure
Message-ID: <ayIzHX2j3tzhE4tZ@stanley.mountain>
References: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>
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
In-Reply-To: <20261216055001.353549-1-202635561@mail.sdu.edu.cn>

On Wed, Dec 16, 2026 at 01:50:01PM +0800, Guanxin Li wrote:
> The single-output scaler descriptor is local to the video and capture
> loaders. A failed allocation in the constructor leaves earlier arrays
> allocated. After construction, both loaders can return on a scaler
> allocation or binary lookup failure before destroying the descriptor.
> 
> Destroy a partially built descriptor in the constructor. In each loader,
> route failures after construction to a common ERR label to destroy the
> descriptor and clean up, and clear the capture scaler count if its
> binary array could not be allocated.
> 
> Fixes: a49d25364dfb ("staging/atomisp: Add support for the Intel IPU v2")
> Signed-off-by: Guanxin Li <202635561@mail.sdu.edu.cn>
> ---
> Changes in v2:
>   - Route all three post-construction failures in each caller to a
>     common cleanup label.
>   - Correct the Fixes tag.
> 
> Link: https://lore.kernel.org/r/20261213082129.1503588-1-202635561@mail.sdu.edu.cn/
> 

It really is always better to use normal kernel unwind ladders.
https://staticthinking.wordpress.com/2022/04/28/free-the-last-thing-style/

The name "ERR" is bad and vague and doesn't say what the goto does.

regards,
dan carpenter

