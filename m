Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571767;
	b=XfDcHG09ygDfgsF5k0BJRlfpVO6s+K36W24hgB2R2oar0GYbCWs5mRuhiSHEx7/X1dDN
	 dY1AAFNLFbaH8Y7hyy4sxcu7g1LIc8RsGXzWxKBJrDN3TLRrFZzpmp/TJFrUdVYazWV1P
	 C9nBu0dnNhR0YMNW4ZTpx9toREOaScmy/2uI+VhpCzXjdPaRH3jQw+dp2DYTThckH83xC
	 /6jwEDnzvflJ60E7bFPNrLP73+Y5BwHYi2XNVqlyZEtwKnkJjyLVdZP/N7S2DTOE6l8oS
	 ibNlSEBiEi/rIdzjh0Q8jVyMCPeBMGIX0DhYKiFwuOQkw6rd1w1BOqwNE+UKAErKrkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571767;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8m0zd4b/TB9LLY8pyNVDdgALSSTrkoZkIKNx1toMIcU=;
	b=kluSuQpEz+UmJdZnvE0Yri4gnApxtOl/1oqO8+uR74YDFNYWXA3JmbhuyYUfzFFh1eQZ
	 f7Rjxrjz2cUr/WLxsHRd2HGoP9QvWshy3DdN6pxKTkUJsaWNv1FZgty7MubVGDeyHv2no
	 YRJk72Or4KJ0sC6hHAN+BgKImtsGzbiu8k2/lvNkprmIFpDwwevXwH7gQFgKfLw3v7TeS
	 Fk2XkuW9SUmDGKJt9oZfTUrFo09jzlU+Dy8uO5kUic+xYkwCKBY2IJjBO7Gne8M7Wg/Wu
	 mPVfi1Wy5ZRBEgTiU20QUVKi+amRaoJwgk1c3ukxI6cfbC5zIK+CGbf/udLhx+8DLMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONRWIdFe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF2B1606A31D;
	Fri, 18 Dec 2026 05:29:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONRWIdFe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 730071F000DA;
	Fri, 18 Dec 2026 05:29:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797571767;
	bh=8m0zd4b/TB9LLY8pyNVDdgALSSTrkoZkIKNx1toMIcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ONRWIdFeGVbC5l006gLZBuL8ecWzDsAUGb/ybDBmpOo+QT+GT+liBEPwd+MKU9X1r
	 1Ahyv6VkXUrikVizyxVDc9ad3h/BZDDKj4IFQHOToh4Ke1j6QNoLPE36vW8vixSBpi
	 ne892O/VQWdwZ2loNFuXQbjsiUc3+lhUdXSUy3vPfn3wfAS5je3uzD/DfWXkjpnJ/9
	 ySe007fQTs4JJz7N1gQwJ+eifa+LldL/jp83rzVGHutociebK1gO+BLpwxk47c/4E7
	 TyJiE4ZlBHrxfCUONo4WVgmdQVtBhi8bGaGlLCUiOyJ3WuwHuEMW6nx82OwttVoIeF
	 q0ETpvYQx7AbQ==
Date: Fri, 18 Dec 2026 06:29:24 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bryan.odonoghue@linaro.org>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/5] dt-bindings: media: qcom,nord-camss: Add Nord
 CAMSS
Message-ID: <20261218-bald-sincere-muskox-599a0f@quoll>
References: <20261215-nord-v2-0-eba48ff9413d@oss.qualcomm.com>
 <20261215-nord-v2-1-eba48ff9413d@oss.qualcomm.com>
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
In-Reply-To: <20261215-nord-v2-1-eba48ff9413d@oss.qualcomm.com>

On Tue, Dec 15, 2026 at 06:06:49PM +0800, Wenmeng Liu wrote:
> Add bindings for the Camera Subsystem (CAMSS) on the Qualcomm Nord
> platform.
> 
> The Nord platform provides:
> - 5 x CSIPHY
> - 3 x TPG
> - 3 x CSID
> - 10 x CSID Lite
> - 3 x VFE
> - 10 x VFE Lite
> 
> The CSIPHYs are separate CSI2 PHY devices that carry the PHY supplies,
> so CAMSS itself has no supplies.
> 
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/media/qcom,nord-camss.yaml | 394 +++++++++++++++++++++
>  1 file changed, 394 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

