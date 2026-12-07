Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796687294;
	b=IHewQ0YkkYw26f00ScIGyocvhj88q6YohM4wZpWZRS0bCmcU4YMZmlUX8+TgQTK/9mFU
	 ETvU74P7pB85AuILu4dfilPb5O18AyweGis8iT850jtHjsXyPGBKiOMZ8xGO6o0RG62jZ
	 T10t6SMfZ4GTp5X7u6e/G669zE2L2EsVpRt2o0MFT4L0A4NwY1/m+jRLQ3ysvh+RfWHGq
	 pPaITxLh2AXNEzj5zT1G2tIiR3kIWCqG78rkqT97rj+1TzNMXpSKdWkrMRrJysT1Sppkx
	 025e0sC6ko7SfEb+/IqOxCYuKyU+rt6jkrLKotyLSNENO3Kq8fVIKFR5Vl8aT/j2TKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796687294;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
	b=lV0W74Nmhd87a8Ewo4EQX/3R7z4CgIVwrprXc1TMW20/SzUkQf6eNUayJMwU+wIgR1U9
	 C0LFgY50pVWMcSUrUtGrVI/Gy1SqZxQvUPk2b9vQkG/e3tBZHC2txsyQ6ZMeLtP/mR+WA
	 koucZYNCGeZHXL184XDKx+nKq2+fosZURSWkNzzeHDCKeHkICSNK8haIn9FS9pOBWlztk
	 C22UddZGX1ww3pCn7mbGGSsApXuQnfDmBBNFhxsOOKlYc+HtMVJ4Z6ME9j12JbIXdNXVO
	 pN2M1Sug8R1AOKBteEFfMPXOX7Zaq5QaodnHy52pX47JjDq6O2niMBbSfxbhZTfYR2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8fO3pfi;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874B6606A336
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 23:48:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874B6606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n8fO3pfi
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3874cf7625cso4952522eec.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 15:48:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796687293; x=1797292093; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=n8fO3pfi0u+2rNiLZ681e1XjBe4BZ+3+rAD8yhE5tQSloV0FJAJBW9cxGUnT0dJ0uT
         ZsOj3vgAHsbTYpZrsL07cThAs3s9LJU3ezBvq6ZMEkvhgvigoi4Yu1JuS4knvyRHMaUw
         JTVbfCpzwC6WOLf+gVl1OXwbmDxjjYdFQeLXCe30rmyzewKxvmnqP3MyJ6Mc09SJWsBu
         tsQ9rd4/OFU+sE0I6DFrMubudaAf+R+9NhhRjDlXn4z0/DWbGpLYGT/8AcdO7aEt7S+j
         2fKzTE9K5ORcsP9O8Drgqhxs4fGgCvL+7ePnDyeOubCEhj+hA11/5zRZ1eAZde/H7cpY
         iUCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796687293; x=1797292093;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oJbMDqjAejuIFp1+M3NNu7qk8h/Zidji2DeDy9BoC5I=;
        b=ErFw3+/MhPJ6ILbZs/XGBcr4JUGDGj5zUjlindzPZka/9eCaZfEm8j9NC6rvWn8ZU1
         XBYwHxu2WURmrxe//4ryvclmkxzbMWVjV5jRbo6genaeVn5Xj1FcdC9QujUaAc9FIzgb
         KO5W6IVFVbMLeqK5rudFp+djb1orUSjUzKXCx/9cMHcNZog0kjdnXBC8SibwmE1BSZd2
         DlpQcGYDlkb3m6qIVujDtrKw+2yaBRHQmH2QNEXYzaekBnc29tP2cZcNiv2P6D9YAs/y
         /7/Xke7c+ef4zsk/AVmNw4evfv1dE9raxGLuKRPz7WwRr30M2ICG3ER4bgbLzQleMHzx
         Cu0A==
X-Forwarded-Encrypted: i=1; AL+hErE2vCYpXGjDv0sq1mJXW4iHqzxK/7ghGximIqiLhCTRNPPvfFzUwStRih7JxqhyW9IIlOdrj5NZE1QMDw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGJd5c7cOlZrhcJiJJ/FstpBwVpaJJHRZC+/58678UVgyi7xGoq
	gfLYZ1zhl/cdbPCLir84mFSBCANQlWhhmkFNvccu4y5lI/03cskUG4fY
X-Gm-Gg: AZFdTZehFWnWy4RRvwz1stvecrdxb5DRLmtBaogwL+TQueC37oeSM+4GMg2Ch4xhGhc
	OajTwVQYCn9xbfS0LwT5iXNlV8UlvApx9liEZx9cS5fa9+FC2iUNRdY9chAoXFfXR3WsJTwMvHQ
	rWe6fmVb7jPLoIIQ6sO+A+paAOElq8eVKagy+yR/e7iMCPaPyXB3VY7FW8n1EMM3UNATlDLCQ6Z
	szQ8AldYS8SDFQXtVqjTiFCNlZ9HiEedtDrobTQu5D6NWzC5CeaaocADt1EwUC3AkUl0cZQftyZ
	YrSPlK44se4YmorsUxPqkolEPQ5Id8JVXMVvcK1nPReYUzjXywAcxF0MIJpUTDvkn1XsnE4CDtt
	0wt9pxvg+lFeXhycYkpoeruqUrT9gdsPOc2VftIuqzgBGZGvSq0OvBGSVQr/DcUMpUhU41BNIvM
	z73nFq7TXptlAcc/frhVZoEGwgejWa9UNTY9OVT/f15rLGEskgvvr1ht6Ixh483RH/Ui+n2IvUd
	oVQE8WH+3w/ZSFCPpSoBNl14uwIoapWi1jnjV5EZt45lcTKHF3VEIbIZ2KGDX2Bf5ytt0/oKjyB
	af81mvA1TFJwOOcGD1WUIY427A/STgcs/kUr5sFKSVzw6qLJMLEVnodVnqa8jCpkKvtnoA2wILt
	ow9BBcs8AqoX4c+gNVxr2LwNOBKEzQ646RMIQWtJxEZSIDOVLANWtBdpJZQM=
X-Received: by 2002:a05:693c:2183:b0:386:5adb:ac25 with SMTP id 5a478bee46e88-38752186620mr12992869eec.22.1796687293282;
        Mon, 07 Dec 2026 15:48:13 -0800 (PST)
Received: from ?IPV6:2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0? ([2804:14d:4c64:82a2:c2c9:ec64:5c15:14e0])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5626sm41278537eec.17.2026.12.07.15.48.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 15:48:12 -0800 (PST)
Message-ID: <aa66ac2a-e51a-45eb-92a7-ec914eccb0c3@gmail.com>
Date: Mon, 7 Dec 2026 20:48:07 -0300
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
Subject: Re: [PATCH v4 0/3] staging: media: atomisp: use kvmalloc_objs() and
 drop redundant OOM messages
To: Feng Ning <feng@innora.ai>, andy@kernel.org, hansg@kernel.org,
 mchehab@kernel.org, sakari.ailus@linux.intel.com, gregkh@linuxfoundation.org
Cc: ~lkcamp/patches@lists.sr.ht, linux-kernel-mentees@lists.linux.dev,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org,
 linux-staging@lists.linux.dev
References: <20260714225235.47134-1-rodrigo.gobbi.7@gmail.com>
 <a848c700-f1b4-4975-8c80-27b8c81160ec@gmail.com>
 <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Language: en-US
From: Rodrigo Gobbi <rodrigo.gobbi.7@gmail.com>
In-Reply-To: <fFOS6YphXT9R2XDv53HTfEYV5vtnDpJcxclUqfj6zTAiE3lzliiJwFvLcdzqa8Fa0hkkyo_lQPZ3Rig_d1bBLIaIXoDYI5glhBs15cjjZ_E=@innora.ai>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/20/26 22:17, Feng Ning wrote:
> Hi Rodrigo,
> 
> As co-author of 2 of the 3 patches in this v4 series, I'd like to add my
> support to your ping.
> 
> The series is still marked "New" on patchwork and does not appear to have
> been picked up or delegated yet.  Since d178c7ca8fef has already been
> merged, the remaining changes are small cleanups on top of it.
> 
> If it helps, I'm happy to help rebase onto the current media tree or
> prepare a v5, subject to your preference as the series owner.
> 
> Thanks for taking a look when time permits.
> 
> Best regards,
> Feng Ning

Hi Feng,

Thanks for the support on the ping.

Please go ahead with the rebase onto the current media tree and the
v5, if one is needed. I'm fine with you taking the series from here,
as I'm short on time at the moment.

Thanks,
Rodrigo
