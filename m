Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798450375;
	b=OWemRnB/iGvwLK3MXfI1n+SC7D+iS4w7i7auuKbFhcAgCuRhOBN7tSkXsa6lGgTUNP2B
	 5fXjT0SuZv/+Xf2UFbYfUcrr0eUL6Tww0nid/pBG/Sk/569RTCfn5MGU7Fu/jpiR2VEk4
	 anTmA0GV0yA40eyXG2kjiG5ede94zF+9GVT/419orhmCTaGYbgsS0497LZBlWNsdh6OLH
	 dK96Km8pEdxJe9UcvbtF06tVjkE3lRYWL/Kxy3e0I/agxC9Keh3v58Usm/oyfcCgNBnWl
	 0DjAN/xQI/RrSGFIsXNAU00tGzaiwtAZ3ZOzuf0/hoHEaBU76MA6JV6TvGUWSp4aMGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798450375;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=h2tZogjT6LRz3vOZNE18H5MpjyIej8/BTrloUfjQ3Sg=;
	b=FFhltofYsHwMzybNqA0yOUj4X+JfqDDnJePh7CkK82xCW5WT9iNVawbVtnq8zlaJSnwk
	 6nArxlEdwbYbc/KRn+PQPPLomKg31GMxe+SB0A830zN9P30ej6pkmF7RoXClpJZCvyPC7
	 N02tkCpFWOP1YzrhKxXvOJWbQiG65JO3p3QrUKiuQVFnkTm9eHTENEPgMFDdhvrPwiHAT
	 0FmfIjF8HeJ9X22pW0NKE3xnoE7xahm2aDOhQVim9KUrO0TkLJSm3LsdXiZtjW86w0cZ4
	 BxDusmHvWARwp0AoH4PPjvWjbePvHqv9l8lj5V9MZRAT79E7ZE8B6LoOECRE8vuVjxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BV1620PI;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92439606A31F
	for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 09:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92439606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=BV1620PI
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4f1507310a7so1711489f8f.0
        for <linux-media@vger.kernel.org>; Mon, 28 Dec 2026 01:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798450373; x=1799055173; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h2tZogjT6LRz3vOZNE18H5MpjyIej8/BTrloUfjQ3Sg=;
        b=BV1620PIaUzVuMB1FkatFuhs5BmjvdkZr4/RRimaSVBITlWqGOgMh3ugq1YIC8XpPs
         weyNyZsQ4/DKi0mcFV3oNqU6NmCQnNbztxXnckE9cdZkHfdqgpxNzV+TIhetnrKF1k5i
         xv06BfLul8a/2R5J0m7EWJgY8yFK8YudMuBGyq60mRer/64W9hKYh+7SbbsP+/YJ59+O
         aUeGzBTev5YTSISkKWoqlXijIxn4dtdMmD5eBPgKDNV0VC3TGmAfIR7LZ09uC6nkgCRE
         /tNTaB6NEoKKKT4N2ARk3AnQ6AhHuE/d6+dA57PU81TbCwa+NeevEe1N8nvB2qEArbDw
         MwnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798450373; x=1799055173;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h2tZogjT6LRz3vOZNE18H5MpjyIej8/BTrloUfjQ3Sg=;
        b=TKSv7WpRRyR5YJFwgLxoztHoMob69ScN7ZxDsENQ5XnL6U/1KIQTte5CvhlT2I2Ygm
         4amCk2fbL7U7G3nUyo/g3KUbKfHVIIRTkLAK+IvR3GctDuRrbOSeT+lrxJmfAsNZeSBN
         Nfhl2iMgXcGWJ/KwltAlEynBaZ5+BNSSSPnx2/xoOgcflYTtL0qQwbrxhVPelhJFBYZb
         Dq9J8EwsPOjAlB2dF6te69A+JEcHJvdOH40zq1LZGXx82uf2Gz55oda7IHO7znPOMuzD
         6CHRWgIYPkcAxufrUmfUHIpmSSzt7pY0uPZhcqnMk45HFtu6Rnk/Rc3Hwt5rkRnmVJ9Y
         6IcQ==
X-Forwarded-Encrypted: i=1; AL+hErFrdLzV7/niG2ZxkNBVZvVdsqD7uKUNOwEawIawxg4qArNaKEeTN8x22w6WTEIBl8JYeI9klVXluWefZg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHnKwuJ+OfrC6mPvb+uLxIa4FhrtczEWt8z9sk7RSqlpv6Ugo5x
	YjSgBJv0cxPa0NgBwbgSLs5ffDOfmtAwimWJK4OJY5b7myBypaDulEzT8u7qnumLKjoq6D/NG11
	Ethxq
X-Gm-Gg: AZFdTZcBW3mfHRnfcwl2yPDMisX3CgWeJW/nb3JK5wEI6eraMh/4wr2sr8rgaCwHlHH
	sz0ip5jY1TIE1Hov4abismkkC04TWeLki9ITEG8drtQMkSoLzIX1t1TXTmyaIWvuRPkOcPiGkCO
	5UZW+I8Ok2R2Un6n1KFkz4VOzAg+sYns9rb+1okm7ihUsngw6LQRQxyCxu5o/Dt8qzmu4wEi5TU
	n4+hkrxaSVVc/UUIQcA377UFdcQ7RzMOcw358lmoPx0CJEZY3oTojD8oIyubHKCeQ9D9tKoYXTu
	ntj0/eLjKBOo5vvCKqMAcjTgeqauZNghnsjLyPoaxCkoVr6/koyi3F2fxA9tZCGDLCPPidIuwXZ
	CqdvvtDoNQpA0iYomzo3ewE2GC6fTDjk9nA6NjAyVCc+W/c8lW0JKAmYxLK917lOWcop8yjUBL5
	yLedLExdwc/D9DP0viyxyLltiEFTnxJwS/Sm+XBHYhi3LaZnz0Fw13xyk0K/FW5Hdi4taFdag+z
	k5D6UqRoEFoQ+K34ar+fWIR+cQKEP38rfFq9VMy0oO0ITRCsROwiDSs63EF5wzmTxmVSZqaRTNs
	7+S3dNHVWzf/LSjNHkSbBnEsbKloJk5FixwDF7BtyIbSQRdtiw+cphs=
X-Received: by 2002:a05:6000:2911:b0:4f0:d6d7:ef9a with SMTP id ffacd0b85a97d-4f0d6d7f2a6mr33509049f8f.12.1798450372565;
        Mon, 28 Dec 2026 01:32:52 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ea99db3sm34965216f8f.45.2026.12.28.01.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 01:32:51 -0800 (PST)
Date: Mon, 28 Dec 2026 10:32:47 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Fabian Lippold <fabianlippold1184@gmail.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Jason Chen <jason.z.chen@intel.com>, Shawn Tu <shawnx.tu@intel.com>
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
Message-ID: <azIsJcWXmPEXmjfS@monoceros>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com>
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
	protocol="application/pgp-signature"; boundary="zaugsy7n5xz6ummq"
Content-Disposition: inline
In-Reply-To: <20261224071222.29042-1-fabianlippold1184@gmail.com>


--zaugsy7n5xz6ummq
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
MIME-Version: 1.0

On Thu, Dec 24, 2026 at 08:12:17AM +0100, Fabian Lippold wrote:
> +#include <linux/i2c.h>
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. You're only using
acpi_device_id from it and that is already provided by <linux/i2c.h>
with introducing less build dependencies. (Orthogonal to that, is it
right to not use i2c_device_id in an i2c driver?)

As I'm working on removing <linux/mod_devicetable.h> I appreciate if no
new users are introduced.

Best regards
Uwe

--zaugsy7n5xz6ummq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsyLLsACgkQj4D7WH0S
/k5AHwf/RvStDMOMa1zIhpJ6y+SS6LM76ueJICE3i3jZYjsEwCH+DGTVSZpqydmR
fGLWsT4eViXUrTjoUlJ0kz4n/1WbVpyYyr4rqx5e+eIENAFJqLEyxUYkkbKpdA/S
u+89aniaMdiVa3SbC0A5tQdVBQwIrrWBiQ2ALSk/+vXl5+NCUmHcGs7T+d0mRgsk
qm0QL9lhdMcdymTrqauduc617tLdd0U7Q8+UdHfV1WhI2Kor+p2ls3PKGBOE9GkA
QwX6JuD6Db5GP5JqBRJP2lULHlK0bUPiA+j087QfuCqCfseNhs72QxIb3KvtalDv
l/jwOx+IUIGqQv9F10BMyntJGTSXEQ==
=bJf0
-----END PGP SIGNATURE-----

--zaugsy7n5xz6ummq--
