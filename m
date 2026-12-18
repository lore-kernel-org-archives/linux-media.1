Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585159;
	b=BzGrFLNLGfB2QvEvXwOPuIxps5U/U9RdhU2a5RvEovSN2XpZOFPNZ5UYKppvR08sWSyZ
	 OAtdswPMgLtjdBrIbuypVHsJ0rPwhj5utCBNJXZ4tEUtGiVLKeWJxzqCGBr9X5U5p8WKB
	 RffeYEs/xYkfJZdvVjcw0eM8AduSy3SzrEd7ijiQocmCMram/14NmSaNS0oKQQgIQry+a
	 s1T71xgtnFO8e+BVzSN8O5DSnZVupUi8TdiMexeI4Dakt7F675XXiwivuiDfwEBl2TRa3
	 tWGOM6SsydOQyM/1XpQGodgBZIZmQj49MwMIGcqFhdJ62PZmhu6IfptT1+NmVOINlFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585159;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=nLKAlHcmMYsGdKoG2QfpRWOJqpG99ninKUB7mIELkk4=;
	b=tUuMKL3N7+ziI30KC5xmeKDRD842cqQpC3qjMp5F1dyOcs1+LxEIZexXa8m5Ecw26quR
	 z52rhhPpcfI+YGJIJj/kWTVwKbtyWN2pY7sfrpgM1iv/FENt/b90z/xLFDF6QNc3XcPUx
	 s/ONQm20lJaMZf0ltpeuhQcoauGItbO3hC1eP14SjccWhC+nPk+YdrEv7hOPt+ltSwlVB
	 E3NgR8MIotT4TVJwTiY5ZvjkoNbmQ92tY2hc5R9pLzDKWqFsUMH8FuVHTmNBAov+fZ2O7
	 E066CWs5TLLuAosGcjFDwu7v8CILKQWhMMgyLwj8rUk8PMmdHVpVyz56AfofOaEcHXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Cj4JaQZ0;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65E4D606A32D;
	Fri, 18 Dec 2026 09:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65E4D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Cj4JaQZ0
Received: from ideasonboard.com (unknown [IPv6:2001:b07:6462:5de2:520d:d7a3:63ca:99e8])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 83C3373E;
	Fri, 18 Dec 2026 10:09:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1797584985;
	bh=D+lAh6WgEsckvJeQAihykV/7vecSWdd1Gz1FoBWvFmo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Cj4JaQZ0q0+iLvV4Ta/BkwQJ2d7TY6ag21wzsSG1FryHyNv2qBzrqMxD2V1KeEDko
	 d1YDo6Lp2tCgrJeIeI0pr6b/HY6N7N95CO5790Huj878m5JqMRANNIo+nSgZ+hDvtK
	 +xgxQ99Kuqj+V6GCbePLKqYPZmtI2eDb76/HtTCs=
Date: Fri, 18 Dec 2026 10:12:33 +0100
From: Jacopo Mondi <jacopo.mondi@ideasonboard.com>
To: Jai Luthra <jai.luthra@ideasonboard.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>, 
	Tomasz Figa <tfiga@chromium.org>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Hans Verkuil <hans@jjverkuil.nl>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>, Kieran Bingham <kieran.bingham@ideasonboard.com>, 
	Dave Stevenson <dave.stevenson@raspberrypi.com>, Naushir Patuck <naush@raspberrypi.com>, 
	Stefan Wahren <wahrenst@gmx.net>, Paul Elder <paul.elder@ideasonboard.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, linux-media@vger.kernel.org, 
	linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v8 4/5] media: platform: broadcom: Add bcm2835-isp driver
Message-ID: <ayTzLt0ffc_y8hNm@zed>
References: <20261218-b4-vchiq-isp-v8-0-0d3c6d1cefc5@ideasonboard.com>
 <20261218-b4-vchiq-isp-v8-4-0d3c6d1cefc5@ideasonboard.com>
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
In-Reply-To: <20261218-b4-vchiq-isp-v8-4-0d3c6d1cefc5@ideasonboard.com>

On Fri, Dec 18, 2026 at 11:56:25AM +0530, Jai Luthra wrote:
> From: Naushir Patuck <naush@raspberrypi.com>
>
> The BCM2835 ISP is a fixed-function hardware block that performs image
> processing on Bayer, RGB, and YUV frames. It produces two processed
> video outputs at different resolutions and can generate statistics for
> Bayer inputs. The hardware is not accessible directly, so this driver
> programs it through the VCHIQ MMAL interface.
>
> As the topology cannot be represented as a simple V4L2 M2M device, we
> register a media device with 5 video nodes: one output (sink), two
> capture (processed frames), one metadata capture (statistics), and one
> metadata output (config parameters).
>
> ISP configuration uses the V4L2 extensible parameters framework through
> the dedicated params node, allowing userspace to batch multiple
> parameter blocks (black level, gamma, CCM, lens shading, etc.) in a
> single buffer that is applied on the next frame boundary.
>
> Signed-off-by: Naushir Patuck <naush@raspberrypi.com>
> Co-developed-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> Signed-off-by: Dave Stevenson <dave.stevenson@raspberrypi.com>
> Co-developed-by: Jai Luthra <jai.luthra@ideasonboard.com>
> Signed-off-by: Jai Luthra <jai.luthra@ideasonboard.com>
> Tested-by: Paul Elder <paul.elder@ideasonboard.com>
> Reviewed-by: Paul Elder <paul.elder@ideasonboard.com>
> Acked-by: Sakari Ailus <sakari.ailus@linux.intel.com>

The handling of the stride and bytesperline is the only thing that's
not clear to me

Specifically what happens around the 24 bits format

> +static inline unsigned int
> +bcm2835_isp_get_bytesperline(int width, const struct bcm2835_isp_fmt *fmt)
> +{
> +	/* GPU aligns 24bpp images to a multiple of 32 pixels (not bytes). */
> +	if (fmt->depth == 24)
> +		return ALIGN(width, 32) * 3;
> +	else
> +		return ALIGN((width * fmt->depth) >> 3, fmt->bytesperline_align);
> +}

> +	port->es.video.width = (q_data->bytesperline << 3) / q_data->fmt->depth;

While the translation from bits to pixels is clear for other formats, it
is not for the 24 bits version.

Only one additional nit below for a redundant {}


> +static void bcm2835_isp_mmal_buffer_cb(struct vchiq_mmal_instance *instance,
> +				       struct vchiq_mmal_port *port, int status,
> +				       struct mmal_buffer *mmal_buf)
> +{
> +	struct bcm2835_isp_node *node = port->cb_ctx;
> +	struct bcm2835_isp_dev *dev = node->dev;
> +	struct bcm2835_isp_buffer *q_buf;
> +	struct vb2_v4l2_buffer *vb2;
> +
> +	q_buf = container_of(mmal_buf, struct bcm2835_isp_buffer, mmal);
> +	vb2 = &q_buf->vb;
> +	v4l2_dbg(2, debug, &dev->v4l2_dev,
> +		 "%s: port:%s, status:%d, buf:%p, dmabuf:%p, length:%lu, flags %u, pts %lld\n",
> +		 __func__, node->name, status, mmal_buf, mmal_buf->dma_buf,
> +		 mmal_buf->length, mmal_buf->mmal_flags, mmal_buf->pts);
> +
> +	if (status) {
> +		/* error in transfer */
> +		if (vb2) {
> +			/* there was a buffer with the error so return it */
> +			vb2_buffer_done(&vb2->vb2_buf, VB2_BUF_STATE_ERROR);
> +		}

No {}

Overall I think the driver is excessively verbose and I think it
shouldn't be upstreamed with support for the conditional debug
parameter but should instead use the dynamic debug facilities and use
dev_dbg helper from the driver core.

I would have preferred to get rid of the NUM_INSTANCES define as it
serves no purpose for upstream and it will have to be removed when
adding support for multi-context.

Nothing that should block accepting the driver as it is though.

Reviewed-by: Jacopo Mondi <jacopo.mondi@ideasonboard.com>

Thanks
  j


