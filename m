Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066279;
	b=1FrqSBAu1AgHuhaZ8VwPEA922S6jtirQk4qwa4d0gQupI2XM4ehgebFZtvax7uILvaM0
	 +fRlhyWsC6jbOtjm9UrdLqdFrKj6ByiLa6jm3IwaiIcCw3jCN6AO58GIBvjqQvKeHubYX
	 GNDhNnHztR6WGDCOCARypV+RZaiCK/QgFzoFfaeGcV3CPrZ5In7AUjEoac/IKzfYbtwWo
	 3Jg0CXQqAWzXjB4M9urpq9ROb1aQLKhrJtN47K98zaLK63RjyQSBbJxzas/2ry3+5NgNm
	 xee8wwEA7TnyiZzyyYfXyBaA/fkHO2SVqqeXJujlvcgb//DWqOmxVyqbkt1hkXV8wsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066279;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=z3UsGnAmJtT/Zg/yHLL7o5Iy57NfvLWZnX0gK5t0egM=;
	b=Y0HJs73JhovM7tUseVHfHD/5X1KXtKa1/tMtEaPLcrAUG4zvlNIQrURZBvkrwtRHmf8l
	 F8AChWEwhpLANd9ua1MygQ7ZvJy9Ld1B7twegcb0RMmWT4BNdFUytQT7c3sX4zOXv2Ber
	 91s0kBfSzq6XAfzUH8TBD4g++LtnBa+RGuJCj4sc0a9yk7+qDjb60529M7WfcU/k4m0BH
	 0HM3iX/ctf0y0HirPXksQeZ1dCCfOviKttp9WrAhA4j5dF5ZHeGA2yTv6L56q4nx/cWuz
	 7IC5zlf9rpYeoddok+/lGHGabbhmu9OH4j//MhxcxFnDbmXZHWNvE0A0ShJFe5TV38Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTNZAtPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDAE606A31A;
	Wed, 23 Dec 2026 22:51:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mTNZAtPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC61E1F000DD;
	Wed, 23 Dec 2026 22:51:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798066278;
	bh=z3UsGnAmJtT/Zg/yHLL7o5Iy57NfvLWZnX0gK5t0egM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=mTNZAtPE7VnBmTYTjlcCRA+OdcJ48LiOMi6ePggzLL1Igqs7JfuAuMe+4CBUZpNmj
	 3UqNxWErp3BmOW8crrkRFaXCeFcM5zmrlp+IUJ9bwpl1hYuYfkOYaiIM5xy3cFJGb8
	 MWdtYRFnqsSLAbde+O/NHszoo/FlqdXqAS2asfZzlrK2Bo26pua5NiJhfh4LFwmmF+
	 yTYJW00UDEQLnvzUy7Osc3YFl8VXGCjAxBsFolwjXl+oCpztNdoWE5bZvTrvFW+rpn
	 ZCzy+fMkv4oD8SiZbiZZQ0a/uDE46VtFn5/ynFSdZd+s+jjY03VPyHlrfLnrD3VFUO
	 XglMPOlCs84tQ==
Date: Wed, 23 Dec 2026 22:51:14 +0000
From: Conor Dooley <conor@kernel.org>
To: Balakrishnan Sambath <balakrishnan.s@microchip.com>
Cc: conor+dt@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	ehristev@kernel.org, linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org, mchehab@kernel.org
Subject: Re: [PATCH v2 01/14] dt-bindings: media: microchip,xisc: add SAM9X7
 compatible
Message-ID: <20261223-facelift-starring-caed4e44f9cb@spud>
References: <20261223130545.696994-1-balakrishnan.s@microchip.com>
 <20261223130639.697250-1-balakrishnan.s@microchip.com>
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
	protocol="application/pgp-signature"; boundary="JCrVxHpT3eiZgmAZ"
Content-Disposition: inline
In-Reply-To: <20261223130639.697250-1-balakrishnan.s@microchip.com>

--JCrVxHpT3eiZgmAZ
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--JCrVxHpT3eiZgmAZ
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayxQXwAKCRB4tDGHoIJi
0ixHAPoC2x7lqqnIcSxaJsPsqyU+r9eGN9RbR89f74hoouJTOgD+LtbJvfJ4Cewf
XoasifBVUQn5yJEsEIPZzfq4ezO7pg8=
=EZV/
-----END PGP SIGNATURE-----

--JCrVxHpT3eiZgmAZ--
