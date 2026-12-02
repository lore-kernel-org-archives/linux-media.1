Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216382;
	b=J56254ZC2Ec4uP/mKTUp/MXCXYqRhlzYqqv5S4/Zcv/fdwnFuAyAKh1fc2PvOImZJ0Uo
	 pD3j8g9KoYe2etJXT2aRkn7sI8aFghfmOgc0p16sISO1kfu1f45mAkKnQLK3nY7VYljfp
	 AhvwObQK7wC/MYLaCtQFRIeKh95Ez1HNPAfK4lL0ndZOuk9R8Sqqs3t/2Ei1MQwkTxLez
	 3VYIzC351VHWfRkVwvPTVoMAYRv/ZNMbfwW+EWiwib50Mt9oYZlH1jMmMQIvX/ZFxv3Id
	 Hk//2VsozcFuV+EuIWgqHYIkB69PX5pr5VUUwkhbgUCpqjWqhe/kPYL+B5xCP3DV2Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216382;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ykHT3/HhVy14kUy65oyjffEwzo4TgMuiGumSQfOYu34=;
	b=Ga7Bgqwblx9CMKYUp0/rYzYOY73/YWb/HTTh+PKqYcPh5CfuXOII7x0GhVz/z462rNA8
	 Jb3TP3HeYV8PvHj4WL81RG8cbZZLRZxWUZbGQtEWSV5dfkqtlksu3ic2mt6OkMPFNnIRg
	 6XWtOa0I15wUTzuDoKltB0mxKRshx8k4XY7THDmTf0Yq1hOciGV1VPdaoy1/cKsUjr7og
	 euCOp/fgxWP/TOaHIsSHKywMqSpUtzDRsooxIs7gwPpbVKYQWNNKY5JiR2J52CRB8xRB5
	 oki8wd6ilXciYuzuwVEphbWZQNdBiYCKo/yrMDHSfYiDfWqSL5UMH3+Esch7BQ/LR3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD1qQCTd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03B3E606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 12:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FD1qQCTd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D2421F008A0
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 12:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796216381;
	bh=ykHT3/HhVy14kUy65oyjffEwzo4TgMuiGumSQfOYu34=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=FD1qQCTdcb/MpDB/0fYnyFOwRICvCg56uEswx0PjE6cH6lhTL4T85UaGZ7/A2re12
	 kSwk55x4CWIFnqHL8AThjvFrAdn6raY54DimUY7Vi6WP73POUC9OhVWBAHODyMBxVa
	 pncBWcsx2XKVQrjb49jWc3zYeL0ePvOz2E1Brm6bVJ/UEgHdOyuuk4/fi7U/arvrY/
	 Ef4QAOgfKIZ0XHDX+JqmpgIBFvs9as7V6aCzOSnpbdbjr/fERR4h06PkQPA1KXtOz/
	 gmIwRJpYvQjiSm6ZyL3kStPMwcvwTHQ4pcRyG/REnP6PklGPmphZUmXt7uFE26tzy1
	 9s2yCVFrwVwyA==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c31369ae36so5580728e87.0
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 04:59:41 -0800 (PST)
X-Gm-Message-State: APuU4Z+U3sA7wdA9FS1//XiiudSS9H1g2pl3/MBQ0ra5mLtn/SczH6dV
	iwSyceDcIyp6JLAYfyCfo6lH/FypcqJSMDKFCSmiPmHXMR4jySl13AMuOofeDb3gmRG2Yx8EKtK
	gEqlYidvU4+vxYXRp77w7Pq/ZHMqUp84=
X-Received: by 2002:a05:6512:23a9:b0:5c1:6065:40d with SMTP id
 2adb3069b0e04-5c1bc867b6dmr11246995e87.38.1796216380060; Wed, 02 Dec 2026
 04:59:40 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-mali-c55-irq-supend-resume-v4-1-74cbed02e1c4@kernel.org> <6b10143a.7e650fc9.5f16c.7076@mx.google.com>
In-Reply-To: <6b10143a.7e650fc9.5f16c.7076@mx.google.com>
From: Linus Walleij <linusw@kernel.org>
Date: Wed, 2 Dec 2026 13:59:26 +0100
X-Gmail-Original-Message-ID: <CAD++jLnu5KT+oXU-XBNps=1X=-0B5GkVpOsg3uQ-VsQQuHkpZg@mail.gmail.com>
X-Gm-Features: Aa3M54qIvIKSLEALZ7BfmXGaXIMmHdajTIIQ-uvoGjpwq2GC93lqRpxJZ2doNmw
Message-ID: <CAD++jLnu5KT+oXU-XBNps=1X=-0B5GkVpOsg3uQ-VsQQuHkpZg@mail.gmail.com>
Subject: Re: [v4] media: mali-c55: Keep IRQ requested during suspend
To: linux-media@vger.kernel.org
Cc: Linux Media CI <media-ci@linuxtv.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 1:51=E2=80=AFPM Patchwork Integration
<patchwork@media-ci.org> wrote:

> # Test build-basic:x86_64
> drivers/platform/x86/intel/int3472/discrete.c: In function =E2=80=98skl_i=
nt3472_handle_gpio_resources=E2=80=99:
> drivers/platform/x86/intel/int3472/discrete.c:440:24: warning: =E2=80=98e=
rr_msg=E2=80=99 may be used uninitialized [-Wmaybe-uninitialized]
>   440 |                 return dev_err_probe(int3472->dev, ret, err_msg);
>       |                        ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> drivers/platform/x86/intel/int3472/discrete.c:332:21: note: =E2=80=98err_=
msg=E2=80=99 was declared here
>   332 |         const char *err_msg;
>       |                     ^~~~~~~
> drivers/platform/x86/intel/int3472/discrete.c:440:24: warning: =E2=80=98e=
rr_msg=E2=80=99 may be used uninitialized [-Wmaybe-uninitialized]

This again?

Ignoring this for the same reasons as the last time.

Yours,
Linus Walleij
