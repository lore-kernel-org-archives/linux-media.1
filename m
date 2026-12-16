Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413563;
	b=0ahRlekrwxASqS21Guv/mG3gDidJJF7T9HEG2iBgnBYa8+9NRrMZfRR04/XR71IgbMJk
	 wkBDZIOrAtKccWgECL4+pUsvNImTSLWASNwzUzo7wttrwA4zHjmWuiel7ZAhal4kvvGID
	 HKGI93vy3+9PuNzSh8gZZkHUVU12x1o5SxcwBDCVCSSEI63zvo3Mob0CRrByWOt0BZWdt
	 YPEb990rDs+OgFNJAMdcG0P5l+zOccIvXT9/FhlykI+kgzg5BNs7OGz6HJEqZaHroFoXY
	 ERPObWtboL+L9qK5bf6b6O3sBkPIAGI35R2cZGwOQEK2xM/gQ2zbgd66UcP3Y7QT/Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413563;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
	b=i3roudUzja1KBIhUaSmp0A5W1RT0od1ihqTcUsRngG+yxBg+kO/HCpvOMMPRgeKt3CJ9
	 uq0WPw6Ordy1vVdANpYaeIgSMBuX2JfWyLaLWLhx4eUoL++RrIXebypIrmzIU1FvpkW7l
	 1Im7C8U8rs39M5IZQ72QWiHDbn04b79cgnaCAv14s2UVcL1vKKtgybDhnCpv43hj34CI+
	 Thy7/RNp+arfFNKPCM2GZP7hS9IUATJ4CbQcnJpFmqxf4q1wXReQ6cJeNx3r6pEdfYRJW
	 RS9ghN1E12Urjos62oQw7xxIykU4yCQzGqjG3El6ahqqdWaBhC99L6Rk6Kl4k5ETrUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="lr/dqUBj";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8F6606A320
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:32:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lr/dqUBj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so17070825e9.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:32:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797413560; x=1798018360; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=lr/dqUBjYrsILFOSEJWTun4V/4AGjLLVh46Sxh8kweliujYGQYVXVmwviSYk9xYhGp
         ESUNCDeznZm5KTKilqD4H96Xru7UoaZ/+GsfKMvnU3vrLX0dZGck+TrsOCcs5PlajWDY
         E7eRH8vZw5B2DXZpDe7ZAZ/ffT11Y9ntE2a49PPdruvfujKYKv8xIbTuUcGUl2lg1VtN
         /UBmos3irHIJh6fGAScej6z8uK3QBS5X42uK5j9C9WuCx2DrMbgvM7z3kwOPkrt7PG6J
         xHeRfg+7gRej3ycoTv/TH+AmKR4i6Ha0rGys6Bs4a4Ub9HoM3UF+kNpbRPNNa6f6D6nV
         YpaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413560; x=1798018360;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+ShuwF9JVsR7l+jUyAEu+1G9xjSEZuPaK4iycqCUrXU=;
        b=JxN9YvkVpevKqdRegw7nTM/H8ifSvYBq0cTN/KvlZWdT4LWfmxy4VcOsGVau7413ZE
         nvCNlpN+iEhoAXR1T6oEZOllR+D2njpDSWr4L02WYEBI0Xyt6tof3J/G/INllEWWeILL
         yKlZ3LQAukEoNk+9wAfd3XL7LmvKa/BH5Lp2sRmUwytCJjJSdJ2EJ0URiAUXpq/wiSYU
         TH9tmvyq5TIOZdrS2r5iqMb6amv8ZY3J/TeTeDq9d/OMtD2lk18ucHfBNCmEHeFseTcB
         LxCSkaRr6hQKVDLauqb1x2SicXTqGlewJFJwD9wUbBRYe2NwRiCDNqXVj5fUAwUsvRr7
         YMWQ==
X-Forwarded-Encrypted: i=1; AL+hErHCT+jgniv180b8u85Cu+4G3Uc9oqD4n46KD1qJkEZy4+GTXBYqp8QHfhyGjphFvwpNddO+Tnz6vApp0A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEAdTsq72ISzkqByOG5iR0wefJXKxgxSiqYd/L9OvVBvFOHQFL1
	3SWkNkwPgRKiaZYMof9ufOmhKlupj4Xrkc6rY41ACQSnp6yswm4gEPRkEAGRA0KoKRU=
X-Gm-Gg: AZFdTZf3T1Nq5hAd7O/0ympiKFobgZK0ulr6JIkujjoOpQOsAokI5kp/k1w0RzuAeSH
	SlleAKs0BfwU+tZ0geCBIuaeQQHO5TvVE8G2bTT/g6SE5lUd6D36tKnIFDdG0ABMojTXAo/U9rt
	gLgxSSf3K+/CGON9daYOgOUi/ML2YLfEtL3xZWfeJ4iG9WQmTqSw6gHvOQZVPR4TJXb9P5GZ304
	RPgMe9x+2Bxhutn5x7hi5EcQ+DahLUL+W1UM4Z+zNeJRjXzRco5xfbyRuNrEq2NgEuk2vFFZyS/
	pvl6K8zIE8gKvCGAUjHq2b9aTigp/v21Ohw5dwCP9gkGKVjUUTi7R+HA+9b+E9IhQRlVajl1dtL
	qFmwFo+fLf6ilb/bN/EuFluoYvnatWUi3/C8mJIwZP2148cJCx3SSOKv0hdjvyj0Kse3vCH26kI
	AgDkjuVu1TeqC3vmXu1C7zMf/eRwgY/pZD0f6sMGqgCxXNx3T6V/bVkY3TOISdXERNidEKIcdAK
	+SK0vhVRJPyFJwI5KfLn4RIyocjhxgE26cwegr5x1oDERWU09cPnDgim8lXmvM7Eyk4HFci7kv5
	F7JSVtx7bHBwVgOjf0xWrZ0TuCIzUgJQXwTpzreF7o7LYy/bqStf09i5ZCmrOA0HK8QKSEN2Iam
	0OpbqKXwatzimZ+0QC1QegeZjyE+hrV3/AUBtOg==
X-Received: by 2002:a05:600c:468f:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bd934885e2mr33149805e9.1.1797413560359;
        Wed, 16 Dec 2026 01:32:40 -0800 (PST)
Received: from localhost (p200300f65f125a0899534a4ad1e99e51.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:9953:4a4a:d1e9:9e51])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd89790d6esm146525035e9.8.2026.12.16.01.32.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:32:38 -0800 (PST)
Date: Wed, 16 Dec 2026 10:32:35 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Olivier Moysan <olivier.moysan@foss.st.com>
Cc: Jonathan Cameron <jic23@kernel.org>, 
	David Lechner <dlechner@baylibre.com>, Nuno =?utf-8?B?U8Oh?= <nuno.sa@analog.com>, 
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Alexandre Torgue <alexandre.torgue@foss.st.com>, 
	Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
	Jerome Brunet <jbrunet+clk@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>, 
	Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
	Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, linux-iio@vger.kernel.org, 
	linux-stm32@st-md-mailman.stormreply.com, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org, linux-media@vger.kernel.org, 
	dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org, linux-sound@vger.kernel.org
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
Message-ID: <ayJaAeK_1vtuB2y3@monoceros>
References: <20261215-upstream_mdf_v2-v3-0-62589170d6fd@foss.st.com>
 <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>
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
	protocol="application/pgp-signature"; boundary="knwwmgmpq4vu4lgs"
Content-Disposition: inline
In-Reply-To: <20261215-upstream_mdf_v2-v3-2-62589170d6fd@foss.st.com>


--knwwmgmpq4vu4lgs
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v3 02/12] iio: adc: stm32-mdf: add core registration
MIME-Version: 1.0

Hello,

On Tue, Dec 15, 2026 at 06:38:07PM +0100, Olivier Moysan wrote:
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>. That file is about to go
away and <linux/platform_device.h> already gives you of_device_id with
less dependencies added.

If you really want to do full IWYU (I'd say: In this case don't, just
rely on <linux/platform_device.h> for of_device_id), use
<linux/device-id/of.h> instead.

Best regards
Uwe

--knwwmgmpq4vu4lgs
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsiWq8ACgkQj4D7WH0S
/k5DFwf/X8eV1qVojShL1m7ZzrJfQ6cch9NIzYN1CjnIAKt33g5v24PG9AuLHd07
aRPVIAlEYKFP0xIT5cTlLQoXlqm9/rrYe9MAohyi2VKqeUTuutvkyqY6hl+C/yIQ
b128Le8789EV4uJjXnd4T66ww1kf4IQDu7mWHlfxANogTSx2R1DEoTWt20whqARe
PuHJGpOPB0O9s8m6KURYdakX1aU2IeGhlCpEiyWL+rxcHMBEU+rVHlxjvCL4/m6K
F4tTNDZ44aEYXPWuEm8JRfFOg3q0+hSxtHAp+5Q8L6oLc2dXZa84h33SUx/NOAgR
3zeY7h4phE9/CA0D6JpXKYFW1POpbA==
=bc/u
-----END PGP SIGNATURE-----

--knwwmgmpq4vu4lgs--
