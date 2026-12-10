Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892531;
	b=3QF2OZ7yho1zV6V6Rq3l/U5/TpAbdmxTb7r0P2a6JBfh3YNeF/jY8qKw6pE02SGwPfWZ
	 BoQ/OGmiCVH72ifB1fhQuZe5N/4Sko2aEBIMchU8mXp62Z0Xyu0A9laZxH1zDUuGLkMNa
	 h/6mUyn/gu7T9xM/06w+1UsQH4GE4SAR2egXcigkPnf8hQs98CWG/RLg2uYMf4chMX1vq
	 xoRa5maEv+73L8XONbBT1jUdnVBHyx/yk5drPPfWRQs1SYXVQ6G/qazPAatdtn80BBBTs
	 Mgd4Z5LzgaPDh0DhuwJ7KiDKLBXL/JqOBohKe4IqSI7DKigYBYJcsOdyyBPz18CLJog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892531;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=zVrC2sQRWD5meLThyz5j9pW03BCyGVF/83bcqk/fWYY=;
	b=jslwrHF/P/25DADjyT8B9jBkJKf3Jfiuh0bh7Bv485yPJ4XBUCg+j9qRzqq2Xd86Fdyn
	 SRvUhLA3MblxPl44iS1sp+btizhTSZj/hAMBa34YKfjdowC1iftbibZpTIb8Yt3nrPKtm
	 sroSozaWXnLYEOU65ddPpnoeSm3CHVV9gzp983vtrgi81byFVgfLltHZ8aDnakR08HkmK
	 lyROHg395MIiEPfKXeGzO8SmXmIb3jbvVFBXw8WW9Y/OZM8xBq9CmBwHlcAYE8yOyv4YF
	 rAfBpbJpafMU6w+XpfXlpU5/WaQNujgRAnLdXz0C1D2J6Nqa8DOuKCuLs5m42An2wvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J835rCpg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D706606A31A;
	Thu, 10 Dec 2026 08:48:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J835rCpg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D5731F0092B;
	Thu, 10 Dec 2026 08:48:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796892531;
	bh=zVrC2sQRWD5meLThyz5j9pW03BCyGVF/83bcqk/fWYY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=J835rCpgELdGUQf53KqxL5smcv2dAOkL5GQ4W92PwyIXd4ksG/76OTDmyMC0ixmYq
	 ddCOxyJgxI20fpX5bvcvKoPEwpCtbMUfE9y5f/+faVahsb0jFRnFQZh13Xso1ZXbHy
	 4BBxpwIKtahTQvLImImMQO8Ds9e/PAy10/k2T3bEWiW7lg/AwpA0BI+iXqcKKQKXnu
	 MavyxkoakxB9QKB2TalE+GDcTUbyO8lGnwxjbHpi9qOxvek+tVb4aEwNRnX2U7WC5j
	 BRpJJuGHEaqzorDZp0KEEzIIk2p4klY6tZGp2wBtknLLoLQjHFDo3ssKo/zMdW34Po
	 VPOl7wwNVGQ5Q==
Date: Thu, 10 Dec 2026 09:48:47 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Charvi Mehta <charvi.mehta@arm.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Rathinavel Sankaralingam <rath.sankaralingam@arm.com>, 
	Shobhit Pandey <shobhit.pandey@arm.com>
Subject: Re: [PATCH v2 27/27] media: MAINTAINERS: add Arm Mali-V76 VPU driver
Message-ID: <20261210-sweet-remarkable-stingray-bcce54@quoll>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-28-charvi.mehta@arm.com>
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
In-Reply-To: <20261208175752.2626037-28-charvi.mehta@arm.com>

On Tue, Dec 08, 2026 at 05:57:40PM +0000, Charvi Mehta wrote:
> Add maintenance contacts and file patterns for Arm Mali-V76 VPU driver.
> 
> Signed-off-by: Charvi Mehta <charvi.mehta@arm.com>
> ---
>  MAINTAINERS | 10 ++++++++++
>  1 file changed, 10 insertions(+)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index ba4249428e522..194ecf797d568 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -2409,6 +2409,16 @@ F:	Documentation/userspace-api/media/v4l/metafmt-arm-mali-c55.rst
>  F:	drivers/media/platform/arm/mali-c55/
>  F:	include/uapi/linux/media/arm/mali-c55-config.h
>  
> +ARM MALI-V76 VPU DRIVER
> +M:	Charvi Mehta <charvi.mehta@arm.com>
> +M:	Vincenzo Frascino <vincenzo.frascino@arm.com>

At least maintainer should ack the nomination, although reviewers co-uld
as well as this will be obligation on them to keep reviewing this driver
code.

> +R:	Rathinavel Sankaralingam <rath.sankaralingam@arm.com>
> +R:	Shobhit Pandey <shobhit.pandey@arm.com>

None of these two addresses ever sent any messages to mailing list, so
please confirm you understand obligations coming from reviewer status
and the statement of oversight.

Best regards,
Krzysztof

