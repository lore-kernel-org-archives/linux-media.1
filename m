Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796187321;
	b=RqXwF8ysWPGt/HKaIiWCuVe/UfkjEJ5oSK+qGmU5KeyzEP2s4oxkvj+mfuZIYUV8r9Cb
	 buduT8SZt5AaTXzNN4MSUIzWw13p24rxIqKr/4LPguK4qxi0mU2RJ060GAJKs08z6Dub0
	 TB36FhdLyHIa9xGG7LGD2kezBk9kbVwRQYnbRfc1cptkSQSoZ0bfpfecypH5C6wMGf3Hm
	 yAaTJjStJaW7W+AjeaOCzFV0lvE1FP4GY60kPiijj7wTxUfSKkf7z415WCS+KXhEeK9pw
	 XgCH6jls8xQuqBE8cQ5wAwG58KqZ4SLrUEcbzN0NASTBcm3A5dn1sfMA41ZcayKsuIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796187321;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Ox5j/zzadtqEwGnJqya0gJ0Vfs4gFVUwIaEXESa8IkU=;
	b=HDhyAzStmQKDYTcugyx0REzxnV3X4zNkanH3Dtrb/2/Zp+77xZ4xTGByeGmJMt9MkiG4
	 T2JWvsF9lC+Vd2lB3nr22l4egP07tpXkU6PnmaJvw09bzjh+1kAibja2oCPnDkf9Qvdvf
	 fKhnJgEg+Abt8/KD+TyI9B8PPcmVdp48ikpJ1SU5sgk4xgudTzDV8ZQJaY+z83sm08Brv
	 /N4bq2rpXNpCuS9/mvpGIMmeiF5TXOmrN6IGcEG49DHEWFsn7nWB65I3zc/SIvxJUXTar
	 i40WS8L/t/93FF5Pd4j/RnblK6+IqJjBQS2bgX2FNgF6sFqZ10rDYdZ6CMR6+wvHs6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqlk5z1O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB362606A333;
	Wed,  2 Dec 2026 04:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hqlk5z1O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9DBC1F00893;
	Wed,  2 Dec 2026 04:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796187321;
	bh=Ox5j/zzadtqEwGnJqya0gJ0Vfs4gFVUwIaEXESa8IkU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hqlk5z1O8Rvl9Ln5Wzx/itbF8G6mzC0IBjrKXqV5Fw/WrO/c/hKZ69i17M1NqgkcX
	 Dng/6YriCTB1KC4SsYf5X7znyeDqR4zql3E8hF35ANWBWN72OpDJpfd/J43XY/9BHl
	 xtM7/YjhypUqQQG6lrLIGqufTb9OvKX9Vq5x4H2ntKUbflVgs4VoVi6NkjZSDXzxFw
	 0wNmIQpixPWueFib7tzY/SWGpINb7j5bAzYoRN+I0unBbGJycTsAJJnc1FI7/qb4UE
	 eTlOfzD5kv6Rkby7DSo35o8hufgxlhlJU8RmQ1jO9dCFvzMrqXJ2oWsZo5WmCSddm/
	 Ti1zQkzoSicAQ==
Message-ID: <84c49f80-d7b2-40ba-bd39-ec209a1c431d@kernel.org>
Date: Wed, 2 Dec 2026 04:55:17 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/5] phy: qcom-mipi-csi2: Make OPP table optional
To: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>,
 gjorgji.rosikopulos@oss.qualcomm.com,
 hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
 jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
 linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
 <CEfsiZFUiloKILrW63RgsDfwprRErwejn7pqfQvljSDMB2Gd7W_3-lwJciZwouH_pie9mj0TruYa-i_WuMw5Tw==@protonmail.internalid>
 <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
From: Bryan O'Donoghue <bod@kernel.org>
Content-Language: en-GB
Autocrypt: addr=bod@kernel.org; keydata=
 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
In-Reply-To: <20261201210207.1049452-3-anusha.nandi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 01/12/2026 21:02, Anusha Arun Nandi wrote:
> Not every SoC the generic MIPI CSI2 PHY driver supports needs an OPP
> table: a CSIPHY with only a single, unscaled power-domain has no
> performance state to vote on, so running its "core" clock through
> the OPP framework buys nothing over a plain clk_set_rate(). Add a
> no_opp flag to struct mipi_csi2phy_soc_cfg and skip
> devm_pm_opp_set_clkname()/devm_pm_opp_of_add_table() in probe() and
> the OPP/performance-state handling in
> phy_qcom_mipi_csi2_set_clock_rates() when it's set, falling back to
> clk_round_rate()/clk_set_rate() on the timer clock only.

There should definitely be a CX and MX rail for this hardware.

> x1e80100 doesn't set no_opp, so this is a no-op for it. The "core"/
> "timer" clock-name strings themselves stay hardcoded literals: every
> SoC this driver supports uses the same two names, so there's nothing
> to make configurable there.
> 
> Co-developed-by: Jigarkumar Zala<jigarkumar.zala@oss.qualcomm.com>
> Signed-off-by: Jigarkumar Zala<jigarkumar.zala@oss.qualcomm.com>
> Signed-off-by: Anusha Arun Nandi<anusha.nandi@oss.qualcomm.com>

---
bod
