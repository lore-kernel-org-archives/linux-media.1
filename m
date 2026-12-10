Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796878276;
	b=hqnkobBloTMgRT5i6l8/RbLRWRQZ4xhunHRMvDBvhcO0v3JAjWCcVfWub1ekbwbfw84g
	 1eIlwlr4FZay4+N9+l+BAdlHXTTHaUiQt0LaF/SaB9o9eKOx0zVGvNSEwsh1lW8M1Xi7s
	 AcWF4IEWX/yW/XT8HssfOX1zT92KbA10xzbclfFCI2DSO25oMxmYYjXiV8qf3v0NKW16c
	 NqWYaBBrpv5kDRNq3ODx5cAG4nCmSX+wuZLADsrf+synJ0H8Rq/n6tothtMeP8kKW/Q0t
	 GUMZ29t4/GmFlDtlLXTmukQJVPn9MdA4lSTIMX+76dZ2mr1cDjJHQgeV3iHVdZ614QA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796878276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
	b=TYT7es2IbI2DuOgDtXfl/JOVC0V8yPV32f42Ku6oMWcRqi45xG0XERi9kdmqcLXZ9cwB
	 wjdWwghSVjVhu8awhD0wL1VKzV1fNFkVtq6FSRYC6tuScjb+e112yiIDfyc5DV2PQt6BS
	 gxnbnW9zNG6z4jYofCSlSdOZgBnJHzcN0Ac/pe7zHEIyLDi66iUM2S6/HabiszGi8ZzAP
	 Ff1+ZymIQHDAZW2bRargTheTTJV9rYf0C8waKqjUwEz/9bCT+EQXBRTKCh+c/XRzJ/q6D
	 saxU9ljz855TvDSGWaRx8xFPBAjHNOA3s1f5xxI1J+nQ+O2T0UQM5WUGzjdIsncGCQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPoOGYo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.230.137
Received: from mail-qv2-f9.google.com (mail-qv2-f9.google.com [74.125.230.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45D9D606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 04:51:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45D9D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TXPoOGYo
Received: by mail-qv2-f9.google.com with SMTP id 6a1803df08f44-92116014bf5so14207756d6.1
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 20:51:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796878275; cv=none;
        d=google.com; s=arc-20260327;
        b=mYYAw2Zb5ypu01YN7im/vki9m6GkgBBMytQIvtzp8Lm4np2MoS3dPnrPXsmNoc+0l/
         ABma0AXxvU0t9kLZxT0EhAvuY86xUH86HcKk4Be1Moo2Cj50Zb0cGjQmqqAwT1OSF/dL
         XXYA6X3y6wJbObgx36vRxHBf2nAcvibsSJHZZd7G2aVMEsqCwk8IbC+MQRNR0KhqzAQK
         Rib16KvoxKYc5wDUA+1PBJCUok2okNq7z0i/vEIk+3zfUH896ogIqhvjV/Q7rUxN3MRs
         zIBUNLyDPJDYSPuIPZ0+NRNIptDd9nI7X2lKGJTuei9M/t/0VgDlplBaZ4rVB4STyvu/
         V3Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
        fh=XZ8GfyrLwIz2Lhs3T+h7MTZFq2xnRiXUIJrbyZ6OXL0=;
        b=hibMBfKs2LrXMHDOrO+/py1LlnsgTvLYif/wXS7NODLHqDC3Z/gTSp/p/13rVEgkCj
         Q+wcEmGF29NHHJqhKjHw3sB2azV8EGdnKS947CwMfX4H+ucvdmh6j6JKC6zcDBZ+y+Tw
         gJgZW26k5qFSAd9FrfGBTwUTg3+U9l203HiY9ICYX8hitLCnH3g+wuq0GW9ft7KstkeH
         qpvT6FhzTz2JQOeH1MtI0mgvS/efK5pspt0lTuuucW/Hw5YtQlCK/hVSCU8vLlhX8u9M
         RrrIO8fRQh/aZHCvbiwTczmrHroPFlbr1mPWmhHbPighGJ/lgRHFeMXmdZjcfdBeuQo7
         hmgg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796878275; x=1797483075; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
        b=TXPoOGYo4QpFQYyZZSXCrE9ArUF+C73f26yTYA4vZ4qdCx9Lso//FUX1CjSpMTm6lX
         UZ4xCuYu3tDzWWUzGdguyfKa1dyWGEZBPq7dExdlV4+zIJzl66VoopvFOCdxw3G9itRf
         egTFVIShM1Y5/IebjkYPZh5Hx5Ky6FhgGA8KH9FvCzly5qjCZ9jGABukILtnqYQTJsgE
         UXlTx+4C/sBfgQlKRPZu9er8lBM3+rlp2tWfua4PMGTkHutHf+1+hLuP5C8vfRMaJ99A
         vVmSGIxOa2lOT8ipvK8tAKj/0C/Q22svqmlqEIoiHZgG5yH6uJBWlL0eanAkeolRm6yu
         fLPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796878275; x=1797483075;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1SbNKnQPhSkRUOAgFfA3+0SzXFPC0wilgB7+GVwbit8=;
        b=Li7cSRk5otAlB+z3LqbRaLPjbBV/DRDcHcJwuHrxfxkt9SrwwYyV34w2H3wdX8rDxe
         efHNanoz+FkfsxXPk+e4Qv5MLshJq6YR1gCY2XRfZorlfpoFNTt+6N6p3h/VTgWs2dGJ
         ICH2oTzDe29Y5CCgpJR7jRhdDNulGqTFMOQaDPp3gQ9uVIaooWOXZ8PWKlth83inq6ei
         ZE9eUDMc3EVP6DW1lkQhSwY4LBysecWMm9AYU7y+c1RTmjAFFrIixVIW467gTWF9fPdw
         FziFrKMdUa1y2YNTrK5fitJx6RwNVozc/4caJDszi5SSUTkm3PYGnI9e3RJXbvSiAX4L
         en6A==
X-Forwarded-Encrypted: i=1; AL+hErHjKXTPmhQ1secDHwF54Jb6nIE9dTAik+WBSZ/NCyK7sxmWB3zmmPuLaoQwuX1qztGizyiXCAPAkDg/cA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE9bvrJonQq4Cf0rhT/RoxGHLHQhHBHLgnrw/MoVUFA9u0U/ncK
	LvWd+7zfmG6xWd6SfCvbwi/E/l+NDkvSDnnpEmJl8OJLM/Uo0wQFFDoklA59YZGnMFEzW70Jy8y
	1fmwwqBKX8PSdny3WVWOlEOb7+2/4AAY=
X-Gm-Gg: AZFdTZcFxx80NJA1SBt/dn0I6DZL2SJU9M79Oigcn/CQfXfrHNWJ/8+KIG5sb4VC61v
	rdoc9aMRPzeb0wm5tGmOXW0xAlFoLiqe3fG6VdNM0+4syH6/3WbbWVG/hhha8GSTA/1PFjP08/6
	JdQuwKigUW2u8IEtw4wb9+Iuy8d1HCsX5BHfQYPL6n0KlerXiaRYnPjue+O6yPdq7KvHNeSEdEV
	Z1KltVLFAkiaQF0ehYZ4BdNzsbNct1EkyD9K+W9i0h+ERnPHILLxPZ2k9N90ZXudgaDrj2+/hWH
	pMaGRgsV48gltaasPSNjlfFRIdEaRLt7bcfsqw2KWyPK11QbMyRK+Jt0JTuIbf2jHzxPZg0gPvO
	nzhDnM4c+cLXSRb7w1qxFma5IjYznqKcuiKo=
X-Received: by 2002:a05:6214:500f:b0:921:3122:4856 with SMTP id
 6a1803df08f44-923c36d130emr77023176d6.48.1796878274973; Wed, 09 Dec 2026
 20:51:14 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CGME20261208051059eucas1p12ed2027e89d98fe69bea42582a902ef3@eucas1p1.samsung.com>
 <20261208051046.18219-1-yigejiang86@gmail.com> <9cb71f10-d7bf-4a12-8258-07990273d3a4@samsung.com>
 <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
In-Reply-To: <CAAFQd5D-4Qu2m05k99hNuKVuuqPgWjZnf8iWsZByUKYu_H+rtQ@mail.gmail.com>
From: xuanzheyu6 <xuanzheyu6@gmail.com>
Date: Thu, 10 Dec 2026 12:51:03 +0800
X-Gm-Features: Aa3M54oLv7t8_cXTpHByPQa-ftsfDA1eKN_UHvzmEjVlb5gO6gUgwmAYT6h5g08
Message-ID: <CAKW5h4VAUVFoGT7T3TENerO7GxXVPy1aaAKDE95QNm1dVgEEgw@mail.gmail.com>
Subject: Re: [PATCH] media: videobuf2-core: fix dma-buf leak on
 __prepare_dmabuf() failure
To: Tomasz Figa <tfiga@chromium.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Yige Jiang <yigejiang86@gmail.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, stable@vger.kernel.org, 
	Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Tomasz,

> Isn't this the same as the "media: videobuf2: Fix dma_buf reference
> leak on __prepare_dmabuf() error path" that is supposed to be already
> queued for fixes (together with my other fix)?

Thanks for pointing this out. Could you please share a link to the
queued patch, or the branch containing it? I'd like to compare it
with mine and confirm whether it already covers this issue.

Best regards,
Xuanzhe
