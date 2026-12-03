Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308179;
	b=VJILzjEe/trUqxMCK5r0Rl3eokSRTUiIfo2S4gesmwtYvXmKtaZCheyRbXcQlAfv5D0b
	 e+8fkaLEs8zonLH7rxAh47xOR+qJGWKobct+ZjPRCn6qHlvNOdqA0f+5ov0tXwkA6erB4
	 7rf4nd7HjlKC5XzBKguzK+hg2KLdU7rZm8rIO5EBe9oc2O/SuhNu4DL5CvTkHgcg4zQaX
	 ZJvIMonLFFk9gOnpTx4YvOEYoWMKfgV+/YCkrWa6OmSsiTADocXJ3XjPQfHZQzAbu/kYq
	 3Tzw7lMMXCNtDh1NWIzTTekPO5ebJqgls6IQHntdq56hEB/wINkKByShfPYNXeI/tBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308179;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=K3EtgI/cpHha1lFDJVkM8/Ye1EWxmw309IJRLgweIG8=;
	b=fytrzSkME2kR89E+OqmcfxWuDk/aSjrflv8V+z6UPy60r99y/1VJFBePJmwUyMQ504Aw
	 BD78A6iWT4t+S+xRfJYwYl3TRqCZoumJH8Iudnz+uHW3Yf4cTtDOVNM8eFhiqKeGVP+1Z
	 qPolHRJ8QuohDfYKWJKcPm4YlT38No6TDhOcNhoRlYK9uBZ6E/izK6mnaTY0fqw9U7m46
	 xmsdcUYohR6G5wSKJLyaAqynVdWuwIMQmL3zwqAjw6YECuCAukHiZs5SW3GyfvYLXHFmc
	 a7NCbM80lOCZo1z0L4hc2dBMZ516aOZsXzM3GtEW0RUif6o1zymwPtA4GcogG7+PiCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g01q0BMa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ED57606A335
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 14:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g01q0BMa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33391F0093A
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 14:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796308178;
	bh=K3EtgI/cpHha1lFDJVkM8/Ye1EWxmw309IJRLgweIG8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=g01q0BMawr1f49ZLSNc1uwtGcnAsQZCKa0GRtcZzyNsE9E8ZQHMIoOkiIilSCWChF
	 GItuwA8/5IuuBbakxFvLEm2rl8KAYtGv51hD9Oadqi4fGrRqV6aBpKrh1mKPhhP1UF
	 J8D7/0khRUAucupINyeFiSXp9lRdeBElLlLiwT6J0w+9a9KB2ywh+TSGrL0kM96k9I
	 APPsgZ6k8WMZ6IP8Cb7mPjF9/RSDCPIx8RnSJCTu/o8PfacbA3Zf22nDRCGmFKJdti
	 ehraBDYYX9EZd1oZF/PhUx88+biYdG8dkIjhHJVdI18su9c1ExoUsRR2LwCtntNjmM
	 DLU6YgqFAPgRQ==
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3acd239776cso126715541fa.0
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 06:29:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFvdimah6hnkpKpKF8Fo/lnBLmHlSyEuGv8rsaSKgep8rMaWL7ZyMGqqnzc7RjAmOPRdY6DvvNl7Fb8Ag==@vger.kernel.org
X-Gm-Message-State: APuU4Z/IItCoN3jfjNUuJAdJ/cwfGLFYxcbdHU83L9fhw8We5tPKUPVK
	EyuXHwwTooGg1AXSNtHA9QQjoKcM3R2Or6p/ie8o8JQmHYj2VUYu+la23N+KmulWXI4Pldl43xj
	ICEI+y2iInw8RES1hOw2k/bk8LefjrtA=
X-Received: by 2002:a05:6512:3043:b0:5c1:ac74:db7a with SMTP id
 2adb3069b0e04-5c1bc67f0edmr12429255e87.4.1796308177571; Thu, 03 Dec 2026
 06:29:37 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mali-c55-irq-supend-resume-v4-1-74cbed02e1c4@kernel.org> <axArDhcm7k4WfU7x@zed>
In-Reply-To: <axArDhcm7k4WfU7x@zed>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 15:29:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLn+TNM6Bm4LHvydkqvZvL=4CU1O3bSqEpWOX3eojm=htg@mail.gmail.com>
X-Gm-Features: Aa3M54q1CeiY9EJYCmvs7AvQnzGIUOyd8JUXsyZgtIzC9VCborEyzDsI1uZEwgM
Message-ID: <CAD++jLn+TNM6Bm4LHvydkqvZvL=4CU1O3bSqEpWOX3eojm=htg@mail.gmail.com>
Subject: Re: [PATCH v4] media: mali-c55: Keep IRQ requested during suspend
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Li Youhong <dayou5941@163.com>, Daniel Scally <dan.scally@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, linux-media@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 3:31=E2=80=AFPM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:

> Ack, I feel this version is easier to grasp, thanks!
>
> Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

Thanks!

> I already sent the PR for v7.5 but maybe there still is a little time
> to sneak this one in ?

Maybe Mauro can apply it directly?

Yours,
Linus Walleij
