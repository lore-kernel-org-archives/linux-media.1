Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593245;
	b=LOAle64I3xCyy92qiSpof1hhCuOlGLqgC7M2WMwyW30Tx3K69u43gsz1r1+3ahfnRkTK
	 Ly2Y49pqV3rBa75u/Q4sAQLya7JYV/IvAZfJifLW2V5snrhMTFirfLYwKVYY3cYuUWUXU
	 vHKSMIHghJPifJ1+v6DNTGJ8Jn4/oERgy5Z7HwIC+ruBqxxfIbfVeE1NK8VdkcRU9bAkC
	 r8ECsLl/qZ9ULZ3jktp1wnCyFh/LykD/Z1Zt6+Qv4C5w6Tu6MeHjcVVQxBM9O/qaL4VBy
	 8PA/sW96vlABHxTgW3fGIhGeBDCVlGeF1wd9NVKXQN4n0akRSzR47TSE3/1WZt6o0/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=z6sdU0JqYZGk2fVZUxnwxM6rZxTn36Yhsv22QUxpAdQ=;
	b=XDgbR4p34WF+yt4Dsq4r5pSWqhXUyH5Lcri7YvoBuKVIU1BHNgvkrZEhH2+YOFkkOaYa
	 jpcwJg2XyUSnOCSSXxmLZAk5OfIgJWIonHjQDC1zTZ3vGYwpttO5dfeZ1ugmxMRc57iGs
	 o18TLn7/jYnURwDG20DtHX3lEQuNmxwXm5ytJrY7D1l6JMdlmw9ujWx8QyWOjfYytVQ8N
	 bOJ/cuSbFWonJEn7/ViAq29HOoarlqyfg+GrjZScx53sfnoIm9pufU6rfAL57jwUZs63A
	 m6rWYM43jGwSwVDcxwqYzDzTUqgXMSOcFP9qYL+Y7hEZZpF/OIvp0s5DnHsYArnDxtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dF0Zx3JK;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C01A5606A335
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 01:14:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C01A5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dF0Zx3JK
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-49d05d51553so47712565e9.2
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 17:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798593243; x=1799198043; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=z6sdU0JqYZGk2fVZUxnwxM6rZxTn36Yhsv22QUxpAdQ=;
        b=dF0Zx3JKp8xSATv47PRlQcla+f9CeFbmdx5h1kzYqEPmdbI48LikC2XL/7F4ImbvR1
         ymOL7zk6Xs+KgeQNmw3qpYbfR69r/PJAkpHdBrNTkRkgf0W+pC//078D3UM4jDECurwa
         48bI15+atXrC4VRXQdLfGL836Oll0U4Jruixq/CyeELIGv3fk+ETlx+lwpEdfvMJ1T05
         F3Ez/jnrm6tUfuNxRQ5TEKwMG9bjaeuWEZAXZpFNezAtWd6VQ0anjWHtfhdEqHfl9GON
         pNhbC+IPM9D0MLxFSkUXDO3t4MOAYz1c6+e9tE2FkuvV0D/e5xCOpKOSQoiU3jhqBPd2
         yaug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798593243; x=1799198043;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z6sdU0JqYZGk2fVZUxnwxM6rZxTn36Yhsv22QUxpAdQ=;
        b=Nj9LZypuJl6wGDtjXbPwHioTvjTJugTgvbMDhoHo60+YR6wZGDcN/OmgWsq/Fp3z7s
         zveBixWWhX/t+NbfvESX17dQNnkj7Ksvm5jmQehr17evaZgfeIYCax1YDzf90g3FkNpM
         E7xVJu6Tu1j2qFDaglq8DD42ZA8lrehMmuP8a0/uJDI9cRMUYzLhtr+UL/RvgvMNANKF
         45OMrfwRyTqb+YOXv4V2yh8qeU2PpPv2eNbQL4oTknzjQ/E5VUWz3Q8C2Ua7MxryvAOH
         flHln/3K+9IW2usZ64v/77PTgkn5Rs6E7OdheGO3WdcgVCxjHFIOF771WJlJBQx4LRFB
         Usnw==
X-Forwarded-Encrypted: i=1; AL+hErFgkZt+t99UWia4K9PKSZYvfPvcJa/k9PD94ynEkCyvKsIARCYOLGhMKQ1SaCrDyAD0fznq5XjEP7zVUg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHtka57Z1VAHyFup334gI6LstePF2FyUjpymB9zh2Y7xoZFXUuH
	EvqyoYEZYETFqlz6E8iXf9t5ismuzq1hMNKvBBVSb1beaTJW0uXARyyNc2oZufXheT0=
X-Gm-Gg: AZFdTZeFa2bxHNh25Tje1ybLxs1lmDN+eATIs0fIZmUl3rw0TKKRypbxUveBxvcg/h4
	dFWts3SIwBgqHjszQO0b3pQZLG9bQ21/NshGrd27Zuy1F2n4llwwlq1oQoiteHnrWGm+cbNjCNM
	e759Uara5EaZizevuz2KWdWYFJMJYxSmk1ChRZ4IeNLROmiEUia57ThTuFE30sSeCT63lQbkemN
	KkaanGHqT4bBSIXeHgQqPxDkCLPIKsPzMqe4/6mdFtErxY+P97OvJGb3WXjFbEiD9t/nhpS5qRT
	joRJ9TLj1cKTr1I9YzpxhWjBwePI1JJUommmbrQ87l13bBp4m2+COTVP2ZLLtbh4RcgWg6MRtJe
	Qnk1jMzSRGZxGZ8cWxBFdkE+e4igqHWn7a8YJZbm5eYTiVuGUEbq/noy8GD/P28Lg3FXFV7kbXS
	y3/kYAiMzbdH0sf+b5IP0GEpsassCL+fm4PtqwKd9e9MUd7/VhDuY1ci8geMHNXYLTYrxgX6Gkb
	W61+17rhbq8puKulYvfwbZ/XJ2adwm13uTfVig0EHds4L+aXx1VFxWOt5GqiZkQYB1RnMPsCdb4
	YtLJ2Wyc1UbQ9tzgTtV7+SYWQVyV4VMItoA8k3X5Ltd25CWAxZGzvqc=
X-Received: by 2002:a05:6000:2c05:b0:4ec:f2d8:3bf2 with SMTP id ffacd0b85a97d-4f00dbfa44dmr40329510f8f.55.1798593242785;
        Tue, 29 Dec 2026 17:14:02 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm56718106f8f.54.2026.12.29.17.13.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 17:14:01 -0800 (PST)
Date: Wed, 30 Dec 2026 02:13:58 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Fabian Lippold <fabianlippold1184@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
Message-ID: <azRajIre0iY30gxt@monoceros>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com>
 <azIsJcWXmPEXmjfS@monoceros>
 <20261228094147.157014-1-fabianlippold1184@gmail.com>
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
	protocol="application/pgp-signature"; boundary="iitfx7iociii43xk"
Content-Disposition: inline
In-Reply-To: <20261228094147.157014-1-fabianlippold1184@gmail.com>


--iitfx7iociii43xk
Content-Type: text/plain; protected-headers=v1; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
MIME-Version: 1.0

On Mon, Dec 28, 2026 at 10:41:42AM +0100, Fabian Lippold wrote:
> On Mon, Dec 28, 2026 at 10:32:47AM +0100, Uwe Kleine-K=F6nig wrote:
> > (Orthogonal to that, is it right to not use i2c_device_id in an i2c
> > driver?)
>=20
> I left it out on purpose: the sensor is only enumerated through ACPI
> (OVTI08A1), and the driver needs the clock, the reset GPIO and the
> CSI-2 endpoint from the firmware description, so it could not work
> when instantiated by name. The other ACPI-only sensor drivers (ov2740,
> ov13b10, hi556, ...) do the same. If you prefer to have one I can add
> it.

If it's known to work and matches best current practise, that's fine for
me.

Bet regards
Uwe

--iitfx7iociii43xk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAms0WtIACgkQj4D7WH0S
/k5Qhgf/eRteInjPxBXf1T/bPHFOc+KUURzJBVkpZpEYuVxE4dRddVsNDj5cDvtj
oFsxHcwYwEFw+nsz3zlNvV02xTeoCSNt3CHTHgLQC6sAMB4S4xrMyUadSHo3bSdc
4FG3kP52X+R6IUS6mweCOuYDrI3RavmecKL9MWNIBDgunWQCTx+7wOq2CPHEDI9f
y2RmFkhnLV8rZDQXfW/UPGnDDm1FO4GbCBwm3lFS6YfS1DzEEk/du6TptDT0qT2R
ZCcSIdbaWNXZz/HzEQ5e9zHpxI/5rnhrzAIKcAy1TiV5fzFnVyrnLMvcByCfIR0q
Q75GTOQPKz/mS0Sys2xX7rj0O1MXaw==
=Z8xv
-----END PGP SIGNATURE-----

--iitfx7iociii43xk--
