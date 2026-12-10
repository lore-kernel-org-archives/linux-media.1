Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.117.254.33
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941075;
	b=NOQBwM8CnsEnnZc6W9ecA0QLVLdspT9Wl+EkmdiQGQMtrDR4XHmSlHhK/Rg7HQ0KaheR
	 foRCRfxLtMrN4ngkkCy1+m9woBsZDyiK4cfOC8gq7XDNV9K1Iro6hRtmbPVBzz0MdCHID
	 Jh1k4Mqr3C8xcQtko7n1L/A9KSAvC9D99SurZWgJli31Kw7oLn7vswjq7it5BOz12sNvL
	 6/BoP9tL+Z68pACJDT8nq7wACeil5ISzoxSCd447l/vmdC9FIbGARtVhMIT4jlUjEyzle
	 Jge8mLgzCDAg8M2WhrV0OlEw/U60spJu1TRFaVKphnVXK9AnTUR0VHzVL1rzhZTzA8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941075;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-UD-Smtp-Session:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=QpGuenvCDg7FdNO1U32QpFuWKohaSMWdKmlg4+OhF5c=;
	b=R7pEGu/SMci20Zde+yWndjFoq+wZPg356woNBSve+6qyK8MokuM+Gu3wSL7W0Mb2z4Uf
	 Zn1KjsxS1qxbYNlfofwEmKw7LEWy5tzXqdSTXQ+Y4iL1mXCXkMeOvQFrWKfLX1Pu3Z0bq
	 RHY4snVdDKtO9wMp0LMwtAzDh4mC5YqcGjiB5OYtW5gvPA2xW2SQGor6ybMM+LAakU2uA
	 m4T0l9q++JLiecWBhIijRAsD6fP1tMdxcjgj9BKlNt74jxifL5BCTmTgmmUvF862dfRf4
	 /YBxGz7jGxPrxr1lX8kcr5qJ2vS6rReA4SS/WHBjZS6IdbHAEg7ww96/uX3f326k5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=sang-engineering.com;
	spf=pass smtp.mailfrom=sang-engineering.com;
	dkim=pass header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Kme9HLo1;
	arc=none smtp.remote-ip=194.117.254.33
Received: from mail.zeus03.de (zeus03.de [194.117.254.33])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7E9A606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:17:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7E9A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sang-engineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=Kme9HLo1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=QpGu
	envCDg7FdNO1U32QpFuWKohaSMWdKmlg4+OhF5c=; b=Kme9HLo1mr5LC2Nnl54e
	b0VpIFZlOnkZRr5IU72HSNahWv9RlAua8Tp6U/XrJzUZcuIYvZlVW4NjtSFIFILc
	kjBVWRUzor0Nl5Vh8ZinZWiyaG3gkjXAB69jOxLR/z7PmD3cZA9NYJkMSSYb5v8c
	CBfF4ifJfURuwT6olZYzn0Jtbn9DGE7mPOdDED/mUuwBlgKuxXImopZbZ+Wiea2W
	yezbZ7AXjPo1Z8CUei3PC5WMuXSlPepRZ0As/9DQ5h4KGBBx+XcCCI3lizFdQSam
	nZk3TYGwUInlhh+JZrgoYX8aYRmpnqyQhg4QnTFDywWcfdgY8FHoiQUk9tXZW8Ec
	Vg==
Received: (qmail 933803 invoked from network); 10 Dec 2026 23:17:49 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 10 Dec 2026 23:17:49 +0100
X-UD-Smtp-Session: l3s3148p1@Ufkb8k5i7scujnuq
Date: Thu, 10 Dec 2026 23:17:49 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Herve Codina <herve.codina@bootlin.com>
Cc: Andrew Lunn <andrew@lunn.ch>, Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Peter Rosin <peda@lysator.liu.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-i2c@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	Allan Nielsen <allan.nielsen@microchip.com>,
	Horatiu Vultur <horatiu.vultur@microchip.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Steen Hegelund <steen.hegelund@microchip.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>
Subject: Re: [PATCH v10 2/6] i2c: core: Introduce i2c_get_adapter_physdev()
Message-ID: <axslCCxj-DavQg63@shikoro>
References: <20261118133927.366482-1-herve.codina@bootlin.com>
 <20261118133927.366482-3-herve.codina@bootlin.com>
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
	protocol="application/pgp-signature"; boundary="vU9lgV61ehdPPCOD"
Content-Disposition: inline
In-Reply-To: <20261118133927.366482-3-herve.codina@bootlin.com>

--vU9lgV61ehdPPCOD
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Nov 18, 2026 at 02:39:11PM +0100, Herve Codina wrote:
> The physical device providing an I2C adapter is the device that calls
> i2c_add_adapter() or variants and i2c_del_adapter().
>=20
> Most of the time this physical device is the parent of the adapter
> device.
>=20
> Exceptions exist with i2c muxes. Indeed, in case of i2c muxes, the
> parent of the mux adapter device points to the adapter device the mux is
> connected to instead of the physical of this mux adapter.
>=20
> Introduce i2c_get_adapter_physdev() and a new physdev field in the
> adapter structure in order to ease the adapter physical device
> retrieval.
>=20
> Signed-off-by: Herve Codina <herve.codina@bootlin.com>
> Reviewed-by: Andi Shyti <andi.shyti@kernel.org>

Sorry for being late to the game but why can't we use
'i2c_parent_is_i2c_adapter()' in a loop until it returns NULL? It could
be implemented as a helper function. That would save us from managing
the field in the struct adapter.


--vU9lgV61ehdPPCOD
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEOZGx6rniZ1Gk92RdFA3kzBSgKbYFAmsbJQgACgkQFA3kzBSg
KbaRFhAAoXOzyfnjtT7rKvv1HoJbMYDYKbw7Tgrdps3Rf3TtFM5jqMo46zVNJYxJ
ETfoauNj5ZT4T+9TIXMBMYXosUDgPV7YwG4pzVnW3uNFl7AsV0reogWSiTd4lRWr
bFPjqZ6frnK7OfV8vAnpHz6+whmX1M5Dl7ybtQRvLhiVKkco3EdVPm65NEr4UYGe
vE85+oYnfweOUDUjUAsgApVkWHrYGNjILA6iI3G68MsTReK0PucukNKYtLuvbK/a
tbRblzCmdwB1zXCyI2g2CA3NfaOVTFYXM4p0U/n9arA+vlzk0pm97dJISkBm3uMD
VfydxU6ezfiIjTkHE/aENhiGoJk2espq9K7IoiNYBwIDzih6HIWc2oF3AmPMk1hk
t8tI9op06BEFNppkIE8SOEea96DUvQSGIyRa90oYjL+3GdG7zMY9T1ZbzHI/P9Te
o7unO6M84I6Onj5hCI2rg0YAu6h2yGzAGzSjl8QanBtsPlRoo/k+Tsyob/oZnsXa
YD4wRskNeWGIaulYZ7bavUKXVx2XUAnOu/IfooLEdjr0XzOpBREs/oS8VFapORar
hIAT8asurYVHxLZUy9Lad8ZNw3R0cGoRSofJRTGYHTwjTb0yKFy1GFB4gl1e9lvv
sNZ0rWeVBIUyQJLbo8v5IW5GlD/bKbNSNdgtFNr7CBXU9nJyJrM=
=QCWv
-----END PGP SIGNATURE-----

--vU9lgV61ehdPPCOD--
