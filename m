Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797695744;
	b=kbElQGsrnV5DFlAAINw1C0i/7QhSr84akJ7TPFTB3H3uZRpd4DTMlRF0vpsnFn6LAVn+
	 Lxv2KtSSESXEPB5+5zbQ/vuNDNk1gywFporwSySW6iK8um10gk3hGkdAJYfUQejINX7sK
	 4Yo7KVnOD/9LrO1ctY4+QlC9Y7sinJHfN37yOC4mI9EPaP0WWYr5s9Jq7H0GAlT127eo/
	 R2KkPxfdqP/NIsz6a5TC4IfGAw4H1ZL2GHNuev7DlGWbxx0+tIFYYFBQWd5PqxN61jBJy
	 8snwJPz+5O4nBWiXK0pzQk6GX5/MbtIYMKH5y0e2fqfq9Tm7GyFX0e43g028JbJlXsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797695744;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=M65ka9bD7jjdZs7wUMiBgFB4/Y1o0K9lOECBeSiyEPA=;
	b=KffXFmXzo7SEj38I6BJJKme3R2LXDJSxY8R/UUuHfngbSL8Wov1D78zMGt0iL+NSdCwS
	 Dvze1/fCLktxnRTpIcaHa2c8BTpI5f5xBGU+jTGpTThSeYFX6+IrGCtyCfq1pxxWbRPDP
	 4GjtKGWwZRxXZ7EZMq6PGbF9DpfDM/3eUMlyKpY5O0DArCQePcjtKYQRkdsdLvWIe7JPl
	 tW1sMj1KTdqMSUrBkmShCR95+FFRevRxIkZwq3+2tKdUKp9E7b0w/BOeHnggwEMgBxVWD
	 j071h9qojJ7aWdgBUzE6IzKLmvzsZWuXpK2gQVFr7sLGvgBH/MZ6bfe+mgpkX6X4eMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD+StBPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9C9606A687;
	Sat, 19 Dec 2026 15:55:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UD+StBPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 008BC1F000D9;
	Sat, 19 Dec 2026 15:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797695743;
	bh=M65ka9bD7jjdZs7wUMiBgFB4/Y1o0K9lOECBeSiyEPA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UD+StBPhiyJ1EMrd6r+7mtIseD6ZiVYHm/Sy4HI3cYem0HmHGug0KyPsaJyy/uO4S
	 FrpJp0d0ip+55X7UdCI+GKlvwvjcoH97eFTQvO2h+EuqQu/gcLONLnQmdt82Sfr6K3
	 il4YRLeeKOEnVd8RlFP7SH+klZvP/Ux6RLk94mAH34g3d2PvfLRVNhNPlrME5AC8KN
	 TE2mjLVf20lE/c3hFF+9j4Zhk12L84ubJUZWkeUgTwtB1SzQJEVbnfB+hwgQ2mrTn+
	 ZG7kQf1UDIbO4E5VDlk7Ch55J+xUoPAthjNLEUVDlLpq/fNja6wZIlyQe8Ioi3+oHs
	 8Cp9GT9BXlQUQ==
Date: Sat, 19 Dec 2026 16:55:41 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Fei Shao <fshao@chromium.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Ricardo Ribalda <ribalda@chromium.org>, Haoxiang Li <haoxiang_li2024@163.com>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	devicetree@vger.kernel.org, Tomasz Figa <tfiga@chromium.org>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Irui Wang <irui.wang@mediatek.com>, Rob Herring <robh@kernel.org>, 
	linux-mediatek@lists.infradead.org, Fan Wu <fanwu01@zju.edu.cn>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Yunfei Dong <yunfei.dong@mediatek.com>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Qianfeng Rong <rongqianfeng@vivo.com>, Kees Cook <kees@kernel.org>, 
	Tiffany Lin <tiffany.lin@mediatek.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org
Subject: Re: [PATCH v11 08/14] media: dt-bindings:
 mediatek,vcodec-subdev-decoder: Add MT8196
Message-ID: <20261219-funny-sturdy-jellyfish-7a759a@quoll>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com>
 <20261219093423.2468448-9-kyrie.wu@mediatek.com>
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
In-Reply-To: <20261219093423.2468448-9-kyrie.wu@mediatek.com>


On Sat, 19 Dec 2026 17:34:17 +0800, Kyrie Wu wrote:
> Compared to previous ICs, the MT8196 supports a 10-bit decoder
> and has a decoding capability of 4K@120fps. It also supports
> 36-bit DRAM IOVA address and Video Power Control to optimize
> bandwidth and voltage usage.
> 
> MT8196 uses VCP to run the decoder firmware, so require mediatek,vcp
> for MT8196 and move the mediatek,scp requirement into the condition
> for the existing SoCs.
> 
> Signed-off-by: Kyrie Wu <kyrie.wu@mediatek.com>
> Acked-by: Nicolas Dufresne <nicolas.dufresne@collabora.com>
> ---
>  .../media/mediatek,vcodec-subdev-decoder.yaml | 57 ++++++++++++++++++-
>  1 file changed, 56 insertions(+), 1 deletion(-)
> 

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




