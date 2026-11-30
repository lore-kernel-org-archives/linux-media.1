Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796058551;
	b=t6Sy1dgZqfnHxfaBnPFooua7qAjuqhmWUac70nItkvRZkenjw9r0uEVTB7I8Y2y/LiS9
	 WK2Z0mSH70//PIiXpZw6cJbKe31fPZ3+jFDmaFJyk/+FY5X195TYjihsXo9Tt8g2fOH/a
	 jNP4QslWTU2fIR/dUX5LbxMsRrP9AZsywu36qz436kVLCYutz4V5zLyLbzaX7E4xD/X42
	 rqeVddgTo1K8kEhUIOwS2TTkeyyKHu9zLp29xslgcZ7p9XUG0GNogNO8DW9WQtjE5qoDV
	 SxVK3l6s20u6LN8jwU8ZIJ9X7Q1ZuEJkzxSHrEWvL+qLl6h0Q7nfha9MO41MvGMoEmA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796058551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
	b=03LzkveJ6TF92mCceTbCTWD+I5Jn+wGXdyG2pwsOR2ht2ai5/cE9rTu2dyycSseLNht5
	 f4/jhz/GaUkHsT8GhzgNV0EbiXmE2J1vD4ZUZ7jHuuIpC8waN9/8+NvDrXT44GqRTHNhy
	 ytLAgx4IInUp6ml76E9p+BwuLjtqdTG/eTQbrPtR1tISdUFYu7cWC8vM8FS51CEU9jyHs
	 QW/6baa/3JiG3qusa2SZ6iR1ecFnzBcg70dfJYu1LzHAwbp+NY5F6DrtJ5kr3ZyEVEoaB
	 uAOkLJlwRIggMaQQwC5DScmYLXCnwSBj+N8+k6DeXTnq0yVmPteN4omjA/xKSwkAqcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=petrkr.net;
	spf=pass smtp.mailfrom=petrkr.net;
	dkim=pass header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tJB9vcIB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.170
Received: from mail-lj1-f170.google.com (mail-lj1-f170.google.com [209.85.208.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FFD4606A32C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 17:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FFD4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=petrkr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petrkr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tJB9vcIB
Received: by mail-lj1-f170.google.com with SMTP id 38308e7fff4ca-3adfc004920so104361091fa.3
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 09:09:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796058548; cv=none;
        d=google.com; s=arc-20260327;
        b=NifcE4pP9xdgGwlYf0YptAcmw93lCfspVLjxqIxlsBxaK3aI4TuJwiiM3mrhH783Pn
         brmrxuyVtfSVK5kt1X9J3wHS0ggB1jjKUCydLdyIhqGCFfRw6a4A8MuvnYq5ZItTrocC
         2LxehauEzBb9mHYbsJ1Ho79p6ZJ7+ikIWlQFv9pHBc5bBfv5WGt/Cr8Y6Q3MHqaKUD8P
         0xic2eg7+zc3w3qg0C954J+wK+wFGzCEfXi7R53LOKj6oqZI6ksgKuB7nPNoeZ2swnrK
         BUyNceUehpSohI6mwxolnZvU32DVxHvffmSTbrnw1x0hRwR34auzFYANnYzfRDX1va9m
         g9HQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        fh=Z8MgY95+J8pUnkCnOHTs7+RJA6rTbid9q4z8IxdHfI4=;
        b=KZqROBj7M0qduQCiZgK0USTOXowmojJW4iaFebpGa7e4IbvkXKowCr5M9VO8vh4rdo
         f+xoS6ylO1GLKry1YYil7RMurUS04hVf5kDLzemPnJzRr/Ywh3TF/OGPwvmKqVgAp8JM
         Kok9DdS049jwyWCKLPBivP1eHltdsjb/YATfCQzFHtTmfdUdOW6J34rkmzlUsKRyVPPg
         ChWZM3u5PSuGWx/X/RlZdjiETnRxjTJPT6EWWHADnuw4FPOsXnMia4pO0D1gF4VSPwEO
         YhH7tVj68exPWQlS6YbNu34uzaPv27UDEkF16VhwoTNUuKpos5MoAjsEz0k7p7Ns8Fek
         qzgA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=petrkr-net.20260707.gappssmtp.com; s=20260707; t=1796058548; x=1796663348; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        b=tJB9vcIBhkmMoJNiW3grKqNhWdabZMHw8auPQVqmHuFadagxrdTeKvGJuoZjXBhdwh
         2hSS+MPJBcRLOi7SGlOaJl3JsW7LSPV2rzQQw2qTeJXtlSFJik0KWAY3WC4wZjVJTU52
         E/jX7Adf4bno1vKJjIHHqe59zmPdtnl4n7Xc5m5tTxoi4SBouA6ke9s9WmIV+WCDH+na
         dc0FEc3PjxSfGGuVXqxjIX6RJh9uFCAwaob+2ka2UEeaf0QVskLuGZLNml2QTOt6hYrY
         4VqXN6bxGGFw/0pCPajQFAwGc/r8p+7qF6+d7EVcFKG/SyOt7/vJEinnau1X6RTapa7x
         0PSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796058548; x=1796663348;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eesOgrKpgobmM4Ol3UEy7mrUnX5KMP2rtSmBdVV8D6Q=;
        b=qtjGSJY4IgPfo4kmHUSxFHr7hpKd+uKI0JcgEjyiG13dmbKpBGgt6ivNCbqSisOTZY
         7/35nBaTcorC8mCcu52M0TenuHmyaK6QPi3bLfHijbhdM//ViiOExNNsdHlWYvUbyIPf
         C6lea6wzTLQBKtc21rnaonQrbec/COIAwOvW5WtyB7sNVjrWXE7Ty7gsiJLz340kBMsi
         ymGmZDmRZbha9+7BZX2kyKv1mHGW1kajHCGTlf4CcDrMDB0/jxMP6GOwIMjB5M58sn2r
         73FFyjvq4Owaad1OJhD+I8XNj72HCGWtuy5xglZ/VDGFkFGoQgOnUJCekEehMxqAzZ++
         FIMg==
X-Forwarded-Encrypted: i=1; AL+hErFZbkcnyY8K5aEJqRC+rpicUmhgFoaG4niTP6KIYOANN9JgtA2veBJWZ4Sj6AVjRhBRF8QxF9solpdyTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+iTuvQG2H2g2g1oIqz29ZVvT8AwyeWcAsua5PGd7B3OBRbwJFL
	eQDjCvkR3KchjkVGMDbg6giSnvrYmBK63z0KNIgm+/pvpHz9jGOpUl7eC7uk+aBf/TLNQk17CzF
	4i/fvmCKmkTVtZ2xP7KJFmAaofp/RlGi5PSU26oXZdg==
X-Gm-Gg: AZFdTZcJpuw0Mt+V+mOC1SiNYYof4fKkKY8j4/HpGx8k4fYpPOcoUx8EGCufbbuWq+g
	KGIxsms6gxTg6mlhf1MBeHSdk19MPRBiOF8fw5nzqHWvfxvqE4kdknj2q2+Fkyv1sed/8SaISrj
	9QJK64Y6BFvkZcOrlOuEz5RHZTd+B0bsSVGGk1e3SULowUGxOoh3jQI1/EY1B/o5SVOPqeix3/l
	0OwujE6yYFekRtMPI9snBGXXmzi60zPFEiUqlBliwmzoGzlapzGgo42XeJ2mpUyGWaizlheKkQa
	VSht5fxYcTGR6xVknQiLQ+GBkqBaXhIEVVxSgFhe35QKZD9nz18OJ7BtOCS2RQhWam47JdTp0rP
	NtSQdpofX8WYCtv9T+86qQAkAiLzV3JFZ/y4yDF2abVlk48XcGcLLDjL4fZWqb0+mZiPGFGbjLd
	KAdxU2WPTh8eBGeC7WxhT8SE3plqUaYywlqLjwCZxPiXqXPjTETJKWdj14aBSJiKXOt7qR/J/ri
	2oZ4Y449qdHoSw=
X-Received: by 2002:a2e:bcc3:0:b0:3ac:f164:4449 with SMTP id
 38308e7fff4ca-3ae7fa96e1emr113008371fa.29.1796058548211; Mon, 30 Nov 2026
 09:09:08 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-imx415-vblank-fix-v1-1-0878e9928fd6@petrkr.net> <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
In-Reply-To: <5edd0889-401f-4ce8-935e-582f269e9d3a@collabora.com>
From: Petr Kracik <petrkr@petrkr.net>
Date: Mon, 30 Nov 2026 18:08:57 +0100
X-Gm-Features: Aa3M54oEGb8-e1zXfoeh7yxUCxndLR07KJVELtsKJtr8QYiSnBvUvcJhhV8NnFE
Message-ID: <CAC+H8Q4Dm8dnxCS3zkVK1pyPBm-oJPQ_M8AuvvSAR=wx5oVetg@mail.gmail.com>
Subject: Re: [PATCH] media: i2c: imx415: Use the new VBLANK value for SHR0
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Michael and Sakari

Yes, it seems that patch fixes the same issue in the same way.
Please take it and drop mine.

Sorry for the duplicate, I missed it.

You can add
Tested-By: Petr Krac=C3=ADk <petrkr@petrkr.net>

Tested on a SigmaStar SSC338Q board (IMX415, 4 lanes, 891 Mbps)

Regards.

po 30. 11. 2026 v 9:29 odes=C3=ADlatel Michael Riesch
<michael.riesch@collabora.com> napsal:
>
> Hi Petr,
>
> On 11/28/26 01:31, Petr Krac=C3=ADk via B4 Relay wrote:
> > From: Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> > When V4L2_CID_VBLANK is set, imx415_s_ctrl() writes the new VMAX and th=
en
> > falls through to the exposure case to program SHR0 =3D VMAX - exposure.
> > The exposure case computes VMAX from sensor->vblank->cur.val, which sti=
ll
> > holds the old value at this point, because the control core updates
> > cur.val only after s_ctrl() has returned. SHR0 is therefore calculated
> > for the previous frame length. If the exposure control is not written
> > afterwards, SHR0 stays wrong and the actual exposure differs from the
> > requested one (for example when the frame rate is changed).
> >
> > Take the VBLANK value from the control being set instead.
>
> This patch:
> https://lore.kernel.org/linux-media/20261018-fix-imx415-vblank-exposure-s=
ync-20261018-v1-1-920383f39185@gmail.com/
> was submitted a while ago, can you check whether this fixes your issue?
>
> Best regards,
> Michael
>
> >
> > Fixes: 3bcae55ab96a ("media: i2c: imx415: Add read/write control of VBL=
ANK")
> > Cc: stable@vger.kernel.org
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Petr Krac=C3=ADk <petrkr@petrkr.net>
> > ---
> >  drivers/media/i2c/imx415.c | 9 +++++++--
> >  1 file changed, 7 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> > index 7bb27bdf1446..282dc0c3e021 100644
> > --- a/drivers/media/i2c/imx415.c
> > +++ b/drivers/media/i2c/imx415.c
> > @@ -697,6 +697,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >       struct v4l2_subdev_state *state;
> >       u32 exposure_max;
> >       unsigned int vmax;
> > +     unsigned int vblank;
> >       unsigned int flip;
> >       int ret;
> >
> > @@ -715,10 +716,14 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >       if (!pm_runtime_get_if_in_use(sensor->dev))
> >               return 0;
> >
> > +     vblank =3D sensor->vblank->cur.val;
> > +
> >       switch (ctrl->id) {
> >       case V4L2_CID_VBLANK:
> > +             /* cur.val is updated only after s_ctrl returns */
> > +             vblank =3D ctrl->val;
> >               ret =3D cci_write(sensor->regmap, IMX415_VMAX,
> > -                             format->height + ctrl->val, NULL);
> > +                             format->height + vblank, NULL);
> >               if (ret)
> >                       break;
> >               /*
> > @@ -729,7 +734,7 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >               fallthrough;
> >       case V4L2_CID_EXPOSURE:
> >               /* clamp the exposure value to VMAX. */
> > -             vmax =3D format->height + sensor->vblank->cur.val;
> > +             vmax =3D format->height + vblank;
> >               ctrl->val =3D min_t(int, ctrl->val, vmax);
> >               ret =3D cci_write(sensor->regmap, IMX415_SHR0,
> >                               vmax - ctrl->val, NULL);
> >
> > ---
> > base-commit: 97d73c8251226cf27cc6656b4c542869bb8c69fa
> > change-id: 20261128-imx415-vblank-fix-32d83a43da46
> >
> > Best regards,
> > --
> > Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> >
>
