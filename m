Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048215;
	b=TMEuOCH04ZLHxao+Xxy2mjVi4D/G7tlXF+ojQF5vJvSm1a7ZsmIVpxUewiMvJfyrvldf
	 8brf0vN9d+4I3sJaiYkVrSGYXtduP6Ki6jVV3jnTl5u3MMLA1pQPqQpjFjCHFKskHPHHN
	 IZW+RsOH/zhiXTqGgZK0lhhT8tsjCYfbKF8DY8ODUlYVHkKhxF24kOrbvAvw2MlB/R+vj
	 DKYKRhpvHnqyJx3wD/GCWqLPhocWrlhVlnrnz00A76DO+hfW9qHlNU45wcLY2j1bYRt5O
	 2qh+YkOBDDOFCxstDX0uRZCz7etKCORWLFUUAESE2jqvFglzEwYJe5J/gV38NLS59Tw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
	b=bTnqgdFT10oWHAhqEI9bE2zEjxOZg6e0ZmHT0YD1SNxGj14OBCM9HrQH+oLNzPY7d1o/
	 XgeU/+RMQbT5BIEEoELY75l/nEmb+f0EWZeZwn3brCIN2O605sWKUrq3HSfPysC/wsIIO
	 lkLcHjpTeQ36lT1jo+I2NWgQ1yZn7xJILlh1f9NQXtPB6EbadjiMJzpmqj62saTlDWvHI
	 frm+i/bOH09jEFmBvEUdD21dUqdWwfT+qrpqp7iiDpZdpo/CCz2PSm3xE6Zny8MfYkQjD
	 KtSKDU2m/DoRzGin1TU8mSnq88QTdhq98cBeD+NQssoN9pgYD/DgbaJsJQutGUsWkQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=JH9hPZmz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6813A606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 14:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6813A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=JH9hPZmz
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-716d052dc23so5016246eaf.1
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 06:16:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796048213; cv=none;
        d=google.com; s=arc-20260327;
        b=UXS9+OwxtRfTBPy4hSOWtn3WB6QkzFaJmaROBtOXgyELhk8vhYKBbP27qrII/8NhBs
         vvr7A+xYllEKHacnBuxJzcJInJggwNVid45cEJhrVgIKeQG9hbLoX8NVAZD4MujotXXB
         SgPNXCLbYlSRO5OFdD6t443DaaEIVeYWrNiVbXMb16nzJekYVBkidqJ2zMMbbcQuXRx9
         qalAbIOZCZMCw0ZcLt+N3TIdLg5jUXm4/yWhn+mnWkKMUPTI0cmT2lAIY8jyhO5w/GQK
         OH+kAzrjA+kgwoLBjjZAYbQM2WXvbiUTEgt2mDNs6JDf6yPShEDrXflwoj6R6EdzHWqZ
         Batw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        fh=gK1uMS2ccQwbFVIOoVI6hZ3TFz2/aoQ5EGUA0iDcs+Y=;
        b=gzG8EvBdbYzEBEs2394Ak1dTOOQUO6UvpAKSkYJAyyMxjvGb/A6KXQadMGjv+8bOt7
         y6yX3B4sLI42itIOUPxYtGz8NigJfUO8Rx+EY8bNVGUuYrhl5yMvdhfwKa/M2msh52DA
         Q+XZ4Hmqv05CNcbIDugHxElfGq0ML3Az9XAKuEBCtSfC/h9bZNlHjNFQO/bPYcbWyc8B
         Tm4aQli81G3gTTjiHCc6a2Yh2B5n59pbXFAyB/leCYr9OvAWKU5ycHWJik1ioVM72ZKN
         ZQ/4rZ4+1k+ckcm7s513qMH/2AFGR2ErP0EL6sTqiRQtMg/o6TNSowSufSdxhQRlxmLS
         5wvw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796048213; x=1796653013; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        b=JH9hPZmzDX9fx4BoICT+nREDgRoRnexxSoC/u9BiK7EPA7HAvMXzmSRCBJcYQFTkNH
         a2ryyp5R7zkX1mQoppxBD/eT05zIdUX5TtjvI4VcBhlqL/adPn0aZKFyxn4G2kjlRmyn
         XhYy+fCp6j4qxwcMHmov1jNiy3PZ0ki4XNzvKa0qwLPCoVAxmwLr0G3Cpn2sTgUENht5
         oE6xzMdnJFGA2IpFp4atchOgNoBJCZgOXuwO+02FrwuiO2ufUk0jbr4ggSa0Jq/nDN+5
         Gv8xZUcx+V9lrCK2tW2s9QWGF1f6CVRvDkSNFfyjlEsRhps1qS31ec23o1Vk1uXjrX5a
         ls5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048213; x=1796653013;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7ZZOKWNwy4/4VyWPL3/wUN9DTvC9X10G9oOwJH11hVs=;
        b=qlm1gNKO0di9/DMysrlQpLJycQJoMP9gFFBXY9F+ZP3jr6Tz0kdiQMPrusedOQMKo/
         zmhcVHK7HpooJYW6xUKufeqvte0YoNw+M+P06MIaZPmpAJymkAe273p4Ca47p1vxR57h
         sPU5dnNAb3XdxcoSNHLQyCudtYb8+IxNMghsffAyvC1JxpNZZsy+WnW2ItlbJTlxOZA7
         u4KZeTMfKAdk4kL8hpXrIh0lCAv7JQ89TrWUT6k6DyZtC3d4kIlb3HI6IAGHg6IDbIOj
         9p/nvmaprG2w9MKsEov74cEIyVdFo0O+avgGlI3YtcdDUxklnVdRbPo52PznS/BwK3LK
         v+kg==
X-Forwarded-Encrypted: i=1; AL+hErHciMo93RVg/CbUlrOLrXUYQUPaiAh6Ty4/ciVQoG/BYkPoqNjOLfBzGe9OJ+njh9ObHmS37x2pSaj9kA==@vger.kernel.org
X-Gm-Message-State: APuU4Z+7DwfAbrRLnTRLkKwvHjGrIfUukEZyK+9HZ8Mxi7FkxUwf07B2
	vS4bHlvgjfNj8a1F4/6Bzr977G1cBRf8dqRYOhhHybjmXIR+J/ZZABBxzCwDIvobr6MBI1lO9c7
	1hYORNdOmNKTo2JaMyVhvCy7HgRQyF1z4o19FXzoS4g==
X-Gm-Gg: AZFdTZdIioBiSOpDYbaAK+CVrKLqr05SAi6e0FPSPsNPIOk+DC8L1R54vR8ON8RY73d
	YVxsDv22LYuKGl0AWkOu73PPobbCIGBfOwmRN3ofXdNyPFMOP/9qmscVlgCHC+gqzQETQ+v8Ywh
	7Yv1uAe2+GldH04Ohz2IVrCOyF/HiaYUevkQo+eDBmoK/kzKeWjIdx2F2goJemcKAR0Ktkgrjtb
	M7FCMFISdfrnPGkJsLjypfKW0ETZ9fkP8J9jRnaSR3foA+VaK19G2FU7GWwOKGeVjObk+dN1a+k
	1isfFRcrHqhBbJBS6QHDUcJUDJldtanqFcfwmc9eI2hmAOgAYUWpQs+rjUXWgKfzKr11vYIJ4rl
	ZLcQeosuRIECwC0KWU0Hzk8vzxtCodQFFSdvP/eTjorL3MBVGIevClqr5fvHu5bRYadMGiEKUMG
	j9lJaGXxQSmf3WQ02fyxPsqeTKPtIKROShWe6tUyVxOIQWEyC84OXoDA==
X-Received: by 2002:a05:6820:c7d1:b0:716:d143:4692 with SMTP id
 006d021491bc7-71b39478890mr21665875eaf.33.1796048213281; Mon, 30 Nov 2026
 06:16:53 -0800 (PST)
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
 <20261029-media-starvis2-v7-2-b33a1332fdfc@raspberrypi.com> <20261130024407.GC4286@killaraus.ideasonboard.com>
In-Reply-To: <20261130024407.GC4286@killaraus.ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 14:16:37 +0000
X-Gm-Features: Aa3M54o1BHSVkDAArTleQK0XDUm2lFzKtc7Ck85Mpg8MMvDxEBAjFpu7O_9WE-E
Message-ID: <CAPY8ntC=fkPetn7DTzCt1LSwWV6ub_CA5++go3rZAxCUfM30Lg@mail.gmail.com>
Subject: Re: [PATCH v7 02/18] media: sony-starvis2: Reorder link frequencies
 to remove lookup
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Alexander Shiyan <eagle.alexander923@gmail.com>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent

On Mon, 30 Nov 2026 at 02:44, Laurent Pinchart
<laurent.pinchart@ideasonboard.com> wrote:
>
> On Thu, Oct 29, 2026 at 02:18:23PM +0000, Dave Stevenson wrote:
> > link_freqs_reg_value is table that just reverses the order of the
> > link frequency enum.
> >
> > Reverse the order of the link frequencies so that the table is
> > redundant, and remove it.
> >
> > Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> > ---
> >  drivers/media/i2c/sony-starvis2.c | 31 ++++++++++---------------------
> >  1 file changed, 10 insertions(+), 21 deletions(-)
> >
> > diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> > index e62cde583324..134fececac5c 100644
> > --- a/drivers/media/i2c/sony-starvis2.c
> > +++ b/drivers/media/i2c/sony-starvis2.c
> > @@ -187,25 +187,14 @@ enum starvis2_lanemode {
> >
> >  /* Link frequency setup (DDR: lane rate = 2 x link freq) */
> >  enum {
> > -     STARVIS2_LINK_FREQ_297MHZ,
> > -     STARVIS2_LINK_FREQ_360MHZ,
> > -     STARVIS2_LINK_FREQ_445MHZ,
> > -     STARVIS2_LINK_FREQ_594MHZ,
> > -     STARVIS2_LINK_FREQ_720MHZ,
> > -     STARVIS2_LINK_FREQ_891MHZ,
> > -     STARVIS2_LINK_FREQ_1039MHZ,
> > -     STARVIS2_LINK_FREQ_1188MHZ,
> > -};
> > -
> > -static const u8 link_freqs_reg_value[] = {
> > -     [STARVIS2_LINK_FREQ_297MHZ]  = 0x07,
> > -     [STARVIS2_LINK_FREQ_360MHZ]  = 0x06,
> > -     [STARVIS2_LINK_FREQ_445MHZ]  = 0x05,
> > -     [STARVIS2_LINK_FREQ_594MHZ]  = 0x04,
> > -     [STARVIS2_LINK_FREQ_720MHZ]  = 0x03,
> > -     [STARVIS2_LINK_FREQ_891MHZ]  = 0x02,
> > -     [STARVIS2_LINK_FREQ_1039MHZ] = 0x01,
> > -     [STARVIS2_LINK_FREQ_1188MHZ] = 0x00,
> > +     STARVIS2_LINK_FREQ_1188MHZ = 0x00,
> > +     STARVIS2_LINK_FREQ_1039MHZ = 0x01,
> > +     STARVIS2_LINK_FREQ_891MHZ = 0x02,
> > +     STARVIS2_LINK_FREQ_720MHZ = 0x03,
> > +     STARVIS2_LINK_FREQ_594MHZ = 0x04,
> > +     STARVIS2_LINK_FREQ_445MHZ = 0x05,
> > +     STARVIS2_LINK_FREQ_360MHZ = 0x06,
> > +     STARVIS2_LINK_FREQ_297MHZ = 0x07,
> >  };
> >
> >  static const u64 link_freqs[] = {
> > @@ -914,7 +903,7 @@ static int starvis2_write_common(struct starvis2 *starvis2)
> >       cci_write(starvis2->cci, STARVIS2_REG_INCK_SEL, starvis2->inck_sel_val,
> >                 &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_DATARATE_SEL,
> > -               link_freqs_reg_value[__ffs(starvis2->link_freq_bitmap)],
> > +               __fls(starvis2->link_freq_bitmap),
> >                 &ret);
> >       cci_write(starvis2->cci, STARVIS2_REG_LANEMODE, starvis2->lane_mode,
> >                 &ret);
> > @@ -1177,7 +1166,7 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
> >  {
> >       struct v4l2_ctrl_handler *ctrl_hdlr;
> >       const u32 hmax_4lane =
> > -                     min_hmax_4lane[__ffs(starvis2->link_freq_bitmap)];
> > +                     min_hmax_4lane[__fls(starvis2->link_freq_bitmap)];
> >       const u32 lane_scale =
> >                       starvis2->lane_mode == STARVIS2_LANEMODE_2L ? 2 : 1;
> >       struct i2c_client *client = v4l2_get_subdevdata(&starvis2->sd);
>
> As far as I understand, the driver hardcodes usage of the lowest link
> frequency. The LINK_FREQ control is initialized with
>
>         link_freq = v4l2_ctrl_new_int_menu(ctrl_hdlr, &starvis2_ctrl_ops,
>                                            V4L2_CID_LINK_FREQ,
>                                            ARRAY_SIZE(link_freqs) - 1,
>                                            __ffs(starvis2->link_freq_bitmap),
>                                            link_freqs);
>
> which I think should also be updated, otherwise the control will report
> the highest frequency.

Potentially, but rendered irrelevant by patch 6 "media: sony-starvis2:
Allow runtime control of link frequency" which removes this hard
coding of which link frequency is chosen.

> A side effect of this patch is that it reverses the order of link
> frequencies exposed to userspace in the LINK_FREQ control, from highest
> to lowest. The order isn't defined in the V4L2 specification, but I
> wonder if it could cause breakages in userspace.

V4L2_CID_LINK_FREQ is defined as a read-only control at this point, so
what is userspace going to do with it at all?

The likely only consumer that is going to do anything with it is the
CSI2 receiver, and that will just read the menu entry indicated by the
current val.

  Dave

> --
> Regards,
>
> Laurent Pinchart
