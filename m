Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796053410;
	b=ZNNVjByrTCYZPni/o1B1UnrqaNnrqGZ9VR1fscrg+cQP0xrNiNve3HQcAF1zN3CXLCae
	 EsPsA8Q8Wpx0m8e/avxn2g2w3yJFXPScaoj4lHhJVGQU5FXX2h5jXAka4eZGmE35eaayo
	 U6viJ0OJ0G6AjzKwqxABR+LpbPFw4U7A0U6K5H07R06qtbVakr7umTBBYe1dBraAsdtLV
	 QMO1M2rfyZrjkv+Pg/35d1bxSnmKGB9Ppg6ZYvf0ir4bYr/X+cc4BVtiVtHVGXh5GSZJH
	 O6eYXzNyztPuJ9b1E4K54kz1ZjQU4sMyLzqfUqde1WYuUEQhN5XXNibHcdd8ErzGlDQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796053410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
	b=2o8IcjzTCUqUi5s8ESUJhPVRFStY/kYe4Wx4wPtFElUE0wPFM0f+rbkwWaoAo3NsPjs5
	 cWVywRjsqfm89i/vqJD1CWNmht9jVgqdDIdCl/BVtmOK6Kf0zUogx1HNfiWHJAepaZEfb
	 Gszke9eX57HbOlLYRkmpMAI1R8SCs/mtL6QYm8LCtcR/CTQ2DX3YyX69j9dYa2Am0WDfg
	 2MP0TT0MZMtUiQg3YlOzt3VUkIrB7zIfDPGctQKLOtRJtrP2tvSXMq2Rgk68pkiCvOuFt
	 pgLmTO4rwXk0PRdcrTbCmFqS/T1+U4F/DP/6vX+vnRtLJrhGv81/pwAuOHaiZ0AnRSw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b="WwVXt/ap";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F656606A325
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 15:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F656606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=WwVXt/ap
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-6df7f544919so6196293eaf.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 07:43:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796053409; cv=none;
        d=google.com; s=arc-20260327;
        b=iqzrCl7jT0sG8MD9XbPkbU2dD4V8gPBnkrFnM1+oOz7UkObvCFbbg0yBE1fg0jZYTv
         dZ08aEGUihh8f2SOHKoyU65xn3wAS5kSplsdVG5otoKngxqVAipcu8wrX6PFbdxReqhO
         NuTkkVJSRc8IcDHqbaY/DYGebTntUsWrD7kae0fuzSZIPQHcs8CePpuriQE1LjL/gx3I
         Kb1pjmSrXtqGWUc9vTdPPLl6m/etfMOSyrC/jCBDCM0Yt+ENO2ZaEPkD0T0qaM9peVLC
         PFVXp0OEOGO3O6Zx/zDK48JMQ41cTsAzI4mOTOabu+erQaAN49EhMXrhkf5bdrSj0quT
         PWag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
        fh=743GBsv6+RiCK7A+NFbRhOnzrkPpMtdOXxFLOkIFw78=;
        b=GFqPfSN7VCnRvzUnP4jXGdJQ+Xof7Q0Lp0zvHRLC/jNrodubcxURt6cyddaY2FAAsq
         b4TK6yHTF8w45JJjOnJNTlzxXA/uG6Fn0I/zYb/7ulUfsVoagy43TSYhUZpwxB9q8waC
         48vRdJgDMPavehfej86HYth3NczuzxF/vPd1WSVNx9OFLlPKqgpAAcpugjHv6Fk4KSoZ
         i+kdTAzejg5JAmzypaCYMnb1BF6mPTTZoP0B9ts/lNAsR97qCUhu+SwMBSzx+5x7VzC6
         pxyPBzUzYYhx9+8ckmJAwbivlY99O/KvJmXI6wJHI6xCNoezmkHDFNx5DMO1rbSPwsjw
         KqyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796053409; x=1796658209; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
        b=WwVXt/apXm2Wbd9qPpOcNLnfKgXF1CvOD+ioeGcY3Feo9wKuXV5FYx0FQl8BvtW0F+
         eiGOhouUnnNxAFqPYcnlMKJ/WoBoiy+W8WnrPZpw4a7/XCsUWSlvnJ9DxdPuJoNWdIXU
         Q3w32f95nnSDoqRmGm1fYkIfVdIlOZxk2kGRwaGkO/qDvChs+rKuRNeuvP47Q2GJ+v2c
         OjDX8mumq01f70Iom2y6k1Zfn8ZPmvAuxZN2zAry6cspzIQkUfohLzzEh/YmmXS+FGyB
         kdKcw/jTL9y0qMPWkeVld0HYG3nirbwViZXsMlGt+rbYcU+cR3GacP1cPZ1tohof7D1A
         6lVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796053409; x=1796658209;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Li8m+kAaQxAFu8e9ELWrkWPhK2evLUZVzcXTz0Tggd8=;
        b=EWagoogkP/JiUdRV83aT6703+/Cl8mBK+nQ43Xs5Krq+uGQe3dShr7RI1j6w/wJbLo
         wpzOM93fud0s2ivZaDkhnHxGOTjA9V38ax0S73X2NULiuIG0a2zrJ5v2uCfwef5uLCIW
         XfmLlW3dLdJQ3f0f/b9p2/EiOdxUPQ9H9uYwhvDNFlIeCWo+Ezcn3+gsaEUx6ioS+yQX
         KosV93l+ueYmuqNd+TvYls9NO++dq7Yr48YrnsB1jGd5Ofg0mHlqYCmy4aBX34uI6zmg
         EkapxfmFV+Kcy2lKJwQXDK2n20GpkNz1L1Jz9YGzSejzCjdrAbVQ+VnxoNIFvwALEbLC
         9x8w==
X-Forwarded-Encrypted: i=1; AL+hErGP5h8ZPHUOwSV9LYyQa1f4ojMInoEJklDigMamCiRlhi0pJgeyoJ1BIsC/DRgxRU+Ura6+jPq/BKOlRQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9g9VlSrGB8b7/U5u1SWa+3vSujlYV6AGuLo4qdL9sC1IV+ZWuU
	BudzQ68c0yvOGJyX5LC2LxsqYfoz2yt+e5p8NeD+KSUmQYfcoNCRbn8hXLANwUEaUUaeiH+bvx1
	Q3SfRlgdtNVA2NR9lQggPc+73pnmOlnHvFSIwcbRYxA==
X-Gm-Gg: AZFdTZfunlQikEgaWg/oBuiq3XIq5FoomZwFz3qh58vLmghFayYo2ESkf5r2uQEMRK7
	O7MIkXe4AoECQzgAncqrRDX1g8yYWMLCohUQ+PJ1aShbbwmviCQJrjO+XRgyeOkYfVlHwIPtsqQ
	Y30L4IN/TcvjD76Gx52IYCXYernx+EE908Eyf9veO4Z9WGvQa6r08yuow5LF4TR0Y/1ImvCI35Q
	UriG2lt2GoQDk1umGW4wpb9euWaWXBodlFgV9YKe/pDMu5gBKbQCBKsO5c105Zw3c483VIgp4ZJ
	sUWVkYBIdNAkc8kqk9GW69Wihc7y2q4mlCFXbQ6F1WYfOH2pB9ac5nSpJkZ+4RXj/BU8fp/GNbc
	lFXJ5V8YLPtaO1O5fbX07aLfLxcqvRRV5l2rqjGrldhOF+e2XoxvO8IpHElJDZPnyTXbvS2u58G
	TIkI8+bbBpEffFfc5NqqdeNbGqqpry5owT5at9TVLUFOPItpK6YMkYTQ==
X-Received: by 2002:a05:6820:81e:b0:71b:b200:2697 with SMTP id
 006d021491bc7-71bb20027acmr3861491eaf.24.1796053408953; Mon, 30 Nov 2026
 07:43:28 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-11-b33a1332fdfc@raspberrypi.com> <20261130040811.GF4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130040811.GF4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 15:43:12 +0000
X-Gm-Features: Aa3M54pjj-0O8NN_tDEZJrIZPsdoGQMK8iLTxpkk6oU62ATcPDZGcFIg9NTmS9M
Message-ID: <CAPY8ntC+qNamsweAGYt5kuzCik3f571htdo8=BF9nQ9A+2AWmg@mail.gmail.com>
Subject: Re: [PATCH v7 11/18] media: sony-starvis2: Add support for IMX662
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 04:08, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:32PM +0000, Dave Stevenson wrote:
> > IMX662 is a 1080p Starvis 2 sensor that follows the same programming
> > pattern as IMX678, so add it to the newly parameterised common
> > driver.
> >
> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 155 ++++++++++++++++++++++++++++++++++++++
> >  1 file changed, 155 insertions(+)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index 27357cc293be..2db9ac28308a 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -8,6 +8,8 @@
> >   * Currently supported are:
> >   * IMX678: Diagonal 8.86 mm (Type 1/1.8) CMOS image sensor with 8.40 M effective
> >   *         pixels.
> > + * IMX662: Diagonal 6.45mm (Type 1/2.8) CMOS image sensor with 2.12 M effective
> > + *         pixels.
>
> Let's sort entries alphabetically, here and everywhere below.
>
> >   *
> >   * Copyright (C) 2026 Ideas On Board Oy.
> >   * Copyright (C) 2026 Raspberry Pi
> > @@ -663,6 +665,136 @@ static const struct starvis2_variant imx678_variant_def = {
> >       .hmax_min_pixel_array = 550,
> >  };
> >
> > +static const struct cci_reg_sequence imx662_common_regs[] = {
> > +     { CCI_REG8(0x3444), 0xac },
> > +     { CCI_REG8(0x3492), 0x08 },
> > +     { CCI_REG8(0x3b00), 0x39 },
> > +     { CCI_REG8(0x3b23), 0x2d },
> > +     { CCI_REG8(0x3b45), 0x04 },
> > +     { CCI_REG8(0x3c0a), 0x1f },
> > +     { CCI_REG8(0x3c0b), 0x1e },
> > +     { CCI_REG8(0x3c38), 0x21 },
> > +     { CCI_REG8(0x3c44), 0x00 },
> > +     { CCI_REG8(0x3cb6), 0xd8 },
> > +     { CCI_REG8(0x3cc4), 0xda },
> > +     { CCI_REG8(0x3e24), 0x79 },
> > +     { CCI_REG8(0x3e2c), 0x15 },
> > +     { CCI_REG8(0x3edc), 0x2d },
> > +     { CCI_REG8(0x4498), 0x05 },
> > +     { CCI_REG8(0x449c), 0x19 },
> > +     { CCI_REG8(0x449d), 0x00 },
> > +     { CCI_REG8(0x449e), 0x32 },
> > +     { CCI_REG8(0x449f), 0x01 },
> > +     { CCI_REG8(0x44a0), 0x92 },
> > +     { CCI_REG8(0x44a2), 0x91 },
> > +     { CCI_REG8(0x44a4), 0x8c },
> > +     { CCI_REG8(0x44a6), 0x87 },
> > +     { CCI_REG8(0x44a8), 0x82 },
> > +     { CCI_REG8(0x44aa), 0x78 },
> > +     { CCI_REG8(0x44ac), 0x6e },
> > +     { CCI_REG8(0x44ae), 0x69 },
> > +     { CCI_REG8(0x44b0), 0x92 },
> > +     { CCI_REG8(0x44b2), 0x91 },
> > +     { CCI_REG8(0x44b4), 0x8c },
> > +     { CCI_REG8(0x44b6), 0x87 },
> > +     { CCI_REG8(0x44b8), 0x82 },
> > +     { CCI_REG8(0x44ba), 0x78 },
> > +     { CCI_REG8(0x44bc), 0x6e },
> > +     { CCI_REG8(0x44be), 0x69 },
> > +     { CCI_REG8(0x44c0), 0x7f },
> > +     { CCI_REG8(0x44c1), 0x01 },
> > +     { CCI_REG8(0x44c2), 0x7f },
> > +     { CCI_REG8(0x44c3), 0x01 },
> > +     { CCI_REG8(0x44c4), 0x7a },
> > +     { CCI_REG8(0x44c5), 0x01 },
> > +     { CCI_REG8(0x44c6), 0x7a },
> > +     { CCI_REG8(0x44c7), 0x01 },
> > +     { CCI_REG8(0x44c8), 0x70 },
> > +     { CCI_REG8(0x44c9), 0x01 },
> > +     { CCI_REG8(0x44ca), 0x6b },
> > +     { CCI_REG8(0x44cb), 0x01 },
> > +     { CCI_REG8(0x44cc), 0x6b },
> > +     { CCI_REG8(0x44cd), 0x01 },
> > +     { CCI_REG8(0x44ce), 0x5c },
> > +     { CCI_REG8(0x44cf), 0x01 },
> > +     { CCI_REG8(0x44d0), 0x7f },
> > +     { CCI_REG8(0x44d1), 0x01 },
> > +     { CCI_REG8(0x44d2), 0x7f },
> > +     { CCI_REG8(0x44d3), 0x01 },
> > +     { CCI_REG8(0x44d4), 0x7a },
> > +     { CCI_REG8(0x44d5), 0x01 },
> > +     { CCI_REG8(0x44d6), 0x7a },
> > +     { CCI_REG8(0x44d7), 0x01 },
> > +     { CCI_REG8(0x44d8), 0x70 },
> > +     { CCI_REG8(0x44d9), 0x01 },
> > +     { CCI_REG8(0x44da), 0x6b },
> > +     { CCI_REG8(0x44db), 0x01 },
> > +     { CCI_REG8(0x44dc), 0x6b },
> > +     { CCI_REG8(0x44dd), 0x01 },
> > +     { CCI_REG8(0x44de), 0x5c },
> > +     { CCI_REG8(0x44df), 0x01 },
> > +     { CCI_REG8(0x4534), 0x1c },
> > +     { CCI_REG8(0x4535), 0x03 },
> > +     { CCI_REG8(0x4538), 0x1c },
> > +     { CCI_REG8(0x4539), 0x1c },
> > +     { CCI_REG8(0x453a), 0x1c },
> > +     { CCI_REG8(0x453b), 0x1c },
> > +     { CCI_REG8(0x453c), 0x1c },
> > +     { CCI_REG8(0x453d), 0x1c },
> > +     { CCI_REG8(0x453e), 0x1c },
> > +     { CCI_REG8(0x453f), 0x1c },
> > +     { CCI_REG8(0x4540), 0x1c },
> > +     { CCI_REG8(0x4541), 0x03 },
> > +     { CCI_REG8(0x4542), 0x03 },
> > +     { CCI_REG8(0x4543), 0x03 },
> > +     { CCI_REG8(0x4544), 0x03 },
> > +     { CCI_REG8(0x4545), 0x03 },
> > +     { CCI_REG8(0x4546), 0x03 },
> > +     { CCI_REG8(0x4547), 0x03 },
> > +     { CCI_REG8(0x4548), 0x03 },
> > +     { CCI_REG8(0x4549), 0x03 },
> > +     { STARVIS2_REG_WDMODE, 0x00 },
> > +     { STARVIS2_REG_MDBIT, 0x01 },
> > +     { STARVIS2_REG_XXS_DRV, 0x00 },
> > +};
> > +
> > +static const u16 imx662_min_hmax_2lane[] = {
> > +     [STARVIS2_LINK_FREQ_297MHZ] = 1980,
> > +     [STARVIS2_LINK_FREQ_360MHZ] = 1980,
> > +     [STARVIS2_LINK_FREQ_445MHZ] = 1188,
> > +     [STARVIS2_LINK_FREQ_594MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_720MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_891MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_1039MHZ] = 990,
> > +     [STARVIS2_LINK_FREQ_1188MHZ] = 990,
> > +};
> > +
> > +static const struct starvis2_variant imx662_variant_def = {
>
> There are no variants other than this one, so you can call it
> imx662_variant (or starvis2_variant_imx662). Same for all other models.
>
> > +     .name = "imx662",
> > +     .id_reg = CCI_REG16_LE(0x4d1c),
> > +     .id_mask = 0x3ff,
> > +     .id_value = 0x296,
> > +     .native_area = {
> > +             .top = 0,
> > +             .left = 0,
> > +             .width = 1937,
> > +             .height = 1101,
> > +     },
> > +     .active_area = {
> > +             .top = 0,
> > +             .left = 0,
> > +             .width = 1936,
> > +             .height = 1096,
> > +     },
> > +     .pixel_rate = 222750000,
> > +     .pix_per_clk = 3,
>
> 3 is a fairly strange value. Where does it come from ?

See your request to reinstate the comment
-/*
- * The internal readout clock runs at 74.25 MHz. In one cycle the AD reads 8
- * pixels, thus giving us a rate of 74.25 * 8 = 594 MPix/s
- */
It's the number of pixels per 74.25MHz clock that the sensor reads out.
IMX678 reads out 8. IMX662 reads out 3. HMAX is programmed in units of
74.25MHz clock.

Same on IMX908 where it reads 16 pixels per 74.25MHz clock cycle.

(More likely there's a PLL multiplying by that factor rather than it
actually actioning multiple pixels per clock cycle, but that's
semantics)

> > +     .common_regs = imx662_common_regs,
> > +     .num_common_regs = ARRAY_SIZE(imx662_common_regs),
> > +     .vmax_default = 1136,
> > +     .hmax_min_link_freq = imx662_min_hmax_2lane,
> > +     .hmax_min_pixel_array = 990,
> > +};
> > +
> >  struct starvis2_model_info {
> >       enum starvis2_type type;
> >       const u32 *codes;
> > @@ -693,6 +825,26 @@ static const struct starvis2_model_info imx678_autodetect_info = {
> >       .auto_detect_mono = &imx678_aamr_info,
> >  };
> >
> > +static const struct starvis2_model_info imx662_aaqr_info = {
> > +     .type = STARVIS2_COLOR,
> > +     .codes = codes_bayer,
> > +     .num_codes = ARRAY_SIZE(codes_bayer),
> > +     .variant = &imx662_variant_def,
> > +};
> > +
> > +static const struct starvis2_model_info imx662_aamr_info = {
> > +     .type = STARVIS2_MONOCHROME,
> > +     .codes = codes_monochrome,
> > +     .num_codes = ARRAY_SIZE(codes_monochrome),
> > +     .variant = &imx662_variant_def,
> > +};
>
> Given that the media bus codes are the same across all variants, it
> could be nice not to store them in starvis2_model_info structure.

Agreed, and I've just made the same comment on 4/12.
It was keeping the code in the same style as the original imx678,
although it was largely redundant there too.

  Dave

> > +
> > +static const struct starvis2_model_info imx662_autodetect_info = {
> > +     .variant = &imx662_variant_def,
> > +     .auto_detect_colour = &imx662_aaqr_info,
> > +     .auto_detect_mono = &imx662_aamr_info,
> > +};
> > +
> >  static const char * const starvis2_supply_name[] = {
> >       "avdd",  /* Analog (3.3V) supply */
> >       "dvdd",  /* Digital Core (1.1V) supply */
> > @@ -1528,9 +1680,12 @@ static const struct dev_pm_ops starvis2_pm_ops = {
> >  };
> >
> >  static const struct of_device_id starvis2_of_match[] = {
> > +     { .compatible = "sony,imx662-aamr", .data = &imx662_aamr_info },
> > +     { .compatible = "sony,imx662-aaqr", .data = &imx662_aaqr_info },
> >       { .compatible = "sony,imx678-aamr", .data = &imx678_aamr_info },
> >       { .compatible = "sony,imx678-aaqr", .data = &imx678_aaqr_info },
> >       /* for non-conforming DTs that rely on runtime check */
> > +     { .compatible = "sony,imx662", .data = &imx662_autodetect_info },
>
> See my comment in 04/18.
>
> >       { .compatible = "sony,imx678", .data = &imx678_autodetect_info },
> >       { /* sentinel */ }
> >  };
>
> --
> Regards,
>
> Laurent Pinchart
