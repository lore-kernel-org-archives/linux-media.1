Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158275;
	b=jZ1NQWOPbsXQFSowOGkYIlwMdZDabKykgtOigm1xlShkhcKEW1YrvNa6KCOqcRWHFJQV
	 nW88lJgypHBBv4hXB0KiQsDrBS9dJ1rYE4yp5uOFY/7CsOrzaoTT/W2bo/tusU2Kut65u
	 Ed7s63c/Af6/mg3oNVwDSawG/0TKSNcEzNaOuj+yLyRyA4OP9D5kKzLevX7OQruWan7JM
	 nwY4/2hR/NXrVQyD/4GJuzHIy9a7lsnT5VJsF29c2hzUPF4e4KDIJNAGAxE/nREPU/8Qo
	 PI+0AQSqK7O1lUhJ4OcG8HYmnhQ0wZPS86FgRyir9xAeVI2ma8ZoO9+C5SgqcfoeuMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158275;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=vGm8tYEkJZIbRu+RtTET5v3Q12gcmtVHKedXzSHqAho=;
	b=ESJjqr8l8mzSwD5A8MVALzCoJaHEcXvNpqiFqbMgkLwHMTpUftTO2vaolw8U4vttsk/J
	 JxOppdusG7ec2/rnh9pLBeYD06LsOZd1O0tO4lSYhK4HjP746Y7fCWAp4Ll4CN/rtzJSj
	 erw3Dp79uK31Rk3hcC7hI2+/EtNFb32Ebb574CH3rohgqP5yse+7GlXbuC0Hmv8dE9g4d
	 RhWcspvwbI8rbKHC6rGmFk6qqK5GfIdkCN0UgZLH0T4pgZE79xZOsW5ipFHT7YJStvNSo
	 h+c+nUhQ8X28xiI4lTj+rp745508vrmS7eW1In7s5RRnjoAfVYPG6sqPrh2bUGqHRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcqQE13j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A9E8606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:51:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YcqQE13j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571ED1F000C1
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 20:51:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158275;
	bh=vGm8tYEkJZIbRu+RtTET5v3Q12gcmtVHKedXzSHqAho=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=YcqQE13jcWC5RTNEyiNTrPqJBmoesX2DiwTkijLUb7ZofhnJMyLESYy2EDV+4ntj7
	 MFSqx1i+ZmM1DZzkj0UTJh2TfAiuufDFOnEHRkJf/z7TDuL7WYvG9rX+goGO66O21v
	 CM1Nh3dkX0ygMtHTi3LwfoxIz9fLYnLHBn8ScMxWuJn1TxE1zOj40SL8bFaXJaoV4o
	 xJ/lyLQVpvyQH2OWn/cLrejHKJosSeYpS9jQ8vxW66PK/hqE7CFrEFTTGEl9EoTgBT
	 /PuWmncMWdbZt4s+urr49g5UdMyfICd2w9RMpctrSgkCmrAq0dOgYQYkOLFkyS9fuF
	 K5g3qfr7g1G1w==
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3ad0102edd4so109605291fa.1
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 12:51:15 -0800 (PST)
X-Gm-Message-State: APuU4Z/HThL3J0enTkaC3jfLNVXhQKsUKOrSLs7vlZZsubd9SjisG6X9
	ONv/slRhOc+gwVdrtpDM43YapBZjxFSUc0ZCFyrCY8PxiCpT9OJ4g9mB3GiS+BJl//fU2Ok13Gt
	6AP14RkvgTr6f7It/OZuMEFBLQwErkoI=
X-Received: by 2002:a05:6512:23a9:b0:5c0:c5e:3cf with SMTP id
 2adb3069b0e04-5c1bc7d072bmr11684448e87.25.1796158274182; Tue, 01 Dec 2026
 12:51:14 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260824121451.3348583-1-sakari.ailus@linux.intel.com>
 <20260824121451.3348583-20-sakari.ailus@linux.intel.com> <CAD++jLmJUvYUSf0_TKPOW69UKhsEPRtO19=M8whkTnDHFLyOTw@mail.gmail.com>
 <aw19QsJyqKYVfv1v@kekkonen.localdomain>
In-Reply-To: <aw19QsJyqKYVfv1v@kekkonen.localdomain>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 21:51:02 +0100
X-Gmail-Original-Message-ID: <CAD++jLkmOPytsgw4z-SaWmzj0GxUaQKH=qvaGuo=o8wv66PNyw@mail.gmail.com>
X-Gm-Features: Aa3M54ocQI2KjtIq2xvk7amcsVmWDFoY1f2K0deID2PlB_DuYBsfnc_NxInN_V4
Message-ID: <CAD++jLkmOPytsgw4z-SaWmzj0GxUaQKH=qvaGuo=o8wv66PNyw@mail.gmail.com>
Subject: Re: [PATCH v3 19/29] media: nxp: imx8-isi: Use v4l2_subdev_get_frame_desc()
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org, laurent.pinchart@ideasonboard.com, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Jai Luthra <jai.luthra@ideasonboard.com>, 
	Mehdi Djait <mehdi.djait@linux.intel.com>, Mattijs Korpershoek <mkorpershoek@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Sakari,

On Mon, Nov 30, 2026 at 2:42=E2=80=AFPM Sakari Ailus
<sakari.ailus@linux.intel.com> wrote:

> > This patch is affected by the feedback I already provided on patch 10/2=
9,
> > that the i.MX8 crossbar isn't just selecting CSI2 inputs but also some
> > other stuff. Different "gaskets" as it calls it.
> >
> > Other than that it looks fine.
>
> The driver doesn't appear to determine the type of the interface in
> question, apart from using frame descriptor type.
>
> I'm leaning towards trying both when the interface isn't known.

I think it's fine to do that, it's not the most common thing.

Yours,
Linus Walleij
