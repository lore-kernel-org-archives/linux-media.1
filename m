Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796051561;
	b=2Ycci3AEoIXX+11rUIgzygBgO77K9nsYobLJHVY/tqLMHUOeKx1+J7QJMhfXc6oWNeaT
	 JUMjvsqlmCQkVen3FEaS5eXCu72iXW07oTqu9B8t8H2BQYtTh27uFEJLiSEfBtMhH+hlj
	 92+48VvnfrZvTqbfIRh6TC2bkV44jnSEgUizqPpTXcIFdPLRjY1zCuxx6Bb2zhf+w2/M0
	 KowvXzOSMGOGT8AhUY9ebIu9l2zg09xqymcXkAmHa2xJqLWEsuxXllbV7bqjouelu5LTi
	 AgqTMzMADkWX8XToK3NXXQCHZzFcpW8+e2F8fBWWwOmjesfxbwD5zZDD9o8mmG6G3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796051561;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=kN2q5lG4fYoEkkpoLyM64I55Iun1WcXjH/Ze6dv7kbU=;
	b=MS0LuPy4zeV5J4D/6NSkvUzvfLAsWWrgDigBcMzjn81clSnjTIkPcoIkz1DCJArdjnba
	 uwTYg+6rjZ9p72en5KXB3pPVmqYHutgBdn9k0R0+mBB9BraCHkMk6fFYUXfqN6/qr5jVE
	 6s2zxawiZ2wp0iiz/OoLSduLZxezTB4kIHp2at1AO/LLZsFNkFRcSpP0Coyuy+vjxjclC
	 YN1ufH43XcwHzMrY7jnoqtRcKjeIaR0X2PwwriVPMiK2PoIqxBXmCaivl/TGGskzmA+31
	 9NAViHxAydNPbP+/+tuL25bujp62IPHe+fDFlws7/IeSBjAsYJqFaYQSIGf7Rmz0fHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=j2qwUt6F;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57D62606A329;
	Mon, 30 Nov 2026 15:12:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57D62606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=j2qwUt6F
Received: from killaraus.ideasonboard.com (p773008-ipoe.ipoe.ocn.ne.jp [153.242.130.7])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 3B7014B0;
	Mon, 30 Nov 2026 16:09:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796051400;
	bh=gB13Q6mHLSFvZMXpRliOnKjXgK1eqxwEfRGk+90BWcQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=j2qwUt6FBe5sGo3p8tya/N6BwESmJWqjgg0CpHHF0GPJzTIJQ4GR0Pn8RWYB8Cc7x
	 inB/sQxCJWDHS9sv8AYn4Q2tx5x5mXMXxNtMtj7nZ4XAxUccGDBxQayLfFUeutOzYb
	 gVsYvbdW1qG5GaNOxPEPrC04ybmNC2Sr4QD7/fJU=
Date: Tue, 1 Dec 2026 00:12:32 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Guoniu Zhou <guoniu.zhou@oss.nxp.com>
Cc: Frank Li <Frank.Li@nxp.com>, Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	linux-media@vger.kernel.org, imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v5 07/11] media: imx8-isi: Select MSB-aligned RAW input
 from pixel link on i.MX95
Message-ID: <20261130151232.GC57763@killaraus.ideasonboard.com>
References: <20261116-isi_imx952-v5-0-46de1d24efd4@oss.nxp.com>
 <20261116-isi_imx952-v5-7-46de1d24efd4@oss.nxp.com>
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
In-Reply-To: <20261116-isi_imx952-v5-7-46de1d24efd4@oss.nxp.com>

On Mon, Nov 16, 2026 at 11:28:25AM +0800, Guoniu Zhou wrote:
> The ISI receives RAW data from the Pixel Link, whose alignment is
> determined by the SoC integration. Before i.MX93, the Pixel Link
> provides LSB-aligned RAW data to the ISI. Starting with i.MX93, both
> LSB and MSB alignment are supported and can be selected via
> CHNL_CTRL_RAW_IN_MSB_ALIGN, with the default keeping LSB alignment
> for backward compatibility. From i.MX95 onwards, the CSI formatter
> replaces the gasket and only provides MSB-aligned RAW data.
> 
> Set CHNL_CTRL_RAW_IN_MSB_ALIGN on i.MX95 so the ISI selects RAW
> samples from the high bits of the Pixel Link bus.
> 
> Signed-off-by: Guoniu Zhou <guoniu.zhou@oss.nxp.com>

I think this patch should go after 08/11.

> ---
> Changes in v4:
> - New patch
> ---
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c   | 20 ++++++++++++++++++++
>  drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h |  1 +
>  2 files changed, 21 insertions(+)
> 
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> index cc52a90c2477..b3f32b9796d5 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-hw.c
> @@ -303,6 +303,22 @@ static void mxc_isi_channel_set_panic_threshold(struct mxc_isi_pipe *pipe)
>  	mxc_isi_write(pipe, CHNL_OUT_BUF_CTRL, val);
>  }
>  
> +/*
> + * The ISI receives RAW data from the Pixel Link, whose alignment is
> + * determined by the SoC integration. It originally selected RAW samples
> + * from the low bits of the Pixel Link bus. Starting with i.MX93,
> + * CHNL_CTRL_RAW_IN_MSB_ALIGN was introduced to allow the ISI to select
> + * RAW samples from either the high or low bits, as both LSB and MSB
> + * alignment can be selected in the gasket.
> + *
> + * On i.MX95, the CSI formatter provides MSB-aligned RAW data, so the ISI
> + * must select RAW samples from the high bits of the Pixel Link bus.

This comment is too verbose. It copies most of the information from the
commit messages while that's not useful for the reader here. See below
for a shortened message.

> + */
> +static bool isi_raw_in_msb(const struct mxc_isi_plat_data *pdata)
> +{
> +	return pdata->model == MXC_ISI_IMX95;
> +}
> +
>  static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
>  					enum mxc_isi_input_id input,
>  					unsigned int vc,
> @@ -357,6 +373,10 @@ static void mxc_isi_channel_set_control(struct mxc_isi_pipe *pipe,
>  			val |= CHNL_CTRL_VC_ID_1(vc >> 2);
>  	}
>  
> +	/* Select MSB-aligned RAW data from the Pixel Link when needed. */
> +	if (isi_raw_in_msb(pipe->isi->pdata))
> +		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;

The helper function is used here only, you can just inline it.

	/*
	 * Starting on i.MX95, the ISI gasket is replaced by a Pixel Formatter
	 * that unconditionally aligns data to the MSB. Configure the ISI to
	 * select MSB-aligned data.
	 */
	if (isi->pdata->model == MXC_ISI_IMX95)
		val |= CHNL_CTRL_RAW_IN_MSB_ALIGN;

> +
>  	mxc_isi_write(pipe, CHNL_CTRL, val);
>  
>  	mutex_unlock(&pipe->lock);
> diff --git a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> index 5f66b7c9cd1c..35438abf3172 100644
> --- a/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> +++ b/drivers/media/platform/nxp/imx8-isi/imx8-isi-regs.h
> @@ -20,6 +20,7 @@
>  #define CHNL_CTRL_CHAIN_BUF_NO_CHAIN				0
>  #define CHNL_CTRL_CHAIN_BUF_2_CHAIN				1
>  #define CHNL_CTRL_SW_RST					BIT(24)
> +#define CHNL_CTRL_RAW_IN_MSB_ALIGN				BIT(22)	/* i.MX{91,93,95} */
>  /*
>   * CHNL_CTRL_BLANK_PXL: i.MX8{QM,QXP} only
>   * CHNL_CTRL_VC_ID_1, CHNL_CTRL_VC_ID_1_MASK: i.MX95 only

-- 
Regards,

Laurent Pinchart
