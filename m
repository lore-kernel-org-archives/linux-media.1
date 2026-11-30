Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017166;
	b=cnHPdehToHuAIJKcKG4aNTLqZyPjk4LmOTA6C0ew+0/SbuL4rBK9VYJ8amHB1Rx3zp3t
	 X78lpZ23tts/efFLEjQaK8tu+pKcNBxFHhV65DfJTmAs9hKfM30zpxc338RFf3aXb9OOT
	 XMjmAJ09I5KD7vbm/JJM0BtLygsyyxV+Il62McArQ3iIfjInmt2yFeLzxFxobBZ2MzdgX
	 3bDD+TEqw/fQoVmu2miXZ+d4ItZgS/4H1rtKNzVOUIZ6NDPJe+AeO/jJrm5Kl+WUGHr0h
	 oPAaLY6p2Cev8kL+9l0mkjmbGPG7QBz8HGP+sd1hYU+hxIEAgny1g3PgsLtEZ4J2rtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017166;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=yyQG9k2x0URHT3Ved+2ef5QSDD41LbE68RVhyY/Nm8c=;
	b=bMk5R0bKKv4MQtUMercl9SBqHN8IF0NnzetDUFtUM81Ez6f6TWLvbJ0+1I8v/IseeAMl
	 qiSUryNDurUrR5q2IuUCo00pDno1vDDdCTzXksKYHpFEhewjXKOvlTog8EbQeaQPzaQ9d
	 v6CiSHkKsLquTdl3pjQ3Sb7xWMHZdA/SlJ2jQp3Pmp5LY447m5tePdvKFsQe9WD1Bfm1Y
	 ttO6RLU1QAe0WddnWluWLxl49i6a/U5MzGyfCpqkusYNz1HWnZq+LRSsWEHW1rULqbWVx
	 lN6JRcpl7fExZUibCfvHtd5W2wsLgQVDCeHOGpa4C3Yi4KBPDqvPgVJNFg2kv6MakzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Hlp90pdZ;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0663606A325;
	Mon, 30 Nov 2026 05:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0663606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Hlp90pdZ
Received: from killaraus.ideasonboard.com (unknown [IPv6:2400:2411:160:2f00:6854:c2c9:122:442c])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 2A50C230;
	Mon, 30 Nov 2026 06:36:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796017006;
	bh=6lc3u25qfkxEXgZs+spyhVDRY8166oy4ekXQiNGACEQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Hlp90pdZangZuolYdCLKcCmBp/SQEnqT17UBxn9RczQm7kDTXLpXKcKkRxYY+DcR+
	 JyusUTTa7UctAWx0EBLFi0lq9KlbAN28QK0K4HA14apRxIp8AQh22EzRuphArkoM0C
	 7oQ1ws9UhfFiZSGrvlhal415IpxdRSKDNqEtOTTc=
Date: Mon, 30 Nov 2026 14:39:18 +0900
From: Laurent Pinchart <laurent.pinchart@ideasonboard.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Jai Luthra <jai.luthra@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alexander Shiyan <eagle.alexander923@gmail.com>,
	linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v7 15/18] media: sony-starvis2: Parameterise exposure min
 and step
Message-ID: <20261130053918.GG4286@killaraus.ideasonboard.com>
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-15-b33a1332fdfc@raspberrypi.com>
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
In-Reply-To: <20261029-media-starvis2-v7-15-b33a1332fdfc@raspberrypi.com>

On Thu, Oct 29, 2026 at 02:18:36PM +0000, Dave Stevenson wrote:
> All the Starvis2 sensors supported to this point have specified
> the range for the SHR (exposure) register as being 4 to
> (number of line per frame -1).
> 
> Newer sensors are deviating from that, so parameterise
> these into the sensor variant, replacing STARVIS2_EXPOSURE_MIN,
> STARVIS2_EXPOSURE_STEP, and STARVIS2_SHR_MIN.
> 
> Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> ---
>  drivers/media/i2c/sony-starvis2.c | 37 ++++++++++++++++++++++++++-----------
>  1 file changed, 26 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> index e64d943369b1..15d5a066a556 100644
> --- a/drivers/media/i2c/sony-starvis2.c
> +++ b/drivers/media/i2c/sony-starvis2.c
> @@ -68,11 +68,8 @@
>  
>  /* SHR internal */
>  #define STARVIS2_REG_SHR		CCI_REG24_LE(0x3050)
> -#define STARVIS2_SHR_MIN		4
>  
>  /* Exposure control */
> -#define STARVIS2_EXPOSURE_MIN		1
> -#define STARVIS2_EXPOSURE_STEP		1
>  #define STARVIS2_EXPOSURE_DEFAULT	1000
>  
>  /*
> @@ -641,6 +638,9 @@ struct starvis2_variant {
>  	unsigned int vmax_default;
>  	const u16 *hmax_min_link_freq;
>  	u16 hmax_min_pixel_array;
> +	unsigned int exposure_min;
> +	unsigned int exposure_step;
> +	unsigned int shr_min;
>  };
>  
>  static const struct starvis2_variant imx678_variant_def = {
> @@ -668,6 +668,9 @@ static const struct starvis2_variant imx678_variant_def = {
>  	.vmax_default = 2250,
>  	.hmax_min_link_freq = imx678_min_hmax_2lane,
>  	.hmax_min_pixel_array = 550,
> +	.exposure_min = 1,
> +	.exposure_step = 1,
> +	.shr_min = 4,
>  };
>  
>  static const struct cci_reg_sequence imx662_common_regs[] = {
> @@ -798,6 +801,9 @@ static const struct starvis2_variant imx662_variant_def = {
>  	.vmax_default = 1136,
>  	.hmax_min_link_freq = imx662_min_hmax_2lane,
>  	.hmax_min_pixel_array = 990,
> +	.exposure_min = 1,
> +	.exposure_step = 1,
> +	.shr_min = 4,
>  };
>  
>  static const struct cci_reg_sequence imx675_common_regs[] = {
> @@ -985,6 +991,9 @@ static const struct starvis2_variant imx675_variant_def = {
>  	.vmax_default = 2024,
>  	.hmax_min_link_freq = imx675_min_hmax_2lane,
>  	.hmax_min_pixel_array = 528,
> +	.exposure_min = 1,
> +	.exposure_step = 1,
> +	.shr_min = 4,
>  };
>  
>  static const struct cci_reg_sequence imx832_common_regs[] = {
> @@ -1078,6 +1087,9 @@ static const struct starvis2_variant imx832_variant_def = {
>  	.vmax_default = 1136,
>  	.hmax_min_link_freq = imx832_min_hmax_2lane,
>  	.hmax_min_pixel_array = 990,
> +	.exposure_min = 1,
> +	.exposure_step = 1,
> +	.shr_min = 4,
>  };
>  
>  struct starvis2_model_info {
> @@ -1249,12 +1261,15 @@ static int starvis2_set_ctrl(struct v4l2_ctrl *ctrl)
>  		starvis2->vmax = format->height + ctrl->val;
>  
>  		current_exposure = clamp_t(u32, current_exposure,
> -					   STARVIS2_EXPOSURE_MIN,
> -					   starvis2->vmax - STARVIS2_SHR_MIN);
> +					   starvis2->variant->exposure_min,
> +					   starvis2->vmax -
> +						starvis2->variant->shr_min);
>  		ret = __v4l2_ctrl_modify_range(starvis2->exposure,
> -					       STARVIS2_EXPOSURE_MIN,
> -					       starvis2->vmax - STARVIS2_SHR_MIN,
> -					       1, current_exposure);
> +					       starvis2->variant->exposure_min,
> +					       starvis2->vmax -
> +						starvis2->variant->shr_min,

Wrong indentation.

> +					       starvis2->variant->exposure_step,
> +					       current_exposure);
>  		if (ret)
>  			return ret;
>  	}
> @@ -1778,10 +1793,10 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
>  
>  	starvis2->exposure = v4l2_ctrl_new_std(ctrl_hdlr, &starvis2_ctrl_ops,
>  					       V4L2_CID_EXPOSURE,
> -					       STARVIS2_EXPOSURE_MIN,
> +					       starvis2->variant->exposure_min,
>  					       starvis2->variant->vmax_default -
> -					       STARVIS2_SHR_MIN,
> -					       STARVIS2_EXPOSURE_STEP,
> +						starvis2->variant->shr_min,

Same.

> +					       starvis2->variant->exposure_step,
>  					       STARVIS2_EXPOSURE_DEFAULT);
>  
>  	v4l2_ctrl_new_std(ctrl_hdlr, &starvis2_ctrl_ops, V4L2_CID_ANALOGUE_GAIN,

-- 
Regards,

Laurent Pinchart
