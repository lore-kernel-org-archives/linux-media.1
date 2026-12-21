Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868074;
	b=23x4HGKge/pqGo2AWMmtqHT+kiTCKFUjXmw31RuHIGSzktc5OaXIAflNgyZ5KepWQ7k4
	 8q8oKU1JEjfjIsfi33W+s++MwoemwbhUQKdVgIF1dEyQZxIEYHZLfJygl/oZW2s4v0Q6R
	 dgLFAaDd0lEOphiaQGKby7NdW+vUA7ItqcPdPwHWF4YD21bo22nURJwm+PK/9Strj99wV
	 x2avfZyjS3+VwaaEK0TYi6vpBzs8D9PE6SiB+LgOv6p+QBZyDq9+p/Of9W1PT1Tb5VjqX
	 md2DLAEnldyrP2ieJDwHz9XAf+zIfQFJZu1HEtq4fx917WduJLHA2pyUTo+b8yBi3lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
	b=WBp0ikFst1SY5SnN2A9SVYHHOv34VCHIk282xNZwEN2lzIhVFhtt0STxXY/LlXfp3ch8
	 bHNiGw4sLKuEuobDe1+/63WPGIwUCMYXQaQIArvSYAGgTqVLSUD77DxjrgyObuaAD91Ax
	 o/R9zt1UFJUhnlB6fJJPZ2xGhzUEXads0R3M4E1CtVQl5kgd8w9uo17WJumCzZtRSY8kQ
	 iXfVlzQbFiE7ZxXKi9B9EYFeCX1kArOD8nRZFy3RRdGAZhnNRsvicVKPflhJeDgucL4B+
	 NU+JjJsJeOhicY4S2qiMMW9gXMvwQF68+G91YeXThkMtKUPUXq3uvw7YT3fZZs0SIjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ixmzwjuS;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27FD4606A333
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 15:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27FD4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=ixmzwjuS
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5604f82e240so47022411cf.0
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 07:47:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1797868073; x=1798472873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
        b=ixmzwjuS4elmesjTKDnH22/hfsI1dEzRSE8zoqUi/aumDNYxb/KByadLKNqfME+PY0
         l/CkUosNgE1/DVJosCl3mNxKxf96dOhQYQdJb23+lD11S1l3/ot2fNiNOzWYXgP/XGsx
         3yOnb3wE3CjqGpw+NIfPG8s2SBMiNJ2+jIkRwEiuln7oVWbrBHOM0w9Kamg9zFRdkSr5
         4hKamnoPUs6gvkaG2BVdGsunmLPLBV0E+xQvUW+f9DsFGA53rPRl/BTlNrMsgt/0WOqA
         Khi6z5W5d7ufbze1fje43YqkyEnHSyKgKwy+dVKRMMmWApCOS2kpau/9s64y2G2yHT0m
         Wkcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797868073; x=1798472873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q3Df2IXUR/ooGF5BB4JZ5ZhCeAWGDRg7qHZ1Z+/Vvf4=;
        b=s4GII4URQDd3FqxMSna9bUtcheO9JopbM6X653mMYILHzrQod8SKzg+uI/aKN8lb9z
         Dp6vHDp+KbqXZSqbwuwOxFXCvCnwtDkqsJBSSNCy1fcp5hROO1PUneqP2v23YHeGtBrO
         nqf1QioLQ9OGVuAMQb8MfN9+N1qv2C+M5uUnU8IVJyL7Px40aB3vvG1BJH58KhjsLufw
         T5XtOi/uD/8rxa/ilsUleZM3HIzqxBX3C2OELh0/F5appZ0M7+SPRFQXj+QCEjaEyETZ
         7ORUtb31oqjeEhv2hlFDlAvw3M4PLkuVPyRIWiEznfofi/OWHTKrlgOPG8Kd1vTDGGhp
         hF5Q==
X-Forwarded-Encrypted: i=1; AL+hErGng3Hx7Y3ULBitSLBhK7SWniWdFgxx3G5OJ7wiUEAtdzEq1Mkx2vYRyhyKyZhtq6DyUMoLP52SV4wZbg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEuLWzPfECaRT0sI8b3GHc9xbmngrh/F0WAT3TMjyiFe8Vshp04
	MHJVxcypzTFCZIk5TXb15nlsRUqFJUOWf82h/+FUA+aKn1Ls5RyAKqkdXuT2ru0enlg=
X-Gm-Gg: AZFdTZcLY5KzDNDSeYwo5DovH68bxmwD+v0TfpER26VcDUJqQdtzzT9kCKtfP7naXkr
	MwBUt/v1XX0LrE4aFbuJsX4oHL0SlppbLlMOIvMvVkVYBzV34EPXUbaeN5erMCBQglvEB/8IY2v
	0Nd+iAbZ9t9UxshGIjt9TigbbR5TB0p7ShQ277rbajWc2AtnvnE1QITVFuLVgndePvby8eWD4a+
	yKxic1vsue33BDi/uk0IrF3RuMfvSA1RiquIHENcARe5PVQIDTdxYw73EqaK0BdkR0Ns0Bt0ips
	8nhJqHSDq2yd45tbotX6458dYWeavFrAMZNXkUPRbzjN8l/3vgTMXiex0VipQAxIATWUw2uj/xv
	TVnu/WJFq2g7vkreK7zfOWswbLRw1YfphTI/SbFAaLOa1XBbdsQV/T3fwbJ6F33+q4H47O7F2kR
	+jJX22XXnu4RojJl8BQb8ITT+b9miU8AlyT97AqFfK1DfRifDoNlKcXIvTNmuAfB+X4q7vXYxHf
	+BekmX/8t4VO1HZUgBo5HPOrPpElhyPJ0jH+rSEYE/nO1klkUnfDEm9fYiTptrkF/ipHtKFNbHY
	FHpAv8FmvFyeeTltqkXDARW+kD84Amq6BWsv/aaeHa7I6Ou5aPg3jTXqQWC9hbBwpibHt5vKDAw
	de9oUbdB27XUUGjS863ZAz6/e+VxzAGU=
X-Received: by 2002:ac8:5dc7:0:b0:536:61d4:cc6d with SMTP id d75a77b69052e-5606a620b24mr123630941cf.53.1797868072905;
        Mon, 21 Dec 2026 07:47:52 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a669940sm65125521cf.16.2026.12.21.07.47.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:47:52 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xffc7-00000000hHV-3nez;
	Mon, 21 Dec 2026 11:47:51 -0400
Date: Mon, 21 Dec 2026 11:47:51 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Carlos Llamas <cmllamas@google.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>, Jiri Pirko <jiri@resnulli.us>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	"T.J. Mercier" <tjmercier@google.com>, kernel-team@android.com,
	linux-kernel@vger.kernel.org, Leon Romanovsky <leon@kernel.org>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Brian Starkey <Brian.Starkey@arm.com>,
	John Stultz <jstultz@google.com>,
	"open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>,
	"open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>,
	"moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Subject: Re: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
Message-ID: <20261221154751.GB134039@ziepe.ca>
References: <20261217234536.2274583-1-cmllamas@google.com>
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
In-Reply-To: <20261217234536.2274583-1-cmllamas@google.com>

On Thu, Dec 17, 2026 at 11:45:36PM +0000, Carlos Llamas wrote:
> In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
> DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
> attribute flags. The DMA API expects the flags to match as explained in
> commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
> released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
> as well to silence any "device driver frees DMA memory with different
> attributes" warnings reported with CONFIG_DMA_API_DEBUG.
> 
> Cc: Jiri Pirko <jiri@resnulli.us>
> Cc: Leon Romanovsky <leon@kernel.org>
> Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
> Signed-off-by: Carlos Llamas <cmllamas@google.com>
> ---
>  drivers/dma-buf/heaps/system_heap.c | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)

Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>

I think other than debugging it has no effect..

Jason
