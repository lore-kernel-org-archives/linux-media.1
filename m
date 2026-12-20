Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797792527;
	b=EvTnvkHiHMej+vCDch4PsV4CPGMmjMtz1YVGIANIWi5c2WuOcP4he9a16lCfxYcER1OP
	 svbmQiO288DnUmf2AIZNT9p7bFJ0eVygyyEXtl3LWfIwhip24CALq8FOOKZyL+gZE7n5Y
	 5Z11wqTTueFrEbkVqoubEAMdxz/Bgnmly+gtZHsaa7tSk4oS1sBLxfnwyAnilslv+4vDM
	 gUVpUZHnO2A+w//cio4IPSHxOm0Ef/e0yVbmeXFQkiE64uL3iOuFUSI6SGB9wWQeyXZgm
	 daVNb9QorKExJIb+psF7xqvrvA9sWmi2OdPjXuhxv41plKMsM9ek/Z2dySfJOg7p6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797792527;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zgF7jxTs6YjTKGOAEi6SEZqhsbLRLhfFAs2dKztNnSc=;
	b=nEV16NRK9alcY1l9QTLwTk/RgwTXpRpkBsb3oZhP6PirHMNkYkVB01dR+JsPNFoHB3ku
	 /NnxQunjGp4Ebb53AhoJ1FbkBBkmR2x6q1GpFp045HcQb5Hq9uls450dhbHKl0oNKtGyp
	 kk22Q3IBO96J2S8di5uu8K7C13qD4pfhX492NZmzDXB6HfpDPAAn9/QvPVknSqTZ3v1GZ
	 pbaO5Angzm+exFm2PIdJwvw2O6rNviZdtBKfMEUB47MBilC+YVCytXV6Bm22fGAkuEXL8
	 slDl0YjjdymT6XM8NanEhTQiUJrYVzRnw2bZSsWUN7ipiSi07P1isyMe63M261SzRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv1hCGUl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D14606A337;
	Sun, 20 Dec 2026 18:48:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jv1hCGUl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11D4A1F000D9;
	Sun, 20 Dec 2026 18:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797792526;
	bh=zgF7jxTs6YjTKGOAEi6SEZqhsbLRLhfFAs2dKztNnSc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jv1hCGUlYN0KTsTL6w6enVn2/a4ao0UIKGNba2/+++cXbCn5w8l5MWNP0QkKd6Gcz
	 Dgxn5FA53OVxCY9aqZ0GuRmakTFyXZvGqS2r8bJzwGNhrzFVhItX0AjWr3BE2CNhbJ
	 mXk1v4pragq3BpcuNGHlINqbbcCzsDKh2nx7DSFqyOTzXC06FqxQyWFqWk2sb4yean
	 nbKEeySHKaVjIw+OK5Dp6RivjFiVK73mQTe32ZDQJOsUYc5I3vwLhKq/CEfOu/SyEg
	 2DuKzDfnM110Jr9BnJ7X7tRqHu41ka2t7Ei6QbrZKCUJF1FTybv+CMpA/JTnt01YG9
	 DvX7tBy6iavog==
Date: Sun, 20 Dec 2026 19:48:43 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Richard Leitner <richard.leitner@linux.dev>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Alexander Stein <alexander.stein@ew.tq-group.com>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Gyula Kelemen <gyula.kelemen@advasolutions.com>, Rob Herring <robh@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, 
	linux-media@vger.kernel.org, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] dt-bindings: media: i2c: Add
 vision-components,mipi-module-controller
Message-ID: <20261220-elated-truthful-hippo-7aeff1@quoll>
References: <20261217-vc-mipi-ctrl-v3-0-f3ae3b8cf5ff@linux.dev>
 <20261217-vc-mipi-ctrl-v3-2-f3ae3b8cf5ff@linux.dev>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217-vc-mipi-ctrl-v3-2-f3ae3b8cf5ff@linux.dev>


On Thu, 17 Dec 2026 13:20:53 +0100, Richard Leitner wrote:
> Vision Components MIPI camera modules feature an FPGA-based controller
> between the module connector and the image sensor. The controller sits
> on the host I2C bus and forwards I2C transactions addressed to the
> sensor onto a separate, sensor-facing I2C bus. It also provides the
> sensor clock, derived from an oscillator on the module, and switches
> the on-module sensor supplies.
> 
> This binding describes this FPGA-based controller as a single, generic
> compatible. All VC MIPI modules use the same controller with the same
> register interface regardless of the attached sensor.
> 
> This stability "guarantee" is based on information from the vendor and
> on about a decade of experience with these modules. Differences
> observed so far come from FPGA bitstream revisions that fix bugs. They
> do not change the register interface, are not tied to a sensor type and
> cannot be distinguished by a sensor-specific compatible.
> 
> Should a module ever expose an incompatible interface a more specific
> compatible can be added then.
> 
> [...]

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




