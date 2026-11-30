Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796006655;
	b=Jv67ZSZAxk1mpydtHnEgOJxdVOIQXQ9B+6bzB5x8QZ2df9s1t07DyqxJVMw7vTqvQkbn
	 1xawqN3XFE+3qCXtmSFs+q8S69QgpaLC8/FSTEDclm+/FWl4q2G3GLUyL8fq/QnKPRH62
	 IjJEZasSU/pFRsOt1dVKYDmAwAJgiweunJoBZzxi0jIKzXI7shRxO6+Y2w5GhYmF3FtHQ
	 UZMq6tGBUe3SSZTXjv3/XYXx3p0VgeO4nl4YTvM8tW4T19vrQ9QDVBbVZSVTPerg7ilQ1
	 yjAbdQ6RHyVp8tDJ/ZwmcxAD7LEf6oor/QLT7X1rxR0lKdvD1Dfxr9R2RPOglF4XaFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796006655;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9A+4xJP05rD0I+YhGVxO5QhCVJ8ysctC3azAV5HkWSI=;
	b=nk/jf67pErPyYtdaMYbwCfO2IhINHz5ppXithvp/8bpc8ElUeGEBbdXoSuiaM+X4xxMD
	 ELytHiDr80xz4ABpjbMaSW+MsA8YW7GbXsexUddA4SuMhZcSKrbsPUoJMGAO+mVqcApDv
	 /ZVr5mefzZYR4ijMTBPW80x4E1oWMZ1Xkcqo9346ba6QmVYaN34HpUQ1qs2oH47bazUhC
	 vZ4kRbHWqOFWLFhG68v6rIXP99TZDT3Jh2ewCXsN0eDvSNp0IHfRXSXj4Szi8/QL3QDPV
	 uLBBKI6dn9Owd1AddFTGT8DoRgDy0wpyMNRz2NGhLwc8tutpVJG1XBl7WUSyKc2JvLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=k92xDClv;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41317606A31C;
	Mon, 30 Nov 2026 02:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41317606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=k92xDClv
Received: from killaraus.ideasonboard.com (sp49-96-232-4.msc.dcmisp.ne.jp [49.96.232.4])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 3C60573E;
	Mon, 30 Nov 2026 03:41:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796006496;
	bh=VEY2mxca5UGTWSchuYsDf3MoIeItO80SB7fg4DEtrjo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=k92xDClvMjUAgxDPN7kVYnHUrxJfRdxL8gzrt29ggZjHv0FM3t+ouQd5wDsRLyjRU
	 7029hQkGpXOdXc9xv1sMxnhwFhZArrdqrh2LHGK7D7X1ZXIoWvzYc2SDXuZeVzC4So
	 VBr+Nif8yzzZxscanazQogzs/a7+9nR4wMEfFpik=
Date: Mon, 30 Nov 2026 11:44:07 +0900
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
Subject: Re: [PATCH v7 02/18] media: sony-starvis2: Reorder link frequencies
 to remove lookup
Message-ID: <20261130024407.GC4286@killaraus.ideasonboard.com>
References: <20261029-media-starvis2-v7-0-b33a1332fdfc@raspberrypi.com>
 <20261029-media-starvis2-v7-2-b33a1332fdfc@raspberrypi.com>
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
In-Reply-To: <20261029-media-starvis2-v7-2-b33a1332fdfc@raspberrypi.com>

On Thu, Oct 29, 2026 at 02:18:23PM +0000, Dave Stevenson wrote:
> link_freqs_reg_value is table that just reverses the order of the
> link frequency enum.
> 
> Reverse the order of the link frequencies so that the table is
> redundant, and remove it.
> 
> Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> ---
>  drivers/media/i2c/sony-starvis2.c | 31 ++++++++++---------------------
>  1 file changed, 10 insertions(+), 21 deletions(-)
> 
> diff --git a/drivers/media/i2c/sony-starvis2.c b/drivers/media/i2c/sony-starvis2.c
> index e62cde583324..134fececac5c 100644
> --- a/drivers/media/i2c/sony-starvis2.c
> +++ b/drivers/media/i2c/sony-starvis2.c
> @@ -187,25 +187,14 @@ enum starvis2_lanemode {
>  
>  /* Link frequency setup (DDR: lane rate = 2 x link freq) */
>  enum {
> -	STARVIS2_LINK_FREQ_297MHZ,
> -	STARVIS2_LINK_FREQ_360MHZ,
> -	STARVIS2_LINK_FREQ_445MHZ,
> -	STARVIS2_LINK_FREQ_594MHZ,
> -	STARVIS2_LINK_FREQ_720MHZ,
> -	STARVIS2_LINK_FREQ_891MHZ,
> -	STARVIS2_LINK_FREQ_1039MHZ,
> -	STARVIS2_LINK_FREQ_1188MHZ,
> -};
> -
> -static const u8 link_freqs_reg_value[] = {
> -	[STARVIS2_LINK_FREQ_297MHZ]  = 0x07,
> -	[STARVIS2_LINK_FREQ_360MHZ]  = 0x06,
> -	[STARVIS2_LINK_FREQ_445MHZ]  = 0x05,
> -	[STARVIS2_LINK_FREQ_594MHZ]  = 0x04,
> -	[STARVIS2_LINK_FREQ_720MHZ]  = 0x03,
> -	[STARVIS2_LINK_FREQ_891MHZ]  = 0x02,
> -	[STARVIS2_LINK_FREQ_1039MHZ] = 0x01,
> -	[STARVIS2_LINK_FREQ_1188MHZ] = 0x00,
> +	STARVIS2_LINK_FREQ_1188MHZ = 0x00,
> +	STARVIS2_LINK_FREQ_1039MHZ = 0x01,
> +	STARVIS2_LINK_FREQ_891MHZ = 0x02,
> +	STARVIS2_LINK_FREQ_720MHZ = 0x03,
> +	STARVIS2_LINK_FREQ_594MHZ = 0x04,
> +	STARVIS2_LINK_FREQ_445MHZ = 0x05,
> +	STARVIS2_LINK_FREQ_360MHZ = 0x06,
> +	STARVIS2_LINK_FREQ_297MHZ = 0x07,
>  };
>  
>  static const u64 link_freqs[] = {
> @@ -914,7 +903,7 @@ static int starvis2_write_common(struct starvis2 *starvis2)
>  	cci_write(starvis2->cci, STARVIS2_REG_INCK_SEL, starvis2->inck_sel_val,
>  		  &ret);
>  	cci_write(starvis2->cci, STARVIS2_REG_DATARATE_SEL,
> -		  link_freqs_reg_value[__ffs(starvis2->link_freq_bitmap)],
> +		  __fls(starvis2->link_freq_bitmap),
>  		  &ret);
>  	cci_write(starvis2->cci, STARVIS2_REG_LANEMODE, starvis2->lane_mode,
>  		  &ret);
> @@ -1177,7 +1166,7 @@ static int starvis2_init_controls(struct starvis2 *starvis2)
>  {
>  	struct v4l2_ctrl_handler *ctrl_hdlr;
>  	const u32 hmax_4lane =
> -			min_hmax_4lane[__ffs(starvis2->link_freq_bitmap)];
> +			min_hmax_4lane[__fls(starvis2->link_freq_bitmap)];
>  	const u32 lane_scale =
>  			starvis2->lane_mode == STARVIS2_LANEMODE_2L ? 2 : 1;
>  	struct i2c_client *client = v4l2_get_subdevdata(&starvis2->sd);

As far as I understand, the driver hardcodes usage of the lowest link
frequency. The LINK_FREQ control is initialized with

        link_freq = v4l2_ctrl_new_int_menu(ctrl_hdlr, &starvis2_ctrl_ops,
                                           V4L2_CID_LINK_FREQ,
                                           ARRAY_SIZE(link_freqs) - 1,
                                           __ffs(starvis2->link_freq_bitmap),
                                           link_freqs);

which I think should also be updated, otherwise the control will report
the highest frequency.

A side effect of this patch is that it reverses the order of link
frequencies exposed to userspace in the LINK_FREQ control, from highest
to lowest. The order isn't defined in the V4L2 specification, but I
wonder if it could cause breakages in userspace.

-- 
Regards,

Laurent Pinchart
