Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796744488;
	b=tGWVwcLJcBbSK9UYPfRvOm8PV18O7vRoH5ogSxdzv07CH6e99fLCyCnSnkS19iMo8IVj
	 UyECRO78moegMWOUTpRjbU4OrHXgceDsh2BymUbHTUEsAOaUyoMRV/FLmU/CvULrEIRNr
	 Vf1Tk5Z8Si5sqIjyyWGL0OuGA9m7tEb8rqCGYsyBDwseVBN8ohg8IxYjG1s1bB8ovScPO
	 e/SK1KA5eiw0UutiKOGlUryh5tNus7Y+jg38ZAluaMucloHYH8/z/FQAloASLVGeC66oP
	 vl4m2Bjez7tRWeVlWwiRPDfKBI9dDcttjfXInWdHW6K0bPooZ7slrgebAs5US49bxcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796744488;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=nDUbDwN5y2UbSeZj48MyAkOvOtPmmlOVau7fE0vpULY=;
	b=v4Dr3T9JZHyt0e/efwk5zAokkUnpZ90wlxd7yJkPIs/nFMucQvPUGzjelZccTtFlAik/
	 UPBhYi4hMJMLVgQ1CA6t4hvTBCgi3LrFi2YngBgT9GrIQG+SHyJman/rBh2WIkPEInn4k
	 Xn4qDl5QAs6OKjrKerYmn4kEKvP6dk/QqcStpZiKNy3HoW9B2PxOPYFaXvZmeMkVLd+JG
	 6Zg3PAXBDzqEfhZgMLwiYIT2ZnmCc40zcffizLt1SIX9PLB7ggGEb54y2XHV8AGkM4wQJ
	 3TEXBbmy2eYaYThpDQ4xI2P8LgARwBEeliUIXEJXwNnXboDK8h1wcgJksMZLbum6vTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kocDPjzk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA35F606A32F;
	Tue,  8 Dec 2026 15:41:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kocDPjzk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EB7A1F0092B;
	Tue,  8 Dec 2026 15:41:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796744488;
	bh=nDUbDwN5y2UbSeZj48MyAkOvOtPmmlOVau7fE0vpULY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=kocDPjzk9ix3OYUkbyoX8LJtvwWc+Tbr2xrJVq4OczT4VOQXCAvZzW3651T3Z66Cf
	 M8QxNbxKup/TQrzn42/Od0VrlDrRa6xlYa7hxvzAUpHe0OneYHnTHYPUvRIPkhF6F5
	 bfrXlvhBKzNKQryIE4vio0LF3Z/kmOVYUUUPo+qjFO+3Xp06zOqdbzfoWxHyYkontq
	 OBeqIn6fTA8g69bVRrRohSbJifSrmaRQM/kIsJ3dkGlFHtcBG3zys7VXPtWUOG1c3J
	 yRMSvUSWaDVCO1wBxJCiAZVcICukDYoqeoUv0KkuGwBqAEiNedl4NZZ04AH4+Z/iK/
	 GUlnYFvN0Ghlw==
Date: Tue, 8 Dec 2026 09:41:26 -0600
From: Rob Herring <robh@kernel.org>
To: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
Cc: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
	Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Bryan O'Donoghue <bod@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: media: qcom,mahua-iris: Add Mahua
 video codec
Message-ID: <20261208154126.GA373793-robh@kernel.org>
References: <20261130-mahua_iris_enable-v3-0-311fdb15a11e@oss.qualcomm.com>
 <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>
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
In-Reply-To: <20261130-mahua_iris_enable-v3-1-311fdb15a11e@oss.qualcomm.com>

On Mon, Nov 30, 2026 at 04:00:16PM -0800, Deepa Guthyappa Madivalara wrote:
> Add a devicetree binding for the Iris3.9 video encoder and decoder block
> found on the Qualcomm Mahua SoC. This is a single core derivative,
> leveraging most of Glymur data with the clks, resets present only
> for vcodec0 core.
> 
> Signed-off-by: Deepa Guthyappa Madivalara <deepa.madivalara@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/media/qcom,mahua-iris.yaml | 200 +++++++++++++++++++++
>  1 file changed, 200 insertions(+)
> 
> diff --git a/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
> new file mode 100644
> index 0000000000000000000000000000000000000000..5a96fd4ea08422daf3eb0fa832a75a4994e86ffa
> --- /dev/null
> +++ b/Documentation/devicetree/bindings/media/qcom,mahua-iris.yaml
> @@ -0,0 +1,200 @@
> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
> +%YAML 1.2
> +---
> +$id: http://devicetree.org/schemas/media/qcom,mahua-iris.yaml#
> +$schema: http://devicetree.org/meta-schemas/core.yaml#
> +
> +title: Qualcomm Mahua SoC Iris video encoder and decoder
> +
> +maintainers:
> +  - Vikash Garodia <vikash.garodia@oss.qualcomm.com>
> +
> +description:
> +  The Iris video processing unit on Qualcomm Mahua SoC is a video encode and
> +  decode accelerator.
> +
> +properties:
> +  compatible:
> +    const: qcom,mahua-iris
> +
> +  clocks:
> +    maxItems: 6
> +
> +  clock-names:
> +    items:
> +      - const: core_iface
> +      - const: core
> +      - const: vcodec0_core
> +      - const: vcodec0_iface
> +      - const: core_freerun
> +      - const: vcodec0_core_freerun
> +
> +  dma-coherent: true
> +
> +  interconnects:
> +    maxItems: 2
> +
> +  interconnect-names:
> +    items:
> +      - const: cpu-cfg
> +      - const: video-mem
> +
> +  non-pixel:

Nodes go last in property ordering.

> +    type: object

blank line

> +    properties:
> +      iommus:
> +        maxItems: 3
