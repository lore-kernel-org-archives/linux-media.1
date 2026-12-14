Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797236448;
	b=Kc9VwIN0Aeanx8UM/95IYFHgPfYkdUJwbZOirSiPmmVYnODcNQoxfK4PCYOIcR95NEWw
	 pDT134ij9G+wxLeJtUrN+2ddchZ43lGeYr44a0CT4svRH4f38O7NwbqF5MQ+DjeMItQ1z
	 D35S7RBamKru1PvNZCNzrPVT+/rOaDhJK2+kLJgXgeH0YCTeNZqg8tEIrIfm0pkB/NDnq
	 x56H5cDEPLan1oiwABwVvmkIqv0LKUgzYZMzahg0jjDYQX3lHimP66yvh0WM3aFLhbMPE
	 Xyjx+mOZXH/HTfcmtp/E9oA+3PjGpeDhRiq8vLCSGz2eqRVhdEDEtos5nYabJHm5NxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797236448;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
	b=5smBfBJ/VBUE/nSzFQYLwGpRAz5AUKANKK5Qdm9I5Pm2y1h61dS05EirN/5ob8iUQD1d
	 3W9jGIWtc1Y4IPe/JkK5WZsQ37kEpbiyOainUPmPaGFyYv91a31c4k1ecin/1QRfZEmcA
	 bAmgLOvKO+Yc4LAeWxKTm9RumcAvjhJOnhs/AlEvsGk05/TYzx5Dn5kbhjCeZeq8ZoZ8i
	 NHaOZUFLunFikYQ5YDPAXxu4xbH4tC//yj6rzHmJZiMPLSE2ZunQ1o40pkH5SkphRP9lc
	 bF2eXCL1TFZ5ulAMK7qETw4EGio3w9bx24UgRZGvLt/xyC0/mpHbK51vLRrY7PiU06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58A07606A32F
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 08:20:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58A07606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kNsfNiUs
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so2081502f8f.3
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 00:20:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797236447; x=1797841247; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=kNsfNiUsMB8ZxeCF+hNaR0BaSHTWCmC0Ps7Gp/HEIlul+8J3SZkYQtOfcXak1HPPZN
         FqDtmR2/+Pl7iTdwDabX0lnGXjI8WizYJWKyMhZfMmgtDB2YL9FcEm3/ONtke1po1prj
         k4DBuwEjP5MtFHMERy33yyBPFzhkfKQ/awZQBulTl8c6NI4451ctFLkg1swsuANb0Mnt
         Tm7eoMfzUNR4ZmRcPGw3jjJv3eXzogwNGq9kQohROnWcrGuaeBrQlCBo/QqNO17EyTMW
         0ArDzr1bcALAZbPjWFprhpQUkkXZEujT69Z87cy3+w2yRFItFMKPEkS9/OVgILl5kxQQ
         9tnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797236447; x=1797841247;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iTdvKhM6miXnQ6uu243nzJWON/lHKpMIYbZc3j34iGw=;
        b=RLFof4Q2ZBcVvdO0UuuiCsiVUAHrsQQ0+NfXAWsXUrqwyjzXjvikyyHhFL/3AW+uzH
         GGM3icq05VJZCiM0rMAx8ejsZTEJyv070dkpgT1jmK45pwKxQB6GXZJxmzTHbtgyxC+F
         FGNFzXKZQETZS6jWlq2GPWcrVD30z2wktZIeQkPYNEyY/mGGE2QeNkf2NS7/GhkcJH9C
         LeB/k8Lc+zCVi8rNBREIBH7wPAVk7dZrT8SDXslc+/SiGzeUKUKWnCJL4GDPrmfEVCDB
         Vsw+FA58LBbWH0DFSKF1/k7v4QD82r5E7SozmeCz3GieIOAv06qAkXM6tepkEQdwNtzp
         D+Vw==
X-Forwarded-Encrypted: i=1; AL+hErGDHks4iImE+sRnSC7EpK/VKsE0RFjE3F+9Jyx5J46GMgm0Ks+x2TEJ3X6ah/JIvGIn5HxpfP35aSSS+g==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQzw7zQd2Xn1TSkox8yCXBTUdLHilAHSxIrgBlrj13JyRIHZsk
	FcAeoZxY4gYUCpiIhy54dO4gA7iVvcB74buYtmJpT207+YVqG767D3AYP7+BIIFFTls=
X-Gm-Gg: AZFdTZe1GbODe8IGep4dDCc5sGowmqNL20xAwvndzEdkVkKo5oar988Am2EgupnEC3k
	WMPy6vAiAhvLErEJOJFXsuzBKh79G5+DWZSGLbHM+MKrsVxZKBo0csed7QwUxz9Qzxuh59Nbgah
	vyaHO/Hu7LuVz9sgu3Lb+IV/hc4DUemSluMAljsADD3V4UCULGJuXn7qwGSH6pn15uhRRF2frHu
	HxCvAD298eRA69FL29CTL1QSOtY/sBZKePlZnD6nE0H3i+pJaXO4fgxgVSS8qJzNRUTbYvCF8+/
	CHIKd5+saYmLdaEgMiAz0HBPCUjXs0xSP1Z65c0lYpIBqQmH8kSxI1ZXRvuUQoRI5hv6qtxiMu4
	nv4PHp/s/JWvc8/B/G2jrs4css4O6RPSk6J6QAyj8Bm0JVtDEGhqKgUPqWQ+qYNH1wc4W7CstA/
	RrM3yuwkAAq98Il28pvSGdQUl+3WSuMYl/MbGois4jF9SqUmVSe2H4CEOaEksFY6VjyOLrIDPTz
	AZ2pe27C1xSedPOGyce1AvlRya+4yZznP0SBsbUBnkw7fzRotEADmFUrEPE6YfvCRmL+S3IcFAc
	VmbRK215+JkOqREfYuUvHkB/9H7iWJEvdgEUUsmx711G984Nb9HBQR3oEG7uiuuZSOjRxZa9GuG
	UTeUZQfv20cosIM/gKaV4yny2xjcL2FO02uxEc3LxNouPfutMWWpwGShVI3w=
X-Received: by 2002:a5d:5f06:0:b0:4af:cd40:6fcb with SMTP id ffacd0b85a97d-4e55b16f68fmr8661982f8f.57.1797236446801;
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Received: from localhost (p200300f65f125a0831d83aaa8f12df2e.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:31d8:3aaa:8f12:df2e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209b4asm8561428f8f.16.2026.12.14.00.20.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:20:46 -0800 (PST)
Date: Mon, 14 Dec 2026 09:20:44 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Vasiliy Doylov <neko@altlinux.org>
Cc: Frieder Hannenheim <git@fhannenheim.net>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Dave Stevenson <dave.stevenson@raspberrypi.com>, 
	David Heidelberg <david@ixit.cz>, David Sultaniiazov <x1z53@altlinux.org>, 
	linux-media@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	phone-devel@vger.kernel.org, ~postmarketos/upstreaming@lists.sr.ht, 
	Vasiliy Doylov <nekocwd@mainlining.org>
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
Message-ID: <ax-mKmMKs_F8lZta@monoceros>
References: <20261212-lc89821x-v1-0-6cf5f1e1f5e0@altlinux.org>
 <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>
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
	protocol="application/pgp-signature"; boundary="5we7yi4sjrzy2e2d"
Content-Disposition: inline
In-Reply-To: <20261212-lc89821x-v1-2-6cf5f1e1f5e0@altlinux.org>


--5we7yi4sjrzy2e2d
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH 2/2] media: i2c: Add driver for LC89821x VCM
MIME-Version: 1.0

On Sat, Dec 12, 2026 at 11:04:07PM +0300, Vasiliy Doylov wrote:
> +#include <linux/i2c.h>
> [...]
> +#include <linux/mod_devicetable.h>

Please don't include <linux/mod_devicetable.h>, <linux/i2c.h> already
gives you the *_device_id you need, so just drop
<linux/mod_devicetable.h>. (<linux/mod_devicetable.h> pulls in several
unneeded definitions and so increases the amount of build depdendencies
for your driver without benefit. As there is no good use of that header,
I'm working on removing it.)

Best regards
Uwe

--5we7yi4sjrzy2e2d
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsfptkACgkQj4D7WH0S
/k6INwf/dB0znEmSFc7IdIctQCafgGZZOtTndj5vZzigoIgRcMAiAq/ioakko8pj
uKDE/LAIdlgeNP8gU8IL+iQhm9EtVBclAPUmMdi39sWZ8HhBgi0/q0q2ug2Z82P0
Z/2sYUC4WfYP930mL4LdjcLEDyMQfJQZCsEJGdtyFLqSVdxtZ5/PVNUPF+uC2QTe
XKdfVufYoeeheyaRmG4UyX6NpweYfK2tV0gh4SWFoyGIFnl4vr8vKXshRCCwPGo5
qTZFcxzf0v8/fv3gynFz4fU0QlDHQohW4KhFSxwTrfsglNFV609VQkrNxmb+hSbH
d0XXBuqXAZZ5BQo0SFH34csjuQQzNg==
=rZdv
-----END PGP SIGNATURE-----

--5we7yi4sjrzy2e2d--
