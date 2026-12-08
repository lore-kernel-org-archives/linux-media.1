Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752535;
	b=J2N4GdjMLeq2CGlqwkR5qu3qoh8TO7snIpk6pPOtwUavHdjN7nS5+tyiON35wztzSRKo
	 Xb2Wj1eGqOT9dZ4r3vjJg2UqxlKl0mhF3R8MJ9f61WA3UA8EEBvt004g68Txzx39NdMCi
	 Hhuz8r/Cx3S1ivSbPb7MRJrSHn3MYNpXfaC3X5wR3yWeA0PZK7lOElgRfjBvS0I0a10IK
	 lbZiSPBYwGqGM3Qp42u2e/dvr8dvjHqR0IGaeMWUg68cab+5yghVBqBKyzkOfHxbYx0XT
	 5MRHZwIeq6zRP4XaJW1bOLJ7ALhRVZ4vWjkHdFOa4Tk4O9I5IhimCZ/tBc+cfpb5B1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752535;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=AsdFudITR2/opGM2oacioGYTDgxRu+T/BVz36Dt4rok=;
	b=nThw1EltvrKZqSa2hc0VQgVzoErM+YzgfrP+lv5vRLAHg2/4/2VWrkfZxMzj0Wo+7GEN
	 8nvG2a83i179wQN0wI2grMowc205+eBKw3RgE9RZ8YFq+MH69/OVNjbeOitjL1V7o3zkW
	 xszbdc657RQfq60qpMqVI8soVN9FVDRHPMNgiYt9sr/NT11B6M00K/Elo+wi4ynjptW6S
	 /vURV7FA7ZY/ZMfaPkFR3yHRcpqmb9HGIiWiLgxtXG+dVdmYRqgVE2DgvhfMjPCD/77/E
	 wLSCPVGwTmWnEPna+quSY8s8XIal+M8GQrLjkIy25v17KASiseqajtdFHLk6Xr8hXWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=R4m9Ao78;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65971606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 17:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65971606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=R4m9Ao78
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso78725e9.0
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 09:55:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796752533; x=1797357333; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AsdFudITR2/opGM2oacioGYTDgxRu+T/BVz36Dt4rok=;
        b=R4m9Ao78/Njp5f8WR1ALhGj08L6dO1XZiPUQP+4nniKG44c53UHXceVr+uKOORvlKM
         +50HGa/YO3OFWXiIyhOK+RcGplDceAZ8nOQofCWhFYR7me3G9cyDdVALnd8WvRVPwBAB
         vzX5nN3QUGB536WVfj+OqaRx11RsmiYO6ei0aCNi86DZjrAVJM8Vsu20Fer/kOKYHuk7
         Fd2mq8RE7aRv/xysiYnRd79N+DUxLSdISjxTNjk/uRaLiHyn71bHo0IFo83M2UP+4lDz
         YYspjJibl6tSuu0AOdFs1eFYylCIQLmWGnMfcr9H40V0uxPuU77HiAqCW+p6TQX1ed60
         EJXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796752533; x=1797357333;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AsdFudITR2/opGM2oacioGYTDgxRu+T/BVz36Dt4rok=;
        b=xhD9cRBGqcEd1ZpSbDerhuNdhALz4TmS/qTDckOyGj0vgSUQjNJlEnqBulQ5MZl/7E
         mdqsKkOf4JS+iTYGF6BMu4qGLd3VVCunZoH35acP1VMSTEuZy1M7sZauqo+C9R+GCGEt
         zknrKpfbVGxAVqicbzlmHyYVDPZcnMqghttnkpbHDABRi6tXYEmsa+elmr9r8Ttm+Qlc
         iTMIDJjtL83/c9F35duzFd8a5UMHUZAxTWmpV/aUeV0TCRSE9mM6X0Bt4MFwrMpLh3DD
         h2DJc7taawWWlBSJQKX37av4/ozKXQGdu5QvLU7Wijv2ChtmYmEENe2NPTkNg1GSvLJQ
         YHSQ==
X-Forwarded-Encrypted: i=1; AL+hErE2BeD+a1RNdT8Sct2NRduRq296twbNagA0DTYbTtugw5AfiESM4s1wULQagnX29h2rrdMu7Ghn29jyDg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8pKesitRt3ru17hOApPC5eptlpCkqXp4ETbrSPC5B/I8OShWq1
	DYWB20SrJNfp4B12K+WVwvrRBzRyxYUZjlvsjvj1uRL22zyYgsEGnYPSRe7YddBadEU=
X-Gm-Gg: AZFdTZdAD+qqGXD/pkB/DYP+KY6GCn+HnEO6UIJ4LrLjKiO0j39zhZQ347UX+nr+yAW
	H3jV8w1UhLfj8EmTus99rd6BnJGGXW676NxutxiRphjBBwyiw7iay5LqyHIQkZgHrmG+nspNMc5
	b2SrjW2Y3TFOuBc1nT6jOUeeQv4tZqMz9wlvhF5qA2uldQzOlmGYzje0LR5eVr+L6Wvm4jda0s1
	ampb0qE8MYaMr1tr0wprOJNMMYamr0pVR8gnFigP0jiII8EZBpqUJb56uJ0bP3isPKvZamiB+lc
	B2wrENbvxqUn+uOOm3KzEjaqdCzm4gc4VjwuJsQb/pTWpFzUly9RwhkY6p7JpjSWYp4fwwKWOzq
	GCpdrzdo6hL1wPFTXJazUkmqJOU2avalaYhZDW7X9dI9gM+lgNLFE8Db8bdyEPXMBXcUoWNIyei
	S6eKdYow58uienEHRzwZjJSYUvlBgbYF2jYC7dz6inEHxaTFEjdFW+EaowCgLZ79/0qCM7vES7D
	y0oJ+NRWOhGdM6VBjhtmVSYX1phk47UPejm1p8ik6gO5qdPI2GFT3Z+PeT/J4fM18VOWuYBDY0L
	pcr8LF/pABX+dPHbCJ1lJ3fRdMs9YZJ/Z7M=
X-Received: by 2002:a05:600c:4f0f:b0:4bc:dc5:2d53 with SMTP id 5b1f17b1804b1-4bc0ed3a567mr1892195e9.13.1796752532643;
        Tue, 08 Dec 2026 09:55:32 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bc06c30220sm88271355e9.7.2026.12.08.09.55.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:55:31 -0800 (PST)
Date: Tue, 8 Dec 2026 18:55:29 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Linux Media CI <media-ci@linuxtv.org>, 
	Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>, linux-media@vger.kernel.org, 
	linux1394-devel@lists.sourceforge.net
Subject: Re: [v2] media: firewire: Drop <linux/mod_devicetable.h> from
 firedtv.h
Message-ID: <axhDazVZDI4R9nWs@monoceros>
References: <20261208140132.3429381-2-u.kleine-koenig@baylibre.com>
 <6b181ac3.0327e69c.1b429.a664@mx.google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="phqt7xsse3pcbvks"
Content-Disposition: inline
In-Reply-To: <6b181ac3.0327e69c.1b429.a664@mx.google.com>


--phqt7xsse3pcbvks
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [v2] media: firewire: Drop <linux/mod_devicetable.h> from
 firedtv.h
MIME-Version: 1.0

On Tue, Dec 08, 2026 at 06:57:07AM -0800, Patchwork Integration wrote:
> Dear Uwe Kleine-K=F6nig:
>=20
> Thanks for your patches! Unfortunately the Media CI robot detected some
> issues:
>=20
> # Test checkpatch:./0001-media-firewire-Drop-linux-mod_devicetable.h-from=
-fir.patch checkpatch
> WARNING: Prefer a maximum 75 chars per line (possible unwrapped commit de=
scription?)
> #24:=20
> $ git grep -oE "\<(acpi_device_id|amba_id|ap_device_id|apr_device_id|auxi=
liary_device_id|bcma_device_id|ccw_device_id|cdx_device_id|coreboot_device_=
id|css_device_id|dfl_device_id|dmi_(device|system)_id|eisa_device_id|fsl_mc=
_device_id|hda_device_id|hid_device_id|hv_vmbus_device_id|i2c_device_id|i3c=
_device_id|ieee1394_device_id|input_device_id|ipack_device_id|isapnp_device=
_id|ishtp_device_id|mcb_device_id|mdio_device_id|mei_cl_device_id|mhi_devic=
e_id|mips_cdmm_device_id|of_device_id|parisc_device_id|pci_device_id|pci_ep=
f_device_id|pcmcia_device_id|platform_device_id|pnp_(card_)?device_id|rio_d=
evice_id|rpmsg_device_id|sdio_device_id|sdw_device_id|serio_device_id|slim_=
device_id|spi_device_id|spmi_device_id|ssam_device_id|ssb_device_id|tb_serv=
ice_id|tee_client_device_id|typec_device_id|ulpi_device_id|usb_device_id|vc=
hiq_device_id|vio_device_id|virtio_device_id|wmi_device_id|x86_(cpu|device)=
_id|zorro_device_id|cpu_feature)\>" drivers/media/firewire/firedtv.h driver=
s/media/firewire/firedtv-{avc,ci,dvb,fe,fw,rc}.c | sort -u

Before sending a v3 for the issue below: For v1 I already assumed that
for such a code block in the commit log having long lines is OK. Can you
confirm this doesn't make you drop the patch without further
consideration? And if it does, what do you suggest instead?

> CHECK: From:/Signed-off-by: email comments mismatch: 'From: "Uwe Kleine-K=
=F6nig" (The Capable Hub) <u.kleine-koenig@baylibre.com>' !=3D 'Signed-off-=
by: Uwe Kleine-K=F6nig <u.kleine-koenig@baylibre.com>'

Ah, damn, in v1 I had the (The Capable Hub) part and intended to drop if
=66rom both, From: and S-o-b. Will fix in v3 (unless you say you fixup
when applying, if so, drop the comment from the Author, too, please).

Best regards
Uwe

--phqt7xsse3pcbvks
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsYRIYACgkQj4D7WH0S
/k7DGQgAr6QjW8rP8IROlSpvNR4OTy2gunQ61LcDxD+oSq/u38ZuADTwtmiGS8su
S6cqAbClYKiV+kRmyqGgQ2QEIQMSgynYjOLHpE1fTNLmS3FzouzcxTlAcm0t2fDF
QR1rb/feaeeElUoydlEuypSG0y/vGGcMhD+SwdejnjWgnGea+3ZqAVE9BSftXc5y
oZU19uBg9gAHmrET1pfqRFEHlOJsjM84fGuvPr7jmMsU1tGoi3M5o9PrDdi7nQeS
HlbsyaBwcGamKGTt7GJ4NLoeQ/Fa2LFTpKVzFpCcY7rzKMnkgFjyCoqnBF8wnDYf
g5Hg+AOfZSXy9ILbhuS1fCbYuX2y8g==
=I3Lm
-----END PGP SIGNATURE-----

--phqt7xsse3pcbvks--
