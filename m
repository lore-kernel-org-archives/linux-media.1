Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654571;
	b=g1R+neM9S6NZFP4XOxIB+N5EQCYmzn9lNaycryBRU+WAjBtrNp0xvPQr2ZFUjkfLpfxp
	 w3fsSDMrW90O2daozgZBSaLs5YNemr9aucTuniu+QmgFxRldCHBDwkCJEXEd9hAAa73HV
	 PNrnrAhZk1YDqHMojKBpmPmBthpK80oL8ihNqTHCSqnatkNEhrHVS0g35B7bPsR1uofGe
	 OLjEu6lLQMQCxv5CHZpKLalYmxm+9k3PSLMbnQRc0Q9JecsTApT7zoKA1M7jQHMtq2HhU
	 morPhvW9B8Eji/Xlh91hr4TbI4lqk3EuAB7lcOXCsSpY5qC4cFYdFtdrlH7UYLUy9CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654571;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=06PHMUs1Zflz6eDlvIDQxCIvNVOGW/mumMnAuvqcCZo=;
	b=KAqKA1dFeSp+cuuJ5SoqXMtYvAyK61sg4FRYQSnCqQXK2RdwQkpMoLhWHzDIuiVtzE2O
	 cAt2f+6lUg1+KnWoWC/G8n05SjU9AN+t2It8cpfH0dBTHGl7YiHWZZmXlsZpRIynIynjh
	 bQWBYnFm6CsjnUIlYNSJPQi4FDrgtSOl7f+kXte8o031OGfk+IqRiRMG8ApWjhZUsjbTH
	 JWmOpSOJWRa9wjcjOOiltnHAr6mmbaz3CV7ybMfhJ20NWLJFJXdbRrKOJnR/E8aPnBrQP
	 l/u4donvgQjWHoOQqGGiYi1Spb9h07vSm7OJHBLgJIbJ0PayuiVsPPEu0cytevke3LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFH12nPx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F35606A338;
	Mon,  7 Dec 2026 14:42:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFH12nPx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E051F00A11;
	Mon,  7 Dec 2026 14:42:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654570;
	bh=06PHMUs1Zflz6eDlvIDQxCIvNVOGW/mumMnAuvqcCZo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aFH12nPxT9bvP8Cm5yKtnNuWPlr4mWipbhLfxE5Zii8hmS3FpQ1MVx14EzBS310zG
	 07duDOwbGJOiWUwM7Ej9YVzxi9l4AdPUn6rcLxsqsBtVy+h3j4z1xrX7Y88CHcUN/q
	 rx+nwuONS9WG+PCdJgEJ0FOHbFVmxpCh6762qmeE7iXyxDdFoMUULyeueWyAr3a2DV
	 LPppSVgN9btpgGhRkA5SgKsKhMqTozrtZcCs44Eo6eRLc+r54sn1gTtPPJaTR80FI7
	 Wik/aiu8eY4KmMIpKknRGZ4G2SyjVjKNfuhk7Yn1zyhlXxLv9i55rPtVyoCQXz72Jn
	 JOotoekMfuL2w==
Date: Mon, 7 Dec 2026 08:42:49 -0600
From: Rob Herring <robh@kernel.org>
To: David Heidelberg <david@ixit.cz>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Subject: Re: [PATCH 2/3] media: dt-bindings: mipi-ccs: Support IMX371 and
 IMX376K
Message-ID: <20261207144249.GA4024754-robh@kernel.org>
References: <20261123-op6-upstream-cameras-v1-0-234fb3b7bb18@ixit.cz>
 <20261123-op6-upstream-cameras-v1-2-234fb3b7bb18@ixit.cz>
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
In-Reply-To: <20261123-op6-upstream-cameras-v1-2-234fb3b7bb18@ixit.cz>

On Mon, Nov 23, 2026 at 02:21:47AM +0100, David Heidelberg wrote:
> Extend compatible list with these now supported sensors.
> 
> Signed-off-by: David Heidelberg <david@ixit.cz>
> ---
>  Documentation/devicetree/bindings/media/i2c/mipi-ccs.yaml | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/i2c/mipi-ccs.yaml b/Documentation/devicetree/bindings/media/i2c/mipi-ccs.yaml
> index 44faa2f613f37..049eaee31175a 100644
> --- a/Documentation/devicetree/bindings/media/i2c/mipi-ccs.yaml
> +++ b/Documentation/devicetree/bindings/media/i2c/mipi-ccs.yaml
> @@ -31,16 +31,22 @@ properties:
>      oneOf:
>        - items:
>            - const: mipi-ccs-1.1
>            - const: mipi-ccs
>        - items:
>            - const: mipi-ccs-1.0
>            - const: mipi-ccs
>        - const: nokia,smia
> +      - items:
> +          - const: sony,imx371
> +          - const: mipi-ccs
> +      - items:
> +          - const: sony,imx376k
> +          - const: mipi-ccs

These 2 can be 1 'items' list. Though ccs-1.x strings could be too.

However, are these devices not 1.0 or 1.1 compliant? As these are the 
1st device specific compatibles you should say why. TBC, I'm not sure 
why we even originally accepted the existing strings as device specific 
ones are generally strongly preferred.

Rob
