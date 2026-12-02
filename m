Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796218576;
	b=0Rc99CGlaDc/8MOG5UURBiYqMjzUeg4yv4PC+RqyO7Pts9jhW5cwFPWP5ZKvdGX/9eHa
	 p1VwUOazq+xHKLc6+v+7NUb0aPGrI57uYF9TXvtpc2fgR6hTFDOtgeah+6VadubkQHUaY
	 fyGLDIFUDCzYZOZb8PaeAw4APWu9MH+TpKj3Tb2MDTVIusvyCWS4jsCWHDD/fEAb7xMh/
	 M2X5/MWMYt+nxS3tP6m+ZLF0f2lws5sNltKjT0fDZr2TIolY2Nu1exJf0/nD1K3Ps0xwu
	 VVaOsvKLeB8pDtnNgr6Ifbc+ncxfl6z6Y+Dl9vJvVTdDWkx+UeyoADWfSn4Dtcj3i3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796218576;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=KeY74l8MTDmDj6dPjE/ebKnwcusrD63wlF6KfSkaOw8=;
	b=VN5EyA7HU5/b5xyrLNnHvs6h8XeI203VAVVE78bA0UXVaaaELz4E+b1Zj4fHTSidgFkL
	 B3srPUmEPBu5J3R2A3cdtZB9GF0DfigmVzqEiOMyob8dV6PQwwFGoujXnBv0ZGcV2EaGc
	 WuvI4SeoEmvlnqT1tbxmBCTrT2LNZhHzT11DQ/5EiKbHidlHPSioYW7fOOMdl56FNxX4z
	 X+mTdiDxNjOVpzP1SJtMYEojXjtwJYxPO7EqCBWt9PFwhNMFkQu25QsAt3AGRMiod9Isw
	 EgGoe8PgbSvOedvTE25wgMsx344KvmU3MXlMZFpHWxTWMQrApEAUk8Pv+l/wTt7uNzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=petrkr.net;
	spf=pass smtp.mailfrom=petrkr.net;
	dkim=pass header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCsYHlxb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 576F7606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 13:36:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 576F7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=petrkr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petrkr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=petrkr-net.20260707.gappssmtp.com header.i=@petrkr-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=jCsYHlxb
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be4fea434bso12028549e87.1
        for <linux-media@vger.kernel.org>; Wed, 02 Dec 2026 05:36:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796218573; cv=none;
        d=google.com; s=arc-20260327;
        b=PyW6VAfDXBlSZnkL5i5noJMve4R6+khDp8myVQhcGo2DJGDEe9j/LZGtzjgplBmdBS
         J+FEhf6Bvfrr8nzwc0lfSKwV2+eKnBbdx+/LXb31pZujy4ItVm5NsYPMbN6iSAqamLKn
         SWPrOkcQt2n6orHDuWOmJeA0JLjYWUG3v1m0czwxU5jNVRbn2vsAqbdjwn3KopLUFK/5
         XJpO+Un6T62oy8IxCh+Mpzdh/yV+rDso2uDr+qZ2AnO/pZGEQZgPIwVuMIS7qvW7hiF1
         viKkcSFKevFW+fcFRuu0P4UJPcrW4+sBEvlmP31nLyGGfCyRBSJ+2MM1qmIpFNWC2Ect
         jn5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=KeY74l8MTDmDj6dPjE/ebKnwcusrD63wlF6KfSkaOw8=;
        fh=ZgBwfLZAm+Nj8ENrUif1zWV3uuzxz0rezdi/n4edYc0=;
        b=GIw/HKqO0U9Meecighj5Xr6Xfy7d6pc4N+yj6of1FsFeA9Mcuok7PJtrVekCt+QHAp
         omuKKeARw55G68+QGtHrpQJwUc6RdflAwQ7dPCm+ft1TCz7ihrF+9hGhEaodeZhA/0+g
         7u6HOD3LpOkNCUwSKLO7BYXHKarqZ5YuseqGZ77SRmOdV7kIZX5dWMW3aeLCXUPNVQzI
         ZjIzkNgZxmU5zDWFa/9Ln0a+j6Jx5KIHqq39vkZGxg9j7/wk+N2uhNVvWqYtF9aLJpCw
         G/iEpmoX1Frw48Vt4PQcM+sF40rlDmfwz/MifSseG8WS3ZJWk1z1vDsO3Fb3Kgi+xsZ0
         GATA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=petrkr-net.20260707.gappssmtp.com; s=20260707; t=1796218573; x=1796823373; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KeY74l8MTDmDj6dPjE/ebKnwcusrD63wlF6KfSkaOw8=;
        b=jCsYHlxblsseAwoo8evL/SYFbyjTFvSMvQhDfJzUw32uySwfDuyIXS9RqlmbyKPkPG
         TNTlj5gz5kRqRswXGNhQHMl6X9Gw1fK+n0t/l2fZoOHItZkU+SL9qcpJbIZYWauLI+un
         XGTXwKAbeS6vEEo6PoWNjj7lcd4Bp+Uz4SAYSj/0mhOq0j6spbTCgA04kgLqBCdkcEUd
         CvLh5+kl4DK+A5W2rljJwyyxoWEQ4B2Pe+pOiIO3q8G03wP8vnQjduublBLZ/GHDzzQw
         TVZ0pDeCr+9sT7XCtyf+Z7zDceq9/P3+ZycI7z22aE3v3hBF1GUf4fvbnfSOuRlQqpC4
         2/mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796218573; x=1796823373;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KeY74l8MTDmDj6dPjE/ebKnwcusrD63wlF6KfSkaOw8=;
        b=IcX2dUQdCJ7MtT5n3rWwpt7kM+W5+m45u5xicE8MeYfYuj7mg4bJ0dX0+DkJoh00/5
         lqhzovBmGaQsGhbcrkBIcjka49omaiL5g64Atw26jw2U57uQ3PtEVGO3Ye14S/Dlc968
         mMrqV/rnf5fygwo05TUDwhLZRjjGzHpLBi+PFLPatUddvm3cq8DqJu4vScIIDXESlHfz
         cA9gJ6j5K2vlDJg4PJUhCNyJsdcBz6m0DK/Ae1Hx1omZun33Hbt8GFUZEP+ZmIqnsgwi
         n6bytF4eKaN3Lafl2kkQQbSlkvs5jS5K94W1JW7KLOrBAqIU17A0RROfgqYCKuELYzBG
         Woiw==
X-Forwarded-Encrypted: i=1; AL+hErHLdjpxQy98qN6/w+FVWZg5lUU9Jd2/GFdCJUPrhpzlGVPXdpYOlXKRT9w+AAlQ7L5byhZGnL21yFHYUA==@vger.kernel.org
X-Gm-Message-State: APuU4Z9EpjYFvWcQ9afFZVqInpr+y0XFH3J+veuNmhUqoIjj1j35Uj9X
	Cko8sFdepXdQq4nHBIGFTtkJRTUf3Vjdk4g1QahQtkynqiR4jQhctfgMoDue2B2/HbVxdVlLE8C
	gCxEgR5uAVdVq3uCnDKJuRypF3X9z3BtELejNRNzBqg==
X-Gm-Gg: AZFdTZejNvpQFzBE/5SEOk3giZZQ8rY9hOUjL2DY/8QvwHpe+aIAjC0/EZk5Qk/Z1LQ
	scgtOqDDdPTA1h5cwG6Z9TYxrlRXh6h/Uld69UYjw4yLB9GjaZqS2eZ5+Nuhzkqq5NYEzZv5KON
	dLjc553HlV5YyCpUrsGCJOREnJ+USBVphjXgfIlDrUnmsiBMqBVecAxmVWJqLIxWNohT9eqAQlG
	QMHFINdZ6cOOC+p3AHQ1Cd7slvL+lyPOSPoJL7lbfwR2b773V4q+tA7KHcLJqKfgN1dVlsRTs/F
	Q851LWjZk6xKU8/WpKKEGud9iAlaTMklq2WK40j4rJu4dYQudRvk0heEUdr0JP38sE4iE6SUE+h
	DcoshJPQOxcrws0t1536M9Sdjz3rdHVmGpeAwxMDYFG7CA9g2litSJ8JWPBOXx6WdpHjpTsFzkA
	8t7FM5Y19QPfdSeRaKZQaT7W4Vo7LuOO7iuA4W/DDYhwy7Lbdjb/NKufWTN+DK1kmiCVLeyFR9S
	mSTS/EzxJx4kZC4puI=
X-Received: by 2002:a05:6512:401d:b0:5c3:38ba:937e with SMTP id
 2adb3069b0e04-5c338ba9530mr5847820e87.13.1796218573306; Wed, 02 Dec 2026
 05:36:13 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202-imx415-dgain-v1-1-f9602627cbc8@petrkr.net> <dab2d7c0-7f8c-4ef2-bbcb-6af7e961208c@collabora.com>
In-Reply-To: <dab2d7c0-7f8c-4ef2-bbcb-6af7e961208c@collabora.com>
From: Petr Kracik <petrkr@petrkr.net>
Date: Wed, 2 Dec 2026 14:36:02 +0100
X-Gm-Features: Aa3M54rjl_AHOfWXveJt__YHTAeHrRDbqiYzH-VJ241FBXT6XvpiRElXAv_sCdI
Message-ID: <CAC+H8Q7S6D9zwUpNbOo+2H+PpxmcVe7gXTCnEHhdesBEARgKLQ@mail.gmail.com>
Subject: Re: [PATCH RFC] media: i2c: imx415: Add V4L2_CID_DIGITAL_GAIN
To: Michael Riesch <michael.riesch@collabora.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	Gerald Loacker <Gerald.Loacker@wolfvision.net>, 
	libcamera devel <libcamera-devel@lists.libcamera.org>
Content-Type: text/plain; charset="UTF-8"

Hi Michael.

sorry,, google on "reply" defaults only you not "reply all"...

st 2. 12. 2026 v 13:48 odes=C3=ADlatel Michael Riesch
<michael.riesch@collabora.com> napsal:
>
> Hi Petr,
>
> Thanks for your patch.
>
> On 12/2/26 02:43, Petr Krac=C3=ADk via B4 Relay wrote:
> > From: Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> > The sensor has a single gain register, GAIN_PCG_0 (0x3090), 0 to 240 in
> > 0.3 dB steps. According to the datasheet, 0 to 30 dB is analogue gain
> > and 30.3 to 72 dB is 30 dB analogue plus digital gain; there is no
> > separate digital gain register. The driver only exposes
> > V4L2_CID_ANALOGUE_GAIN (0..100, 0-30 dB), so the range above 30 dB
> > cannot be used.
>
> May I ask what you are using in user space that controls the sensor?
>
> IIRC we restricted ourselves to the analogue gain because the ISP offers
> some digital gain too.
>
> Cc: Gerald who may recall the details with more confidence.


SigmaStar SSC338Q cam board with its own vendor driver, which I am
trying to replace by mainline drivers, and it uses this digital part
of gain in order to control AE and AWB (currently on dark scene it
sets up gain around 42dB by setting gain register)

Whether an ISP can apply digital gain or not, the sensor has it. So it
more reflects actual HW. I think there it is on user-space whenever
they will use the digital gain part or own path. But now drivers are
forced to use the ISP part only (if it exists).

> > Add V4L2_CID_DIGITAL_GAIN (0..140, 0-42 dB in 0.3 dB steps). As in the
> > hardware, it applies only on top of the full analogue gain: it is
> > inactive while ANALOGUE_GAIN is below its maximum, and the register is
> > programmed with 100 + digital gain only at full analogue gain. Both
> > controls form a cluster, so the register is written once. The default
> > of 0 keeps the behaviour for existing users.
> >
> > Assisted-by: Claude:claude-opus-5-5
> > Signed-off-by: Petr Krac=C3=ADk <petrkr@petrkr.net>
> > ---
> > RFC: which way of exposing the digital range is preferred?
> >
> > Motivation: 30 dB of analogue gain is not enough in low light; at the
> > maximum exposure the image stays dark. The full 72 dB range fixes that.
> >
> > Same register layout elsewhere: imx290, imx335 and imx678 limit gain
> > to the analogue range (79d6b42e139b), imx334 exposes 0..240 as
> > ANALOGUE_GAIN.
> >
> > Options:
> > 1) DIGITAL_GAIN applies only at full analogue gain, inactive below
> >    (this patch).
>
> Makes sense to me, especially because this provides some backwards
> compatibility.

Yes, for actual user-space nothing changes...  Who wants to use only
analog gain, still have only 0..30dB available and rest can do other
way.. Who wants to use digital gain, this adds the ability to do so.

>
> > 2) DIGITAL_GAIN > 0 forces full analogue gain.
> > 3) Values are added: again 5 + dgain 5 =3D 10, still analogue only.
> > 4) 0..240 as ANALOGUE_GAIN, as imx334 does.
>
> If this was a new driver, and if we absolutely need the digital gain,
> then I guess this would be my preferred way. This is because it's a
> single register in terms of HW and a single value that some algorithm
> calculates in terms of user space SW.

This option 4 is actually now littlebit,, how to write in english...
imx334 has the same approach as imx415.. but the driver already
"fakes" digital gain as part of analogue one. Would be nice to have
both the same, but I do not want to break user-spaces, which already
use the imx334 driver as-is.

>
> But let's ask the libcamera folks, shall we?

Sure, let's have some more opinions.

>
> Cc: libcamera devel
>
> Best regards,
> Michael
>
> > I prefer 1, as it matches the hardware and uses the standard inactive
> > flag.
> >
> > Tested on SigmaStar SSC338Q (4-lane, 3840x2160).
> > ---
> >  drivers/media/i2c/imx415.c | 40 +++++++++++++++++++++++++++++++++-----=
--
> >  1 file changed, 33 insertions(+), 7 deletions(-)
> >
> > diff --git a/drivers/media/i2c/imx415.c b/drivers/media/i2c/imx415.c
> > index 7bb27bdf1446..f3feaefcff54 100644
> > --- a/drivers/media/i2c/imx415.c
> > +++ b/drivers/media/i2c/imx415.c
> > @@ -64,6 +64,9 @@
> >  #define IMX415_AGAIN_MIN       0
> >  #define IMX415_AGAIN_MAX       100
> >  #define IMX415_AGAIN_STEP      1
> > +#define IMX415_DGAIN_MIN       0
> > +#define IMX415_DGAIN_MAX       140
> > +#define IMX415_DGAIN_STEP      1
> >  #define IMX415_BLKLEVEL                CCI_REG16_LE(0x30e2)
> >  #define IMX415_BLKLEVEL_DEFAULT        50
> >  #define IMX415_TPG_EN_DUOUT    CCI_REG8(0x30e4)
> > @@ -565,6 +568,11 @@ struct imx415 {
> >       struct v4l2_ctrl *hflip;
> >       struct v4l2_ctrl *vflip;
> >       struct v4l2_ctrl *exposure;
> > +     /* gain cluster, both in GAIN_PCG_0 */
> > +     struct {
> > +             struct v4l2_ctrl *again;
> > +             struct v4l2_ctrl *dgain;
> > +     };
> >
> >       unsigned int cur_mode;
> >       unsigned int num_data_lanes;
> > @@ -712,6 +720,11 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >                                        sensor->exposure->default_value)=
;
> >       }
> >
> > +     /* digital gain applies only on top of the full analogue gain */
> > +     if (ctrl->id =3D=3D V4L2_CID_ANALOGUE_GAIN)
> > +             v4l2_ctrl_activate(sensor->dgain,
> > +                                sensor->again->val =3D=3D IMX415_AGAIN=
_MAX);
> > +
> >       if (!pm_runtime_get_if_in_use(sensor->dev))
> >               return 0;
> >
> > @@ -736,9 +749,14 @@ static int imx415_s_ctrl(struct v4l2_ctrl *ctrl)
> >               break;
> >
> >       case V4L2_CID_ANALOGUE_GAIN:
> > -             /* analogue gain in 0.3 dB step size */
> > +             /*
> > +              * Cluster master, also called for DIGITAL_GAIN. GAIN_PCG=
_0 is
> > +              * analogue gain up to 30 dB with digital gain on top of =
it.
> > +              */
> >               ret =3D cci_write(sensor->regmap, IMX415_GAIN_PCG_0,
> > -                             ctrl->val, NULL);
> > +                             sensor->again->val =3D=3D IMX415_AGAIN_MA=
X ?
> > +                             IMX415_AGAIN_MAX + sensor->dgain->val :
> > +                             sensor->again->val, NULL);
> >               break;
> >
> >       case V4L2_CID_HFLIP:
> > @@ -790,7 +808,7 @@ static int imx415_ctrls_init(struct imx415 *sensor)
> >       if (ret < 0)
> >               return ret;
> >
> > -     v4l2_ctrl_handler_init(&sensor->ctrls, 10);
> > +     v4l2_ctrl_handler_init(&sensor->ctrls, 11);
> >
> >       for (i =3D 0; i < ARRAY_SIZE(link_freq_menu_items); ++i) {
> >               if (lane_rate =3D=3D link_freq_menu_items[i] * 2)
> > @@ -814,10 +832,16 @@ static int imx415_ctrls_init(struct imx415 *senso=
r)
> >                                            V4L2_CID_EXPOSURE, 4,
> >                                            exposure_max, 1, exposure_ma=
x);
> >
> > -     v4l2_ctrl_new_std(&sensor->ctrls, &imx415_ctrl_ops,
> > -                       V4L2_CID_ANALOGUE_GAIN, IMX415_AGAIN_MIN,
> > -                       IMX415_AGAIN_MAX, IMX415_AGAIN_STEP,
> > -                       IMX415_AGAIN_MIN);
> > +     sensor->again =3D v4l2_ctrl_new_std(&sensor->ctrls, &imx415_ctrl_=
ops,
> > +                                       V4L2_CID_ANALOGUE_GAIN,
> > +                                       IMX415_AGAIN_MIN, IMX415_AGAIN_=
MAX,
> > +                                       IMX415_AGAIN_STEP, IMX415_AGAIN=
_MIN);
> > +
> > +     /* digital gain on top of the full analogue gain, 0.3 dB steps */
> > +     sensor->dgain =3D v4l2_ctrl_new_std(&sensor->ctrls, &imx415_ctrl_=
ops,
> > +                                       V4L2_CID_DIGITAL_GAIN,
> > +                                       IMX415_DGAIN_MIN, IMX415_DGAIN_=
MAX,
> > +                                       IMX415_DGAIN_STEP, IMX415_DGAIN=
_MIN);
> >
> >       hblank_min =3D (cur_mode->hmax_min[sensor->num_data_lanes =3D=3D =
2 ? 0 : 1] *
> >                     IMX415_HMAX_MULTIPLIER) - IMX415_PIXEL_ARRAY_WIDTH;
> > @@ -857,6 +881,8 @@ static int imx415_ctrls_init(struct imx415 *sensor)
> >               v4l2_ctrl_handler_free(&sensor->ctrls);
> >               return sensor->ctrls.error;
> >       }
> > +     v4l2_ctrl_cluster(2, &sensor->again);   /* again + dgain */
> > +     sensor->dgain->flags |=3D V4L2_CTRL_FLAG_INACTIVE;
> >       sensor->subdev.ctrl_handler =3D &sensor->ctrls;
> >
> >       return 0;
> >
> > ---
> > base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
> > change-id: 20261202-imx415-dgain-000c89ba284b
> >
> > Best regards,
> > --
> > Petr Krac=C3=ADk <petrkr@petrkr.net>
> >
> >
>


Best regards

Petr
