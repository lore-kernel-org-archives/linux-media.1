Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224216;
	b=uE1/o+v+t5WgSyLlAX+EAorfDTmQJfi8XJtcU5g6Fx4vOVIc2QhgVJqXF2E1OWBqEOLu
	 +dGgqJrlc75fYECilPtDrVDHm+41Zi09s4N4xjDSrg8DVLvQQtWKrThpdCqa0dmKFcYTE
	 RbJxhVopEa1Nn1RE1WhTcjYD/4y6wDCDNGhS5AIBEmZSuz/d0zrDGhQtCEbUXA+Cz+poh
	 MJfh+5LC72GskpLood3PVfau/ccY+awAVgidiYJu2yLBu9Petvl0KXkhtI0H3oXb4r1Gc
	 bHFQNZ2/N+10DEYZb1v0Wh6LO305LvojBCEcjW8PinsztrIDZu6dfjhFh/k0DR/eqiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224216;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:In-Reply-To:References:Subject:From:Cc:To:
	 Date:Message-ID:User-Agent;
	bh=Rlq8yHWkxPRMM3NBcadwnWxlcf5FtB7xf3RNWVggrvU=;
	b=fOBPtWbcDOUX70RzAhFsiVgmYs/3NEXFgolQdhkxtU65r9Z8jvWvUvRtxqKJChtXHwwT
	 2sdH0coFxvbCBcl/H2fYTyGPESoE9e/uN37awla+FVMSN20RYww3/4T943ziWQvQjFgRQ
	 WmKdyxXRxvzj8NOgjh5s+jKvO05/v/2qfeMBRlwydg0xO4UV0zd9GfJaRWNvKMujxkp2G
	 a6iLjDj1nx7wWoovBrW6CIa2DyMfZ7xWw3BwZTMGPOfBmPd1AXKMKpR+zg+ba/gJoSy6U
	 fVk3/TM9LRN2UoliY8eVvdLR7DAiEMx2AmrDq34qlCoVsP+ZlKvjfihB9B8YxD39S2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=T1CSpBVz;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0758C606A322
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 15:10:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0758C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=T1CSpBVz
Received: from monstersaurus.ideasonboard.com (cpc89244-aztw30-2-0-cust6594.18-1.cable.virginm.net [86.31.185.195])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 0FA8033D;
	Wed,  2 Dec 2026 16:07:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796224055;
	bh=q42+gEPTZfrN9l4ZZzS6lIG6cOD54hh9DAPi5XZa+9w=;
	h=In-Reply-To:References:Subject:From:Cc:To:Date:From;
	b=T1CSpBVz1Qx9KvRsBlIKpEBV9hxzlr4lvUjFM4ur4/l+zRZdgGkf0FHflI3e074pN
	 i9t6yIF4ofCEDiWgEHNa3M3/l2uOnA8c7fbnoOLUNlatPagzx+jz9JUIpaBITmFanX
	 FmMgOIU6aiWRTmwwsy7CX53JNfVu5R9aLo2SFOS8=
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
In-Reply-To: <CAC+H8Q7S6D9zwUpNbOo+2H+PpxmcVe7gXTCnEHhdesBEARgKLQ@mail.gmail.com>
References: <20261202-imx415-dgain-v1-1-f9602627cbc8@petrkr.net> <dab2d7c0-7f8c-4ef2-bbcb-6af7e961208c@collabora.com> <CAC+H8Q7S6D9zwUpNbOo+2H+PpxmcVe7gXTCnEHhdesBEARgKLQ@mail.gmail.com>
Subject: Re: [PATCH RFC] media: i2c: imx415: Add V4L2_CID_DIGITAL_GAIN
From: Kieran Bingham <kieran.bingham@ideasonboard.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, Gerald Loacker <Gerald.Loacker@wolfvision.net>, libcamera devel <libcamera-devel@lists.libcamera.org>
To: Michael Riesch <michael.riesch@collabora.com>, Petr Kracik <petrkr@petrkr.net>
Date: Wed, 02 Dec 2026 15:10:11 +0000
Message-ID: <179622421102.265547.1211070921473397333@ping.linuxembedded.co.uk>
User-Agent: alot/0.9.1

Quoting Petr Kracik (2026-12-02 13:36:02)
> Hi Michael.
>=20
> sorry,, google on "reply" defaults only you not "reply all"...
>=20
> st 2. 12. 2026 v 13:48 odes=3DC3=3DADlatel Michael Riesch
> <michael.riesch@collabora.com> napsal:
> >
> > Hi Petr,
> >
> > Thanks for your patch.
> >
> > On 12/2/26 02:43, Petr Krac=3DC3=3DADk via B4 Relay wrote:
> > > From: Petr Krac=3DC3=3DADk <petrkr@petrkr.net>
> > >
> > > The sensor has a single gain register, GAIN_PCG_0 (0x3090), 0 to 240 =
in
> > > 0.3 dB steps. According to the datasheet, 0 to 30 dB is analogue gain
> > > and 30.3 to 72 dB is 30 dB analogue plus digital gain; there is no
> > > separate digital gain register. The driver only exposes
> > > V4L2_CID_ANALOGUE_GAIN (0..100, 0-30 dB), so the range above 30 dB
> > > cannot be used.
> >
> > May I ask what you are using in user space that controls the sensor?
> >
> > IIRC we restricted ourselves to the analogue gain because the ISP offers
> > some digital gain too.
> >
> > Cc: Gerald who may recall the details with more confidence.
>=20
>=20
> SigmaStar SSC338Q cam board with its own vendor driver, which I am
> trying to replace by mainline drivers, and it uses this digital part
> of gain in order to control AE and AWB (currently on dark scene it
> sets up gain around 42dB by setting gain register)
>=20
> Whether an ISP can apply digital gain or not, the sensor has it. So it
> more reflects actual HW. I think there it is on user-space whenever
> they will use the digital gain part or own path. But now drivers are
> forced to use the ISP part only (if it exists).
>=20
> > > Add V4L2_CID_DIGITAL_GAIN (0..140, 0-42 dB in 0.3 dB steps). As in the
> > > hardware, it applies only on top of the full analogue gain: it is
> > > inactive while ANALOGUE_GAIN is below its maximum, and the register is
> > > programmed with 100 + digital gain only at full analogue gain. Both
> > > controls form a cluster, so the register is written once. The default
> > > of 0 keeps the behaviour for existing users.
> > >
> > > Assisted-by: Claude:claude-opus-5-5
> > > Signed-off-by: Petr Krac=3DC3=3DADk <petrkr@petrkr.net>
> > > ---
> > > RFC: which way of exposing the digital range is preferred?
> > >
> > > Motivation: 30 dB of analogue gain is not enough in low light; at the
> > > maximum exposure the image stays dark. The full 72 dB range fixes tha=
t.
> > >
> > > Same register layout elsewhere: imx290, imx335 and imx678 limit gain
> > > to the analogue range (79d6b42e139b), imx334 exposes 0..240 as
> > > ANALOGUE_GAIN.
> > >
> > > Options:
> > > 1) DIGITAL_GAIN applies only at full analogue gain, inactive below
> > >    (this patch).
> >
> > Makes sense to me, especially because this provides some backwards
> > compatibility.
>=20
> Yes, for actual user-space nothing changes...  Who wants to use only
> analog gain, still have only 0..30dB available and rest can do other
> way.. Who wants to use digital gain, this adds the ability to do so.

This sounds the best to me. It's clear what digital gain will be
available and applied, and that it can only be applied after the
analogue gain is at max.

That's something we can manage in libcamera at least.


> > > 2) DIGITAL_GAIN > 0 forces full analogue gain.

I don't think I'd make setting digital gain change analogue gain. You'd
get unexpected jumps beyond what you asked for.

> > > 3) Values are added: again 5 + dgain 5 =3D3D 10, still analogue only.
> > > 4) 0..240 as ANALOGUE_GAIN, as imx334 does.

That sounds like there's a bug in imx334 which should be corrected...

I don't think analogue gain and digital gain should be mixed into a
single control.

They have different properties, and at least some userspace should be
able to know what they are setting and getting.

> > If this was a new driver, and if we absolutely need the digital gain,
> > then I guess this would be my preferred way. This is because it's a
> > single register in terms of HW and a single value that some algorithm
> > calculates in terms of user space SW.
>=20
> This option 4 is actually now littlebit,, how to write in english...
> imx334 has the same approach as imx415.. but the driver already
> "fakes" digital gain as part of analogue one. Would be nice to have
> both the same, but I do not want to break user-spaces, which already
> use the imx334 driver as-is.

I'm afraid I think imx334 has a bug in it in that case.

I would expect any userspace to read the analogue gain limits at
runtime, so correcting this shouldn't break things. Only 'correct'
things.

>=20
> >
> > But let's ask the libcamera folks, shall we?
>=20
> Sure, let's have some more opinions.
>=20

--
Kieran
