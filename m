Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944311;
	b=EsyOFPfWOH1+Jx/Lv+Pb+rDM9LlTM579QNeVxUqY97dGrARilrKBFUVUBHzFgZVIH4fT
	 of5Yo4xy+jZStfJE2ncOc6n35WkolaLqHBC6HstUyQjJHsYiLs742SgH8rs2Ac7sbk/oJ
	 9VK8oJr0EFakxXK8+QNNW0kxg5ORZgAwFNk1Yij4uZ8T5QbmLcwTnlxva0SjQn6Z/g26J
	 RewLJbCYbmRs8mM/LcqkDudhf2oqsNzBlRd4oT1ZNPy/yGxhup6TI9iHAR9l4od+06DkR
	 uesYt3fIawMaDmFkQLRqdOjHS0hfCJO9urQkIVhSq9pKe+C/9ZsJGpvPPExw423Qzfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944311;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=pVt7j9hEvHGccdURN/ka6aTwpBDFvKTBTJsRZALe5Qs=;
	b=ixlerqQNkAd7Ngo4Mk169l35Zus/iS+gfoxJVSbQp+7HTc+avsHl2FTb0Vgz/yd4zZXq
	 TTwI10HeKl0OdoHLJ4dFdj8awRjnsB5ibJ0o8nav7jIqq/2KWOlPGoI2WKGsHKUvZF5Wu
	 9oeEnXL5QgaW8LwGcAVeP2iuFDr201XR4rk0F7+DqBycYtqhGVr4XgWfWjkScp7bZ8Pak
	 LMLLz64C0AXNMX/MDOnEEdwJXWoiC0tZBn6kDQTg+0wndXGvN46L28Y/9usmKf395ckPf
	 l+Dx2ZKPiaYpiHBP34TCWxwNolFSr2chr3Y/1fY0fveCtp5XCBjln3NdMxrmjx9nO1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBe91+lu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3959A606A338;
	Tue, 22 Dec 2026 12:58:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bBe91+lu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 375241F000DA;
	Tue, 22 Dec 2026 12:58:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944310;
	bh=pVt7j9hEvHGccdURN/ka6aTwpBDFvKTBTJsRZALe5Qs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=bBe91+lufCiE0W6H8B5+gpW/36N9PexWfL1B81p0o17JeF+DE4y+qVB48rlo2alVl
	 mSY6RXq3SFd7JTz4RToHl40PRe/5CF9um+gRBwm5V/PQ0k+j9h/3gwh/m9897CbFvL
	 BIJfqiag4KOL2LwSF/QMybrbkZou8GFq8gvBV4cr7UicMZIRYHQz8HzlpChrEOWzWb
	 lMqdFJH3xSC7n3Qo7X222YK0KiHl6L26UxNVrdk7NGAIxSPfzgejTDx0zsDCulRQfn
	 T8NajY4k8eq/lXVE2mPEx6/xEPnMNiogxMVcUb3NIc5lZ7LiMQQ9PEesNGUtByc0KD
	 bsn1l3UeSclkQ==
Date: Tue, 22 Dec 2026 13:58:28 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Devon Openheim <devopenm@proton.me>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org, 
	Rob Herring <robh@kernel.org>, Vikash Garodia <vikash.garodia@oss.qualcomm.com>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, devicetree@vger.kernel.org, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bryan O'Donoghue <bod@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: media: qcom: Document MSM8937 Venus
Message-ID: <20261222-crafty-mature-gaur-a9ed7b@quoll>
References: <20261222-b4-msm8937-venus-v1-0-269c86b48b28@proton.me>
 <20261222-b4-msm8937-venus-v1-1-269c86b48b28@proton.me>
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
In-Reply-To: <20261222-b4-msm8937-venus-v1-1-269c86b48b28@proton.me>


On Tue, 22 Dec 2026 07:46:50 +0100, Devon Openheim wrote:
> Add a device tree binding schema for the Venus video encode and decode
> accelerator on Qualcomm MSM8937, modeled on qcom,msm8939-venus.yaml with
> 4 clocks (core, iface, bus, vcodec0_core), 2 power domains (venus,
> vcodec0), iommus, memory-region, operating-points-v2, and optional
> interconnects.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---
>  .../bindings/media/qcom,msm8937-venus.yaml         | 101 +++++++++++++++++++++
>  1 file changed, 101 insertions(+)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




