Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431262;
	b=KZSkB6Iv8yKXWa8DMhEuZ7T76YHz2jqlIjv97Ykx/p1Ms+TH3t53H/1TkO8iQ9wRRy5g
	 6esPMfQ4qly1a4wjjvAQqF5+OdYENk4tmTqKLIP7B2e8XVQPSo468zI25ZETWUp7XFK22
	 uJUDHHTVT7R9sWp88XZVahXnRm/vo47MaETkmNApGIeJwy0VXtKpJeO8tGQFTgnP4M9ms
	 earu9n8X7Xras+3POjKknG8PVBo8x8eyT4ISdi3DGS7mR0pr9kMg9Y5bKr7JeRlNIc0LJ
	 qQxOtKk4aO8oSscFgbOdZE8169IrveLAphx3+hEDivTU4mFKnr6MsP6U8ieZVwHApkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431262;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=3L8TN5rrziWb5Rgme471cdklMkYQyiaOuzXTt0ozw88=;
	b=2O5CKf1b38VNtfWsaTXSzuBcyyC4DPcn/0owqdJ4Po5SvU4MbzlySxN/t00JMkBaXA7B
	 nHomlA3seL/lhAJkmG1RBl6uHWipdlGl7z+euz1OshitAtQmULTEK29DvpscdRTzZm9k+
	 D2I7Saz0ZPXHl9gSv7gQl9wythMgz2lmzanFP2xHaRMn9oYoD6oYIpaC6Qmmb/ztV2+SN
	 vBOEPI+os6VbeTpn5FVLh/H+tXPFnK4YrBDyNZOKK7Kg8ke0zNmw6/hVsXQ8S1c+Z30SK
	 Dwc8fPPas6iCkgNyYbpX9VkiMCAEoXSPffnQIsp3/znuOyDc44nL83KptccexJ1sLrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=glider.be;
	spf=pass smtp.mailfrom=glider.be;
	dkim=pass header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=U52g9BI6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WIVcRCs6;
	arc=none smtp.remote-ip=103.168.172.140
Received: from flow-a5-smtp.messagingengine.com (flow-a5-smtp.messagingengine.com [103.168.172.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2615606A6A0
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2615606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=glider.be
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=glider.be
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=glider.be header.i=@glider.be header.a=rsa-sha256 header.s=fm1 header.b=U52g9BI6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WIVcRCs6
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.phl.internal (Postfix) with ESMTP id DB1521380222
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:27:40 -0500 (EST)
Received: from ams-imap-13 ([10.64.2.33])
  by ams-compute-02.internal (MEProxy); Wed, 16 Dec 2026 09:27:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=glider.be; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797431254;
	 x=1797434854; bh=3L8TN5rrziWb5Rgme471cdklMkYQyiaOuzXTt0ozw88=; b=
	U52g9BI6V5MIfko4RHyPpBK4sm8elidsNvFZU1eRjbDBMYNschnAmdQZmjLXfHQt
	C1LdA1uzbP8mAvkrSn3Rjva5c4ZslfUDABjDrltKJ1UFdeWlxO6a0YC5IUwfKU6P
	pBwsbsuId4uAoYzfveL0UEaBuBr4aXRt+lf69BFGZ1Zfd+eaUOX1lbVBwnuLWa6d
	Z/X0SD4Y7T6X7eM/uhiPXqk7gG22MHxlVpeWoGjQm3vE4Q9U6OeC2YuMChMOxv4o
	uI9wCox2w1RjOGWSFqR9tB9qUznjbPdl3RFjaP14Zkt0BNMnkRb61wOVyE4bsixw
	ypVP7pGKUWY5XE857ddD5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797431254; x=
	1797434854; bh=3L8TN5rrziWb5Rgme471cdklMkYQyiaOuzXTt0ozw88=; b=W
	IVcRCs6m1EmpQbPpAeeJwQePKs2zwwPRv5IFJ1ZN7n/5fo3PAlOQkTqW2HDMndCN
	kOeJuEHWe3s4Bf8XpsCSLi9rDERyZqhQjggIsLzGyp/5jn7ZLexEVN74CTL+1COm
	kscW9jZVRtCHUljBBxHdWNE82sbvnL6dtPEmPILGpkhLm0jBWz73NI4Cdr6+zSvX
	RiasZT2u0lMhZZSQz2DRXIm2A43FRlyq8kfXBpFD5kiyF2ADYs7djlvgvkVAwfAM
	Wk+K9aBmx5jueLY6f3OG0dW02WiF5sf3XVKXAuUG7PDhXgt4AccWMS8/NoNf+VK9
	61u41/eHR+qaoOBVHW8Tw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=glider.be a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797431254; d=glider.be;
	mf=PGdlZXJ0K3JlbmVzYXNAZ2xpZGVyLmJlPg==;
	rt=PGxpbnV4LW1lZGlhQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:Vdrf5sAj7faPeur5qljZEwNy0//GfO1r/Ng08GKnkb0o2uC
	K8qPe71ha/lfUjebrGZPX1HwWdpH++I3LnWazOQ53Rbq7C+8gagsDgm5bOVDSt05
	hg4G42LyeJcV9lWQrdIBfzww47YkR2UXXDkPvFdkrMvrKyJrluzPp6XZyw8XB+J0
	6okhApidrSTgG4d+WPuxoMITbEgw2tx8DgRHaghXJ16hFnR/2wjiYKmguQekKo3o
	EdH+oHUt/9XlQU2BxmYWSGAT9oZoX7LCCNjrrk2V+37EDreXwE8HhQJI8Gb9PbQA
	lACAL2mxXtdOCjkWAmeeHFy0yjWZ1x/EUjxkgcg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rPedGNXKLdfjKN941sIdAjXm9MBGbudCfH3V2ubdwUA=:cCN0CVXQzH4IgxK7V1EsypgwmBZu0hkXn4F5RSZfX68=;
X-ME-Sender: <xms:0Z8ia7Jid7Mo9I9oPCFC_c7SHVy8bHEbTPhDlTxap1BpwVVn1_9R7w>
    <xme:0Z8ia5_FJ-CRS-ljZyRCZK0oG5MegeiS1ZkmSgrAAHs6z8Inm1WhgquHOLj7ez8RO
    xxwg7RCbjEEZq2_2uORufz5Gx8ttjIJ-L4NxDiowGy9eOAUUmbxce1Q>
X-ME-Proxy-Cause: dmFkZTEhn/HpExwlWEFZ/N5eHr9d/njHZFboftCH9OxWhGaq28dOU+zUqnCzgbmziYOlG7
    Nr0m/WxJTtIuZWU6UNPWMzeirQ2TUYCVD5yZGl7WHfTKoOk1OUuTkk0n3k/uCTWTU+7uca
    tpsHhISgpDo1GCVRbOfXzBV9/grqgfDvGIUODJHMfhZwgswFrC5kNZ7uOk07ViGVWC7rAd
    9KUiJQh4BSh0kf3vAewxOy1Qj6Tpo/CJMCp40fq1AAD06in7ydeRJINMPOszXR4TpVysCm
    yKXmMuvLaMK792sZ0bwT7YBYNssKJVL1u2JRfAHGqo06vQ5AUNnyAonhi8bWZBCQcahqlS
    Z4NsW7ec7YsUbZ2X5KJnOvIntxzCL4FIrWOqFtdmpS2Rgf86cFglHcmESmOe8xx4TRkeLC
    YN2D5cj/u0sntndhVxrxDq3iaDmTkVpEnkXLZqc4UwM1CTWFDSLLq+jSsQ1XMLSzpEMhs5
    BWYdb4N/jbKSwOyPWaMlGFecH8XOYtsf3r3qSm81m1Fc9cxP86W4dzkXXkYK1svcFNab3J
    umaNf3PhVGLiGUKk9SuSehrIV8IGm4NWSum+mN1KMWo9C5ZgjIlAImgs3R4i6Is847tTJs
    dMS5qQcLCv3LP0AYIzD95B0iookFniH8l12/PQnFUzQfx/w95OSekKdKhPNg
X-ME-Proxy: <xmx:058ia4hQjr-NsBmfEATe8u2PgWgYPZCnparkM7lH1yG_UFRuDExshw>
    <xmx:058ia80BpK3rNzjXqXGGyC0Ng_-5zR1a7ic76ZBGIMTqG58o87T2KA>
    <xmx:058ia1kw9ZahGS7W-IzZ3ZflqLgoVB1a7PZTK-Z5aQoZhFxwFd_-XA>
    <xmx:058ia7un3cUPKPJFGFUWlGd8WrMp9MQgUk703TxQPw-vvUhL-T5RKQ>
    <xmx:1p8iayGv6fuC-ChWz8XBmdfcVO__pCEKrbYix-LIeIRyl8MreV2rpd3Z>
Feedback-ID: ia0f84a9e:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 8DFD4F8009C; Wed, 16 Dec 2026 09:27:29 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AR2yGQ-LV1Tc
Date: Wed, 16 Dec 2026 15:27:09 +0100
From: "Geert Uytterhoeven" <geert+renesas@glider.be>
To: "Diogo Ivo" <diogo.ivo.sx@renesas.com>
Cc: linux-renesas-soc@vger.kernel.org, linux-clk@vger.kernel.org,
 linux-media@vger.kernel.org, devicetree@vger.kernel.org,
 "Stephen Boyd" <sboyd@kernel.org>, "Brian Masney" <bmasney+clk@redhat.com>,
 "Jerome Brunet" <jbrunet+clk@baylibre.com>,
 "Mauro Carvalho Chehab" <mchehab@kernel.org>,
 "Rob Herring" <robh@kernel.org>, "Krzysztof Kozlowski" <krzk+dt@kernel.org>,
 "Conor Dooley" <conor+dt@kernel.org>, "Magnus Damm" <magnus.damm@gmail.com>,
 "Lad Prabhakar" <prabhakar.mahadev-lad.rj@bp.renesas.com>,
 "Jacopo Mondi" <jacopo.mondi@ideasonboard.com>
Message-Id: <5f236f25-4420-40a2-a007-69d6fbe6164f@app.fastmail.com>
In-Reply-To: 
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-7-c86c73762e16@renesas.com>
References: <20261216-divo-ssgrlpcsrc-2954-cru-v1-0-c86c73762e16@renesas.com>
 <20261216-divo-ssgrlpcsrc-2954-cru-v1-7-c86c73762e16@renesas.com>
Subject: Re: [PATCH 7/7] arm64: dts: renesas: r9a08g046: Add CSI-2 and CRU nodes
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Hi Diogo,

On Wed, Dec 16, 2026, at 12:42, Diogo Ivo wrote:
> Add the CSI-2 and CRU nodes for the RZ/G3L SoC.
>
> Signed-off-by: Diogo Ivo <diogo.ivo.sx@renesas.com>

Thanks for your patch!

> --- a/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> +++ b/arch/arm64/boot/dts/renesas/r9a08g046.dtsi
> @@ -772,6 +772,76 @@ ssi3: ssi@100e4c00 {
>  			status = "disabled";
>  		};
> 
> +		cru: video@10830000 {
> +			compatible = "renesas,r9a08g046-cru", "renesas,r9a09g047-cru";
> +			reg = <0 0x10830000 0 0x400>;
> +			clocks = <&cpg CPG_MOD R9A08G046_CRU_VCLK>,
> +				 <&cpg CPG_MOD R9A08G046_CRU_PCLK>,
> +				 <&cpg CPG_MOD R9A08G046_CRU_ACLK>;
> +			clock-names = "video", "apb", "axi";
> +			interrupts = <GIC_SPI 196 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 197 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 198 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 199 IRQ_TYPE_EDGE_RISING>,
> +				     <GIC_SPI 200 IRQ_TYPE_LEVEL_HIGH>;
> +			interrupt-names = "image_conv", "axi_mst_err",
> +					  "vd_addr_wend", "sd_addr_wend",
> +					  "vsd_addr_wend";
> +			resets = <&cpg R9A08G046_CRU_PRESETN>,
> +				 <&cpg R9A08G046_CRU_ARESETN>;
> +			reset-names = "presetn", "aresetn";
> +			power-domains = <&cpg>;
> +			status = "disabled";

The hardware parameters LGTM, so
Reviewed-by: Geert Uytterhoeven <geert+renesas@glider.be>

> +
> +			ports {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				port@1 {
> +					reg = <1>;

No address/size-cells?

> +
> +					crucsi2: endpoint {

No unit-address?

> +						remote-endpoint = <&csi2cru>;
> +					};
> +				};
> +			};
> +		};
> +
> +		csi2: csi2@10830400 {
> +			compatible = "renesas,r9a08g046-csi2";
> +			reg = <0 0x10830400 0 0xfc00>;
> +			interrupts = <GIC_SPI 195 IRQ_TYPE_LEVEL_HIGH>;
> +			clocks = <&cpg CPG_MOD R9A08G046_CRU_SYSCLK>,
> +				 <&cpg CPG_MOD R9A08G046_CRU_VCLK>,
> +				 <&cpg CPG_MOD R9A08G046_CRU_PCLK>;
> +			clock-names = "system", "video", "apb";
> +			resets = <&cpg R9A08G046_CRU_PRESETN>,
> +				 <&cpg R9A08G046_CRU_CMN_RSTB>;
> +			reset-names = "presetn", "cmn-rstb";
> +			power-domains = <&cpg>;
> +			status = "disabled";
> +
> +			ports {
> +				#address-cells = <1>;
> +				#size-cells = <0>;
> +
> +				port@0 {
> +					reg = <0>;
> +				};
> +
> +				port@1 {
> +					#address-cells = <1>;
> +					#size-cells = <0>;
> +					reg = <1>;
> +
> +					csi2cru: endpoint@0 {

... while here you have all of them.

> +						reg = <0>;
> +						remote-endpoint = <&crucsi2>;
> +					};
> +				};
> +			};
> +		};
> +
>  		dsi: dsi@10850000 {
>  			compatible = "renesas,r9a08g046-mipi-dsi";
>  			reg = <0 0x10850000 0 0x20000>;
>

Gr{oetje,eeting}s,

                                                Geert

--
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                                            -- Linus Torvalds
