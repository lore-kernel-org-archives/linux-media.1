Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798006694;
	b=Qtw/iRVnTHP99t8OAt+NME4QhcP5xXyfY42uHzpE5QICwfKVuu+ojObduIMVJcgoOuT2
	 oNRT0PigWiilzTaRVY/RB0d6jhQrg97IxGRC0LOcZkGAQmGt2/vOdcebvVJPdIrjn26mz
	 tO5wv5aPRviRoziZt/Zwo2zxecJ4iPdkYts1XOlwmS2OAmFojO5kZPPe83aM4xKAQhSyW
	 rBBtnlTpeO8zsUeMS+ZcY42YlxxjP/RipSt6OB3vHelC261C6AJgWyXdNofG8k7ifpRfu
	 sWea5p6CQXZQwp6a/DXDiLnURzfc2myiXyGuUmOzhL0/PSvlV9vFpbwoRpZ7FDbeEpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798006694;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HKaIUoLmPwy+9JeVpMVVQMEHISLXwTSEJQo1i33kXGM=;
	b=ejQMALQNzgIVOACswS2odubeTPfp8E1vC7bTVbcOJ4KMn3WII2Wp8KSEVVLKF6wY13Iu
	 8QeuafrMo9dl6abc7uIbhqrWid8eiUeoayrOocU2AVXZi1Wp2MVTsVhReWRgEvyRcYNVX
	 GWMLauB5t8O8+hguWenZIMTJqZ8UFvQJEfYgE7bskhVbTJK9HsbOkDJjLcPdGnqdn1k0u
	 Od9iXM270mzd+6WNmXjlqzypWC8bz12m2XDcTx43OQsWudYxLZOKtUaMJCWbdUfB5Jdpb
	 LQnlop2VBo6f8Sx/L5s8afB6vxA+6rmCLvV879BdvH5CziJ9p7TjHq2guTMSo9B7K3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VieJrs/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727B9606A333;
	Wed, 23 Dec 2026 06:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VieJrs/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE9B71F000E4;
	Wed, 23 Dec 2026 06:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798006694;
	bh=HKaIUoLmPwy+9JeVpMVVQMEHISLXwTSEJQo1i33kXGM=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=VieJrs/6HEKu87evxADkGmcItLsJE7TJPHElbe/3YEsRz4zKJGJn7KWJOtMyrxgg8
	 qxeUFkjv7HTvUobyziTWrXJwDE6tne8gZQWgENmprWmYpV0rHth2jB+b7j6VFCJRTS
	 oLn3ZDWx4pxEYJmeq+oDEZTS58IoMJHr5z/earQXf0l+qTPHqP7SBXvb7auOTnelsa
	 imVDmpSo3yJomRvjBfSZpF0iUbpCaHH+XTN1e7B7L7x4f2p2m8kI+x4Otf8JJq+5BY
	 vsPOQOVmvGjkts0UrTAgw4D7LL8D7NX6XMSVvYVaXmePvYB4TS07eWdnEy+d1nCz9Z
	 OPNbNrf01T60Q==
Date: Wed, 23 Dec 2026 07:18:09 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>, Hermes Wu
 <Hermes.wu@ite.com.tw>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton
 <akpm@linux-foundation.org>, Linux Media Mailing List
 <linux-media@vger.kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: Re: [GIT PULL for v7.5] media updates
Message-ID: <20261223071809.3cbfaed4@foz.lan>
In-Reply-To: <CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
References: <20261219165855.4e4afaee@foz.lan>
	<CAHk-=wgkJXcdv=KDdv1nxmm6AiigEB8TjNA6QBV=0ZzdGigp-A@mail.gmail.com>
X-Mailer: Claws Mail 4.4.1 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue, 22 Dec 2026 11:49:06 -0800
Linus Torvalds <torvalds@linux-foundation.org> wrote:

> On Sat, 19 Dec 2026 at 07:59, Mauro Carvalho Chehab
> <mchehab+huawei@kernel.org> wrote:
> >
> > Hermes Wu (17):
> >       media: uapi: it6625: remove the driver-specific audio controls  
> 
> More notes from my trusty automated side-kick that I decided I should
> try to use this merge window...
> 
> This would seem to potentially break user space.
> 
> It seems like these driver-specific controls were new in 7.4, but if
> people notice, maybe the *standard* controls should be back-ported to
> 7.4 so that you don't have people who start using 7.4 and then the
> controls change?

Hi Linus,

In this specific case, driver-specific controls:
  - V4L2_CID_IT6625_AUDIO_SAMPLING_RATE and V4L2_CID_IT6625_AUDIO_PRESENT

were replaced by the standard ones:
  - V4L2_CID_DV_RX_AUDIO_SAMPLING_RATE and V4L2_CID_DV_RX_AUDIO_PRESENT controls

On V4L2 apps, controls are dynamically discovered, so, except if are
out there an application hard-coded to use the it6625-specific ones,
this shouldn't be be noticed in practice. That's specially true for
controls outside the "standard" range: usually only embedded apps
would rely on them.

Hermes,

Could you please double check if there weren't any apps with the past
controls hardcoded? If there are any, then the driver should likely
be mapping the it6625-specific controls into the standard ones, perhaps
adding a warn_once notice for the app developers to fix it.
 
> IOW, maybe asking stable to take
> 
>   4ea8c13d30f5 media: v4l2-ctrls: add DV RX audio sampling rate and
> present controls
>   2d80995a1329 media: i2c: it6625: use the standard audio rate and
> present controls
>   62dfd7c0e599 media: uapi: it6625: remove the driver-specific audio controls
> 
> would make sense (I didn't check if that's sufficient?)

Backporting the logic that added support for V4L2_CID standard
controls makes sense to me.

Hermes,

What patches are needed to be backported to 7.4 to avoid future
usage of the it6625-specific controls?

Thanks,
Mauro
