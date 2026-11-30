Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796005905;
	b=HpwAHFeo/0miiKHXpbNiTPFDGfJH3325NQ+r2imFDY2UfyM3UJsFhWmKjcs7AUap1A7C
	 VXMzElsHa3PQzZK4ka0KWhX28YxMU9bQb8BQlAMXqYF4p/iKRDTIj8tuT1Hoqcn5kbJaP
	 cayLOpyXoWzswnD9PYxP7ZD06jfJlEePrdAfQkIX1p6uymcnjuH4b0Zx3lNuM2PN1y60v
	 eLxvaSOb7Fzz6P1P79jBzl4qHvMF4rIvmK2SqKvc03PNSAhy+cirYn75WVMiQofrfdIJc
	 noehBjbljKFpyDY+fusniDugwqnC+4I8IHhvATbVrx+DC0iN7Hky06dmALtOwabkJSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796005905;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=diZ7xzES02tCSrRcFM9625lUM+l3QEoTFFfjHYR8e8w=;
	b=oNYzt53YA6+/bMj3gwlOBl+nhR78DPAAl6IgZf0oq7Ga788J9sM6+hS/198i2fKDmFWq
	 1SMVPDTnN4yTggDKqe15rJKYxRnd2KBnNSqdrFxA2AhTkufTMg2apjCAKJBzVrnnMUJj8
	 +YN1+4IklytSTYCAtnlTle16/FpvrB/OVWwyci5a0qLM9zU0Pg58Bqpq82Y86uZ1lS8NM
	 d9j7aGoTZYHrWIkQAlELiTgJXSVjB1GGHykqO7ypYcPR6nhk+1IGIkvGgIysvdPwkcKHJ
	 YnObRx+LWgMz9t+ezXQDHN5zFfcL2DsqLfWtyEbBfoi5eed7dB6hVxc5CJ38r66XK1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=iCYFE8v+;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CADF606A32A;
	Mon, 30 Nov 2026 02:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CADF606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=iCYFE8v+
Received: from killaraus.ideasonboard.com (sp49-96-232-4.msc.dcmisp.ne.jp [49.96.232.4])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id B7D7773E;
	Mon, 30 Nov 2026 03:29:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796005745;
	bh=kU7nyp71IKWT6yeV6Rg497anwinqDqUw9lRO3NzlFj8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=iCYFE8v+EvArwL3RVz7KIvOR99KA3q/FMId1INI3ZJiX3O69EiV3ifDIa8Qphgx0Y
	 n5ewYlRYhxS0B75e4WdgdFjfHFNF+5zsuocrktIlpJd/M13iEy3Eyivz0OFZL1m7X5
	 NLB30xR+OO0bxyXfFX6iybF6GX8rWIxkOLiCwRW8=
Date: Mon, 30 Nov 2026 11:31:34 +0900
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
Subject: Re: [PATCH v7 01/18] media: imx678: Rework into a common Starvis 2
 sensor driver.
Message-ID: <20261130023134.GA3913@killaraus.ideasonboard.com>
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-1-b33a1332fdfc@raspberrypi.com>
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
In-Reply-To: <20261029-media-starvis2-v7-1-b33a1332fdfc@raspberrypi.com>

Hi Dave,

On Thu, Oct 29, 2026 at 02:18:22PM +0000, Dave Stevenson wrote:
> The register layout and programming model for multiple of the
> Sony Starvis2 sensors is identical, so prepare for supporting
> those by renaming all common parts of the driver to a starvis2_
> prefix, and renaming the driver.
> 
> Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> ---
>  MAINTAINERS                                     |  15 +-
>  drivers/media/i2c/Kconfig                       |  19 +-
>  drivers/media/i2c/Makefile                      |   2 +-
>  drivers/media/i2c/{imx678.c => sony-starvis2.c} | 780 ++++++++++++------------
>  4 files changed, 428 insertions(+), 388 deletions(-)

[snip]

> diff --git a/drivers/media/i2c/imx678.c b/drivers/media/i2c/sony-starvis2.c
> similarity index 57%
> rename from drivers/media/i2c/imx678.c
> rename to drivers/media/i2c/sony-starvis2.c
> index 8413fd44d657..e62cde583324 100644
> --- a/drivers/media/i2c/imx678.c
> +++ b/drivers/media/i2c/sony-starvis2.c

[snip]

> @@ -688,11 +694,12 @@ struct imx678 {
>  	u8 inck_sel_val;
>  
>  	/* Link configurations */
> -	enum imx678_lanemode lane_mode;
> +	enum starvis2_lanemode lane_mode;
>  	unsigned long link_freq_bitmap;
>  
>  	struct gpio_desc *reset_gpio;
> -	struct regulator_bulk_data supplies[ARRAY_SIZE(imx678_supply_name)];
> +	struct regulator_bulk_data supplies[ARRAY_SIZE(starvis2_supply_name)];
> +	bool common_regs_written;

This...

>  
>  	struct v4l2_ctrl_handler ctrl_handler;
>  

[snip]

> @@ -945,25 +961,34 @@ static int imx678_enable_streams(struct v4l2_subdev *sd,
>  	if (ret < 0)
>  		return ret;
>  
> +	if (!starvis2->common_regs_written) {
> +		ret = starvis2_write_common(starvis2);
> +		if (ret) {
> +			dev_err(&client->dev, "%s failed to write common registers\n",
> +				__func__);
> +			goto err_rpm_put;
> +		}
> +	}
> +

... and this is new logic that doesn't seem to belong in this patch. As
the series has been merged already it's too late to fix it, I suppose it
will make sense in the next patches.

[snip]

-- 
Regards,

Laurent Pinchart
