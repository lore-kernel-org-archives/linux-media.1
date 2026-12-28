Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798472437;
	b=Xj9yLIUECFhue3SNDlT73gvP/jAvcq9vlJo3+YVI7cGadbX5YmBqGQjnK5nmO+5MMJRI
	 CEUF1lzib0JHmYwjZDYjL2r5s5HUVEFpE367wltnviFTRu4ZAQgfm5+5jCfyc/SkCLyuK
	 DwU28O0NAlqlgzQAXIc8jrD0f6pHqp+v+T2BMi656XAXPkWsAV3w8fOgPb4TYsa0S0PdH
	 9keQodxCgCHO5ol29koD5cuIZTMi3uEcsNsvG9LIaAqyccDwlfp6QQRJ1K/Pxs21z/R35
	 WUx6np5X2aOLQyWlUxZxOokTm5tjJWToUUAELAoGKFKTVPrR11nrKrmrpdRaRjKcfhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798472437;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zVjn1DnE148et7nCDX2SeeOfZN4zUnFjOIDTT7fBz2Q=;
	b=nMTDQLfhitKQ+Kyq3pqra71VUV+nuaYkULAR05auQGfH6JPt9vxWHKrMnhSyoHeYJfFX
	 JBleY09g6wtKTpvjEnksBQMPpMNerKJIme9seYOD4xvDvk9XtV+Bm1rbRnmdjEOupV5Rh
	 Emo9uxkM1nhWDK1+EIYU1zYVwGX3bs2bp8ji9U7LTUhzK6YvrsopySdwprB2X+Rl/4BaZ
	 zlnDHLEU4O1kNuqNZ275u6HU35VYbTBOpDOmRDzMVMx75uOoXtSpKCvy7ZpBG2eMu9bmH
	 tdk3lS15mZtFLppGBd1BXk9/FZKrGEG6HGfSjCZgBVuhWqtAyq1Uw4oNKrVnPPMrodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQOhI2kT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839B5606A682;
	Mon, 28 Dec 2026 15:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cQOhI2kT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC9361F000D9;
	Mon, 28 Dec 2026 15:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472437;
	bh=zVjn1DnE148et7nCDX2SeeOfZN4zUnFjOIDTT7fBz2Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cQOhI2kTyx7x3mKsneLe78lvVNvS0tFzQ8HSUIEbKg/WOxjoc6mqNP5428Um6wZmf
	 yMdRPRf9P62coE8rWVPYrbC3qnUnLtzoxrj5JpjYhuFZ0xjO67MTxxXrKx63bvUl+S
	 1k6aSWSqTZ78xwdIq1GCaLs2Xz0nLSa19rUiWIvLJJSWzvjq20zEgT6K5orFnXHEMb
	 o9afCA9KarBmKhylAc34142x9kP4A1gwP+IkgI8IU+Mrn2QXx4pUNtx4Lgf2M2plGP
	 6UiZvwIup54VxDe69CfY5fPKWwx/Lv1f7XTmR+H9WOv6dGr0GZtXYZDVbUYL4PgqSV
	 M9IITqy0Js6hg==
Date: Mon, 28 Dec 2026 09:40:35 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Venkat Yadlapati <venkat.yadlapati@yahoo.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>
Subject: Re: [PATCH 1/2] dt-bindings: media: i2c: Add SK Hynix Hi-1337
Message-ID: <179847243465.409837.13143018946278896333.robh@kernel.org>
References: <20261226-hi1337-v1-0-0304832682ab@dxdmail.cc>
 <20261226-hi1337-v1-1-0304832682ab@dxdmail.cc>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261226-hi1337-v1-1-0304832682ab@dxdmail.cc>


On Sat, 26 Dec 2026 11:39:20 +0100, Nizat Mikayilli wrote:
> Add the binding for the SK Hynix Hi-1337, a 13 MP image sensor with a
> 4-lane MIPI CSI-2 output.
> 
> It is not compatible with the Hi-846, the registers are different. The
> Hi-846 also has a shutdown pin and a two-lane mode. Neither is known for
> the Hi-1337, so it gets its own file.
> 
> The Hi-1336 has the same control registers, but another chip ID and other
> register values, so it is not compatible either.
> 
> Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
> ---
>  .../bindings/media/i2c/hynix,hi1337.yaml           | 100 +++++++++++++++++++++
>  MAINTAINERS                                        |   5 ++
>  2 files changed, 105 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

