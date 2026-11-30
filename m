Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796056724;
	b=TiLC4gRMcv1Yu/V8FOqF+vkuKnwTkPKyrQZDWLVPjdbWZg47v8DDzgoHT75cKqcRg70y
	 gLenIeYdxYIjnSmb/z41VoybjoAUIqLM4AHK1xKp5iDwY5XS/vTRua9gmuMguHLcWl/Cx
	 8CFuz3aULIsaWBPl76XaLAEnajhzbRb67mbFoYyrNEq2jDtVDd13N8Gombp17U3oVG795
	 Ac9EvPcugbTPS5DEG3RV6auMVhcEaxooZMrO/O6kQnkD4AITScSQicGu5DUqEBKtFKMoH
	 FaVonKyRILGx8Ef1MjAP1YCuQNTnhKmPibJMlt49MyGlwbfcQKEy9gy3dOyaA0/7V/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
	b=voJIa3UR1ZEdsjJjTASX/R1CCEkkKV8c+ZYNFgWXl6QYZiHam0ojBw9utrX0hakhZpgQ
	 NljmbZfI3yDScnJxF570Qm9M7qG3QxgS0eEbedH9mafDeQR5Y973q3xFY8avWYOceztbb
	 TampGQ2AeMvRbXhKRlexxTXi7ysvpFu2sdYXBJG2FcoQddDwU4OmFOSSbgHANsk6MdgeE
	 F6VXprkh800dQfwO4gvGWwYcOaRIr44kjvZHH3GeraI6Ft02qStdf13B5XHQzz3M5qt1d
	 uaqYLNjy5uoO/On7DAJHSOZCU1bEpV0dGjnvadXg2oZByHfh3IpzS+erENk3WNeTRdQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raspberrypi.com;
	spf=pass smtp.mailfrom=raspberrypi.com;
	dkim=pass header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=MNUUMdgf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.41
Received: from mail-oa1-f41.google.com (mail-oa1-f41.google.com [209.85.160.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B98DB606A31C
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 16:38:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B98DB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raspberrypi.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=MNUUMdgf
Received: by mail-oa1-f41.google.com with SMTP id 586e51a60fabf-4d3796f9f13so1187184fac.2
        for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 08:38:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796056722; cv=none;
        d=google.com; s=arc-20260327;
        b=hkEucOx5Y2j5f0S1eHvzSeOd4dD0MpP6HyzurBNExrccGfXCN8z1dDh297SlXCs1bO
         zykUKiR4XGl3WX0shHxUdGCUxFgkx6fEGOtwMcMZ5SbXxd0mzNJk44waU6qobfuYVmb4
         seH7RUk6SroXafH332zdO8kwufjS1O7lIDx3r2bx/0aHDfpsWZrI/OjGnPjwsoYoRjSU
         ot59luCgBk/9wMCHx8hbnNFgFCJ8/mWL/tZe6FhUTWnL8rsdVnITbq0mjBvtD2kz4d/H
         rTvM4oyFYFdlpvC7l/RcH/g2xF9PqkrOhFlHlY9zHRyO7cjkpPxSolFlu3TG4yYbdNzW
         reUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        fh=fZkf+5XlOiFVeUVBEuBedseYw5T+TLaFmlxIvfqP2uk=;
        b=Qxt9XlrpSr70GzbBinvoiqG8lCVlZr1f3Y5uKnTEiO/1VwAsa4PT3//4DoYQm22HeJ
         btqID8vzkhKxLgWZdmtwJ4a8BI9ilk/PJnMLaWT5D7/GL1n5stkGg1CaoQ6Do2pKEGzp
         a6uuKWNmjmunVQ5Es0tkfUoJtV5oAWHTIV+Rb784nFC/c/xCHNaxmr5+wIAYHl8UElZV
         H0arNY2XufgaB8mxD6PIEE+ueP7C58GNsxmBE3rMUwjit3oHvBmLegTgrqM2vWxlHA7s
         anwUEstLZvPcKT4usk7l86MVnWZr1usHhQsGlE8/TPAeaDR9WxY2vnb1s1fgmQaO7p/2
         baNw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1796056722; x=1796661522; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        b=MNUUMdgfpdbOccUowi+g6SdliMEQHiaye4Kmo6rcmdXanrbZ8+vQuXyU8zYI3/gdIo
         8E1SVh/lpujODovRHTlQ8SNE7JAhYAh9ixf8GTj4mDkYCup+FBGxM+0go/lKONechG9j
         IWu5exhUoAJ2yF6v5OaJ+j9m6pdwyRPDjm6fx0HiMter+KNqG4WEyBMRJH6bYgk7VDqF
         7+X8/HM2KW/YKx7vziwibN2YQBxDm9SHooFzB5XD3qAO1Axe9rfLQSZ7g2OY3wlQ6xuL
         +n1/9IP/EI2oNHOE5tDI5RwGdaOnq/bwXDIghd+xdaZKfFxurMKgZqoc4QuBylmYepQv
         DUxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056722; x=1796661522;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Eauqy9/UumTorURWjIOpXDd8/ED4bw8ntYZj0OxEoiY=;
        b=VgtYcM2QEMfT6KaZkcoxlJK2PZdkYUc1w2Nj3uaslyu5f6bKviF93xsZOJcRvnicf8
         5E3qpk9EtK56K7QNbxEIBXCdvLrBDMERJHNZ1iGPjJUJS2cC1+9n9vW1kEnWbtSepuov
         PDrkD4XdJAvkf5jar6MSAktABbIB51D/2dexiQv/Is0VaAobq6rsDuqvgJqihXhwMYbP
         BVXxuiYVuUjpukSCF22cgIcsRI1qDZQhRStAa1LI4K2kAp2gW6p5oxfIWJL7ck7IOH/t
         4iRUp5pN9kHuwAPEF8VDV3SHYz0eKoxz01khxZZsmwVjOLOySU0Td/KjwFgD0YvPLe8p
         JVmw==
X-Forwarded-Encrypted: i=1; AL+hErG3OWOZAUPBHamSVXW7Wll/WWDpkOJDIMxfOj22KivPfp/jgdaFT+Z95pFv7zA1NEvvWyusaIXiWn/UfA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/J+zjqpG0eVHveZNCn4fFv518+0Kyql6lr6gAh9SXR4P2xTHUx
	z6GEOvXZ4M2R/Ulg6iCVrYD1UXUYzwqXgFMjPO/CZpUUKzfFZOUPGkALufTm5wsH43r9cRee9Sg
	5fjVoBmmY31yXyR/6hEvsuQPciIbj2lNssBYJBVZtnw==
X-Gm-Gg: AZFdTZctYHOJITTk0r2bLcoaU7xEXR54rojCftjiCwOYAL8NBUPQafmbH4inBbsHwf0
	4aP2au9GShRAPUx80lZh9cwZCf4R33Cexdxb0C1RxhzRF2xJy8XLi0+sc8IVl3e1+Dctnk2alIn
	xaiB4d2J+RcuHbseaOqfiZtkSalTsKUlxvxbVSXEusIjWEK+90t3YLgEp776vl4A44dHrKCJPCB
	mx3LNJtKGSAXuJA2htlrKJpkK1pI6juXH5aoz0RCMnEg7xWbquiovB8XAvvzmVn48V4mAtJiyoj
	0Jkk6cEL192E5dVWx/vj8tbl6i2ZcZQ/o7HERtgpm9f1AsNvi2/++9Td1r4OI9ILk++srB2FCPk
	KO6yAYMFpAfkknO7hCuQblM1tOcLnShoxPVsS7PP76RcpkcZL63udg+ppUHPIv9dLrhdcXA5YJn
	duY1YNlbpiGhgizvRB/CtPDm0uXXdIiphS2CrlH7QRpeXXPmzvEHDm9A==
X-Received: by 2002:a05:6870:961e:b0:4a7:c737:5a13 with SMTP id
 586e51a60fabf-4bc7bea3541mr32153226fac.4.1796056722618; Mon, 30 Nov 2026
 08:38:42 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260922-sensors_pm-v1-1-05adf2098b5e@adishatz.org>
 <arNzDkG8JmIWedwF@kekkonen.localdomain> <179014670130.2497080.16248724869350735374@ping.linuxembedded.co.uk>
 <arZX1fhR_hvg0nfM@kekkonen.localdomain> <7e748fc5-43d1-4200-9ad4-45d43d659e47@adishatz.org>
 <awm-4sz5H2NAcXsj@kekkonen.localdomain>
In-Reply-To: <awm-4sz5H2NAcXsj@kekkonen.localdomain>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Mon, 30 Nov 2026 16:38:26 +0000
X-Gm-Features: Aa3M54ptvJbT8ISvbQRX5YeQ9QSqBlgV4DCIrTPfhsE2qdh34laVxS-goJ8eBOQ
Message-ID: <CAPY8ntCb21q85iGgjemUJnHbKkjWvhMraweaUHiKzEWoxW+kAg@mail.gmail.com>
Subject: Re: [PATCH] media: v4l2-async: link ancillary device runtime PM to
 the sensor's
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: =?UTF-8?Q?C=C3=A9dric_Bellegarde?= <cedric.bellegarde@adishatz.org>, 
	Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Hans Verkuil <hans@jjverkuil.nl>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sakari and others.

On Fri, 27 Nov 2026 at 17:33, Sakari Ailus <sakari.ailus@linux.intel.com> w=
rote:
>
> Hi C=C3=A9dric,
>
> On Thu, Nov 26, 2026 at 07:23:32AM +0100, C=C3=A9dric Bellegarde wrote:
> > Hello,
> >
> > Le 25/09/2026 =C3=A0 13:15, Sakari Ailus a =C3=A9crit :
> > > Hi Kieran,
> > >
> > > On Wed, Sep 23, 2026 at 07:58:21AM +0100, Kieran Bingham wrote:
> > > > Quoting Sakari Ailus (2026-09-23 07:34:54)
> > > > > Hi C=EF=BF=BDdric,
> > > > >
> > > > > On Tue, Sep 22, 2026 at 09:39:12PM +0200, C=EF=BF=BDdric Bellegar=
de wrote:
> > > > > > When a sensor's fwnode references an ancillary lens or flash de=
vice
> > > > > > (e.g. via the "lens-focus" or "flash-leds" properties),
> > > > > > v4l2_async_create_ancillary_links() already creates a media con=
troller
> > > > > > link between the two entities, but their runtime PM states rema=
in
> > > > > > independent.
> > > > > >
> > > > > > This is a problem for devices such as VCM lens actuators, which=
 are
> > > > > > typically spring-loaded: holding a position away from the sprin=
g's
> > > > > > rest point requires continuous power, and the position is not r=
etained
> > > > > > once power is cut. If such an actuator is allowed to runtime-su=
spend
> > > > > > independently of the sensor, the lens can drift back to its res=
t
> > > > > > position during an otherwise active capture session.
> > > > > >
> > > > > > Add V4L2_SUBDEV_FL_PM_LINK to allow an ancillary subdevice to r=
equest
> > > > > > that its runtime PM state be linked to the associated sensor.
> > > > >
> > > > > Interesting idea.
> > > > >
> > > > > The IPU bridge has created such a device link between the VCM and=
 the
> > > > > sensor as on some ACPI systems the VCM is in fact relying on the =
power
> > > > > resources of the sensor. But to do this everywhere?
> > > >
> > > > Same on any Raspberry Pi camera module. The VCM is powered by the s=
ame
> > > > enable lines as the Sensor there I think which has made things
> > > > interesting in handling VCMs for those devices.
> > >
> > > Yes, this has been an issue in DT for a long time. :-( I'm not sure i=
f this
> > > approach could extend into a solution for that though.

It was a related issue that I've cheated on downstream. I added a
regulator notifier hook so that if the shared regulator is powered up
then the lens position is restored to the programmed position, so you
can capture in-focus images without worrying about the lens driver
subdev.
If only the lens driver subdev is opened then that will power up the
sensor as well, but normally it'll sit in standby mode until told to
do otherwise over I2C.

I know it's not acceptable to mainline as I'm relying on there being a
common regulator, but it was a pragmatic solution for those not using
libcamera on the Pi.

I'd not noticed that libcamera keeps the lens node open, so I guess we
will still get hit by that issue and it'll keep the regulators powered
up but the sensor in standby.

> > > >
> > > >
> > > > > VCMs traditionally have been powered through opening their sub-de=
vice node
> > > > > and that hasn't been exactly neat API-wise. It has been practical=
 still,
> > > > > AFAIK, as in order to control the VCM, you have to have a sub-dev=
ice node
> > > > > open.
> > > >
> > > > This is an issue though, as libcamera opens the device nodes and ho=
lds
> > > > the file descriptor when it has a camera. This means that even if t=
he
> > > > camera isn't streaming, the VCM is powered on and causes power
> > > > consumption on mobile devices which people then attribute to pipewi=
re.
> > >
> > > A practical fix for that could be to set the current to 0 when stream=
ing is
> > > off.
> >
> > For the zero-current route: lens subdevs have no s_stream, so how would=
 the
> > VCM driver learn that streaming stopped? The device link gets this from
>
> libcamera would have to do that. I don't see why it couldn't.

I'm going to play devil's advocate here. This is still "Video 4 Linux
2", not "Video for Libcamera 2" (I'm waiting for the proposal of a
name change).
Mandating that the use of a VCM requires using libcamera would be quite a s=
tep.
Then again it's libcamera that is keeping the lens driver open and
causing problems in the first place, so fixing it there is likely
valid.

It's worth noting that devices like DW9817 are bidirectional driver
ICs for +/-100mA drive. So the zero current V4L2_CID_FOCUS_ABSOLUTE
value would be 512 (of 0-1023) and not 0.
Is it better to add a new control to the VCM subdev that gives
userspace a device agnostic zero current power down? The driver can
then take whatever steps to adopt a minimal current state is
appropriate for the particular driver IC (probably with ramping to
avoid "ticks" as lenses hit endstops).

  Dave

> --
> Regards,
>
> Sakari Ailus
