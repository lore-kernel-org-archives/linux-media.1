Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.222.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795946584;
	b=FL/ZW+cznx6VId29F0FbLnF+K17Z7gr3bJx5Nai13qocBnpxWnYuIVAJb+IEU54gJjp2
	 3qrpk6U/RNvFQd5nnUtOleQxIIdO6qqROWSJVsdt7GRr2KgJ6uGhqx2mRY4jrxPcpdsFY
	 B8gj7UYXad1l4aI+nzuFkmu5Ka2dTEqJ0EwK7H9StuIrHw/95Sqobj/3o3b236n3GJ0+r
	 dv8ReQ/10IFbqTAP0c8+P4GDsEYTBqp4abSFMbjyWAyaOpZD1eiAz96/s3MsVkMxeBMgj
	 E+vLrpkFxXk0/ROAh0T7P/nRwp2Fc9/4nQvxBxJQZ4EE8SMOkJOQnpGfzx+RB0KFNDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795946584;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
	b=bmqfKnkn3LWn9Mp1r5yhvSDCD0jtiTm497ZtX/iI2CA4X+kU5dpXZuy2bKZspQDxy6rp
	 uIVmaLH97yvrkeXBYdgSQp8SAOItxMKs3Zxy/C/yhvPTrTahMd/VkJqw8wq292JJ2ExES
	 ZJWFlfJ9TmGSkD8U+Sopx4KFTkjXj9lf6Kavq3tbMo88HsBCCBBSv/uATXPjG3+xJZT60
	 32vfwGFFkPBdgXj8h81AJfsO5MbKLFPjd5ZrhypWEZpMn+7WsDg/UiuzFFKbvdz6he2W3
	 VM5mrgA5yIctcIZFW2mS+osj1rQpKFllWlqhgjCOv73JMUJB88eqHYIEC96aCcU+ZDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I;
	arc=fail smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB91606A329
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 10:03:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB91606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso-net.20260707.gappssmtp.com header.i=@tomeuvizoso-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TRApcy4I
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-945e6d9ceeaso819492885a.0
        for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 02:03:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795946582; cv=none;
        d=google.com; s=arc-20260327;
        b=psa61pOMFunCRXWfddE8H1owFSlmqtt18AF7MBLXIxfI77X/ulrC14ODSv1Ou9YzV7
         ydJarFzdZ7E8bfSfsN625zXKHcLj1QyA0MCGdQyfQwt9vk5QyFDjnnLFTkD15FVfvIyN
         spFiDjGty1CbYxwwyty5JZZBXWxhJUP+owPUKIOMVAQijD3Y6of7p35ucQrG0/fnL4UZ
         cn0Lx+dc2vXwTbO26H9EeW4Ra2lwgFX9fSjhRCIWxViSg0LQljwx4yZ1lF9bUUhHg7/b
         99TnpqpZou3afru2oXkeLOMbdDlWzVuwdqtv4iiSITymL7Frg7goBFEYCPfsJdrUXdna
         U/Ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        fh=DMCcRdOX6CBl76sw407CJ1UbmJW8SgDxgTBfsFm062c=;
        b=U85MqTvvNPozICgcqCJbTgiykH4eSQWRfXf6K600O7n+s3Xlg9KWpAwc460Vc9y+xg
         7puoRaIsJ2kjOM5otO+nueDxXWQqcT9W0OAqbLR7VWfEOIRAL9aI9EmULIYkB60sbIq5
         c7CWCK2AfNLoKjUx70CRF+DDbxkzS0uP6ZI/vyq6IP8pOrgDFsMKrtDJxUaQFAu2fyaS
         1v77tpt5EX2ydqturdVd1Am+yV2txwvtjw7JVjct0hgs426bI72Ejh9Kgu3rOxHgjG7m
         OiKfyNQfGLhvnDes8Zx7QmiyQwqMmcgp0kYuoCUvoIfKTx7hboBMRZ/e8BUetWj3TKd0
         aEPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso-net.20260707.gappssmtp.com; s=20260707; t=1795946582; x=1796551382; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=TRApcy4IPpYImom3G9v4YLlp49KyK4XkjwqNZUw8pRY/wJUBMgl2QGwEDCmLFbVI7T
         103bCSRVCtV76T0FCNVVUzjhx8uBTl3dY5Qi6Ho5G30FwgyW8sEmXx4gC/UAT8jPQa+C
         riWO9ww/uuHBx72DOGnbUQf0ZmoGf5NlLepea8jhW5UA+IQ/oPj7gBfx3FSl7hvbZlon
         GdEag1J7nHyu/3xmt+DYDIbNt33/M0obT1DfX3K5Ym0MfchGPpNCHQ9RfFmw37K7bVMF
         WNYIMnIsJrmWyIAzF8kELYwM9Xv1kmtsOqtAB9PKxdVK527ephhHsfZO32rjVGrS/D4v
         Onjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795946582; x=1796551382;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5SZRQUeJqDb/o/fwXUyA7hPgm+t72wDwussT7gRVWdQ=;
        b=aYOCys+MnUx0Q81AkUAw2udMtM8x4dVZwgwwiQSHVWeB8XLtrP+9prIEU//1GfW+JW
         2IRPQFMNQypPKBkEfqoMd6/KONdn0FLDRY5Glkxk4N7bxPc+gdiFT73GjqLP5jc2ZXGa
         N6EuQ/TMQGre0aOAqJE/egHfaNjhHTuJXH+dDU90ayXgrcsLyT4Xn+JFXvzEmNjYAgp2
         miUknNz1aQOLiMacyxut1DupXqg+Pm/mqFgCxox1/f/UMdOGpQAMSX0qUtoOw3XOsl1Z
         9ZlLT4BQ48XfyqU1dstumIdxCIdL6Qho+YpI2FfqrOBAjIg8/RX6ppYZWpat/j7GkMXD
         ZAig==
X-Forwarded-Encrypted: i=1; AL+hErGMJkgSf17MWWcy/bOSlNdrPxpW0f8mJwcmP0uT9tC+o4z6f06iB0OHxIUpJMNPpLpRLrQSzrl6FfeiCw==@vger.kernel.org
X-Gm-Message-State: APuU4Z+FJSsWn1Ek50LA9ZUW/dlwFGjKFqQtUv5KEeeFZo4CT7paSZNj
	ufuOl5bVqqdgcsDVsBCj81uDPdHLHjHjWDLiAVqQcI07ENVXaSF+IXZVVAaDq6QIVYsZ2H/jWXP
	jbDbco2GrGJ48UURU85g3WCv1J4iIwBZGBvRx0APl4w==
X-Gm-Gg: AZFdTZcU+5mtPEV5KCKaWSOGD7hPcRawJ4C4dC3gDnKQuqZ6B9IA95KTIksQl7Yzozm
	EfYPDQZO1FLxRpes2KrbsSdg+nzpx6aoKrsHAwrsaFEVrXD4MZF2+cgW45Up4djfkb1SULmnmhd
	3y7079JqwvA6pqRpcYbUWFi1Zz/ieeH4VVjtfMfVznz3xY5zORoqY/Q48p8ruCmGTdTkzC+v9kB
	ahDsyx700L5OKXsHbGTflXoJhDBaWpFV/QQgotw0BPSeAhl/6QdZgetyU3DbNXONgR+YznBoDnq
	LfLd3d5o+Pd+3dSbylvjpQsiJ65C0suThCbCDAe6e0ZKKRL5+JBPgh+/VbR2mSW0t6748pM36p3
	bryRI6oKBqpxL5/5iGZWDVjKt9zeKaMFN4zAt7upHo+yMW0//cKsKc4mVwVEBv2tV3klYcuU+Ez
	Mr3BZ43fzGlUajavzBtUXAHT7FpEHOuBerGlPzTgM7
X-Received: by 2002:a05:620a:8387:b0:947:8f04:1c1b with SMTP id
 af79cd13be357-949ba7e4216mr4863537485a.3.1795946582229; Sun, 29 Nov 2026
 02:03:02 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023-thames-v3-0-3ab40aa17157@tomeuvizoso.net>
 <20261023-thames-v3-7-3ab40aa17157@tomeuvizoso.net> <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
In-Reply-To: <93a8d4f5-fcbb-4fb1-a601-9503c215dfa6@amd.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 29 Nov 2026 11:02:51 +0100
X-Gm-Features: Aa3M54prkYx1d2s0G0ortxXu9zHoF1bc_-aVPDtAWe7JsSStISzOXNWU4ZYeCkk
Message-ID: <CAPsqS2TuMqariZXAHj8tCX7MYjcLEif7J0zQXVZLiYvK7uX3cQ@mail.gmail.com>
Subject: Re: [PATCH v3 07/16] accel/thames: Add IOCTLs for BO creation and mapping
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Tomeu Vizoso <tomeu.vizoso@gmail.com>, Nishanth Menon <nm@ti.com>, "Andrew F. Davis" <afd@ti.com>, 
	Randolph Sapp <rs@ti.com>, Jonathan Humphreys <j-humphreys@ti.com>, Andrei Aldea <a-aldea@ti.com>, 
	Chirag Shilwant <c-shilwant@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, Beleswar Padhi <b-padhi@ti.com>, 
	Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Robert Nelson <robertcnelson@gmail.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, 
	Thomas Zimmermann <tzimmermann@suse.de>, Jani Nikula <jani.nikula@linux.intel.com>, 
	Tvrtko Ursulin <tursulin@ursulin.net>, Markus Elfring <Markus.Elfring@web.de>, 
	Bjorn Andersson <andersson@kernel.org>, Mathieu Poirier <mathieu.poirier@linaro.org>, 
	Suman Anna <s-anna@ti.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, linux-arm-kernel@lists.infradead.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-remoteproc@vger.kernel.org, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 26, 2026 at 11:07=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 10/23/26 08:39, Tomeu Vizoso wrote:
> > Creation returns a handle and maps nothing. The client maps a buffer
> > with DRM_IOCTL_THAMES_BO_BIND at a DSP address of its choice, as a
> > Vulkan driver would; the kernel enters the mapping in the page table
> > of every core, because we cannot know upfront which core will run a
> > given job.
> >
> > We use the SHMEM helpers for non-contiguous memory. Contiguous memory
> > comes from the driver's own allocator, which aligns a buffer of 2 MiB o=
r
> > more to 2 MiB so it can be mapped as blocks; only the GEM DMA object
> > and its mmap and vmap helpers are used for it.
>
> How exactly do you do that? IIRC the SHMEM helpers can only do 2MiB alloc=
ations on a best effort basis.

Only contiguous memory was aligned in v3, and that doesn't use the
SHMEM helpers. But I have remeasured the performance impact of
alignment and have decided that any gains are not worth it, so I
dropped the custom allocator and I'm using the GEM DMA helpers in the
soon to be posted v4.

> In other words you don't get a guarantee that this always works and when =
memory is fragmented the 4k fallback must work as well.

Yep, thanks, now that I have dropped the 2MiB alignment and am using
the helpers, we allocate contiguous memory if at all available and
error out if we run out of it.

Regards,

Tomeu
