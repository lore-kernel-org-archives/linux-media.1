Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.40.3.216
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003001;
	b=PyKHWy9SmP4h4XU1iYJ5YcezZZYGnj++/IlMnRL32H/o2IXPdb3MoU8uBv1pTh4pHdte
	 4aCkGJVEYd2lcAYed49RUcuVeiLRpDwirr5mXmhyk7r1zJi+V6XY52QiaC6glJtzxVvI7
	 JKBrMQ5rfgBrMVg7VvNqL3ZGiyEt3RZrF9L7FvR417QLjZm9Wjn3TeNPTvNORU+a8kMDg
	 c6xAoQOprQLiOA9pY33/kUV5TPyFMcKbTeylDbJE8vO98foPMfdFhEXYxu15iZmf4tTnG
	 SVfUGG1GayT90BjS5Avnv9HaQQ1DLI2v8L/vMxBjlIT+u6v8Nbe/Jd78ZlWIoscfD/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003001;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Organization:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Virus-Scanned;
	bh=O3ZP1vsmtGBsVHIrKd7MF3o9oMVDXkfNyLdshDTEXfs=;
	b=fp6ZUM/UhwSqdsREam8tpY8m6uxgvM97pQrjuQgCtnA/gwWKAFqBfT0M6N4bTJ+UpO43
	 AOCkywIka+QA3sJXVjs72BOnuRMw8jqKvT8qnchnemPHSrSKTZkON63u/GmSp+r1K/2Db
	 1a8MTRugt4jewoXD4gLODoCc+DNcI0NYWMbOyFFGUYc0kFr7OUyyF7FMIxQB296iEPFp8
	 3+AtDlKgnOLJQNNVjv0hmwTShe5wEwqcgnjbhwwISr1EyHH8wGmw7ed/Vo3TtXD3v8us6
	 EVuWGOqb2dmqPho2UalHFY4/NMWwCECPxYzBbey5yhr+gniy67XdabociATEJehQnag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ew.tq-group.com;
	spf=pass smtp.mailfrom=ew.tq-group.com;
	dkim=pass header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b="XZ2+/fjj";
	arc=none smtp.remote-ip=188.40.3.216
Received: from www537.your-server.de (www537.your-server.de [188.40.3.216])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE132606A334;
	Fri, 11 Dec 2026 15:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE132606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ew.tq-group.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=XZ2+/fjj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=O3ZP1vsmtGBsVHIrKd7MF3o9oMVDXkfNyLdshDTEXfs=; b=XZ2+/fjjZAVBxYvhjGiAZNPTzE
	IjC3vvneGbRnGb0icvOV8Eo2L1CCw9AOCoOU15sfQiGNoWoYoS4HgJsgcU3miPxr6GPUNOwNFVHl6
	afjjlYsRNGPTvtPPVw0SWBqoIZc4PjQcETCIUufOpYzQ0RTwfWZDzXIMBzJWwNdbXJnoyv/KF0GGc
	wUsAoubq3F3UGf5HN6bY5uC6/eXOHmdSiZea7EKvxTecZYV+JvXbHN3R8iqNRl4a529jmvamwuP64
	VAsk4AaaIoDaqRSUR46bmM26SfF9Hkk34d7pDVuMGmTE55Ro9VnSGcxzhUmNKOmaN315E1wJ7HuXW
	d55kaV5g==;
Received: from sslproxy07.your-server.de ([78.47.199.104])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc2Z9-0002lw-0o;
	Fri, 11 Dec 2026 16:29:47 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy07.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc2Z8-00016K-1g;
	Fri, 11 Dec 2026 16:29:46 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Richard Leitner <richard.leitner@linux.dev>
Cc: Richard Leitner <richard.leitner@linux.dev>,
 Gyula Kelemen <gyula.kelemen@advasolutions.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org
Subject:
 Re: [PATCH v2 3/3] media: i2c: vc-mipi: add Vision Components MIPI Module
 Controller
Date: Fri, 11 Dec 2026 16:29:46 +0100
Message-ID: <15035962.uLZWGnKmhe@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261210-vc-mipi-ctrl-v2-3-3c9b6ee2c497@linux.dev>
References:
 <20261210-vc-mipi-ctrl-v2-0-3c9b6ee2c497@linux.dev>
 <20261210-vc-mipi-ctrl-v2-3-3c9b6ee2c497@linux.dev>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)

Hi Richard,

thanks for the patch.

Am Donnerstag, 10. Dezember 2026, 17:15:57 Mitteleurop=C3=A4ische Normalzei=
t schrieb Richard Leitner:
> Add support for the Vision Components MIPI camera module controller.
> This is basically an FPGA sitting on most of the Vision Components MIPI
> camera modules. It provides three main functions for the attached image
> sensor:
>=20
>   - power sequencing and control of the module supply
>   - a fixed clock output used as the sensor input clock
>   - tunneling of I2C traffic between the host and the sensor
>=20
> The driver registers a regulator for the sensor supply, exposes the
> module clock as a clock provider, and creates a I2C adapter so that the
> downstream sensor can be accessed as a normal I2C device. This is
> modeled after the hardware design, where the FPGA is connected to two
> separate I2C busses. One towards the host, one towards the sensor.
>=20
> There are known firmware quirks affecting I2C ROM reading with
> auto-increment, as well as multi-byte reads from the sensor. Both are
> handled in this driver.
>=20
> The initial version of this driver was written by Laurent Pinchart
> <laurent.pinchart@ideasonboard.com>.
>=20
> Signed-off-by: Richard Leitner <richard.leitner@linux.dev>

I'm not sure if this is intended or there is just nothing we can do, but my=
 sensors
pops up on the "original" i2c bus as unused in i2cdetect:
root@tqma8mpxl-mba8mpxl:~# i2cdetect -y 3
     0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
00:                         -- -- -- -- -- -- -- --=20
10: UU -- -- -- -- -- -- -- -- -- 1a -- -- -- -- --=20
20: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --=20
30: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --=20
40: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --=20
50: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --=20
60: -- -- -- -- -- -- -- -- -- -- -- -- -- -- -- --=20
70: -- -- -- -- -- -- -- --

Which itself is okay, because the sensor is
=2D entity 34: imx327 6-001a (1 pad, 1 link, 0 routes)
             type V4L2 subdev subtype Sensor flags 0
             device node name /dev/v4l-subdev3
        pad0: SOURCE
                [stream:0 fmt:SRGGB10_1X10/1920x1080 field:none colorspace:=
raw xfer:none ycbcr:601 quantization:full-range
                 crop.bounds:(0,0)/1945x1097
                 crop:(12,8)/1920x1080]
                -> "csis-32e40000.csi":0 [ENABLED]

on i2c-6. Is there anything we can do? You can't probe on i2c-6:

root@tqma8mpxl-mba8mpxl:~# i2cdetect -y 6
Error: Bus doesn't support detection commands

So this looks like the sensor is unclaimed.

> ---
>  MAINTAINERS                 |   1 +
>  drivers/media/i2c/Kconfig   |  14 ++
>  drivers/media/i2c/Makefile  |   1 +
>  drivers/media/i2c/vc-mipi.c | 444 ++++++++++++++++++++++++++++++++++++++=
++++++
>  4 files changed, 460 insertions(+)
>=20
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 47a3890687744..92defdd117b54 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -29892,6 +29892,7 @@ M:	Richard Leitner <richard.leitner@linux.dev>
>  L:	linux-media@vger.kernel.org
>  S:	Maintained
>  F:	Documentation/devicetree/bindings/media/i2c/vision-components,mipi-mo=
dule-controller.yaml
> +F:	drivers/media/i2c/vc-mipi.c
> =20
>  VISL VIRTUAL STATELESS DECODER DRIVER
>  M:	Daniel Almeida <daniel.almeida@collabora.com>
> diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> index 11c30252540e9..a2798931f387a 100644
> --- a/drivers/media/i2c/Kconfig
> +++ b/drivers/media/i2c/Kconfig
> @@ -891,6 +891,20 @@ config VIDEO_T4KA3
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called t4ka3.
> =20
> +config VIDEO_VC_MIPI
> +	tristate "Vision Components MIPI Module support"
> +	select REGMAP_I2C
> +	depends on OF && I2C && REGULATOR && COMMON_CLK
> +	help
> +	  This is a driver for the camera module controller found in the Vision
> +	  Components MIPI modules.
> +
> +	  The controller manages the power supply, clock and I2C communication
> +	  to the actual camera sensor.
> +
> +	  To compile this driver as a module, choose M here: the
> +	  module will be called vc-mipi.
> +
>  config VIDEO_VD55G1
>  	tristate "ST VD55G1 sensor support"
>  	select V4L2_CCI_I2C
> diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
> index 59e31af457cd3..57fa560c01a97 100644
> --- a/drivers/media/i2c/Makefile
> +++ b/drivers/media/i2c/Makefile
> @@ -171,6 +171,7 @@ obj-$(CONFIG_VIDEO_TW9910) +=3D tw9910.o
>  obj-$(CONFIG_VIDEO_UDA1342) +=3D uda1342.o
>  obj-$(CONFIG_VIDEO_UPD64031A) +=3D upd64031a.o
>  obj-$(CONFIG_VIDEO_UPD64083) +=3D upd64083.o
> +obj-$(CONFIG_VIDEO_VC_MIPI) +=3D vc-mipi.o
>  obj-$(CONFIG_VIDEO_VD55G1) +=3D vd55g1.o
>  obj-$(CONFIG_VIDEO_VD56G3) +=3D vd56g3.o
>  obj-$(CONFIG_VIDEO_VGXY61) +=3D vgxy61.o
> diff --git a/drivers/media/i2c/vc-mipi.c b/drivers/media/i2c/vc-mipi.c
> new file mode 100644
> index 0000000000000..4e4456564abbd
> --- /dev/null
> +++ b/drivers/media/i2c/vc-mipi.c
> @@ -0,0 +1,444 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Vision Components MIPI Module Controller
> + *
> + * Copyright 2021 Laurent Pinchart <laurent.pinchart@ideasonboard.com>

You might want to update the year?

[...]
> +static int vc_mipi_i2c_probe(struct i2c_client *i2c)
> +{
> +	struct device *dev =3D &i2c->dev;
> +	struct vc_mipi_ctrl *ctrl;
> +	int ret;
> +
> +	ctrl =3D devm_kzalloc(&i2c->dev, sizeof(*ctrl), GFP_KERNEL);
> +	if (!ctrl)
> +		return -ENOMEM;
> +
> +	ctrl->dev =3D dev;
> +
> +	i2c_set_clientdata(i2c, ctrl);
> +
> +	ctrl->supply =3D devm_regulator_get(ctrl->dev, "vcc");
> +	if (IS_ERR(ctrl->supply)) {
> +		ret =3D PTR_ERR(ctrl->supply);
> +		return dev_err_probe(dev, ret, "Failed to get vcc supply\n");

You could merge this into a single line, not sure if it's worth though.

> +	}
> +
> +	ctrl->regmap =3D devm_regmap_init_i2c(i2c, &vc_mipi_regmap_config);
> +	if (IS_ERR(ctrl->regmap)) {
> +		ret =3D PTR_ERR(ctrl->regmap);
> +		return dev_err_probe(dev, ret, "Failed to init regmap\n");

Same here.

But it works on TQMa8MPxL/MBa8MPxL with a IMX327.

Thanks and best regards,
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/


