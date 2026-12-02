Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796245711;
	b=gle42I3RUiyJ5Isn9BrIGl5Wji384pIq58Ae7O4ERTvpPsejKvMmsNtVO/VIum1IhTZF
	 wE1EcYLV527RPevz7/snOqViNbsFqEk5qw305fm/mhy6SEHz8i+SgDSn/Qfc9UShmGsoZ
	 wekmTIu8kBS1YoeGuGvGwnLt+uXNEdHDptb5JMZ9KqfY7KBsXHWATzUhN0W1cs48GbCum
	 4klndEoPk1wZX2hQxQBaJ7+qeIiQxQzew6moBfkaZajHXn1E3wqOUFs4dhGcxGuTYRcYV
	 7isU0KDNsisBpLTJlYc4DAzYZBHs39z7AK3GzAvL6x5htGvVorLqry5JJogVWqJk+ZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796245711;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=QDLOwfecATTq1WLWYd2hl1Lto5HwYVay1D40RUTcWE0=;
	b=sUQa6tX6JbTJTwu8OfS4AXWB7J5jqN42P6NLWv5nquGDjTOvrkhbUOc+9O4JsarFE1Wd
	 ilm0mk+4BpGG4vg1B9Sag95MBfVWHFFB3njRhNCNWkjncxTI8sVR1porfyjNS9qMC4R3W
	 DqYDGKmySvRUfOFeDvhL8A+8y9R41j99xgr0yOPtn121My+f9MPjYlrAOt+ZxEU3VRK/1
	 1TM7oebg7tg4v9AO2ZHBdLvW7VQF7yBbsA6QDPaRAYUpvdk/eaULaSnF/9mh4lKxLMKFi
	 089Ik/OCxjVQeHgunTRnSP3gSSuDCSTc3YNvfvfyx8wZEmMk7yPI5O7avPLXC4sX8cg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-ernberg.se;
	spf=none smtp.mailfrom=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hbKUK3QG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CF5606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 21:08:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CF5606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=hbKUK3QG
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b59dfe466bso7202589c88.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 13:08:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796245708; cv=none;
        d=google.com; s=arc-20260327;
        b=HE+OAVBe1zn2Tpu+E3/Q5yl4zGmbBSRwFbs9jyAi3+CHjqw6TQaLa7R6c9AZzF+/iJ
         uQh5ByKc4sBL6oCMbbi10iQJDuwPaKhuFFkUMVcwYPE+naWFvYCyZMVr/SrPVS2NYt2n
         Ibw1upbzrianM8KXJS3DFhvvFizNwrDBeRT61jfdGyUPLWSz/xenrDIg3uc4dnU9O0jK
         tjumUrU6FC0UWu49f1HELa+VdhV/pJ7X2wT3OpftRKaouz6sfL1Vk1XRAffApWIIJeG/
         LQQtxPcijcObxgLvtzZm1IJinEsaZzVMWF58lZEWevl/EKxCOQPoqlHiXhJinnBknA0s
         fGoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=QDLOwfecATTq1WLWYd2hl1Lto5HwYVay1D40RUTcWE0=;
        fh=SUHx3lxdVvcKTVR88pDt0PHq6iishJqJW0D71/wP8Fc=;
        b=CK0p/TS89CMgRZaHmIvCRzRDziA3qejRr9SHqdejJqETsTuertaC4UdXI/+oeMBi8w
         /a/oRphrdOVlQAFMxSWigdPjSz2RIsSFExtsgTdpD5lHXTPWVXPExUdgCF2tFjl11W/t
         k/BggiMeUcGpbyu+2tgq11PtSfGYj5YXDcKU9UCOIM/GtezUaHZsFkynDQSt7Hr1glI0
         BOb+tIfmcLBaBTNdPfaGKuAwzZoJy/L9J7WX+hL/XOeCyZjwAOCKkNdIGGY1D4+nEidh
         tM1Y064LAob+UDsg3AiV9Ltr9GA356l51icN18gPZnvdOS3+W/LymRHeetY7dEUzAt3+
         7n9g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1796245708; x=1796850508; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QDLOwfecATTq1WLWYd2hl1Lto5HwYVay1D40RUTcWE0=;
        b=hbKUK3QG3JSTcm8QsUXu4eXEixLPscVmmZ6FDyRYI4+SlbiQUx1kFLUcShwL5l3S2z
         X+Boz7g70nI8d2m073Ux2ht5tUaVE2Mt8Oi89Vp1rU+l8hVSO6luD6/d6fpBc5RdrWqR
         HRXereyybo/FCw8Rxe/IXMRLKNVEAdRXNYFaPRIzbPljms+Iq9KEcxlAOFuElCb0s6f+
         5An8Z1sG7BeayuS2Gwuc1VE6VXoLDZjJ7EtR42Q7sIB34k/h4mjiI6OxXqahNkvWJHeA
         jADC1DM2zdbFHKrcknbSWwEvNXUEdXidleQh8XnWu/uzUsIFuu6iT4aDaStKOBMZYqt+
         am0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796245708; x=1796850508;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QDLOwfecATTq1WLWYd2hl1Lto5HwYVay1D40RUTcWE0=;
        b=tr3mHh6Mh4gTXq6ZheNExk5yI47LGLbeTWqZh2n3vPmZQWIkaKVogeOwrlCpEzW7Tu
         YWWUYujVMO3Qki8hI77+Xx2VBdm1oUCc/iZ4yCUeBrDKScxQJLHQZBz5f0oCQbIgXxp6
         iULUXuDnnrJcIgpFWe6lJb6HF84nTkquBCgTbsMGTYxXhugrv8lGByp/dGG9ijfjWHe5
         TieZO+aasnjEKwrvB1/3C8YNgMqkUhQxSgQIiKtJXKqKip+e48CAZkERTnGnzAuj0nAc
         4pNiBBwLYWKyfr9T4GFzi7/pGjD+tk6Slfhx2z7is3ryGgqoj4M/AI6RmESGjLHK0YFM
         78Tg==
X-Gm-Message-State: APuU4Z9J8kf0mFi12m0BG43buKylYPNUpJ/2paDi03AaxVQuZeAn4rku
	27qdZmqq63O8PO45g7TxShP/enBLniC4FI1cTAttkBwO2MUAOSBhd5f7r7ezBRvp17hCaXxlzhv
	jyFieUVCfLmhxerFaGalpwJT9embBrFu1S2RKVH4cmuyrFPKQX3ZPS/kJGA==
X-Gm-Gg: AZFdTZdL7JV+R0axraXuHxmjQ6hk138BwFxYDfLWpyI0FHvcSCOIkSEoV1o+BYEZ1K9
	+W7RdF2WAIWthzi3fUERgLaKPKwNIBHVIX7wLDvPxINNThL1OYvcPD7Y0GfXPYuz/EW0jsyCaTb
	4HVn9P9QhnnPS1WI1TAIRYD9Mm+YMqD/t4dIDOw8gEfc5rnZOQ6882bMrphRlRo1FVXTFvzxRaL
	mjdOZZ3JCpGopSo3/3mWMV7AbfES4LCJl55co5OF2b1ufiaLpsPX5MKFnHMS5VlJVW85Jp0pbSl
	ptHJupzNOcCXz8XGGmnQsVeWzEABIxWkYfuZHHL9pnJ9hHBJLaWhlKmwbDd4x//HUpKbsMZY8VI
	gnAyoXXo4GKyfcPJQC1+f/09Qw5fIy3pac5OUY0mXvbTXPDwm9KiyOGVI19QzJCayiM41QHtFQS
	0F+CNYdrORgUQuXVf4U871qww=
X-Received: by 2002:a05:701a:844d:10b0:1b5:8f84:57c1 with SMTP id
 a92af1059eb24-1b58f8457f2mr23202668c88.21.1796245707751; Wed, 02 Dec 2026
 13:08:27 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260918164751.3617371-1-j@j-ernberg.se> <68a9ff99-4d8f-472d-9833-f14e825a80cc@kernel.org>
In-Reply-To: <68a9ff99-4d8f-472d-9833-f14e825a80cc@kernel.org>
From: John Ernberg <j@j-ernberg.se>
Date: Wed, 2 Dec 2026 22:08:15 +0100
X-Gm-Features: Aa3M54rgoHx8AGVqUg1POQ8gGVkV2cw-52mUL1FkYs_YpsizPYgZPlgsxhxLPrk
Message-ID: <CAAHg4ZiHAokViMQnq9YR3_Ph7BfvPLJ=fVH4+NMWLv53xRisYw@mail.gmail.com>
Subject: Re: [PATCH v4l-utils] contrib: gconv: Don't clobber gconv-modules on install
To: Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Hans,

On Wed, Dec 2, 2026 at 12:01=E2=80=AFPM Hans Verkuil <hverkuil+cisco@kernel=
.org> wrote:
>
> Hi John,
>
> On 18/09/2026 18:47, John Ernberg wrote:
> > Since glibc 2.34 the gconv-modules can be installed in a subdirectory
> > called gconv-modules.d to make it easier for 3rd party projects to add
> > their own definitions.
> >
> > Keep the gconv-modules filename as is in the repository to keep the
> > structure self-documenting.
> >
> > Signed-off-by: John Ernberg <j@j-ernberg.se>
> >
> > ---
> >
> > glibc 2.34 was released in 2021
> > meson 0.46.0 (added rename directive in install_data()) was released in=
 2018
> >
> > --- libv4l-1.28.1/contrib/gconv/meson.build.old       2026-05-03 21:06:=
00.999985109 +0200
> > +++ libv4l-1.28.1/contrib/gconv/meson.build   2026-05-03 21:08:56.23502=
0477 +0200
> > @@ -41,4 +41,4 @@
> >
> >  dep_en300_468_tab00 =3D declare_dependency(link_with : en300_468_tab00=
)
> >
> > -install_data('gconv-modules', install_dir : gconv_install_dir)
> > +install_data('gconv-modules', install_dir : gconv_install_dir, rename =
: [ 'gconv-modules.d/v4l.conf' ])
> >
>
> I'm a bit concerned about two things:
>
> If gconv-modules was installed before, after installing v4l-utils with th=
is change
> you end up with a gconv-modules file (from the old install) and a gconv-m=
odules.d/v4l.conf
> file (from the new install): can that cause problems?
>

The crux is that glibc gconv installs their own gconv-modules file,
which meson happily overwrites given the chance. That's how I
initially ran into the problem.
I'm not sure how people are using this today without doing custom
post-processing during their packaging, unless most users never need
the regular gconv stuff.

> I'm no expert on gconv, so I'd like to have a confirmation that this is O=
K.

I'm no expert either unfortunately.

>
> Secondly, v4l-utils can be installed on old systems (often embedded) as w=
ell with an older
> glibc version. I wonder how easy it is to check the glibc version and kee=
p the old behavior
> if it is older than 2.34.

We're maybe in luck? glibc abolished the standalone pthread.so library
file with the same release. [1]
It might be possible to find if the sysroot contains this file, and if
it doesn't, use the new method.
Assuming we do want to keep the old behavior for older glibcs.

Best regards // John Ernberg

[1]: https://lwn.net/Articles/864920/
