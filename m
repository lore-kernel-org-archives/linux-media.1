Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798107223;
	b=IaWas7xGkUJSHZwecYmm5sYF2t3kbteg8ES567eZUxXffet7OG5QOXWgkQXR0xJIGTGj
	 kizPHSA1vwWXCTOGEd8HFJQRGsOYTdCx5nyyqIOlQpgaz8JbclyncH6w7T2U9iEmdzDLQ
	 8Ufk5JBPNEg9rR8uT2lpZ/AS+WYs803GHRs2igNQcfbLbQjqO6npefF9T4kTeV8FIcABT
	 iw52X6oDSD2rNZtdIgG/9Jg8As1oQ8dS69p8p5d2MJD6BHTIyibARfYE3eEzKyh2vdBwZ
	 zdDVwkkNtz7Rahflm1EX4y4rxdT11dyitpe6fdI3PK4fVN9S/iBLwJ+/p+KvcZGiGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798107223;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=93Y2xG3w0xngzj5bPvOZAqvcrGveWKuW3ooNBaqduCM=;
	b=OGfyTM9qORQYQl8W9wSwtbpcyyjtMqrcQ02i1aAEu59pPd6hwcQv5E9xpyHXT7Fxrgc4
	 4ZQS1fVrTjEANDzCNV185t070C5pVzYCMycRCbUWkimVw+KxQ17rthpv7du9P2gAdIbFT
	 e6Z+8bPgWwHfitdev/qsdTqdbbmcSxF6sm+0z8o5lpbI6GBJK9to9NLDrf8QMqh92myhe
	 bfF2Y3i92zncvwmSpJsCXogl0f31mweZzuRq4U9S60K2OUP3C/HNOLzbjqm/CTSUqP+eO
	 7pGixYSQ3KoqZDrMjkfmReqv+PYmzi342D1tCzY4W+GA9J6f++aQzysf83XQiUK2sGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKpyFhYZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F32AA606A31A;
	Thu, 24 Dec 2026 10:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CKpyFhYZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA48B1F000D9;
	Thu, 24 Dec 2026 10:13:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798107222;
	bh=93Y2xG3w0xngzj5bPvOZAqvcrGveWKuW3ooNBaqduCM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=CKpyFhYZ+1661lFYeEWYYAhsAuMqAmUjcWOJKeeFL5ID1lQU+oDUE3KsuC7sEWjr1
	 xOXhahgYzDt1j7xg1xa2506g/ziB6+Oq/0gOCBzy64hBFVwMZ8EFb749muONEvuJ+F
	 F4rm/IY6ixi3xu/OoylS/DNApGH8iTWSjCjnUufqxtGWcWQFWm8la0l1xcWKLrvUXR
	 Q68Dtx/24HPh81TR1poPOgYBb6AK/pRmi3Baq/QO3l7kW32vzrT6rMxqjnzqb6YEdj
	 mlBUW7NaQtiXJ6BjmmjNHULn1X0TMXoodgoRxehZlWAraBBaGXuDiRPx1tGdS5farn
	 fhj9+P7awhauA==
Date: Thu, 24 Dec 2026 11:13:39 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Bryan O'Donoghue <bod@kernel.org>, 
	=?utf-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	linux-kernel@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org, 
	Vikash Garodia <vikash.garodia@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH v3 1/6] dt-bindings: media: qcom: Document MSM8937 Venus
Message-ID: <20261224-robust-audacious-baboon-1d48ad@quoll>
References: <20261224-b4-msm8937-venus-v3-0-9e01cb0176b4@proton.me>
 <20261224-b4-msm8937-venus-v3-1-9e01cb0176b4@proton.me>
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
In-Reply-To: <20261224-b4-msm8937-venus-v3-1-9e01cb0176b4@proton.me>


On Thu, 24 Dec 2026 08:50:18 +0100, Devon Openheim wrote:
> Add a device tree binding schema for the Venus video encode and decode
> accelerator on Qualcomm MSM8937, modeled on qcom,qcm2290-venus.yaml with
> 4 clocks (core, iface, bus, vcodec0_core), 3 power domains (venus,
> vcodec0, cx), iommus, memory-region, operating-points-v2, and optional
> interconnects.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  .../bindings/media/qcom,msm8937-venus.yaml         | 106 +++++++++++++++++++++
>  1 file changed, 106 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




