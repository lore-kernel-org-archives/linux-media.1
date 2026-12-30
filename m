Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626876;
	b=3dRspTf1lZ8kNV5sqTNEhmL8ehtU1bmu4q30cAbnhK/deCJYQL2Wk0nXT81r5T6uXfxN
	 c6TntTGyWON1LsOgX7TcoDmMFlTaYEHNbkZ8V92Bi7vd2hx5nuX8B1cqrSUgixPlgjF8m
	 G4A3r7NxO7jXFIxeBqBzlJdp7Yk1FfEEulOt1OXi5UB8NSZTzQQg1XjIsFYWJci8KNSjM
	 i4r3hOkJgo9aYCHXjWX1cMk4xSTCo6p+4P2zpztwur406wM9E+HQtCkka0z5HjZVJQ1hC
	 h3aRIN4gayV5EoTNET4Nt9RFLKWw64xaj8OIhk1ImhRQufD8Dy28IWPf8okdTGxDwZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626876;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8g/zPvS/EbEhlXMPVQLol+RnSo5N+7l0vRpnO54dGmM=;
	b=0gQo/lyX+rDQFdiLIM7Wb5qnUoF0dmLXJY/6ZHkpTbWgZ6IKx1ULUo170qywoWclgzYC
	 5pHstdxoCIBzvIqmzzp3u/YNIjwynwqUHCrSvhpsey97cu3WpsPN0TQ768Q6i+3xjp+ex
	 IBrX1279Pot2NzcXlW2JGpiUOFneod+WBFJHjUuDVKjtQTtenZu40p3Q+VVouACtlO++6
	 HtHTVf3/RwbkfXBoVhyEsKuooHgC+DFDLRVMwVj8SYGaar4PwiL1jZBUqC/rA/q4y258+
	 9YEOMu+jBHb1oLS4ZsRSf9GJh6NK64A/IzaNpMUy5JQXRfqZFBtHv+DpGPsUWplkfWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X/UAYN9K";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66BC3606A31F;
	Wed, 30 Dec 2026 10:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/UAYN9K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 215D91F000D9;
	Wed, 30 Dec 2026 10:34:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798626876;
	bh=8g/zPvS/EbEhlXMPVQLol+RnSo5N+7l0vRpnO54dGmM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X/UAYN9KMCNnZrnGVzsdkIejbvJga/SGinAs4NwBaeUn2JUFBUVgmdzh34FnMnKv/
	 lV3VzVVmW9wgL+YoaAJ2QIYlwL1vKQ+qwaQWTOXg7UuG/ZUKsox4h/3k8fwyw5SmvW
	 7Ql7oW9IwUuUE0abzQvQtYqIWVcFpzqEmYwwUz5/vOb/4kG6L/ylcjWLrgItsRhOWw
	 gTLmELngPTmw9ZAcIPsZf8xGi5MzseMAlEAyf6UObUCdS3Fa4ZApcjyRPXdfRX0G4J
	 Zh75fANOoNU+fin1NpViR3QqgPn2gS9swe04RcP8A4Gql6GmKe4prJ+IMrL/7/I2G7
	 NPeZR4blWIwYw==
Date: Wed, 30 Dec 2026 11:34:31 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mathesh Velayudan <123v.mathesh@gmail.com>
Cc: dan.scally@ideasonboard.com, robh@kernel.org, git@apitzsch.eu, 
	linux-media@vger.kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org, 
	sakari.ailus@linux.intel.com, linux-kernel@vger.kernel.org, krzk+dt@kernel.org, 
	mchehab@kernel.org
Subject: Re: [PATCH v2 3/4] dt-bindings: media: Add OmniVision OV13855 and
 OV13358 sensors
Message-ID: <20261230-warping-infallible-quokka-5e087c@quoll>
References: <20261229091725.345469-1-123v.mathesh@gmail.com>
 <20261229142530.553993-1-123v.mathesh@gmail.com>
 <20261229142530.553993-3-123v.mathesh@gmail.com>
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
In-Reply-To: <20261229142530.553993-3-123v.mathesh@gmail.com>


On Tue, 29 Dec 2026 19:55:27 +0530, Mathesh Velayudan wrote:
> Add devicetree bindings for the OmniVision OV13855 (color Bayer) and
> OV13358 (monochrome) 13-megapixel CMOS image sensors.
> 
> Signed-off-by: Mathesh Velayudan <123v.mathesh@gmail.com>
> ---
>  .../bindings/media/i2c/ovti,ov13855.yaml      | 127 ++++++++++++++++++
>  1 file changed, 127 insertions(+)
>  create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov13855.yaml
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




