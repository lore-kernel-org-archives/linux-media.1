Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840399;
	b=xVmUEFMsA1hjukF5f5p2p//36sQ4mQsbsuOmnoW7W316Gga9fa7WUCCn5BKYO3q18Xvh
	 gmsmLAj3jMpnloLPxOOyq0SKkIeeIy3NyWmc1y1ZSiU4wF/3TSIuESzpYyy14udDBtcNZ
	 M4ilkwU5cBqB5ccr1kEIdBCKWjH03SiwgXgBQh7Zh4RyWau6A/rCEHw+Ejl9jmaY2hsxk
	 RyQONqHcMkMwmoTG1Ck4yEYGoVRm2HQlo5wLUBjF+I/Fs5c3UjTrfMfUZJNTaV8U2G56K
	 I3HICQV+a/HwsCy8ct4AZDFJBS1kwZbZjlXAleWXKVwyvwKK4PfYoXQ9InH+5PPdTuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zrnXK0x2BYscSHSCbriGbG+xFuXxDsl7BsfxX4Uo21I=;
	b=dW494N3pEPQKbBhbHqwQYkRQ2tF/vpm73yxlnShwP0CboQm8RG7w/1pL7xlwaAWVBS3I
	 60dgd9ncS/v8P3bfNlOHBawyOMTzrwLtUg79uHHKsONfUhFUKCul5Cp62qgTI5Yid2rkK
	 NeR5NDNXlh+qb6ATaxp8the6z1LOZxCpapkoeJfKjE3M2+xkFopZfPNRGJG4wwvJy5THN
	 ewnyXQwj47HaqEE44AVjwSUeaFHvy2JXWiXZDypCd1rmOIax7F/m1R/UDharWJMk/1x4m
	 Atoyi0YOEuavFECCZ88GGt6nJTL1p2fjkeq6dSBksg6IVlxyzieW20eHNNuWq20zYjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5f16T7p;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 679EC606A323;
	Wed,  9 Dec 2026 18:19:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f5f16T7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56BBE1F00A04;
	Wed,  9 Dec 2026 18:19:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796840399;
	bh=zrnXK0x2BYscSHSCbriGbG+xFuXxDsl7BsfxX4Uo21I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=f5f16T7pwGpjc0uQ4ExF025GWQRTjzfaiQbsUnG9djV2xq3vXLiUc113jko9U/5Vk
	 ZY5OKvGndET2j8S59DxiBJWbNdwxxbmWOVh4FSfTCKNXMbnh4eOyP+beaMioqjDJGe
	 pRoF7OuLS+L8YRi7ctSWlR9XyreMVUTtoKkIVDESgSkEYpLsmMzY9ck1XZ8JLL4Cwx
	 liQ3kNXH+qjNLxn0cr1gNtk1b91f3s9I1NNJHam8lvt8hG0TuV5Hzr74ilpHD/BPXt
	 hFM3oIvk9EsIEPmOsryMV1a+8yTEG8aRnjSw/0pwxnsbnXRTaDl9pgc9QSsfT9hxOR
	 EorjNVHzfq69Q==
Date: Wed, 9 Dec 2026 18:19:54 +0000
From: Conor Dooley <conor@kernel.org>
To: Justin Yeh <justin.yeh@mediatek.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Fish Wu <fish.wu@mediatek.com>, Bo Kong <bo.kong@mediatek.com>,
	Project_Global_Chrome_Upstream_Group@mediatek.com,
	linux-media@vger.kernel.org, linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7 1/5] dt-bindings: media: mediatek: Add MT8188 AIE
Message-ID: <20261209-monogram-lemon-9ff81ab32930@spud>
References: <20261209130227.1089985-1-justin.yeh@mediatek.com>
 <20261209130227.1089985-2-justin.yeh@mediatek.com>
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
	protocol="application/pgp-signature"; boundary="0mZ5CsQNj+oFaN51"
Content-Disposition: inline
In-Reply-To: <20261209130227.1089985-2-justin.yeh@mediatek.com>

--0mZ5CsQNj+oFaN51
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--0mZ5CsQNj+oFaN51
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxmbygAKCRB4tDGHoIJi
0uIqAP9GcLIiHl/SNKskik6c7KFCThpiQS1FI4N2AbU7C7CjSgD+MQ0kUwueK7HM
oMnbSyDX8OP9MNMjUuLDUjQivITOCQs=
=dAVN
-----END PGP SIGNATURE-----

--0mZ5CsQNj+oFaN51--
