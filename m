Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442665;
	b=F6ju0EkThUGgJbhdxoBK/T76HWqPjMflEiTlANFqg1+tRoX0cTvKt84uzj5H8MrxgE8x
	 lxry+WejEt+PEVa3H0ACsaMi3eVm4cG83EEyXh5sODnW/ecG9ebZKJkaz8AG+zpHc3WLJ
	 Llaq1jKK943Oy8PSRtZq9+KlljfgWGjVHuVYeG9bliwOzkmwhSST97b6PQzJ6jPZaCAVU
	 vh5Vb0gkm37g7KMZKq6AclchyJYmbah8KJc5ZWNcnaukoVHvx8yTqVGwP4xc/ku8I7/4l
	 RYtoFr//wWwN+uwTnwQ/pDnlpmQq5KUKUNjzisNYifFyg0MSH4p49VpjsLNG1b6YyAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442665;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1Ls0dslWS8D0fSZ19bbwaR5fAxOFH1XmvN01sg83Mb8=;
	b=IkETU+3hJRxM7bIGZ+ySxshz6mugVnN0KpKSh77O1Suuf+++2Q63q/i0flv5bn2FOOCC
	 8M99hq9APbn5iiWgXkpK8n0rOZBSm24e7QgZm1fV2r2SjKfwY1jsFL5KdksfMWQqlq2al
	 M0rYbg/YvDuezkH8LYs9Db1MvGyMkr+SAGu5/SpHr8ByDK6sKP4GXbXTGimh/XQ+pAgG4
	 LFrincf4GI/as/STGNU66GnKYHqjUZdxeWDBRv8hGiq+U7vYtwFcFVgdzRuxL4kN6PLEG
	 xmecsNcpi+j63cDWWWip/qbnTMC3CM3Gqh+FFgVQ0gwPFCoi3611DB8uphZTxOLY3TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ3nuddq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1BB606A693;
	Mon, 28 Dec 2026 07:24:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EZ3nuddq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C168F1F000DC;
	Mon, 28 Dec 2026 07:24:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442665;
	bh=1Ls0dslWS8D0fSZ19bbwaR5fAxOFH1XmvN01sg83Mb8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=EZ3nuddqmF65FgGGUu2BuWIiPpbykQEzM7mBnOaNq1iA8SYzdJwxHWLy3a1OiiEYZ
	 fTDRvjJ7aEnR7KE7BX3XVH3W+08N1lAFpZKQTsAeO2NKU8aBSXXuK+rHEsADoSLfKT
	 mka5LzoRXp7IYrhPqU8ghx/YQxEuCRb7Dw8LV8+jxYxHu2XuZga/BQXMteipwTLuSd
	 jCN4aVem1t8LnmWdEQtG872iAYqAe5EbrJgCKISCu5eceC9krk2GoYIEDBiPwcfvWI
	 zuKy0Fkk2C2GzHYlxs/DAwgS2UaTJIugWN56cYn16DB8Gll+ObCrcCdkmkOW1hoW/a
	 GDrIB2wCIuhYQ==
Date: Mon, 28 Dec 2026 08:24:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Erik Peterson <emcp@enser.io>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mark Brown <broonie@kernel.org>, linux-kernel@vger.kernel.org, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, linux-media@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>, 
	Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 1/4] media: dt-bindings: dongwoon,dw9807-vcm: Add
 DW9808 and supplies
Message-ID: <20261228-traditional-enthusiastic-hyena-04bfff@quoll>
References: <20261224-b4-dw9808-v2-0-bd526d8a1176@enser.io>
 <20261224-b4-dw9808-v2-1-bd526d8a1176@enser.io>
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
In-Reply-To: <20261224-b4-dw9808-v2-1-bd526d8a1176@enser.io>


On Thu, 24 Dec 2026 03:29:05 +0000, Erik Peterson wrote:
> The DW9808 is a voice coil lens driver programmed through the DW9807
> registers: CTL, the 10-bit DAC in MSB/LSB and STATUS at the same
> addresses. Add it with "dongwoon,dw9807-vcm" as the fallback, so that
> a driver that knows only the DW9807 still binds and drives the lens.
> 
> Also document the core and I/O supplies. The part does not work without
> them. They are required for the DW9808. For "dongwoon,dw9807-vcm" alone
> they stay optional, because its users so far are ACPI systems that
> describe no supplies in DT.
> 
> On the Samsung Galaxy Tab S6 and Tab S7+ the two rails are switched and
> shared with the rear camera sensor, and they are off whenever the sensor
> is powered down.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>
> ---
>  .../bindings/media/i2c/dongwoon,dw9807-vcm.yaml    | 35 ++++++++++++++++++++--
>  1 file changed, 32 insertions(+), 3 deletions(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




