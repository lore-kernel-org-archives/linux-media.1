Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103143;
	b=rtWbNO0+Z/WMPnqCiX+7/TXzw1b0xkb0lTpXNpspkpcr9+YOl39YqIGXJVmCqqj3Rs+l
	 yjs3qQYeqqz7+WOyWnv2Qr4CEoTpZtqHo0rKU9b1GO9w1NqiTm+rP0dX64TI/BxnWkWKA
	 omFG5kM4U7HUcidMwNOqK4WPIvfKthSWkjC23fgJ2MrNH83MJlnli+S43ytDhx2r1/6XY
	 f51e6DKvAjHetsDBMtxljtC05IxfsL8PpHYkL5t4h6OPbOyV1sjOiLjqwwYq8+3Y131t5
	 YJNMhJ0uR4fjaZU1syDci3CSvBdy/t1AnBXvIQ+m1GWdSUxh0q84ruN+t7LV39F6kbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103143;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aKWik2VLZSJOHY5KTKAvMIoh0/m9dXf6b7ooMz2IWaY=;
	b=JZ9kWF+7shpQYnRF1U+d3j4+IVrWOCsDrSYvTGGj3izv83zApd6dmbZf2hzrDp0BUIjQ
	 F1LQ2hrG/rYtFzJVVUW0XJGcZKqzTaaeKoH4vQh7rrD1FZnW7Ek0f4+TQdJa/exmqXTJ6
	 crXguX7NAbKwXmYsTADwm9xxt4+VI2cGzewrTFQdXmiXliotpq+FcYZQpgNoedVnqefqE
	 pMbWBMmYBC8BzbBwf2T8SMJZm2Qh54rH2imIS469xKU5WxMu/mzrLoQJIaVQvwvJrapuJ
	 Wqhlbvvvhmk7WkwubnyjpMJnjf3HJeZ6Mgao9Uhy9kdK+l5CUU7OJxTkfX9U28c+5tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2xGmdNw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16CA606A31A;
	Tue,  1 Dec 2026 05:32:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S2xGmdNw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65F171F000C1;
	Tue,  1 Dec 2026 05:32:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103143;
	bh=aKWik2VLZSJOHY5KTKAvMIoh0/m9dXf6b7ooMz2IWaY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=S2xGmdNwCUHaq4eNVdlv1q50AjhIpDUFHbNVDE1vvve2yxFVUcHSyJJvBkBHHrYTA
	 ta9vVtETrQXJGhYHnhWBvP4l+l1AZg6aQzWUpMIPTf+ov36EsdjrRHg1xhzaz8x6NC
	 CXZR5QXrKoA8t/E9S8eqyIVO3VDp2BlsUWMox40ftVsOyyXE/QcvymdPkF5DeF2ICZ
	 +qSWTAJ0m6IGZLnfIhPiIT7pVH8NQ5r224xn9ojcqVoTpsLc7RC75tvTHX7R6QyQSG
	 AYi+R2gPwiITrZHuwDwJj68uO26Tf6XUDRRaPRhsIKik3nqvqD+DyY7AfLBOlSRLVv
	 mZ/utk5K73Log==
Date: Tue, 1 Dec 2026 06:32:19 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>, 
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Suresh Vankadara <svankada@qti.qualcomm.com>, Vikram Sharma <vikram.sharma@oss.qualcomm.com>, 
	linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/3] dt-bindings: media: Add CAMSS device for Hawi and
 Maili
Message-ID: <20261201-vagabond-agouti-of-weather-863de1@quoll>
References: <20261125-hawi-camss-v5-0-d48c4feb1c2e@oss.qualcomm.com>
 <20261125-hawi-camss-v5-1-d48c4feb1c2e@oss.qualcomm.com>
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
In-Reply-To: <20261125-hawi-camss-v5-1-d48c4feb1c2e@oss.qualcomm.com>

On Wed, Nov 25, 2026 at 02:13:00PM +0530, Nihal Kumar Gupta wrote:
> From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> 
> Add bindings for Camera Subsystem (CAMSS) on the Qualcomm Hawi platform.
> 
> The Hawi platform provides:
> - 6 x CSIPHY (CSI Physical Layer)
> - 3 x TPG (Test Pattern Generator)
> - 3 x CSID (CSI Decoder)
> - 2 x CSID Lite
> - 3 x VFE (Video Front End), 5 RDI per VFE
> - 2 x VFE Lite, 4 RDI per VFE Lite
> 
> Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
> Co-developed-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---
>  .../devicetree/bindings/media/qcom,hawi-camss.yaml | 317 +++++++++++++++++++++
>  1 file changed, 317 insertions(+)

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

