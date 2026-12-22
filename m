Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936725;
	b=xTlYl6qKNNMlBHns19TSgL7ztxJbI10Eseq2/pLwVyN6UKGCrqB4BnMg2zu3b6/Hs/Io
	 8OQRBY14qaIOZZR1i7XqkjG4amySy0JK9coBUJnOSrMBIzRJubULqNTtiF3mgj7mkFCNO
	 gX6exdKR/NKd3Iez4GUr659vVg+BExS9JC9H6V4wzQ/vp8SjeYzWz/xtsqP8WhoEldHJJ
	 BemI1BSFOEv8IfUh60lLeJwOVaMGBXvEwKVrPgoYPJXyheLUdvpT7Fu4hiX7QGJ62QfCc
	 2zoZ9EJ/4RF/wL5DRLXnpj+ABrpcOcvqDmDFhkO13gcg9zDNmc93MjJFSDLK3g3M7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936725;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=b4qoznSNSMl49uJNKHBiMVaJfvmt4m2dJLgQJWTtdPg=;
	b=nqfLRa+B6JV018UfvWb0c+wqiEEQrxdR7nnROTBBI/cqC7oAnJ3zDMTKzVia3Ce6z55T
	 4fSW6VYSijRMQDrz5Oe5Fn9UYTLpIfUKMPodreJy+djMWHKlmtSJauxT5bfvALqMyTO4b
	 C6/aCB6G2A0HtCiBXSbiu8k9EndT04XEyf4LttFl92VjKGo/Y25HG+GbRAhRvxJVgfUxi
	 h/3sfc2hffw9lzdjIPNaxbxqFttz8jyf8cDGVnFZ/nsk4PoPXKUba54ieARKHB5hEHnYo
	 u1T84ad3bLkEpRXwTS9ywlPDuxow6mrb6tt0QB5l7jGq9mz0omY4TRU+LGGJY6ZyzaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC0ffBH2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18739606A31A;
	Tue, 22 Dec 2026 10:52:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PC0ffBH2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 017CB1F000D9;
	Tue, 22 Dec 2026 10:52:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797936724;
	bh=b4qoznSNSMl49uJNKHBiMVaJfvmt4m2dJLgQJWTtdPg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=PC0ffBH2LqM3edVKEr3kdbR6+FtRGn/Mxk8s5wf8xa/jsNizLQjiAex2EMRspdVF7
	 7iKrzLEvD6Y4UpeXHlJ2CF7Sfz5rfl7ySyN9PtVCwEaRtzzm79YmHkr2DZOWH5Y8ve
	 X8F9zB3zqeAeodFSWe78Q4gYcb0X5XO6OZmkvcW8BeblAsuQYzMZlVphc2DSvClH0O
	 +WxnDQkMylpo0jFX1uBD8YxJFfPHzLqYQC73o64MLqe8OSZjLyt/DAI1xFqZfRUGzk
	 RjgH6FwXrRdE5jfjxVBPApWREQwcIuX9DAU9d2J3iHp1PhSUUqDt60Hcq8wph/Y0pY
	 7r8QO9GFU08aw==
Date: Tue, 22 Dec 2026 11:52:01 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>
Cc: bod@kernel.org, mchehab@kernel.org, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, andersson@kernel.org, 
	konradybcio@kernel.org, dmitry.baryshkov@oss.qualcomm.com, 
	vikash.garodia@oss.qualcomm.com, abelvesa@kernel.org, linux-media@vger.kernel.org, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 01/36] dt-bindings: media: Add Qualcomm Glymur AV1E video
 encoder
Message-ID: <20261222-melodic-transparent-lynx-d9db8c@quoll>
References: <20261217184700.2460913-1-dipayaan.roy@oss.qualcomm.com>
 <20261217184700.2460913-2-dipayaan.roy@oss.qualcomm.com>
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
In-Reply-To: <20261217184700.2460913-2-dipayaan.roy@oss.qualcomm.com>

On Fri, Dec 18, 2026 at 12:15:49AM +0530, Dipayaan Roy wrote:
> Glymur has an AV1 encode accelerator, AV1E. It has a clock controller
> of its own (qcom,glymur-av1ecc), its own GDSC and its own firmware,
> loaded and authenticated through the secure world, and is driven over
> a host interface of its own, so it gets a binding of its own.
> 
> The registers are three regions: the wrapper, top level and NoC
> registers, the UBWC read client and the encoder core. They cannot be
> merged into one, the AV1ECC block sits between them.
> 
> The firmware runs on a stream ID of its own. It is described by a
> video-firmware child node, which gets its own IOMMU domain; a second
> iommus entry in the parent would share the domain used for the
> encoder's DMA buffers.
> 
> Signed-off-by: Dipayaan Roy <dipayaan.roy@oss.qualcomm.com>

Cover letter speaks about dependencies, so not sure what to do here
because maybe this could not be tested by automation.

Best regards,
Krzysztof

