Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042149;
	b=B8q6IRKbwthW3MJXtIEae9IN+ONrZhe7s+xtP/1bFHunomG/GEuALdFvmbVzfN+I97g6
	 AkJbUwG/hxV0kGF5TIQZtWqv3L+4I1j35hhDXmy4RX2Lr/hFSosAtCygT8S23fxUmWcyy
	 YwrR5xKWMsBrIm5Hbb+xE1E117zmMzGp4QPxVSD1LKt/A6t9/2YvdVwdA1Lfv8i6UNhKW
	 uJCmOaM3QyGX1Q0ft0SIA045un7oaUZGheqmxRVHDD2K94pJu76HcdIIQPsY98/oMxORr
	 N2jwIO0mZBkJFqATh4F79oGtUFe+alkzfaKMdIzegmeCa8bNMpimA7s2gyEQBypM7hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=9kiQibuqhZ80LO/+/wBA+Ntcy+KX3KXgD743HPJ/LqA=;
	b=2QVnvydYqehCnbNjZHsM7eH6bErvYW0wPCE8UJutHHWSOT3qY0Ijl7T6lcG1/9BYo+yx
	 hTmzx/06lpcVMAzYjpn7F3oUvleLr5wxH4BIL8MznmqfmypMv2s5mVaROeZyx25k35Xv8
	 bPnWlzKCTAh5a9Kd5mKccn6RpMIgtYoZJBgvhR8l81lU11QdqqtF9520dYAG/56wdmpaP
	 L/PvTTPqzWK6OIKXdjCoSVfsJSeWWvcyrEzJFrKCr2ucMQsjyYJwToE1k1pvQfkIeGN83
	 Qedts0v//F0BsHjMazapBzRVD31QPO2775vlMjy+LTRx5qMcpLNKddz0Ps1yQbhJTgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=UCsWNjcE;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3A28606A31F
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 16:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3A28606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=UCsWNjcE
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6d27e65e629so3198431a12.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 08:09:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798042146; x=1798646946; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9kiQibuqhZ80LO/+/wBA+Ntcy+KX3KXgD743HPJ/LqA=;
        b=UCsWNjcEtXGrFNYwWFFZ5M43TnwlPz3unU9tEgv1rlNBRgA+mL9Jph8tkAlqngLDiH
         CfupemXMrn5a3iGt/WaJMLUIn7H98BbR0CAY1yf2/qUkHPGYcjpXOv2d+R29O5ZcuHDo
         Jliv6ujm+oKlaU5/ULhzAYQwvlsXsK+gRY/VA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798042146; x=1798646946;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9kiQibuqhZ80LO/+/wBA+Ntcy+KX3KXgD743HPJ/LqA=;
        b=HrijMsv52a1Dvfn9Za2hKSjHCtaTSiYo3Gp6+HdfUeBzSPRTJ/2iM0LoPiDhVQxnT7
         9gaOTEQfHWi+9zZSXvvgfqi+CKrRj2RJ9MLXpTRqhv8d1ksIrHrQ8SHcBqbPQUVQeCW7
         HAErIcfSNyBLx0NNgWVpZXfWBxsPkfKt+ourrQ0NRLllOaqZfl8KDSgTbfB4npfCMibD
         SsNTGxnge7UahU/3rYDLv7mDUgsRrk69fW9UEEIaJ7v3iPsTQRsR6is31W9EqHDLsSRx
         mFZ4Pd6n3owoBkojkvEmJG2v7XIdkUe+0XVDO94fVIM0ljy6964uOTt9PyKbauESIoJZ
         hIxA==
X-Forwarded-Encrypted: i=1; AL+hErG0cmfS4Y6PBM5U5LtoivgqXCJUMADKiFMiQrKF2+0INHy6QI+m9vHRYKwej67dl29zSEipLAQmLXgZGQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEq55FBz0cPBGwMYzj9xFl3YujkjxepCLTkLuOej+Pq7/Tjq9Rb
	ndlnYQnCq82xhSPwTVTQpLkSJ8LWhbw5pF9LtIWu3anwsQiqLWUhPsKRZ4qbVMUgBGqVaH7q0ot
	p0vo/JaA=
X-Gm-Gg: AZFdTZdaFh3sTQnpID7PQLadTvjN0HlTvLtduyaqlbTXroazk4Jn1jTsR7pDmoULB5Q
	c006sJw6J1WpdkZNYlIEJWeEdXvuF+LcFo7+OyIlbjc8fhOEeu+a6cOv0Vd9e4xDS90iBDxdUCV
	yS54waef7bCjZBN2gLk8BC891VmK2U84iJKVlMOdatC1DY59xNjbmOhycihyrjmO+PrcZqnrgyf
	uaVRhYCHaI2Poiq+uciQYDTSJEGg5uUzMIcCy01RF+a7Lwq6enD9GHDwNqnE2io4ZvSRfUN50Wo
	2L16NT0ftU8DjCvpyUNtY0G4SZ0ARYYGCnNgpVmNE+FTf2yPzjwpnVv/xyEeg4738eKSOwN0BCv
	g0a043xj3TkamtSrvGrN4pJWkAaYN+6ZH4ZburhYQFOJazK2azX1MfENl4ihY0Fn7A5nwemNg0N
	HIWXaGXkpeLzchi7p3SZfA02ta875Ooq698GdbLF0SQ6Hn6aeXrJAS37C5vMIGs43knwZtGILTF
	oyznmHBvCWLmWC9293XsR/gPA+PAgBfq7DAumJ4jBlpn+xu1sVABxbPzcIrHkjKpdQ6DJvw7gFs
	Zex1rWMl+Z77CmMWbsbMYEj2klJGlAjUg/2ii4OoXM7LUEny1/VHeVfmvj2eM6lT0xP31M3SgGv
	PcaR/drPEogd0XpRPOksCY7OM
X-Received: by 2002:a05:6402:3512:b0:6d3:f4b6:ad32 with SMTP id 4fb4d7f45d1cf-6d3f4b6b398mr2480263a12.24.1798042146413;
        Wed, 23 Dec 2026 08:09:06 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d4a723cf89sm729883a12.24.2026.12.23.08.09.05
        for <linux-media@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 08:09:05 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2286093a12.2
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 08:09:05 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGErXGqgg2GbEEXnvZCcG/ixOACkjskJGS2pYYWy6PoMpGWaWYMyURK929uMbIIokPgf6eEUbLMULLqYw==@vger.kernel.org
X-Received: by 2002:a05:6402:2811:b0:6d4:55ba:6443 with SMTP id
 4fb4d7f45d1cf-6d455ba6786mr1869809a12.20.1798042145602; Wed, 23 Dec 2026
 08:09:05 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219165855.4e4afaee@foz.lan> <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
 <20261223071809.3cbfaed4@foz.lan> <4d7fa59c03c5464894f3134bda970210@ite.com.tw>
In-Reply-To: <4d7fa59c03c5464894f3134bda970210@ite.com.tw>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Wed, 23 Dec 2026 08:08:48 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh2aqTOM2CECreZxhD7JH_Yr=QJyZcndiH1ZE59-4T33g@mail.gmail.com>
X-Gm-Features: Aa3M54ppuqTSA0LZD2uDGe4vqe2KdGEW_teY6aGo64W9yD4p-Xs38ZT5PRhHClM
Message-ID: <CAHk-=wh2aqTOM2CECreZxhD7JH_Yr=QJyZcndiH1ZE59-4T33g@mail.gmail.com>
Subject: Re: [GIT PULL for v7.5] media updates
To: Hermes.Wu@ite.com.tw
Cc: mchehab+huawei@kernel.org, gregkh@linuxfoundation.org, 
	akpm@linux-foundation.org, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, hverkuil+cisco@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 23:18, <Hermes.Wu@ite.com.tw> wrote:
>
> The driver was introduced in v7.4, and I'm not aware of any application
> using these controls. So I don't think a compatibility mapping is needed.

Good. Let's just keep this in mind in case somebody complains. Thanks,

           Linus
