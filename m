Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797554841;
	b=yQJH2GOKui9yK3AZRiACzDSytM5O1223nTSZQ8HuvuIOwMRc11OqTbWEQ8STBeUl5puB
	 SfhqYcwe6Aans7zz/7RIlM2PY45GDkZcIhqHJ1zNAFgzbW0XIkfq3CKQUucVvqtm7ezGf
	 JER0Yw2xZZQ+CUEfk5xqNaaXppGgytjZW7n2NyRTAB4fAzFFLFg9Gwy4/y38O3yl5Sk8d
	 cLjOv++OU4ygy0hxgHfwn31Ie6HJCOkxblDAo8FeL8NSDolfyBUBx/VufawZr6BtmbA6x
	 y84CI10SosbRmQjxMGw0I52r2Lh8H73fMSvmKstPG0xIRJ6FVrHV19rWTRrD6/jDlyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
	b=zxnlMH2tKEBrLmK09L1IIyD7ozzCVSrpmT26II0S3IC66DPd3m21ppTdFMdDmtN0XPmr
	 fGu/r39T82XzvDLRDOnN5Yt9gDvalC1fLeSDyiDgto3llUU5gsdi2gWqnUAjIZX4v/CLp
	 zo3k3gNIVS1vZh62Q6rtsBadYGfdQnMqLpdI994e11Q6vu5JMMsjxOjuoZQsM9qtjVH5F
	 i5m5WWqiHRLwFzx70Y0PVvHv+u+XaYsSwLVl7R9U9S6K/7JXiBzaLIxfNoWezM+ZcQECQ
	 gMtPA3EHjVOEhXSitaY0guwxe1Q0mYDuupHUOswJxb9LfpEFYHHC/GgaRZhcf8CMIEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4HpjL8L;
	arc=fail smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D501606A31D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 00:47:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D501606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=R4HpjL8L
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1e18e2faso21875e9.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 16:47:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554840; cv=none;
        d=google.com; s=arc-20260327;
        b=rREMl2DsQh8Y0XzI+Lc22t3WU+H2lBMVu/pXik42GJ6YG51OadzTwelVyQScjrJeuV
         djDfbX7OhvIt8P+QPPPQSCz9mIFI2reNQf9V1quFRSlSBCZYj5XU9hOmSZ0kJLBruR/I
         4E3fCObZ2N3WPrqL2QnOdPuW08lSXx93HaslC5zurufxzCvoiKZbCT4bq0Z1bxhu80bh
         R4qasUCMtskervjueHKlQ8A5pf+fTI2v2VhrqKadei4soDbDsozGGY6WoduapiGDEE20
         bQUnqhdNgaAyv25rbHMq11BU3AybRqO72OsvSb9CBTV6lR8hOKXXAHtkI99p8qLow7+A
         oYAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
        fh=NekTaNV9SDfpfFB+H1iQ7yJhBcjcTwAU0nLj11OIfDU=;
        b=EPwytD8MnPyLZYV7oGq13ozm90RTSZwtmpCDSVpIMB8V/CKCK843TOEsaw8pOhhkQN
         NkY78kKt+B+QZCZvevO1kthMB5Q4GKY24MDVIfgDhsMLYINnIKUEM7sEfWKB+6tlUe+V
         Byc/lARsakItt0/d2luhqZWg5MQY+3Eyxsp6nBEx2WLOsx9RgQ5QBxHWc0NVOskkrJrc
         dI54mayzp8x6mnVuMyittzUvHI/B6uH5fjNLZpo/M7nWc0ghdEi7OUOlcfL4UtN26JZm
         IO11ZLyDW12e9WlLcJcqbYEIUy7vSv2+KWi5wj7LKMWz2Wn96Jy4bs2VqTpHYflTe7Po
         Vl0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797554840; x=1798159640; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
        b=R4HpjL8LB7S2SKYGU3T4Qq7MaIwkZjKZ7CbmjlWQimUAMHM/HiSRyKDQaQdBOnbEJx
         r3/a11QyjRPGPWxD4kJiarxhi5zXBosqo7+2RqOr6MVO7bq9uFfirpoTNqp1npCTVZAf
         Mo/eDkarsu8boKCrZxFz74qkxva5iFPVrBDfDTpUARXAFvFv2yhFAAc+kqdUlTCdeJB5
         Go11BLx/whxqQ0pgBVj7aRuuJJa4l0VAlQnqk7ncAAAg3Uaedf0I4KL0Z5k7MoGvKMkJ
         Z1YGn8qB0DpJEtAfR00NG5ByGqra4qH8XEclNPId5wDMZyIOpr88LvvV0hhF7mUbMF2l
         YX0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554840; x=1798159640;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9gtiT9y7bgfbzX7Ou9YmYegXqStIaWUhqkiLY5WWuqc=;
        b=qFfjXr7xMUESu/gyTYB+cGmsLLckI0h0CZgCygxHB+7m195fG8lUx47LlChObQUCc3
         RmnC5bcFqlyJdICqXCKf9EFuKhSQZTg8B7HUjU2r31IycmyhfaDEPw7RkFxltK/g42CG
         AFK5vqWf46/yDSv6zLFi0Lj+c5mTW+emsDxx6145WbikJtPt2rTKMLGcwyRVAD8O2yLo
         /5/A76fK3iXW63wJqdELhniZLtq1k2lyEmWbGQQcuEbGWmNx2FJwKmpDoCnrHKcbZOz/
         MGD85sPKdACzBW4RPmlo9kU5ndaPl4rYRBCGfq+vuYqPEo05lFHWG83tiueBwfb1jsIG
         tWIw==
X-Forwarded-Encrypted: i=1; AL+hErFcSYnhN5RsFkKzOnsyhf93o8YLuNkqUQSc5P7n4OHbzucnxw+FFr69yh86+sZLP6BLctPai3IEd0SIyg==@vger.kernel.org
X-Gm-Message-State: AB4q+uH1aabvRjCYR9aU+gB1inlga/yWQtyBpnEuQFkbxVC4ndOR3m9j
	sfSJWVLPAL0TU6EAjaMfqgHh/M/y82BABHPjbWkoImx3VpANUEhNe7YGkc1kbE7zHBCIZxIqdnQ
	AYO1YsUmPkY0zeD9MBJKPF6s7oXSCwEGvEoaWibaF
X-Gm-Gg: AZFdTZcLBc/27BwK6jASwrIz+vkijW/097ZexZFNGk61MbSWP0sERh2XGLVzcqFW7UO
	JCxdlsrL6om6tnDEL9hqLF4zk1yl1OcTW+tlI5YxJuVOp2nvlwQUitSenNO9HGiBVJZl1MSTfii
	ecswMMVTV+gIHa5UQPzRQtLWnesXEzhfTdsnhTpgRtTtV/nKruHxXhetoB22e5Ej4Z8N8QWUm/8
	rTcN9jThYxRGsowufLxQoO1EyaB3M7OU3qKR8rCixvsfyVtlzmZPJ2NnDbfzoFVb+liCeVlgUTo
	8LQjN4xPKc1cggzr49qKRKsDwRwdgaaHyrgm8tD8E3c27aXfXeQrH/Sr5yQxPOvkcZzR8vU7X2s
	a8ksqDb/X4/7qAhJLp3doBDbymOXPJA9WSCMTE2+V2DEhH68uWTTuxHq+k7h/0oDTRFO6RE+F88
	z0YU9FDN37uCwB8QiIbRQNdcK75rL8es5/o57EWuakJ5je
X-Received: by 2002:a05:600c:468c:b0:4bd:a6ff:a2ce with SMTP id
 5b1f17b1804b1-4bda6ffa5bamr21635e9.32.1797554839374; Thu, 17 Dec 2026
 16:47:19 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217234536.2274583-1-cmllamas@google.com>
In-Reply-To: <20261217234536.2274583-1-cmllamas@google.com>
From: "T.J. Mercier" <tjmercier@google.com>
Date: Thu, 17 Dec 2026 16:47:06 -0800
X-Gm-Features: Aa3M54r3f-fvKQY_5FT64MDFXJcuq00_A6qITPRyoJZt1a3WENdZInem6x_jGqc
Message-ID: <CABdmKX36X5iinFbQzMxoZXsLTYw8my2QOk0Fx7Lo_qVA5NsGUg@mail.gmail.com>
Subject: Re: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
To: Carlos Llamas <cmllamas@google.com>
Cc: Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Jason Gunthorpe <jgg@ziepe.ca>, kernel-team@android.com, 
	linux-kernel@vger.kernel.org, Leon Romanovsky <leon@kernel.org>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey <Brian.Starkey@arm.com>, 
	John Stultz <jstultz@google.com>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>, 
	"moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:45=E2=80=AFPM Carlos Llamas <cmllamas@google.com>=
 wrote:
>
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
> Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap f=
or explicitly shared memory")
> Signed-off-by: Carlos Llamas <cmllamas@google.com>

Reviewed-by: T.J. Mercier <tjmercier@google.com>
