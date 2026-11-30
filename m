Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796055964;
	b=GdwV8Hm18XdZe1ByiDdjQVcqydeRlvtdFgFjCmsjVICjIFh4uSS4UKAX3sDIfHKJRuEY
	 nWyhURMDYrMSDuy7Zqh7MEGs38YtkoIM1x70BceBElzxGPU9DGKObNxxs610txC3x9MB5
	 B1HftEPCIG4uVzMPSoS0F0+y1txLsNmzyhQZ43iB+UtSydnEQSYROtmQASH+SacGf6dZ2
	 A4YyOT/nn7RiS5nA+m9ZfmXtKe2e22EpDocTmAhlTffeVUlFYfwuCaDaD+3ZC/LMTdkz0
	 MENpp8EuIhzcW1d4ShWIsy2dOE7VDsGaUBiph/r2Wo5nX93/t35tVuFNspn6W4aiQHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796055964;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=zg1+KQHyE9E9gAg3FnEzdq28tYsrMuZ1Sfu3jLvtADQ=;
	b=oRyZ+AzTY4MpbrlT+5SW12zQBw+Ek4Me907sAVjZjvtNIf/tPihcatP34a3qS2z/YR6u
	 dxCKlXj8s4UhpHeSfDmHCT+V9NYtxsWMpKVvPA9u3stimkfrlZI721YEwBWDd8xhuNBHN
	 n/B63utkFVPEToHDjBq9yxbhv54a+aT1qWvDegGhEzAHxF+nBAw+9E2KyFQJKfEIjMN5+
	 +6WLeJWea1JCVD4VCGMVNrqeaL92dBID++AyFHvR8O7yguds7UWFPSDedBpvNPu/APNzS
	 ZXxpNZIeI1GTT8qRNHhMUFF5azXJtEiDkpdwIkKFC+ARkRUYVz85An7/37KkQ3/Bn9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GcGylSJo;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4434C606A31C;
	Mon, 30 Nov 2026 16:26:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4434C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=GcGylSJo
Received: from mail.ideasonboard.com (unknown [IPv6:2401:4900:1c67:cdf:7464:6c04:36e4:ee87])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 864684B0;
	Mon, 30 Nov 2026 17:23:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796055804;
	bh=JU0dYqVSBOl0w/FuMaY00lmvRAqEo7lxjI+z/a1hbhE=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=GcGylSJoGIFgcVPIHCgAZMigXlmFNXhUW6J1So9Q2bT2bLHRPEX2PyoYFsjjQXxUc
	 Wi+8vYGoih4t+doIzrQ7bt0bu9Xr0J/WMrZuhMWhQjaIRmU/k2xm1ptygXuMZ6iMD+
	 T6JgwXW8HYnx6777EUR/ztD1xndOyvUUDrfdOYzs=
Content-Type: text/plain; charset="utf-8"
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CAPY8ntC+qNamsweAGYt5kuzCik3f571htdo8=BF9nQ9A+2AWmg@mail.gmail.com>
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com> <20261029-media-starvis2-v7-11-b33a1332fdfc@raspberrypi.com> <20261130040811.GF4286@killaraus.ideasonboard.com> <CAPY8ntC+qNamsweAGYt5kuzCik3f571htdo8=BF9nQ9A+2AWmg@mail.gmail.com>
Subject: Re: [PATCH v7 11/18] media: sony-starvis2: Add support for IMX662
From: Jai Luthra <jai.luthra@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Date: Mon, 30 Nov 2026 21:55:53 +0530
Message-ID: <179605595333.15503.5537212855160862455@freya>
User-Agent: alot/0.13.dev36+g0928cd14e

Hi Laurent, Dave,

Quoting Dave Stevenson (2026-11-30 21:13:12)
> Hi Laurent
>=20
> On Mon, 30 Nov 2026 at 04:08, Laurent Pinchart
> <laurent.pinchart@ideasonboard.com> wrote:
> >
> > On Thu, Oct 29, 2026 at 02:18:32PM +0000, Dave Stevenson wrote:
> > > IMX662 is a 1080p Starvis 2 sensor that follows the same programming
> > > pattern as IMX678, so add it to the newly parameterised common
> > > driver.
> > >
> > > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > > ---
> > >  drivers/media/i2c/sony-starvis2.c | 155 ++++++++++++++++++++++++++++=
++++++++++
> > >  1 file changed, 155 insertions(+)
> > >
> > > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/so=
ny-starvis2.c
> > > index 27357cc293be..2db9ac28308a 100644
> > > --- a/drivers/media/i2c/sony-starvis2.c
> > > +++ b/drivers/media/i2c/sony-starvis2.c
> > > @@ -8,6 +8,8 @@
> > >   * Currently supported are:
> > >   * IMX678: Diagonal 8.86 mm (Type 1/1.8) CMOS image sensor with 8.40=
 M effective
> > >   *         pixels.
> > > + * IMX662: Diagonal 6.45mm (Type 1/2.8) CMOS image sensor with 2.12 =
M effective
> > > + *         pixels.
> >
> > Let's sort entries alphabetically, here and everywhere below.
> >
> > >   *
> > >   * Copyright (C) 2026 Ideas On Board Oy.
> > >   * Copyright (C) 2026 Raspberry Pi
> > > @@ -663,6 +665,136 @@ static const struct starvis2_variant imx678_var=
iant_def =3D {
> > >       .hmax_min_pixel_array =3D 550,
> > >  };
> > >
> > > +static const struct cci_reg_sequence imx662_common_regs[] =3D {
> > > +     { CCI_REG8(0x3444), 0xac },
> > > +     { CCI_REG8(0x3492), 0x08 },
> > > +     { CCI_REG8(0x3b00), 0x39 },
> > > +     { CCI_REG8(0x3b23), 0x2d },
> > > +     { CCI_REG8(0x3b45), 0x04 },
> > > +     { CCI_REG8(0x3c0a), 0x1f },
> > > +     { CCI_REG8(0x3c0b), 0x1e },
> > > +     { CCI_REG8(0x3c38), 0x21 },
> > > +     { CCI_REG8(0x3c44), 0x00 },
> > > +     { CCI_REG8(0x3cb6), 0xd8 },
> > > +     { CCI_REG8(0x3cc4), 0xda },
> > > +     { CCI_REG8(0x3e24), 0x79 },
> > > +     { CCI_REG8(0x3e2c), 0x15 },
> > > +     { CCI_REG8(0x3edc), 0x2d },
> > > +     { CCI_REG8(0x4498), 0x05 },
> > > +     { CCI_REG8(0x449c), 0x19 },
> > > +     { CCI_REG8(0x449d), 0x00 },
> > > +     { CCI_REG8(0x449e), 0x32 },
> > > +     { CCI_REG8(0x449f), 0x01 },
> > > +     { CCI_REG8(0x44a0), 0x92 },
> > > +     { CCI_REG8(0x44a2), 0x91 },
> > > +     { CCI_REG8(0x44a4), 0x8c },
> > > +     { CCI_REG8(0x44a6), 0x87 },
> > > +     { CCI_REG8(0x44a8), 0x82 },
> > > +     { CCI_REG8(0x44aa), 0x78 },
> > > +     { CCI_REG8(0x44ac), 0x6e },
> > > +     { CCI_REG8(0x44ae), 0x69 },
> > > +     { CCI_REG8(0x44b0), 0x92 },
> > > +     { CCI_REG8(0x44b2), 0x91 },
> > > +     { CCI_REG8(0x44b4), 0x8c },
> > > +     { CCI_REG8(0x44b6), 0x87 },
> > > +     { CCI_REG8(0x44b8), 0x82 },
> > > +     { CCI_REG8(0x44ba), 0x78 },
> > > +     { CCI_REG8(0x44bc), 0x6e },
> > > +     { CCI_REG8(0x44be), 0x69 },
> > > +     { CCI_REG8(0x44c0), 0x7f },
> > > +     { CCI_REG8(0x44c1), 0x01 },
> > > +     { CCI_REG8(0x44c2), 0x7f },
> > > +     { CCI_REG8(0x44c3), 0x01 },
> > > +     { CCI_REG8(0x44c4), 0x7a },
> > > +     { CCI_REG8(0x44c5), 0x01 },
> > > +     { CCI_REG8(0x44c6), 0x7a },
> > > +     { CCI_REG8(0x44c7), 0x01 },
> > > +     { CCI_REG8(0x44c8), 0x70 },
> > > +     { CCI_REG8(0x44c9), 0x01 },
> > > +     { CCI_REG8(0x44ca), 0x6b },
> > > +     { CCI_REG8(0x44cb), 0x01 },
> > > +     { CCI_REG8(0x44cc), 0x6b },
> > > +     { CCI_REG8(0x44cd), 0x01 },
> > > +     { CCI_REG8(0x44ce), 0x5c },
> > > +     { CCI_REG8(0x44cf), 0x01 },
> > > +     { CCI_REG8(0x44d0), 0x7f },
> > > +     { CCI_REG8(0x44d1), 0x01 },
> > > +     { CCI_REG8(0x44d2), 0x7f },
> > > +     { CCI_REG8(0x44d3), 0x01 },
> > > +     { CCI_REG8(0x44d4), 0x7a },
> > > +     { CCI_REG8(0x44d5), 0x01 },
> > > +     { CCI_REG8(0x44d6), 0x7a },
> > > +     { CCI_REG8(0x44d7), 0x01 },
> > > +     { CCI_REG8(0x44d8), 0x70 },
> > > +     { CCI_REG8(0x44d9), 0x01 },
> > > +     { CCI_REG8(0x44da), 0x6b },
> > > +     { CCI_REG8(0x44db), 0x01 },
> > > +     { CCI_REG8(0x44dc), 0x6b },
> > > +     { CCI_REG8(0x44dd), 0x01 },
> > > +     { CCI_REG8(0x44de), 0x5c },
> > > +     { CCI_REG8(0x44df), 0x01 },
> > > +     { CCI_REG8(0x4534), 0x1c },
> > > +     { CCI_REG8(0x4535), 0x03 },
> > > +     { CCI_REG8(0x4538), 0x1c },
> > > +     { CCI_REG8(0x4539), 0x1c },
> > > +     { CCI_REG8(0x453a), 0x1c },
> > > +     { CCI_REG8(0x453b), 0x1c },
> > > +     { CCI_REG8(0x453c), 0x1c },
> > > +     { CCI_REG8(0x453d), 0x1c },
> > > +     { CCI_REG8(0x453e), 0x1c },
> > > +     { CCI_REG8(0x453f), 0x1c },
> > > +     { CCI_REG8(0x4540), 0x1c },
> > > +     { CCI_REG8(0x4541), 0x03 },
> > > +     { CCI_REG8(0x4542), 0x03 },
> > > +     { CCI_REG8(0x4543), 0x03 },
> > > +     { CCI_REG8(0x4544), 0x03 },
> > > +     { CCI_REG8(0x4545), 0x03 },
> > > +     { CCI_REG8(0x4546), 0x03 },
> > > +     { CCI_REG8(0x4547), 0x03 },
> > > +     { CCI_REG8(0x4548), 0x03 },
> > > +     { CCI_REG8(0x4549), 0x03 },
> > > +     { STARVIS2_REG_WDMODE, 0x00 },
> > > +     { STARVIS2_REG_MDBIT, 0x01 },
> > > +     { STARVIS2_REG_XXS_DRV, 0x00 },
> > > +};
> > > +
> > > +static const u16 imx662_min_hmax_2lane[] =3D {
> > > +     [STARVIS2_LINK_FREQ_297MHZ] =3D 1980,
> > > +     [STARVIS2_LINK_FREQ_360MHZ] =3D 1980,
> > > +     [STARVIS2_LINK_FREQ_445MHZ] =3D 1188,
> > > +     [STARVIS2_LINK_FREQ_594MHZ] =3D 990,
> > > +     [STARVIS2_LINK_FREQ_720MHZ] =3D 990,
> > > +     [STARVIS2_LINK_FREQ_891MHZ] =3D 990,
> > > +     [STARVIS2_LINK_FREQ_1039MHZ] =3D 990,
> > > +     [STARVIS2_LINK_FREQ_1188MHZ] =3D 990,
> > > +};
> > > +
> > > +static const struct starvis2_variant imx662_variant_def =3D {
> >
> > There are no variants other than this one, so you can call it
> > imx662_variant (or starvis2_variant_imx662). Same for all other models.
> >
> > > +     .name =3D "imx662",
> > > +     .id_reg =3D CCI_REG16_LE(0x4d1c),
> > > +     .id_mask =3D 0x3ff,
> > > +     .id_value =3D 0x296,
> > > +     .native_area =3D {
> > > +             .top =3D 0,
> > > +             .left =3D 0,
> > > +             .width =3D 1937,
> > > +             .height =3D 1101,
> > > +     },
> > > +     .active_area =3D {
> > > +             .top =3D 0,
> > > +             .left =3D 0,
> > > +             .width =3D 1936,
> > > +             .height =3D 1096,
> > > +     },
> > > +     .pixel_rate =3D 222750000,
> > > +     .pix_per_clk =3D 3,
> >
> > 3 is a fairly strange value. Where does it come from ?
>=20
> See your request to reinstate the comment
> -/*
> - * The internal readout clock runs at 74.25 MHz. In one cycle the AD rea=
ds 8
> - * pixels, thus giving us a rate of 74.25 * 8 =3D 594 MPix/s
> - */
> It's the number of pixels per 74.25MHz clock that the sensor reads out.
> IMX678 reads out 8. IMX662 reads out 3. HMAX is programmed in units of
> 74.25MHz clock.
>=20
> Same on IMX908 where it reads 16 pixels per 74.25MHz clock cycle.
>=20

I think for both IMX908 and Starvis 2 sensors, this multiplication factor
can be mapped quite cleanly to the `num_of_vt_lanes` defined in the CCS
specification (I know these sensors are no where close to that model, but
still)

"line_length_pck shall be based on vt_pix_clk_freq_mhz * num_of_vt_lanes."

Which does make me think 3 is a bit odd (in both senses of the word), and a
value of 4 might make more sense. We'll need input from Sony to be sure.

> (More likely there's a PLL multiplying by that factor rather than it
> actually actioning multiple pixels per clock cycle, but that's
> semantics)
>=20

But yes, for now I think 3 is fine. Practical implication of getting this
wrong is reporting negative values for the HBLANK. IIRC you mentioned
testing the sensor with various link frequencies and lanes to find the
value of 3, so it should be alright.

Thanks,
Jai

> > > +     .common_regs =3D imx662_common_regs,
> > > +     .num_common_regs =3D ARRAY_SIZE(imx662_common_regs),
> > > +     .vmax_default =3D 1136,
> > > +     .hmax_min_link_freq =3D imx662_min_hmax_2lane,
> > > +     .hmax_min_pixel_array =3D 990,
> > > +};
> > > +
> > >  struct starvis2_model_info {
> > >       enum starvis2_type type;
> > >       const u32 *codes;
> > > @@ -693,6 +825,26 @@ static const struct starvis2_model_info imx678_a=
utodetect_info =3D {
> > >       .auto_detect_mono =3D &imx678_aamr_info,
> > >  };
> > >
> > > +static const struct starvis2_model_info imx662_aaqr_info =3D {
> > > +     .type =3D STARVIS2_COLOR,
> > > +     .codes =3D codes_bayer,
> > > +     .num_codes =3D ARRAY_SIZE(codes_bayer),
> > > +     .variant =3D &imx662_variant_def,
> > > +};
> > > +
> > > +static const struct starvis2_model_info imx662_aamr_info =3D {
> > > +     .type =3D STARVIS2_MONOCHROME,
> > > +     .codes =3D codes_monochrome,
> > > +     .num_codes =3D ARRAY_SIZE(codes_monochrome),
> > > +     .variant =3D &imx662_variant_def,
> > > +};
> >
> > Given that the media bus codes are the same across all variants, it
> > could be nice not to store them in starvis2_model_info structure.
>=20
> Agreed, and I've just made the same comment on 4/12.
> It was keeping the code in the same style as the original imx678,
> although it was largely redundant there too.
>=20
>   Dave
>=20
> > > +
> > > +static const struct starvis2_model_info imx662_autodetect_info =3D {
> > > +     .variant =3D &imx662_variant_def,
> > > +     .auto_detect_colour =3D &imx662_aaqr_info,
> > > +     .auto_detect_mono =3D &imx662_aamr_info,
> > > +};
> > > +
> > >  static const char * const starvis2_supply_name[] =3D {
> > >       "avdd",  /* Analog (3.3V) supply */
> > >       "dvdd",  /* Digital Core (1.1V) supply */
> > > @@ -1528,9 +1680,12 @@ static const struct dev_pm_ops starvis2_pm_ops=
 =3D {
> > >  };
> > >
> > >  static const struct of_device_id starvis2_of_match[] =3D {
> > > +     { .compatible =3D "sony,imx662-aamr", .data =3D &imx662_aamr_in=
fo },
> > > +     { .compatible =3D "sony,imx662-aaqr", .data =3D &imx662_aaqr_in=
fo },
> > >       { .compatible =3D "sony,imx678-aamr", .data =3D &imx678_aamr_in=
fo },
> > >       { .compatible =3D "sony,imx678-aaqr", .data =3D &imx678_aaqr_in=
fo },
> > >       /* for non-conforming DTs that rely on runtime check */
> > > +     { .compatible =3D "sony,imx662", .data =3D &imx662_autodetect_i=
nfo },
> >
> > See my comment in 04/18.
> >
> > >       { .compatible =3D "sony,imx678", .data =3D &imx678_autodetect_i=
nfo },
> > >       { /* sentinel */ }
> > >  };
> >
> > --
> > Regards,
> >
> > Laurent Pinchart
