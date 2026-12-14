Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250425;
	b=DXqUqzmoYJQ6s9VETKxG2aiFVvYpx9+KejegUxpot+MyhVwJ/NaMIn4BA7KWaKtfSrfx
	 ueD1Fza51WYoK3mk4flFDM6UkY2R0Kp5/Y0sOgmg/rlDvjbA12LLax5PTHstFabrsdNsO
	 xEWHcUA2T2WIjPEULCM0wPlsWF4N3L8tnAEoAPbBMgUB0y/byfN2Oz97iFxK5U1qT8GbB
	 YMpOPpMbXF/yQ1gQ8TLpU1R+U0qYAQ5v+eIgHNsWE+qpgah0wCr8aSMQALW7u1N0VzP72
	 Wc6JtgaKeDmMp2z3ZE3Yaj7i6XswH+YhebulE2GyURXk+9VunVU+M81B2fdu4F30DmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250425;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=LV8b7TmwRLYpFcicG7C8EaXZv4y2GALIAcZB4EuSkqc=;
	b=y4I1r0KCdxoYv72KFa+N/EiISXuRE0zacQLLyHHomwlkCPTzu7KNRV708Antuc9D+Gdo
	 xdOnZNuEz7+MvA0xECHRySHXdnWlod9H1SSiVbtDzUF4v7BV0Od2yEiJYzFzM0iyGh/mU
	 XS/MqtOtRlNswapY2XY3ddEpemIijrYISDQvyO/pkaS+dvtUAP4oRm5npJ4LG3MoD30Ku
	 6OtAdu+vtr642Cncxf18B9E2ggq1AX7DQrPfBMG/jR63DjQI0dkdzvvnW0WdN63HsLakq
	 N+foLJwKlSvjIlq3FL3YIGk0OThEybhkNwBB0aFJfSU/pmyn/EqG4TH1dNjVZpk+nWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qd3p27zb;
	arc=none smtp.remote-ip=91.218.175.72
Received: from mta0.migadu.com (out-72.mta0.migadu.com [91.218.175.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB076606A32F
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 12:13:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB076606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qd3p27zb
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=sRuXlWLAwqHhIsoNenihrxtZ9h8jwTmxZmTepI0Xi2A=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797250422; v=1; x=1797855222;
 b=Qd3p27zbF2j9vGpkZG9FoFBTPpnTXS5ixvoRFe/Ao/RZotp0CSX2BiqyXouXi1ot/Us5RDrR
 vPb+shd8fNXYDeYWwSxs7dKFk69lsV890xiWW/Frmk2VD6uzAFpKnIIQjYT5Lm3BhpJDZlUkr4u
 DeRV8kvygQGijkIdAm3brE6s=
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2da849a54065c7cb;
	Mon, 14 Dec 2026 12:13:41 +0000
X-Mizu-Trace-ID: 2da849a54065c7cb
X-Migadu-Flow: FLOW_OUT
Date: Mon, 14 Dec 2026 13:13:35 +0100
From: Richard Leitner <richard.leitner@linux.dev>
To: Alexander Stein <alexander.stein@ew.tq-group.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
	Gyula Kelemen <gyula.kelemen@advasolutions.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject: Re: [PATCH v2 3/3] media: i2c: vc-mipi: add Vision Components MIPI
 Module Controller
Message-ID: <ax_cW1RaQ7wi-6xs@bombadil>
References: <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-3-3c9b6ee2c497@linux.dev>
 <15035962.uLZWGnKmhe@steina-w>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <15035962.uLZWGnKmhe@steina-w>

Hi Alexander,

thanks for the test and feedback!

On Fri, Dec 11, 2026 at 04:29:46PM +0100, Alexander Stein wrote:
> Hi Richard,
> 
> thanks for the patch.
> 
> Am Donnerstag, 10. Dezember 2026, 17:15:57 Mitteleuropäische Normalzeit schrieb Richard Leitner:
> > Add support for the Vision Components MIPI camera module controller.
> > This is basically an FPGA sitting on most of the Vision Components MIPI
> > camera modules. It provides three main functions for the attached image
> > sensor:
> > 
> >   - power sequencing and control of the module supply
> >   - a fixed clock output used as the sensor input clock
> >   - tunneling of I2C traffic between the host and the sensor
> > 
> > The driver registers a regulator for the sensor supply, exposes the
> > module clock as a clock provider, and creates a I2C adapter so that the
> > downstream sensor can be accessed as a normal I2C device. This is
> > modeled after the hardware design, where the FPGA is connected to two
> > separate I2C busses. One towards the host, one towards the sensor.
> > 
> > There are known firmware quirks affecting I2C ROM reading with
> > auto-increment, as well as multi-byte reads from the sensor. Both are
> > handled in this driver.
> > 
> > The initial version of this driver was written by Laurent Pinchart
> > <laurent.pinchart@ideasonboard.com>.
> > 
> > Signed-off-by: Richard Leitner <richard.leitner@linux.dev>
> 
> I'm not sure if this is intended or there is just nothing we can do, but my sensors
> pops up on the "original" i2c bus as unused in i2cdetect:
> root@tqma8mpxl-mba8mpxl:~# i2cdetect -y 3
>      0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
> 00:                         -- -- -- -- -- -- -- -- 
> 10: UU -- -- -- -- -- -- -- -- -- 1a -- -- -- -- -- 
> 20: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- 
> 30: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- 
> 40: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- 
> 50: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- 
> 60: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- 
> 70: -- -- -- -- -- -- -- --
> 
> Which itself is okay, because the sensor is
> - entity 34: imx327 6-001a (1 pad, 1 link, 0 routes)
>              type V4L2 subdev subtype Sensor flags 0
>              device node name /dev/v4l-subdev3
>         pad0: SOURCE
>                 [stream:0 fmt:SRGGB10_1X10/1920x1080 field:none colorspace:raw xfer:none ycbcr:601 quantization:full-range
>                  crop.bounds:(0,0)/1945x1097
>                  crop:(12,8)/1920x1080]
>                 -> "csis-32e40000.csi":0 [ENABLED]
> 
> on i2c-6. Is there anything we can do? You can't probe on i2c-6:
> 
> root@tqma8mpxl-mba8mpxl:~# i2cdetect -y 6
> Error: Bus doesn't support detection commands

This seems to be a symptom of the problem sashiko also reported:
"Returning I2C_FUNC_I2C without consulting the parent adapter". I have
already prepared and tested a fix for this, which I will include in v3.

> 
> So this looks like the sensor is unclaimed.

Nice catch. Thanks. I will take a look at it, but I'm pretty confident
we could fix this so the sensors shows up claimed on the parent bus.
Would be great if you could re-test with the v3 series then.

> 
> > ---
> >  MAINTAINERS                 |   1 +
> >  drivers/media/i2c/Kconfig   |  14 ++
> >  drivers/media/i2c/Makefile  |   1 +
> >  drivers/media/i2c/vc-mipi.c | 444 ++++++++++++++++++++++++++++++++++++++++++++
> >  4 files changed, 460 insertions(+)
> > 
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 47a3890687744..92defdd117b54 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -29892,6 +29892,7 @@ M:	Richard Leitner <richard.leitner@linux.dev>
> >  L:	linux-media@vger.kernel.org
> >  S:	Maintained
> >  F:	Documentation/devicetree/bindings/media/i2c/vision-components,mipi-module-controller.yaml
> > +F:	drivers/media/i2c/vc-mipi.c
> >  
> >  VISL VIRTUAL STATELESS DECODER DRIVER
> >  M:	Daniel Almeida <daniel.almeida@collabora.com>
> > diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> > index 11c30252540e9..a2798931f387a 100644
> > --- a/drivers/media/i2c/Kconfig
> > +++ b/drivers/media/i2c/Kconfig
> > @@ -891,6 +891,20 @@ config VIDEO_T4KA3
> >  	  To compile this driver as a module, choose M here: the
> >  	  module will be called t4ka3.
> >  
> > +config VIDEO_VC_MIPI
> > +	tristate "Vision Components MIPI Module support"
> > +	select REGMAP_I2C
> > +	depends on OF && I2C && REGULATOR && COMMON_CLK
> > +	help
> > +	  This is a driver for the camera module controller found in the Vision
> > +	  Components MIPI modules.
> > +
> > +	  The controller manages the power supply, clock and I2C communication
> > +	  to the actual camera sensor.
> > +
> > +	  To compile this driver as a module, choose M here: the
> > +	  module will be called vc-mipi.
> > +
> >  config VIDEO_VD55G1
> >  	tristate "ST VD55G1 sensor support"
> >  	select V4L2_CCI_I2C
> > diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
> > index 59e31af457cd3..57fa560c01a97 100644
> > --- a/drivers/media/i2c/Makefile
> > +++ b/drivers/media/i2c/Makefile
> > @@ -171,6 +171,7 @@ obj-$(CONFIG_VIDEO_TW9910) += tw9910.o
> >  obj-$(CONFIG_VIDEO_UDA1342) += uda1342.o
> >  obj-$(CONFIG_VIDEO_UPD64031A) += upd64031a.o
> >  obj-$(CONFIG_VIDEO_UPD64083) += upd64083.o
> > +obj-$(CONFIG_VIDEO_VC_MIPI) += vc-mipi.o
> >  obj-$(CONFIG_VIDEO_VD55G1) += vd55g1.o
> >  obj-$(CONFIG_VIDEO_VD56G3) += vd56g3.o
> >  obj-$(CONFIG_VIDEO_VGXY61) += vgxy61.o
> > diff --git a/drivers/media/i2c/vc-mipi.c b/drivers/media/i2c/vc-mipi.c
> > new file mode 100644
> > index 0000000000000..4e4456564abbd
> > --- /dev/null
> > +++ b/drivers/media/i2c/vc-mipi.c
> > @@ -0,0 +1,444 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * Vision Components MIPI Module Controller
> > + *
> > + * Copyright 2021 Laurent Pinchart <laurent.pinchart@ideasonboard.com>
> 
> You might want to update the year?

Yes. Will adapt it.

> 
> [...]
> > +static int vc_mipi_i2c_probe(struct i2c_client *i2c)
> > +{
> > +	struct device *dev = &i2c->dev;
> > +	struct vc_mipi_ctrl *ctrl;
> > +	int ret;
> > +
> > +	ctrl = devm_kzalloc(&i2c->dev, sizeof(*ctrl), GFP_KERNEL);
> > +	if (!ctrl)
> > +		return -ENOMEM;
> > +
> > +	ctrl->dev = dev;
> > +
> > +	i2c_set_clientdata(i2c, ctrl);
> > +
> > +	ctrl->supply = devm_regulator_get(ctrl->dev, "vcc");
> > +	if (IS_ERR(ctrl->supply)) {
> > +		ret = PTR_ERR(ctrl->supply);
> > +		return dev_err_probe(dev, ret, "Failed to get vcc supply\n");
> 
> You could merge this into a single line, not sure if it's worth though.

True. Will do. Thanks.

> 
> > +	}
> > +
> > +	ctrl->regmap = devm_regmap_init_i2c(i2c, &vc_mipi_regmap_config);
> > +	if (IS_ERR(ctrl->regmap)) {
> > +		ret = PTR_ERR(ctrl->regmap);
> > +		return dev_err_probe(dev, ret, "Failed to init regmap\n");
> 
> Same here.

True. Will do. Thanks.

> 
> But it works on TQMa8MPxL/MBa8MPxL with a IMX327.

Thanks again for your test and feeback! Highly appreciated!

regards;rl

> 
> Thanks and best regards,
> Alexander
