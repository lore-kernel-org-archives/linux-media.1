Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796285141;
	b=N7koWu+9orJzoTir62cId1xYGNZBb/gpjV31KxGTcNUDn1wYHz38sui2kQ7QRfN/vLMM
	 zGpBM0I1HXByik9xULAYt55vCPeDFNXpnr1Arhj/itS6J3hOEkY6WiO0glDwDSW2L4Ytn
	 g2lHOV4JYWwexVNsd0b9L9YWqZVQZvXV9z1Uw2WiOeVhBf5QZQC1nQ2J5Nl9CRb8qVK3Z
	 85fkpX/Ysbi9BomchPaTSDEQkUPcknsOgC5FtvXihb9T//2AtiTXksDLaR3zWwKk4HpGD
	 tcd3TNZ9qjWXqWzYRneEH9pAXvNhAUKB93JdVoFmWZFI394JE3tG3TQDyznGNYOsW7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796285141;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zU6x/ka91HAj0/Dkkrg4RAO6wOwobVCb5/h19QwDsb8=;
	b=kfXFjJulmoBK3fOqGbPhYahNsWRwd0O5vLdQSoHwpKLN0heYuE2bJjCZSqK8zlqpBaPc
	 8mVtt67TEDx+Pv4i0bRMJzxiPlpV8JYR8JbYSwAjL8gHk7esZsBaz0gm5yx8r3x1D56rt
	 /jw/lvn45f1KXAVYI8TZA8xLA6g61A1c2J/F7dnAQMqV2kUufntfn+HtOARJnVySylPWZ
	 qjZv86qTc+PtJe3jVBqo1ary+uwaK835lXJjVvG/bALkZvCAwP27veefay8uNbObxVhPt
	 eKllOF9VBL3YB+kq4UTho80vSE7ElC8PwKFYDEYT4WrPTCr/yK0OHHsE4HZb5+NjYwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGSvEb2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B395C606A322
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:05:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GGSvEb2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 48B1B1F008A0
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:05:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796285141;
	bh=zU6x/ka91HAj0/Dkkrg4RAO6wOwobVCb5/h19QwDsb8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=GGSvEb2e3jZjRoDTeB7BIkVNLQuYHo1tE8ObWkwS6eAa2e9w4vS3gknXxhjkrkMOI
	 8kICUfC8lJmKgUkKkDWjVmp8KXaUMwDdlHpQXdp0fBewK34mrcJy2iRvsojp51Ldje
	 jYHz5PoRGhMg1JwCuKknkVw8P6TvUeEw0nEAmlbByEayA83+SUOwD/Eztush4HaIbe
	 Wu75FA1FXRnsSDc/9MElAuREiDwX8tuGrkalARcGfYgBHbgBdRd3f03DPDMITbGUKN
	 RcYzaWB9Z8aiSL2Q0sPZEPMK7sHF8azviLG2Sb1y/4oVJb2pEvoUbvd2l+0YkDRDON
	 qr6VOkec/GVRQ==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c126f80426so13138725e87.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:05:41 -0800 (PST)
X-Gm-Message-State: APuU4Z/On/xk2ajp3RsaB6L2koRtZbbknGOYA+oM9k2dGJZx6UDIf0IR
	5IzSKnRgqrAl1jYL5uFVM7unOuQ7zD3I4vfkD3kG+wBombD6PJj0kP6ALjiEE7o6eLpThvJDSwC
	IKOh7pizVzPyrt37NcbQlIJG+EIHuLjc=
X-Received: by 2002:a05:6512:4026:b0:5c3:7e02:c362 with SMTP id
 2adb3069b0e04-5c37e02c412mr187643e87.6.1796285140027; Thu, 03 Dec 2026
 00:05:40 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-mali-c720-media-controller-fix-v1-1-961de9306170@arm.com>
In-Reply-To: <20261124-mali-c720-media-controller-fix-v1-1-961de9306170@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 3 Dec 2026 09:05:27 +0100
X-Gmail-Original-Message-ID: <CAD++jLn_GiBe0d49tGFQvV=_EWvKm5nJ+SFcEdG4zAYfnzbA+Q@mail.gmail.com>
X-Gm-Features: Aa3M54oM99n4V8YZvV6OQvR_6p8JysOaRCS1TiNYWtNfr3NQZiPH38Bttu0AIIg
Message-ID: <CAD++jLn_GiBe0d49tGFQvV=_EWvKm5nJ+SFcEdG4zAYfnzbA+Q@mail.gmail.com>
Subject: Re: [PATCH] media: mc: Reject disconnected pads on an active pipeline
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: linux-media@vger.kernel.org, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	Nayden Kanchev <nayden.kanchev@arm.com>, Konstantin Babin <konstantin.babin@arm.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	laurent.pinchart@ideasonboard.com, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Anthony,

thanks for your patch!

On Tue, Nov 24, 2026 at 5:38=E2=80=AFPM Anthony McGivern
<anthony.mcgivern@arm.com> wrote:

> From: Anthony McGivern <Anthony.McGivern@arm.com>
>
> When starting an already active media pipeline, graph validation is skipp=
ed
> and its start count is incremented. This allows a disconnected origin pad
> to return success even though it does not belong to a pipeline.
>
> Reject a disconnected origin pad with -EINVAL before incrementing the
> start count.
>
> Signed-off-by: Anthony McGivern <Anthony.McGivern@arm.com>

Maybe also mention that this will surely give a WARN_ON() splat
from __media_pipeline_stop() unless this patch is applied?
I suppose this is how you found it?

(...)
>         /*
> -        * If the pipeline has already been started, it is guaranteed to =
be
> -        * valid, so just increase the start count.
> +        * If the pipeline has already been started, ensure the pad is a =
part of the pipeline.
> +        * If so, it is guaranteed to be valid, so just increase the star=
t count.
>          */
>         if (pipe->start_count) {
> +               if (!origin->pipe)
> +                       return -EINVAL;

Should this be -ENOLINK?

I see this is used under similar circumstances (disconnected
node/pad) in the media framework.

Some media maintainer maybe can confirm.

Yours,
Linus Walleij
