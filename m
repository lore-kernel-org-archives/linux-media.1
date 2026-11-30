Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796009477;
	b=qJaeqexSmlfufBolo7qVa9l1bTu75qiAoOeLN6wFr02RlfPzQWNVdY4HwQRr0IGUA9YO
	 WbxFMOt4V2RNT9UWoTKRs3GSrx4qrviT5+YqbDlfCoQD9kPHQk1K/FI+AYM3itMn14IuZ
	 wZHdKhJPlc8oJ9uQI8YCgiWe+CGiXRmB3olgA/xq8fAjNKGfn9JTl0f5De1EV6oNf6BDk
	 X0TYi5nknv8yayMTXeg3njZIn8TRWHt1/hbmQ2By735b2P2eQfLd5f2KskdrNY33yGIBI
	 sPtQczRXDUi0TSd4wX/pNNR3Gmbrrif/zZE2U0cCd8NkaxYuJBm9AIs7V7oofaVmT4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796009477;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=iaXxQN6pqr/Fp9n60edlb54Q3B2cqLKzXdxL/ztXjzU=;
	b=gQfb/Q4pMqA44MvcSFeviama4JlAgrLlUxRPciRZSOOwQ7EuYi/hb6k3hUL6We/HODND
	 7F779Lfi09/wM9FDFE/nr9RtIImK71edXeU4cRQVrQI4BHx7AjgQ80vcl1ZED/QEw9OVg
	 +jtWzck256XfMzyP7ZZS3hzh9XTeWMJL3T2yhf0XcS/nINEzilrhm5va8IFKgMKFYwH3G
	 om/TrVy+oTWyxshqnNUlUapvElTp7i8sMNopmXjPHjUX52j8Mbt1b8qA+9vCY7lCNE5ho
	 F6erHHkv47wIneWamIYriuE7i/FD7Xm/hXVgGjhG0UggeD6gX+chpq9YyS88Zm33tpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HUOs1Lfh;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBFD7606A31C;
	Mon, 30 Nov 2026 03:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBFD7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=HUOs1Lfh
Received: from killaraus.ideasonboard.com (sp49-96-232-4.msc.dcmisp.ne.jp [49.96.232.4])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 4D1374B0;
	Mon, 30 Nov 2026 04:28:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796009318;
	bh=dpcaR4sM08sUx2diNkVTqYCGk+MmBWGhBXxr/Y+n7G0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=HUOs1LfhAph7+Gp3+JjuzRIafJ5nTP+2D0d53bRUVQXNhDk5dROayqWsBFg3JIo/J
	 ufLQMn1c06+7DjXi+Yb0oMk9cmBGJeHv6GJ+dEh1KePEU/WSHUS3+adQMISbRlemNi
	 cMCq7UZAxTmWTYcErQsjrrEBrdOhdmSQ/Q9jl37M=
Date: Mon, 30 Nov 2026 12:30:54 +0900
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
Subject: Re: [PATCH v7 08/18] media: sony-starvis2: Put module into standby
 after identify
Message-ID: <20261130033054.GB24781@killaraus.ideasonboard.com>
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-8-b33a1332fdfc@raspberrypi.com>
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
In-Reply-To: <20261029-media-starvis2-v7-8-b33a1332fdfc@raspberrypi.com>

On Thu, Oct 29, 2026 at 02:18:29PM +0000, Dave Stevenson wrote:
> The module has to be brought out of standby in order to read
> some of the identification registers. Whilst it would be
> powered down via pm_runtime, should that be disabled it would
> be left in streaming mode.
> 
> Restore standby mode after identify.
> 
> Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> ---
>  drivers/media/i2c/sony-starvis2.c | 15 ++++++++++-----
>  1 file changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> index 84f3978e1eda..95da8a9e671e 100644
> --- a/drivers/media/i2c/sony-starvis2.c
> +++ b/drivers/media/i2c/sony-starvis2.c
> @@ -1162,7 +1162,8 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
>  	 * This sensor's ID registers become accessible 80ms after coming out
>  	 * of STANDBY mode.
>  	 */
> -	cci_write(starvis2->cci, STARVIS2_REG_MODE_SELECT, 0, &ret);
> +	cci_write(starvis2->cci, STARVIS2_REG_MODE_SELECT,
> +		  STARVIS2_MODE_STREAMING, &ret);
>  	fsleep(STARVIS2_MODULE_ID_DELAY);
>  
>  	cci_read(starvis2->cci, variant->id_reg, &val, &ret);
> @@ -1170,14 +1171,15 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
>  	if (ret) {
>  		dev_err(&client->dev,
>  			"I2C transaction failed ret = %d\n", ret);
> -		return ret;
> +		goto err_standby;
>  	}
>  
>  	val &= variant->id_mask;
>  	if (val != variant->id_value) {
>  		dev_err(&client->dev, "Chip ID mismatch: %x!=%llx\n",
>  			variant->id_value, val);
> -		return -ENXIO;
> +		ret = -ENXIO;
> +		goto err_standby;
>  	}
>  
>  	cci_read(starvis2->cci, STARVIS2_REG_MONOCHROME, &val, &ret);
> @@ -1185,7 +1187,7 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
>  	if (ret) {
>  		dev_err(&client->dev,
>  			"I2C transaction failed ret = %d\n", ret);
> -		return ret;
> +		goto err_standby;
>  	}
>  
>  	detected = val & STARVIS2_TYPE;
> @@ -1207,7 +1209,10 @@ static int starvis2_identify_model(struct starvis2 *starvis2)
>  	}
>  	starvis2->variant = starvis2->info->variant;
>  
> -	return 0;
> +err_standby:

As the label is also reached in the non-error path, it shouldn't be
named 'err'. 'done' or 'out' are common options for this kind of cases.

> +	cci_write(starvis2->cci, STARVIS2_REG_MODE_SELECT,
> +		  STARVIS2_MODE_STANDBY, NULL);
> +	return ret;
>  }
>  
>  static const struct v4l2_subdev_video_ops starvis2_video_ops = {

-- 
Regards,

Laurent Pinchart
