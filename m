Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211404;
	b=h9Gr/r2d04kcC6q2FXthHBPOPo5xKtPsn0iqjLPGXhXzXBYRNLb8rHZHSj1AiA3kS3RW
	 DELDn5iJ6Q4gnlv1U/JId+aku5U+rPnj53Cypc3h2H8PKbN9KrJnl1+tCwCLvyTnOb59Y
	 NTm71LElh133DfsNOb/zo2SUhiQxzywkAe5R5Oy8WPoHRHfj1f8kWnwPJ+V2IxGjYH9Ta
	 4SQc4+XgxXfvOCHZnTWdV7BgHL4HLO+GFvZFoWWsUYKHmfnOs7jfDBdVnDvSHf22i0x78
	 d564K+QpAlVMAqhhSYo3sA6mCgZbA/Kokx1ejEDSh/0mTO72jCYieEC9eClfLw1Yc1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211404;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=iAkuKM4uf6dFnPM/YOmisld/1KQXIzGAsVaEJEjJvto=;
	b=UJz8HFTX+KhmKwa+G6V2lZtY+CbziNmOe6U13BzsFofjXaOhaknOWCcsRsHF09GR3ezB
	 USEBUoAycE5dLQcnwpFE3lsECEL3vJlnZmx/CoE51/fhRejvDQvBXKetKJjwiWGhBe+s+
	 0uVsSNnHx8Zrt+9wyGDUFnFKD5Cin+F7ZQ72XrPpwwwTp65ZY0qmPxMwFY8ukqWpyhdhF
	 bvDYYlWx5Bf7LkofgL9L9klcr+Uo6upWGpoImnGLuxRgchDHOv1mqce5Wo7od2xnkCzpI
	 CoiTEXly8iHNrclzVtzwZBNAMzCX4cbKeuRSQy4uHvsAhBL90XN1y7mOyCQEekhEPwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq++r6Ob;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E678606A681
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lq++r6Ob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E8C7C1F0093A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796211403;
	bh=iAkuKM4uf6dFnPM/YOmisld/1KQXIzGAsVaEJEjJvto=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=lq++r6OblcQxyWO1ktHgOxNsWGxwINCWqsy4oipef8vKjD0LZRbFOfcQS3Lx6vRJb
	 PAVCE1hr6/naCTNaiWr+OP3ywSCOImpHSgWqTPVRDyWl4NL4JaooZEMRSRn+dSGQAk
	 LmRqcPZSALed+ZcgVeSFvzwLLjLl7iciHzshpsAHXxVZKj6wPUxWE0y0g5DwbGVpIf
	 3psATpZQLLBY1EFah9bNJhOq/0IwaDqQjqL5T5jJHTfrXsSfwsJRL53EmSTL0XFUTn
	 R92b02+ti+jsDsgi0c1bVJJOuQeH9PPvqxVnTqXZk4P0BCme9PaAaMEL/UUwOn+o2S
	 o5vG3MF7dvhyw==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c14a204305so8703679e87.3
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 03:36:43 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG7AglJpAaIBCzpyiL+ayO3SA5YPssDz4HBXqaJTCp1W/Cq6zkck4M/Na3+vX8c5gn4bcs82XLcSku8gQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+vuav6JXRHyd1HWGcFrYknXBDsm/ekXjpaCMKIOBKVlBtqvYx7
	NPXWGufpcDT11srNIWSM5tfCggSmi6pl7q4GWb7qG9LVoRbI+Wv3ktMT5P2jRPm4D5iVE0jMBgA
	z5dkLPzs90+gR0c7OS4rEtpjT0Wq18y4=
X-Received: by 2002:a05:6512:39c8:b0:5c3:3614:22bd with SMTP id
 2adb3069b0e04-5c33614234cmr6999938e87.23.1796211402703; Wed, 02 Dec 2026
 03:36:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261027-mali-c55-irq-supend-resume-v2-1-759b3f5b2cfd@kernel.org>
 <avMP-y1B9K0cp4M8@zed> <CAD++jLnuS9ZE8mRwkCizsqo3f40s5etqOJAUqLJNsCtE5eEkDg@mail.gmail.com>
 <awP0mKeNtrJj8zh6@zed> <CAD++jLnTCEPKG5hNtfQ8rbijxF8nsk3H_K+R4H+f1HJak3Dhvw@mail.gmail.com>
 <awQYXLhEd2royiLw@zed>
In-Reply-To: <awQYXLhEd2royiLw@zed>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 12:36:29 +0100
X-Gmail-Original-Message-ID: <CAD++jL=j31WRk=Lp3YsyYLqkwWX77e9DnGNBEtn3QZPk82UFWw@mail.gmail.com>
X-Gm-Features: Aa3M54p8NHb2nCFnoLfxKSZqixJPQb-Y4NQx8BbY20Vjg8cBrU4tkVAQrdTflWc
Message-ID: <CAD++jL=j31WRk=Lp3YsyYLqkwWX77e9DnGNBEtn3QZPk82UFWw@mail.gmail.com>
Subject: Re: [PATCH v2] media: mali-c55: Keep IRQ requested during suspend
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Cc: Li Youhong <dayou5941@163.com>, Daniel Scally <dan.scally@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, linux-media@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 23, 2026 at 12:12=E2=80=AFPM Jacopo Mondi
<jacopo.mondi@ideasonboard.com> wrote:

> > An alternative is to call pm_runtime_force_suspend() before
> > free_irq() so you know for sure the device is powered off,
> > I can try this if you like it better.
>
> Reading the pm_runtime_force_suspend() documentation
>
>  * Typically this function may be invoked from a system suspend callback =
to make
>  * sure the device is put into low power state and it should only be used=
 during
>  * system-wide PM transitions to sleep states.  It assumes that the analo=
gous
>  * pm_runtime_force_resume() will be used to resume the device.
>
> Do you think it is appropriate at remove() ?

It seems this doesn't really work as I wanted because the
force suspend is designed to be used for runtime suspend only,
as it has no effect on !PM systems.

> Is pm_runtime_force_suspend() different than open coding
>
>         pm_runtime_disable(&pdev->dev);
>         if (pm_runtime_status_suspended(&pdev->dev) {
>                 __mali_c55_power_off(mali_c55);
>                 pm_runtime_set_suspended(&pdev->dev);
>         }
>         free_irq(mali_c55->irqnum, &pdev->dev);
>
>
> Is it different because of the dev_pm_enable_wake_irq_check() (which I
> don't the purpose of) ?

The open coding is necessary because of the !PM stubs as it
turns out.

I'll repost a v4 with just changes to the comments so maybe
it's a bit clearer...

Dealing with sporadic events from the framework going up and
down is also a bit dubious but if we don't handle them the AI
bots will go bananas and it is indeed a theoretical problem, I
guess the framework could be fixed to not create this ambiguity
but I'm not smart enough to do that :/

Yours,
Linus Walleij
