Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798298748;
	b=XOLkpim+JELAI2tWO7/6hpUNn9UCTdrk4Etl1RoSa7cRb9el3dbxw45XPJVg33KtboMI
	 Pmqb2PlNyKeQISjW2ssM8j3n0TMVHkdTjOmw2cm7LD7CFIoMrK48r0dp1IOF2RZ7XZoOF
	 kgEK8mK+RuOpjMR4chu7AQPLXrEI10TjLav2Dj6/EdBovdgFcLoxtenIjEoUWiPr0kXc9
	 raHozGuj/2dmcslhKLzNMoa7qf0y/G1ulKjHHlk7Q4KDPIisRrTFpRz7abhEdjoVVG18c
	 LXxLmUeAYKoacoTFmU+W9B2Te3T4lBh6AIcn+ZSvuWnArTqnmslHBvcLmqrt25SkwmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298748;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:From:Mime-Version:Feedback-Id:X-Pm-Message-Id:
	 X-Pm-Byoe:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=i0n2Mw5YVED1pKYWRPIbucjGfZig09HP5qYcaDCuzlA=;
	b=4+FLabq0vZiAN8yg6ZsOz/ha4g7+yfpFQLEZ2wLyFrkaEqrsINrJaaGC2yBXy0PlMbqa
	 NpuVXh8Ga7FiGFPgh4VPu+7FPiIeVNA7C14eJdUrvdCaERoBqLWfKq26fZudvK2939XuS
	 pjT2ukKxsaJXexu+LfZhKEF3YcSdtTpXInCTNLAY2T8cfZVUXfrjHe9loN3kWdsE9M+0Z
	 RevRVPUT1wRhm3ZBJ6hI1hBRBZFGZ/ehojt6SBKWSR5tJOLiQHK73Bz2oDskgQw6F9J1h
	 /Dpw0JkSY09fmywpZGyWDBiQwNhrVxBwAITDWQUpGdSthUtzp3zYq2q3eLxtT7CYYxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nst88k4+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01BAF606A31F
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 15:25:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01BAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nst88k4+
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3c4c09c0cf6so14531911fa.3
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 07:25:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798298746; cv=none;
        d=google.com; s=arc-20260327;
        b=Z/mSavnO0ioGWgDXaDJn/bWAyarYRBbvwccP/xw+tLjfcvs26rFAFsE2rygkJi9dZT
         jwzu4jrItwdxlH8IznI1mnysRwOwIt4PsteMPSE7Fw+WxtTJJkayKSKAqOi80iL3yBkJ
         1U+2ZBEnJmCzF1rlErkr0LGuvOvgeyMXT0J2q5cJefEd5QAJ5VN5Ec9cK5L16TZCAW7E
         niF4Klnhogrj5De538wJWMAyccPYMsSyb340UO9dlXE1jMECxUburDKgcl5h8lA8fOOY
         tGJ3vjvireaQbWUDmyL4iEh+s68V04As/G59dEukS12K2Qh8zbxzKsQzwsjUnWSO3Tzf
         d0wQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:feedback-id:mime-version:from
         :references:in-reply-to:dkim-signature;
        bh=i0n2Mw5YVED1pKYWRPIbucjGfZig09HP5qYcaDCuzlA=;
        fh=LjN4yP1IZpDTcGPjZpov76f5FQdSP9edEb6WfA1blms=;
        b=Is0KSvYLk212DrtbLW71GdS6yvsYIM+FigxjDxwho0y07Zu+yuADQ2z60Vc+DVLIEM
         L6j2Le0ENyHgJ2lvLdqs8VjbMs8ZT0U7INh4q/LSBQpPhfCZDH/23QL6LLOxBqPn7F/e
         MEiIREVh04SJQwf7UMSCTRhfu9xQnSTs2TMY2H9WV0/g+AYExYOtlCT9yiSbxQDupikF
         3PNmeu8uWeeSWMvGpk7HXsGWnyJymM18C0xS4Is7xZWYGPqlFwNtBN3RM6CsJHc7945P
         rjKFectismmXffY3oiitt9Ju5S8pXxo/si+xuUMuP7M2ncGpN7oIrsnNOWKFYUcMU/rZ
         //sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298746; x=1798903546; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:feedback-id:mime-version
         :from:references:in-reply-to:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i0n2Mw5YVED1pKYWRPIbucjGfZig09HP5qYcaDCuzlA=;
        b=nst88k4+hHhZ+CUsnPEKqdPYIvbVyn7btjovDtGKDLzqRk5A0WrwiPWBJuNPzSLGL1
         xiG9B/8Fv2aV7P0rDOlNmAvikqzEZHnpOZmuoTmo81DP2nEJbvukrVEZtb9IqLtShAXO
         YVENSi7yT7fvftQZ/v3mGHzUrc5g5PNzh2/p/ifH/VSAHTvtFEDxkQVuB7xqhHx89Vy0
         xTxI5rbAg+V1+sk3MFTaVRcmqTfV6nxyEGRjuQIbnWrmQGWKXsParTDA+qoOk2BwUVNm
         mXcwoE6jeLGOwdAUsVpLmkec/fGCPtRpFRskrdk89FHP+gnyBBVhrPaXdlZShzD3raWk
         HH/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298746; x=1798903546;
        h=content-type:cc:to:subject:message-id:date:feedback-id:mime-version
         :from:references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i0n2Mw5YVED1pKYWRPIbucjGfZig09HP5qYcaDCuzlA=;
        b=vZp4S6bvQAeo83PpZ4VSuPAU0AXTgqVDmlPvsKjJlEG1Mupb/GTmQyblJZ2euAqF62
         fZNkc2hZvhagnR8M5JNyMWHdaYdR7NMHRFvTwKFEGZJrZQlf9x7H6Kq0+BISeElzVB5m
         O/AqRfPRydNKttgySDhhLmFsrt7PaT2YT06mIGZc9Rwz/p74nRjEFMZg+6YquelHhH/v
         PWatpNrQSlH2rDFlEmntYmMCjCsQBN316+1joqzuXbNWO+r3VGzVWmY5U0yDrzW36zaj
         vZdfdiNEOQqgcsBhOQLqvwEpNskALci2jZZSWLaqHKXAuHVDR5xS5tBdS24A/+S07MFM
         0Z7w==
X-Forwarded-Encrypted: i=1; AL+hErEQ1ebW+6cU2JuiNInPSRvQIobC9948EA28JqGtzBdU4rzaMSb+imexUEqvoizqZEemWp3tb/9u879n/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uGH8/8NElazJ16/rygI+ONQ6hqvyIu0SJftcfqT547HNP9UjcFE
	pF/4TuRMH4zm5d49c5DCzH+z95TQ9yLcsr6UZkHkXViAtdqwbhdvv2S7SJdbPUOVIxBgG6234JE
	UziqIlpS4wGWh/xkXoZugYMoZaBAgyk0=
X-Gm-Gg: AZFdTZeL8t+RrzLD3VRkeZhwOIDDg4EeP8e/5fybTDBSzBnYZJSe9tyTUc/a7uaPIcE
	slcv9CQfpaYKqAXWmDbvQ3R7b6C5SakrDi5XxVfdWbkvP+uWlme5+9CPpvmMlowZeRCRo2rgrJu
	JNb7y1IUlKmZtwqAU//7L6J0GaT9AvpIrtcvC5Eg5bBEV386TL8cLrZIJpXLJcS3yC+FeBJ6d+t
	tEmfDc05CPZAhvnoN9kKUClz8His4FORDe4qCb7qQ9nOhBmxFc4BMIF3E/NfjPJZP+XpseKN3TS
	D+JgjvhgeS4mJOsBDVnc9TUOe1hJXykrMn40h9Ud2gDt3iTNnwKbBycXZjbfLn4cIwyXqq6rdoS
	fdEdFbph070cAWzOVJd3BTRtDX/WovAgp+NL6VIu+hdcBq1ygk9y1/Oeb2w==
X-Received: by 2002:a05:6512:3e28:b0:5c3:a223:7c14 with SMTP id
 2adb3069b0e04-5c5a3cfee33mr2986176e87.37.1798298745468; Sat, 26 Dec 2026
 07:25:45 -0800 (PST)
Received: from 923746734024 named unknown by gmailapi.google.com with
 HTTPREST; Sat, 26 Dec 2026 10:25:44 -0500
In-Reply-To: <1ae751e2-32ea-49b1-ab23-d992a4b410ce@kernel.org>
References: <20261224071222.29042-1-fabianlippold1184@gmail.com> <1ae751e2-32ea-49b1-ab23-d992a4b410ce@kernel.org>
From: Fabian <fabianlippold1184@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Feedback-Id: 230895963:user:proton
X-Pm-Message-Id: 10bd2cf354e9a5662c3d0506feada96f487c25d1
X-Pm-Byoe: aOitUEYhWThZG0b4F_JmpvnzmTEVHvqg1IjHyo_ueqh-JNq0c_oDavhNzNqo3jJUEsZev4eZ80EMj6IryxxTQA==
Date: Sat, 26 Dec 2026 10:25:44 -0500
X-Gm-Features: Aa3M54orPHQn50S_7qveCMVuuqiueTqOcnXZQkfToMoDnp5TLSJVuCsaRXteEm8
Message-ID: <CAKrjPiVZxehQy3e4dAec9QkNMBpGyr0DnrNXgdv7skUwVmErrg@mail.gmail.com>
Subject: Re: [PATCH] media: i2c: Add OmniVision OV08A10 camera sensor driver
To: Hans de Goede <hansg@kernel.org>
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Jason Chen <jason.z.chen@intel.com>, 
	Shawn Tu <shawnx.tu@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi Hans,

thanks for the quick look and for the pointer. That makes sense to me;
I'll convert the driver on top of your v4l2-ml-sensor series and send
a v2. I'll report back in your thread if I run into anything the
helpers don't cover.

Regards,
Fabian



On Saturday, December 26th, 2026 at 2:51 PM, Hans de Goede
<hansg@kernel.org> wrote:

> Hi Fabian,
>
> On 24-Dec-26 08:12, Fabian Lippold wrote:
> > Add a driver for the OmniVision OV08A10 8 megapixel camera sensor, found
> > behind an Intel IPU6 in the HP Dragonfly Folio 13.5 inch G3 2-in-1. The
> > sensor is enumerated through ACPI as OVTI08A1, which the IPU bridge
> > already knows about.
> >
> > A single mode is supported: 3264x2448 RAW10 at 30 fps over four CSI-2
> > lanes.
> >
> > The driver is based on the out-of-tree driver from Intel's ipu6-drivers
> > repository. Compared to that version:
> >
> > - Use the CCI register helpers, the subdev active state and the
> >   enable_streams()/disable_streams() operations.
> > - Correct the line length. The original derived it from a 120 MHz sensor
> >   clock, which gave a negative horizontal blanking. Measured frame
> >   intervals match 160 MHz.
> > - Handle exposure and frame length in rows. The sensor registers count
> >   half rows.
> > - Propagate clock, regulator and reset GPIO errors.
> > - Drop the mode register list, which repeated values already written by
> >   the global list.
> >
> > The sensor register settings and the overall structure come from Intel's
> > driver. This patch was prepared with an AI coding assistant, Claude Code
> > (models Claude Opus 5.6 and Claude Fable 5.2): it did the rework listed
> > above and the timing analysis, and ran the tests on my laptop under my
> > direction. I have reviewed the result and take responsibility for it.
> >
> > Tested on an HP Dragonfly Folio G3: raw capture, capture through
> > libcamera, system suspend and resume, and v4l2-compliance.
> >
> > Note for testers of this laptop: register reads occasionally hang the
> > I2C bus there. This is unrelated to the sensor driver. The firmware does
> > not provide timing parameters for this I2C controller, so i2c-designware
> > uses an SDA hold time of 6 clock ticks (45 ns); with 12 ticks or more
> > (the firmware's own, unexposed value is 30) reads are reliable. This is
> > a separate issue and will be reported to the linux-i2c list.
> >
> > Signed-off-by: Fabian Lippold <fabianlippold1184@gmail.com>
>
> Thank you for your work on this.
>
> Recently we have been seeing a lot of new sensor driver submissions
> from the community (which is good) but there is a lot of boiler-plate
> code copied from one driver to the next. Sometimes including known, never
> fixed bugs.
>
> The amount of boiler-plate code in this driver is not that bad and from
> a quick glance it seems to mostly adopt all newest practice and not use
> some deprecated APIs as we often see with new sensor drivers.
>
> But still IMHO it would be good if you can rebase this on to of
> the new (very fresh, just posted hours ago) v4l2 mode-list based sensor
> driver helpers (a single mode also counts as a mode-list):
>
> https://lore.kernel.org/linux-media/20261226114140.45586-1-johannes.goede@oss.qualcomm.com/
>
> Note this is just v1 and still under review, but I'm hopefully that
> Sakari will like the concept and that we can get this reviewed and
> merged soon which should help us with merging new drivers like this
> because:
>
> a) There is a long-standing rework of some of the camera sensor APIs, to
> something called the "Common Raw Sensor model" and I know that Sakari is
> a bit hesitant to merge new sensor drivers since these than later need to be
> re-worked to support this new model. Using the new v4l2-ml-sensor framework
> means we only need to do this rework there once and then all drivers using
> this will automatically support the new sensor model:
>
> https://lore.kernel.org/linux-media/20261207124606.304453-1-sakari.ailus@linux.intel.com/
>
> b) This will make reviewing new drivers like yours a lot easier, a lot of
> the problems are often in the boiler-plate code (*). Using the framework
> allows easier review and focussing on actual sensor specific problems like
> if the exposure / gain controls have the correct range and granularity.
>
> So despite the merging of the v4l2-ml-sensor helpers not being a done
> deal yet, I hope you can give converting your driver on top a try.
>
> Converting your driver may also provide valuable feedback for shortcomings
> in the v4l2-ml-sensor helpers/framework.
>
> Regards,
>
> Hans
>
>
> *) Note I did not do a detailed review of the boiler-plate code in your
> driver and I'm not claiming there are actually any issues there.
>
>
>
> > ---
> >
> > Jason, Shawn: this is based on your driver in intel/ipu6-drivers. I kept
> > your authorship and Intel's copyright. I listed myself in MAINTAINERS
> > because I have the hardware and can test, but I would be glad to hand
> > that over to, or share it with, someone at Intel.
> >
> > I do not have a datasheet. The timing values that differ from the
> > out-of-tree driver come from measured frame intervals, as described in
> > the commit message. Corrections from anyone who has the documentation
> > are very welcome.
> >
> > Testing was done on 7.3.10, where .set_fmt() and .get_selection() do not
> > have the client info argument yet, so the tested build has that argument
> > removed and is otherwise identical. This version is compile-tested on
> > media next (W=1, sparse, smatch, checkpatch --strict: all clean).
> >
> > v4l2-compliance 1.32.0 -u on the sensor subdev: 46 tests, 46 passed, no
> > warnings.
> >
> >  MAINTAINERS                 |   7 +
> >  drivers/media/i2c/Kconfig   |  11 +
> >  drivers/media/i2c/Makefile  |   1 +
> >  drivers/media/i2c/ov08a10.c | 910 ++++++++++++++++++++++++++++++++++++
> >  4 files changed, 929 insertions(+)
> >  create mode 100644 drivers/media/i2c/ov08a10.c
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index ba4249428..207a845d9 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -20673,6 +20673,13 @@ L:	linux-media@vger.kernel.org
> >  S:	Maintained
> >  F:	drivers/media/i2c/ov05c10.c
> >
> > +OMNIVISION OV08A10 SENSOR DRIVER
> > +M:	Fabian Lippold <fabianlippold1184@gmail.com>
> > +L:	linux-media@vger.kernel.org
> > +S:	Maintained
> > +T:	git git://linuxtv.org/media.git
> > +F:	drivers/media/i2c/ov08a10.c
> > +
> >  OMNIVISION OV08D10 SENSOR DRIVER
> >  M:	Jimmy Su <jimmy.su@intel.com>
> >  R:	Matthias Fend <matthias.fend@emfend.at>
> > diff --git a/drivers/media/i2c/Kconfig b/drivers/media/i2c/Kconfig
> > index 25fca08fc..2ddcf0072 100644
> > --- a/drivers/media/i2c/Kconfig
> > +++ b/drivers/media/i2c/Kconfig
> > @@ -520,6 +520,17 @@ config VIDEO_OV05C10
> >  	  To compile this driver as a module, choose M here: the
> >  	  module will be called ov05c10.
> >
> > +config VIDEO_OV08A10
> > +	tristate "OmniVision OV08A10 sensor support"
> > +	depends on ACPI || COMPILE_TEST
> > +	select V4L2_CCI_I2C
> > +	help
> > +	  This is a Video4Linux2 sensor driver for the OmniVision
> > +	  OV08A10 camera sensor.
> > +
> > +	  To compile this driver as a module, choose M here: the
> > +	  module will be called ov08a10.
> > +
> >  config VIDEO_OV08D10
> >          tristate "OmniVision OV08D10 sensor support"
> >          help
> > diff --git a/drivers/media/i2c/Makefile b/drivers/media/i2c/Makefile
> > index 338b67feb..4be112ffb 100644
> > --- a/drivers/media/i2c/Makefile
> > +++ b/drivers/media/i2c/Makefile
> > @@ -98,6 +98,7 @@ obj-$(CONFIG_VIDEO_OV02A10) += ov02a10.o
> >  obj-$(CONFIG_VIDEO_OV02C10) += ov02c10.o
> >  obj-$(CONFIG_VIDEO_OV02E10) += ov02e10.o
> >  obj-$(CONFIG_VIDEO_OV05C10) += ov05c10.o
> > +obj-$(CONFIG_VIDEO_OV08A10) += ov08a10.o
> >  obj-$(CONFIG_VIDEO_OV08D10) += ov08d10.o
> >  obj-$(CONFIG_VIDEO_OV08X40) += ov08x40.o
> >  obj-$(CONFIG_VIDEO_OV13858) += ov13858.o
> > diff --git a/drivers/media/i2c/ov08a10.c b/drivers/media/i2c/ov08a10.c
> > new file mode 100644
> > index 000000000..f3e3f3421
> > --- /dev/null
> > +++ b/drivers/media/i2c/ov08a10.c
> > @@ -0,0 +1,910 @@
> > +// SPDX-License-Identifier: GPL-2.0
> > +/*
> > + * OmniVision OV08A10 camera sensor driver
> > + *
> > + * Copyright (c) 2022-2023 Intel Corporation.
> > + */
> > +
> > +#include <linux/clk.h>
> > +#include <linux/delay.h>
> > +#include <linux/gpio/consumer.h>
> > +#include <linux/i2c.h>
> > +#include <linux/mod_devicetable.h>
> > +#include <linux/module.h>
> > +#include <linux/pm_runtime.h>
> > +#include <linux/regmap.h>
> > +#include <linux/regulator/consumer.h>
> > +#include <media/v4l2-cci.h>
> > +#include <media/v4l2-ctrls.h>
> > +#include <media/v4l2-device.h>
> > +#include <media/v4l2-fwnode.h>
> > +
> > +#define OV08A10_MCLK			19200000
> > +#define OV08A10_DATA_LANES		4
> > +#define OV08A10_LINK_FREQ_500MHZ	500000000ULL
> > +/* link frequency * 2 (DDR) * 4 lanes / 10 bits per pixel */
> > +#define OV08A10_PIXEL_RATE		400000000ULL
> > +
> > +#define OV08A10_REG_MODE_SELECT		CCI_REG8(0x0100)
> > +#define OV08A10_MODE_STANDBY		0x00
> > +#define OV08A10_MODE_STREAMING		0x01
> > +
> > +#define OV08A10_REG_CHIP_ID		CCI_REG24(0x300a)
> > +#define OV08A10_CHIP_ID			0x560841
> > +
> > +/*
> > + * The sensor counts exposure and frame length in units of half a row, while
> > + * the V4L2 controls use full rows.
> > + */
> > +#define OV08A10_UNITS_PER_ROW		2
> > +
> > +#define OV08A10_REG_EXPOSURE		CCI_REG16(0x3501)
> > +#define OV08A10_EXPOSURE_MIN		4
> > +#define OV08A10_EXPOSURE_MARGIN		14
> > +#define OV08A10_EXPOSURE_STEP		1
> > +
> > +#define OV08A10_REG_ANALOG_GAIN		CCI_REG16(0x3508)
> > +#define OV08A10_ANALOG_GAIN_SHIFT	1
> > +#define OV08A10_ANALOG_GAIN_MIN		128	/* 1x */
> > +#define OV08A10_ANALOG_GAIN_MAX		2047
> > +#define OV08A10_ANALOG_GAIN_STEP	1
> > +
> > +#define OV08A10_REG_DIGITAL_GAIN	CCI_REG24(0x350a)
> > +#define OV08A10_DIGITAL_GAIN_SHIFT	6
> > +#define OV08A10_DIGITAL_GAIN_MIN	1024	/* 1x */
> > +#define OV08A10_DIGITAL_GAIN_MAX	16383
> > +#define OV08A10_DIGITAL_GAIN_STEP	1
> > +
> > +#define OV08A10_REG_VTS			CCI_REG16(0x380e)
> > +
> > +#define OV08A10_REG_TEST_PATTERN	CCI_REG8(0x5081)
> > +#define OV08A10_TEST_PATTERN_ENABLE	BIT(0)
> > +#define OV08A10_TEST_PATTERN_BAR_SHIFT	4
> > +
> > +/*
> > + * Pixel array size and position of the output window in it, derived from the
> > + * readout window and offset registers (0x3800 - 0x3813).
> > + */
> > +#define OV08A10_NATIVE_WIDTH		3296
> > +#define OV08A10_NATIVE_HEIGHT		2480
> > +#define OV08A10_CROP_LEFT		17
> > +#define OV08A10_CROP_TOP		17
> > +
> > +/* The only supported mode: 3264x2448, 30 fps */
> > +#define OV08A10_WIDTH			3264
> > +#define OV08A10_HEIGHT			2448
> > +#define OV08A10_MBUS_CODE		MEDIA_BUS_FMT_SGRBG10_1X10
> > +/* Row time in pixels at OV08A10_PIXEL_RATE */
> > +#define OV08A10_PIXELS_PER_LINE		4510
> > +/* Frame length in rows */
> > +#define OV08A10_VTS_DEF			2957
> > +#define OV08A10_VTS_MIN			OV08A10_VTS_DEF
> > +#define OV08A10_VTS_MAX			(0x7fff / OV08A10_UNITS_PER_ROW)
> > +
> > +static const char * const ov08a10_supply_names[] = {
> > +	"dovdd",	/* Digital I/O power */
> > +	"avdd",		/* Analog power */
> > +	"dvdd",		/* Digital core power */
> > +};
> > +
> > +static const s64 ov08a10_link_freq_menu[] = {
> > +	OV08A10_LINK_FREQ_500MHZ,
> > +};
> > +
> > +static const char * const ov08a10_test_pattern_menu[] = {
> > +	"Disabled",
> > +	"Standard Color Bar",
> > +	"Top-Bottom Darker Color Bar",
> > +	"Right-Left Darker Color Bar",
> > +	"Bottom-Top Darker Color Bar",
> > +};
> > +
> > +/* 3264x2448, 4 lanes, RAW10, 19.2 MHz external clock */
> > +static const struct cci_reg_sequence ov08a10_3264x2448_regs[] = {
> > +	{ CCI_REG8(0x0102), 0x01 },
> > +	{ CCI_REG8(0x0304), 0x01 },
> > +	{ CCI_REG8(0x0305), 0xe0 },
> > +	{ CCI_REG8(0x0306), 0x01 },
> > +	{ CCI_REG8(0x0307), 0x00 },
> > +	{ CCI_REG8(0x0323), 0x04 },
> > +	{ CCI_REG8(0x0324), 0x01 },
> > +	{ CCI_REG8(0x0325), 0x90 },
> > +	{ CCI_REG8(0x4837), 0x15 },
> > +	{ CCI_REG8(0x3009), 0x06 },
> > +	{ CCI_REG8(0x3012), 0x41 },
> > +	{ CCI_REG8(0x301e), 0x98 },
> > +	{ CCI_REG8(0x3026), 0x10 },
> > +	{ CCI_REG8(0x3027), 0x08 },
> > +	{ CCI_REG8(0x3106), 0x00 },
> > +	{ CCI_REG8(0x3216), 0x01 },
> > +	{ CCI_REG8(0x3217), 0x00 },
> > +	{ CCI_REG8(0x3218), 0x00 },
> > +	{ CCI_REG8(0x3219), 0x55 },
> > +	{ CCI_REG8(0x3400), 0x00 },
> > +	{ CCI_REG8(0x3408), 0x02 },
> > +	{ CCI_REG8(0x340c), 0x20 },
> > +	{ CCI_REG8(0x340d), 0x00 },
> > +	{ CCI_REG8(0x3410), 0x00 },
> > +	{ CCI_REG8(0x3412), 0x00 },
> > +	{ CCI_REG8(0x3413), 0x00 },
> > +	{ CCI_REG8(0x3414), 0x00 },
> > +	{ CCI_REG8(0x3415), 0x00 },
> > +	{ CCI_REG8(0x3501), 0x16 },
> > +	{ CCI_REG8(0x3502), 0xfa },
> > +	{ CCI_REG8(0x3504), 0x08 },
> > +	{ CCI_REG8(0x3508), 0x04 },
> > +	{ CCI_REG8(0x3509), 0x00 },
> > +	{ CCI_REG8(0x353c), 0x04 },
> > +	{ CCI_REG8(0x353d), 0x00 },
> > +	{ CCI_REG8(0x3600), 0x20 },
> > +	{ CCI_REG8(0x3608), 0x87 },
> > +	{ CCI_REG8(0x3609), 0xe0 },
> > +	{ CCI_REG8(0x360a), 0x66 },
> > +	{ CCI_REG8(0x360c), 0x20 },
> > +	{ CCI_REG8(0x361a), 0x80 },
> > +	{ CCI_REG8(0x361b), 0xd0 },
> > +	{ CCI_REG8(0x361c), 0x11 },
> > +	{ CCI_REG8(0x361d), 0x63 },
> > +	{ CCI_REG8(0x361e), 0x76 },
> > +	{ CCI_REG8(0x3620), 0x50 },
> > +	{ CCI_REG8(0x3621), 0x0a },
> > +	{ CCI_REG8(0x3622), 0x8a },
> > +	{ CCI_REG8(0x3625), 0x88 },
> > +	{ CCI_REG8(0x3626), 0x49 },
> > +	{ CCI_REG8(0x362a), 0x80 },
> > +	{ CCI_REG8(0x3632), 0x00 },
> > +	{ CCI_REG8(0x3633), 0x10 },
> > +	{ CCI_REG8(0x3634), 0x10 },
> > +	{ CCI_REG8(0x3635), 0x10 },
> > +	{ CCI_REG8(0x3636), 0x0e },
> > +	{ CCI_REG8(0x3659), 0x11 },
> > +	{ CCI_REG8(0x365a), 0x23 },
> > +	{ CCI_REG8(0x365b), 0x38 },
> > +	{ CCI_REG8(0x365c), 0x80 },
> > +	{ CCI_REG8(0x3661), 0x0c },
> > +	{ CCI_REG8(0x3663), 0x40 },
> > +	{ CCI_REG8(0x3665), 0x12 },
> > +	{ CCI_REG8(0x3668), 0xf0 },
> > +	{ CCI_REG8(0x3669), 0x0a },
> > +	{ CCI_REG8(0x366a), 0x10 },
> > +	{ CCI_REG8(0x366b), 0x43 },
> > +	{ CCI_REG8(0x366c), 0x02 },
> > +	{ CCI_REG8(0x3674), 0x00 },
> > +	{ CCI_REG8(0x3706), 0x1b },
> > +	{ CCI_REG8(0x3709), 0x25 },
> > +	{ CCI_REG8(0x370b), 0x3f },
> > +	{ CCI_REG8(0x370c), 0x03 },
> > +	{ CCI_REG8(0x3713), 0x02 },
> > +	{ CCI_REG8(0x3714), 0x63 },
> > +	{ CCI_REG8(0x3726), 0x20 },
> > +	{ CCI_REG8(0x373b), 0x06 },
> > +	{ CCI_REG8(0x373d), 0x0a },
> > +	{ CCI_REG8(0x3752), 0x00 },
> > +	{ CCI_REG8(0x3753), 0x00 },
> > +	{ CCI_REG8(0x3754), 0xee },
> > +	{ CCI_REG8(0x3767), 0x08 },
> > +	{ CCI_REG8(0x3768), 0x0e },
> > +	{ CCI_REG8(0x3769), 0x02 },
> > +	{ CCI_REG8(0x376a), 0x00 },
> > +	{ CCI_REG8(0x376b), 0x00 },
> > +	{ CCI_REG8(0x37d9), 0x08 },
> > +	{ CCI_REG8(0x37dc), 0x00 },
> > +	{ CCI_REG8(0x3800), 0x00 },
> > +	{ CCI_REG8(0x3801), 0x00 },
> > +	{ CCI_REG8(0x3802), 0x00 },
> > +	{ CCI_REG8(0x3803), 0x08 },
> > +	{ CCI_REG8(0x3804), 0x0c },
> > +	{ CCI_REG8(0x3805), 0xdf },
> > +	{ CCI_REG8(0x3806), 0x09 },
> > +	{ CCI_REG8(0x3807), 0xa7 },
> > +	{ CCI_REG8(0x3808), 0x0c },
> > +	{ CCI_REG8(0x3809), 0xc0 },
> > +	{ CCI_REG8(0x380a), 0x09 },
> > +	{ CCI_REG8(0x380b), 0x90 },
> > +	{ CCI_REG8(0x380c), 0x03 },
> > +	{ CCI_REG8(0x380d), 0x86 },
> > +	{ CCI_REG8(0x380e), 0x17 },
> > +	{ CCI_REG8(0x380f), 0x1a },
> > +	{ CCI_REG8(0x3810), 0x00 },
> > +	{ CCI_REG8(0x3811), 0x11 },
> > +	{ CCI_REG8(0x3812), 0x00 },
> > +	{ CCI_REG8(0x3813), 0x09 },
> > +	{ CCI_REG8(0x3814), 0x11 },
> > +	{ CCI_REG8(0x3815), 0x11 },
> > +	{ CCI_REG8(0x3820), 0x80 },
> > +	{ CCI_REG8(0x3821), 0x04 },
> > +	{ CCI_REG8(0x3823), 0x00 },
> > +	{ CCI_REG8(0x3824), 0x00 },
> > +	{ CCI_REG8(0x3825), 0x00 },
> > +	{ CCI_REG8(0x3826), 0x00 },
> > +	{ CCI_REG8(0x3827), 0x00 },
> > +	{ CCI_REG8(0x382b), 0x08 },
> > +	{ CCI_REG8(0x3834), 0xf4 },
> > +	{ CCI_REG8(0x3836), 0x14 },
> > +	{ CCI_REG8(0x3837), 0x04 },
> > +	{ CCI_REG8(0x3898), 0x00 },
> > +	{ CCI_REG8(0x38a0), 0x02 },
> > +	{ CCI_REG8(0x38a1), 0x02 },
> > +	{ CCI_REG8(0x38a2), 0x02 },
> > +	{ CCI_REG8(0x38a3), 0x04 },
> > +	{ CCI_REG8(0x38c3), 0x00 },
> > +	{ CCI_REG8(0x38c4), 0x00 },
> > +	{ CCI_REG8(0x38c5), 0x00 },
> > +	{ CCI_REG8(0x38c6), 0x00 },
> > +	{ CCI_REG8(0x38c7), 0x00 },
> > +	{ CCI_REG8(0x38c8), 0x00 },
> > +	{ CCI_REG8(0x3d8c), 0x60 },
> > +	{ CCI_REG8(0x3d8d), 0x30 },
> > +	{ CCI_REG8(0x3f00), 0x8b },
> > +	{ CCI_REG8(0x4000), 0xf7 },
> > +	{ CCI_REG8(0x4001), 0x60 },
> > +	{ CCI_REG8(0x4002), 0x00 },
> > +	{ CCI_REG8(0x4003), 0x40 },
> > +	{ CCI_REG8(0x4008), 0x02 },
> > +	{ CCI_REG8(0x4009), 0x11 },
> > +	{ CCI_REG8(0x400a), 0x01 },
> > +	{ CCI_REG8(0x400b), 0x00 },
> > +	{ CCI_REG8(0x4020), 0x00 },
> > +	{ CCI_REG8(0x4021), 0x00 },
> > +	{ CCI_REG8(0x4022), 0x00 },
> > +	{ CCI_REG8(0x4023), 0x00 },
> > +	{ CCI_REG8(0x4024), 0x00 },
> > +	{ CCI_REG8(0x4025), 0x00 },
> > +	{ CCI_REG8(0x4026), 0x00 },
> > +	{ CCI_REG8(0x4027), 0x00 },
> > +	{ CCI_REG8(0x4030), 0x00 },
> > +	{ CCI_REG8(0x4031), 0x00 },
> > +	{ CCI_REG8(0x4032), 0x00 },
> > +	{ CCI_REG8(0x4033), 0x00 },
> > +	{ CCI_REG8(0x4034), 0x00 },
> > +	{ CCI_REG8(0x4035), 0x00 },
> > +	{ CCI_REG8(0x4036), 0x00 },
> > +	{ CCI_REG8(0x4037), 0x00 },
> > +	{ CCI_REG8(0x4040), 0x00 },
> > +	{ CCI_REG8(0x4041), 0x07 },
> > +	{ CCI_REG8(0x4201), 0x00 },
> > +	{ CCI_REG8(0x4202), 0x00 },
> > +	{ CCI_REG8(0x4204), 0x09 },
> > +	{ CCI_REG8(0x4205), 0x00 },
> > +	{ CCI_REG8(0x4300), 0xff },
> > +	{ CCI_REG8(0x4301), 0x00 },
> > +	{ CCI_REG8(0x4302), 0x0f },
> > +	{ CCI_REG8(0x4500), 0x08 },
> > +	{ CCI_REG8(0x4501), 0x00 },
> > +	{ CCI_REG8(0x450b), 0x00 },
> > +	{ CCI_REG8(0x4640), 0x01 },
> > +	{ CCI_REG8(0x4641), 0x04 },
> > +	{ CCI_REG8(0x4645), 0x03 },
> > +	{ CCI_REG8(0x4800), 0x00 },
> > +	{ CCI_REG8(0x4803), 0x18 },
> > +	{ CCI_REG8(0x4809), 0x2b },
> > +	{ CCI_REG8(0x480e), 0x02 },
> > +	{ CCI_REG8(0x4813), 0x90 },
> > +	{ CCI_REG8(0x481b), 0x3c },
> > +	{ CCI_REG8(0x4847), 0x01 },
> > +	{ CCI_REG8(0x4856), 0x58 },
> > +	{ CCI_REG8(0x4888), 0x90 },
> > +	{ CCI_REG8(0x4901), 0x00 },
> > +	{ CCI_REG8(0x4902), 0x00 },
> > +	{ CCI_REG8(0x4904), 0x09 },
> > +	{ CCI_REG8(0x4905), 0x00 },
> > +	{ CCI_REG8(0x5000), 0x89 },
> > +	{ CCI_REG8(0x5001), 0x5a },
> > +	{ CCI_REG8(0x5002), 0x51 },
> > +	{ CCI_REG8(0x5005), 0xd0 },
> > +	{ CCI_REG8(0x5007), 0xa0 },
> > +	{ CCI_REG8(0x500a), 0x02 },
> > +	{ CCI_REG8(0x500b), 0x02 },
> > +	{ CCI_REG8(0x500c), 0x0a },
> > +	{ CCI_REG8(0x500d), 0x0a },
> > +	{ CCI_REG8(0x500e), 0x02 },
> > +	{ CCI_REG8(0x500f), 0x06 },
> > +	{ CCI_REG8(0x5010), 0x0a },
> > +	{ CCI_REG8(0x5011), 0x0e },
> > +	{ CCI_REG8(0x5013), 0x00 },
> > +	{ CCI_REG8(0x5015), 0x00 },
> > +	{ CCI_REG8(0x5017), 0x10 },
> > +	{ CCI_REG8(0x5019), 0x00 },
> > +	{ CCI_REG8(0x501b), 0xc0 },
> > +	{ CCI_REG8(0x501d), 0xa0 },
> > +	{ CCI_REG8(0x501e), 0x00 },
> > +	{ CCI_REG8(0x501f), 0x40 },
> > +	{ CCI_REG8(0x5058), 0x00 },
> > +	{ CCI_REG8(0x5081), 0x00 },
> > +	{ CCI_REG8(0x5180), 0x00 },
> > +	{ CCI_REG8(0x5181), 0x3c },
> > +	{ CCI_REG8(0x5182), 0x01 },
> > +	{ CCI_REG8(0x5183), 0xfc },
> > +	{ CCI_REG8(0x5200), 0x4f },
> > +	{ CCI_REG8(0x5203), 0x07 },
> > +	{ CCI_REG8(0x5208), 0xff },
> > +	{ CCI_REG8(0x520a), 0x3f },
> > +	{ CCI_REG8(0x520b), 0xc0 },
> > +	{ CCI_REG8(0x520c), 0x05 },
> > +	{ CCI_REG8(0x520d), 0xc8 },
> > +	{ CCI_REG8(0x520e), 0x3f },
> > +	{ CCI_REG8(0x520f), 0x0f },
> > +	{ CCI_REG8(0x5210), 0x0a },
> > +	{ CCI_REG8(0x5218), 0x02 },
> > +	{ CCI_REG8(0x5219), 0x01 },
> > +	{ CCI_REG8(0x521b), 0x02 },
> > +	{ CCI_REG8(0x521c), 0x01 },
> > +	{ CCI_REG8(0x58cb), 0x03 },
> > +};
> > +
> > +struct ov08a10 {
> > +	struct device *dev;
> > +	struct regmap *regmap;
> > +
> > +	struct v4l2_subdev sd;
> > +	struct media_pad pad;
> > +	struct v4l2_ctrl_handler ctrl_handler;
> > +	struct v4l2_ctrl *exposure;
> > +
> > +	struct clk *img_clk;
> > +	struct gpio_desc *reset;
> > +	struct regulator_bulk_data supplies[ARRAY_SIZE(ov08a10_supply_names)];
> > +};
> > +
> > +static inline struct ov08a10 *to_ov08a10(struct v4l2_subdev *sd)
> > +{
> > +	return container_of(sd, struct ov08a10, sd);
> > +}
> > +
> > +static int ov08a10_set_test_pattern(struct ov08a10 *ov08a10, u32 pattern)
> > +{
> > +	u32 val = 0;
> > +
> > +	if (pattern)
> > +		val = (pattern - 1) << OV08A10_TEST_PATTERN_BAR_SHIFT |
> > +		      OV08A10_TEST_PATTERN_ENABLE;
> > +
> > +	return cci_write(ov08a10->regmap, OV08A10_REG_TEST_PATTERN, val, NULL);
> > +}
> > +
> > +static int ov08a10_set_ctrl(struct v4l2_ctrl *ctrl)
> > +{
> > +	struct ov08a10 *ov08a10 = container_of(ctrl->handler, struct ov08a10,
> > +					       ctrl_handler);
> > +	int ret;
> > +
> > +	if (ctrl->id == V4L2_CID_VBLANK) {
> > +		s64 exposure_max = OV08A10_HEIGHT + ctrl->val -
> > +				   OV08A10_EXPOSURE_MARGIN;
> > +
> > +		ret = __v4l2_ctrl_modify_range(ov08a10->exposure,
> > +					       OV08A10_EXPOSURE_MIN,
> > +					       exposure_max,
> > +					       OV08A10_EXPOSURE_STEP,
> > +					       exposure_max);
> > +		if (ret)
> > +			return ret;
> > +	}
> > +
> > +	/* Controls are applied when streaming starts if the sensor is off */
> > +	if (!pm_runtime_get_if_in_use(ov08a10->dev))
> > +		return 0;
> > +
> > +	switch (ctrl->id) {
> > +	case V4L2_CID_ANALOGUE_GAIN:
> > +		ret = cci_write(ov08a10->regmap, OV08A10_REG_ANALOG_GAIN,
> > +				ctrl->val << OV08A10_ANALOG_GAIN_SHIFT, NULL);
> > +		break;
> > +	case V4L2_CID_DIGITAL_GAIN:
> > +		ret = cci_write(ov08a10->regmap, OV08A10_REG_DIGITAL_GAIN,
> > +				ctrl->val << OV08A10_DIGITAL_GAIN_SHIFT, NULL);
> > +		break;
> > +	case V4L2_CID_EXPOSURE:
> > +		ret = cci_write(ov08a10->regmap, OV08A10_REG_EXPOSURE,
> > +				ctrl->val * OV08A10_UNITS_PER_ROW, NULL);
> > +		break;
> > +	case V4L2_CID_VBLANK:
> > +		ret = cci_write(ov08a10->regmap, OV08A10_REG_VTS,
> > +				(OV08A10_HEIGHT + ctrl->val) *
> > +				OV08A10_UNITS_PER_ROW, NULL);
> > +		break;
> > +	case V4L2_CID_TEST_PATTERN:
> > +		ret = ov08a10_set_test_pattern(ov08a10, ctrl->val);
> > +		break;
> > +	default:
> > +		ret = -EINVAL;
> > +		break;
> > +	}
> > +
> > +	pm_runtime_put(ov08a10->dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static const struct v4l2_ctrl_ops ov08a10_ctrl_ops = {
> > +	.s_ctrl = ov08a10_set_ctrl,
> > +};
> > +
> > +static int ov08a10_init_controls(struct ov08a10 *ov08a10)
> > +{
> > +	struct v4l2_ctrl_handler *hdl = &ov08a10->ctrl_handler;
> > +	struct v4l2_fwnode_device_properties props;
> > +	struct v4l2_ctrl *ctrl;
> > +	s64 exposure_max, hblank;
> > +	int ret;
> > +
> > +	ret = v4l2_fwnode_device_parse(ov08a10->dev, &props);
> > +	if (ret)
> > +		return ret;
> > +
> > +	v4l2_ctrl_handler_init(hdl, 10);
> > +
> > +	ctrl = v4l2_ctrl_new_int_menu(hdl, &ov08a10_ctrl_ops,
> > +				      V4L2_CID_LINK_FREQ,
> > +				      ARRAY_SIZE(ov08a10_link_freq_menu) - 1,
> > +				      0, ov08a10_link_freq_menu);
> > +	if (ctrl)
> > +		ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> > +
> > +	v4l2_ctrl_new_std(hdl, &ov08a10_ctrl_ops, V4L2_CID_PIXEL_RATE,
> > +			  OV08A10_PIXEL_RATE, OV08A10_PIXEL_RATE, 1,
> > +			  OV08A10_PIXEL_RATE);
> > +
> > +	hblank = OV08A10_PIXELS_PER_LINE - OV08A10_WIDTH;
> > +	ctrl = v4l2_ctrl_new_std(hdl, &ov08a10_ctrl_ops, V4L2_CID_HBLANK,
> > +				 hblank, hblank, 1, hblank);
> > +	if (ctrl)
> > +		ctrl->flags |= V4L2_CTRL_FLAG_READ_ONLY;
> > +
> > +	v4l2_ctrl_new_std(hdl, &ov08a10_ctrl_ops, V4L2_CID_VBLANK,
> > +			  OV08A10_VTS_MIN - OV08A10_HEIGHT,
> > +			  OV08A10_VTS_MAX - OV08A10_HEIGHT, 1,
> > +			  OV08A10_VTS_DEF - OV08A10_HEIGHT);
> > +
> > +	exposure_max = OV08A10_VTS_DEF - OV08A10_EXPOSURE_MARGIN;
> > +	ov08a10->exposure = v4l2_ctrl_new_std(hdl, &ov08a10_ctrl_ops,
> > +					      V4L2_CID_EXPOSURE,
> > +					      OV08A10_EXPOSURE_MIN,
> > +					      exposure_max,
> > +					      OV08A10_EXPOSURE_STEP,
> > +					      exposure_max);
> > +
> > +	v4l2_ctrl_new_std(hdl, &ov08a10_ctrl_ops, V4L2_CID_ANALOGUE_GAIN,
> > +			  OV08A10_ANALOG_GAIN_MIN, OV08A10_ANALOG_GAIN_MAX,
> > +			  OV08A10_ANALOG_GAIN_STEP, OV08A10_ANALOG_GAIN_MIN);
> > +
> > +	v4l2_ctrl_new_std(hdl, &ov08a10_ctrl_ops, V4L2_CID_DIGITAL_GAIN,
> > +			  OV08A10_DIGITAL_GAIN_MIN, OV08A10_DIGITAL_GAIN_MAX,
> > +			  OV08A10_DIGITAL_GAIN_STEP, OV08A10_DIGITAL_GAIN_MIN);
> > +
> > +	v4l2_ctrl_new_std_menu_items(hdl, &ov08a10_ctrl_ops,
> > +				     V4L2_CID_TEST_PATTERN,
> > +				     ARRAY_SIZE(ov08a10_test_pattern_menu) - 1,
> > +				     0, 0, ov08a10_test_pattern_menu);
> > +
> > +	v4l2_ctrl_new_fwnode_properties(hdl, &ov08a10_ctrl_ops, &props);
> > +
> > +	if (hdl->error) {
> > +		ret = hdl->error;
> > +		v4l2_ctrl_handler_free(hdl);
> > +		return ret;
> > +	}
> > +
> > +	ov08a10->sd.ctrl_handler = hdl;
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_enable_streams(struct v4l2_subdev *sd,
> > +				  struct v4l2_subdev_state *state,
> > +				  u32 pad, u64 streams_mask)
> > +{
> > +	struct ov08a10 *ov08a10 = to_ov08a10(sd);
> > +	int ret;
> > +
> > +	ret = pm_runtime_resume_and_get(ov08a10->dev);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = cci_multi_reg_write(ov08a10->regmap, ov08a10_3264x2448_regs,
> > +				  ARRAY_SIZE(ov08a10_3264x2448_regs), NULL);
> > +	if (ret) {
> > +		dev_err(ov08a10->dev, "failed to set mode: %d\n", ret);
> > +		goto err_rpm_put;
> > +	}
> > +
> > +	ret = __v4l2_ctrl_handler_setup(ov08a10->sd.ctrl_handler);
> > +	if (ret)
> > +		goto err_rpm_put;
> > +
> > +	ret = cci_write(ov08a10->regmap, OV08A10_REG_MODE_SELECT,
> > +			OV08A10_MODE_STREAMING, NULL);
> > +	if (ret) {
> > +		dev_err(ov08a10->dev, "failed to start streaming: %d\n", ret);
> > +		goto err_rpm_put;
> > +	}
> > +
> > +	return 0;
> > +
> > +err_rpm_put:
> > +	pm_runtime_put(ov08a10->dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static int ov08a10_disable_streams(struct v4l2_subdev *sd,
> > +				   struct v4l2_subdev_state *state,
> > +				   u32 pad, u64 streams_mask)
> > +{
> > +	struct ov08a10 *ov08a10 = to_ov08a10(sd);
> > +	int ret;
> > +
> > +	ret = cci_write(ov08a10->regmap, OV08A10_REG_MODE_SELECT,
> > +			OV08A10_MODE_STANDBY, NULL);
> > +	if (ret)
> > +		dev_err(ov08a10->dev, "failed to stop streaming: %d\n", ret);
> > +
> > +	pm_runtime_put(ov08a10->dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static int ov08a10_set_format(struct v4l2_subdev *sd,
> > +			      const struct v4l2_subdev_client_info *ci,
> > +			      struct v4l2_subdev_state *state,
> > +			      struct v4l2_subdev_format *fmt)
> > +{
> > +	/* There is a single mode, so the format is fixed */
> > +	return v4l2_subdev_get_fmt(sd, state, fmt);
> > +}
> > +
> > +static int ov08a10_enum_mbus_code(struct v4l2_subdev *sd,
> > +				  struct v4l2_subdev_state *state,
> > +				  struct v4l2_subdev_mbus_code_enum *code)
> > +{
> > +	if (code->index)
> > +		return -EINVAL;
> > +
> > +	code->code = OV08A10_MBUS_CODE;
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_enum_frame_size(struct v4l2_subdev *sd,
> > +				   struct v4l2_subdev_state *state,
> > +				   struct v4l2_subdev_frame_size_enum *fse)
> > +{
> > +	if (fse->index || fse->code != OV08A10_MBUS_CODE)
> > +		return -EINVAL;
> > +
> > +	fse->min_width = OV08A10_WIDTH;
> > +	fse->max_width = OV08A10_WIDTH;
> > +	fse->min_height = OV08A10_HEIGHT;
> > +	fse->max_height = OV08A10_HEIGHT;
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_get_selection(struct v4l2_subdev *sd,
> > +				 const struct v4l2_subdev_client_info *ci,
> > +				 struct v4l2_subdev_state *state,
> > +				 struct v4l2_subdev_selection *sel)
> > +{
> > +	switch (sel->target) {
> > +	case V4L2_SEL_TGT_CROP:
> > +	case V4L2_SEL_TGT_CROP_DEFAULT:
> > +	case V4L2_SEL_TGT_CROP_BOUNDS:
> > +		sel->r.left = OV08A10_CROP_LEFT;
> > +		sel->r.top = OV08A10_CROP_TOP;
> > +		sel->r.width = OV08A10_WIDTH;
> > +		sel->r.height = OV08A10_HEIGHT;
> > +		return 0;
> > +	case V4L2_SEL_TGT_NATIVE_SIZE:
> > +		sel->r.left = 0;
> > +		sel->r.top = 0;
> > +		sel->r.width = OV08A10_NATIVE_WIDTH;
> > +		sel->r.height = OV08A10_NATIVE_HEIGHT;
> > +		return 0;
> > +	default:
> > +		return -EINVAL;
> > +	}
> > +}
> > +
> > +static int ov08a10_init_state(struct v4l2_subdev *sd,
> > +			      struct v4l2_subdev_state *state)
> > +{
> > +	struct v4l2_mbus_framefmt *fmt = v4l2_subdev_state_get_format(state, 0);
> > +
> > +	fmt->width = OV08A10_WIDTH;
> > +	fmt->height = OV08A10_HEIGHT;
> > +	fmt->code = OV08A10_MBUS_CODE;
> > +	fmt->field = V4L2_FIELD_NONE;
> > +	fmt->colorspace = V4L2_COLORSPACE_RAW;
> > +
> > +	return 0;
> > +}
> > +
> > +static const struct v4l2_subdev_video_ops ov08a10_video_ops = {
> > +	.s_stream = v4l2_subdev_s_stream_helper,
> > +};
> > +
> > +static const struct v4l2_subdev_pad_ops ov08a10_pad_ops = {
> > +	.set_fmt = ov08a10_set_format,
> > +	.get_fmt = v4l2_subdev_get_fmt,
> > +	.enum_mbus_code = ov08a10_enum_mbus_code,
> > +	.enum_frame_size = ov08a10_enum_frame_size,
> > +	.get_selection = ov08a10_get_selection,
> > +	.enable_streams = ov08a10_enable_streams,
> > +	.disable_streams = ov08a10_disable_streams,
> > +};
> > +
> > +static const struct v4l2_subdev_ops ov08a10_subdev_ops = {
> > +	.video = &ov08a10_video_ops,
> > +	.pad = &ov08a10_pad_ops,
> > +};
> > +
> > +static const struct media_entity_operations ov08a10_subdev_entity_ops = {
> > +	.link_validate = v4l2_subdev_link_validate,
> > +};
> > +
> > +static const struct v4l2_subdev_internal_ops ov08a10_internal_ops = {
> > +	.init_state = ov08a10_init_state,
> > +};
> > +
> > +static int ov08a10_power_on(struct device *dev)
> > +{
> > +	struct v4l2_subdev *sd = dev_get_drvdata(dev);
> > +	struct ov08a10 *ov08a10 = to_ov08a10(sd);
> > +	int ret;
> > +
> > +	ret = clk_prepare_enable(ov08a10->img_clk);
> > +	if (ret) {
> > +		dev_err(dev, "failed to enable imaging clock: %d\n", ret);
> > +		return ret;
> > +	}
> > +
> > +	ret = regulator_bulk_enable(ARRAY_SIZE(ov08a10->supplies),
> > +				    ov08a10->supplies);
> > +	if (ret) {
> > +		dev_err(dev, "failed to enable regulators: %d\n", ret);
> > +		clk_disable_unprepare(ov08a10->img_clk);
> > +		return ret;
> > +	}
> > +
> > +	gpiod_set_value_cansleep(ov08a10->reset, 0);
> > +	fsleep(50 * USEC_PER_MSEC);
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_power_off(struct device *dev)
> > +{
> > +	struct v4l2_subdev *sd = dev_get_drvdata(dev);
> > +	struct ov08a10 *ov08a10 = to_ov08a10(sd);
> > +
> > +	gpiod_set_value_cansleep(ov08a10->reset, 1);
> > +	regulator_bulk_disable(ARRAY_SIZE(ov08a10->supplies),
> > +			       ov08a10->supplies);
> > +	clk_disable_unprepare(ov08a10->img_clk);
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_get_pm_resources(struct ov08a10 *ov08a10)
> > +{
> > +	struct device *dev = ov08a10->dev;
> > +	unsigned long freq;
> > +	unsigned int i;
> > +	int ret;
> > +
> > +	ov08a10->img_clk = devm_v4l2_sensor_clk_get(dev, NULL);
> > +	if (IS_ERR(ov08a10->img_clk))
> > +		return dev_err_probe(dev, PTR_ERR(ov08a10->img_clk),
> > +				     "failed to get imaging clock\n");
> > +
> > +	freq = clk_get_rate(ov08a10->img_clk);
> > +	if (freq != OV08A10_MCLK)
> > +		return dev_err_probe(dev, -EINVAL,
> > +				     "external clock %lu is not supported\n",
> > +				     freq);
> > +
> > +	ov08a10->reset = devm_gpiod_get_optional(dev, "reset", GPIOD_OUT_HIGH);
> > +	if (IS_ERR(ov08a10->reset))
> > +		return dev_err_probe(dev, PTR_ERR(ov08a10->reset),
> > +				     "failed to get reset GPIO\n");
> > +
> > +	for (i = 0; i < ARRAY_SIZE(ov08a10_supply_names); i++)
> > +		ov08a10->supplies[i].supply = ov08a10_supply_names[i];
> > +
> > +	ret = devm_regulator_bulk_get(dev, ARRAY_SIZE(ov08a10->supplies),
> > +				      ov08a10->supplies);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to get regulators\n");
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_check_hwcfg(struct ov08a10 *ov08a10)
> > +{
> > +	struct v4l2_fwnode_endpoint bus_cfg = {
> > +		.bus_type = V4L2_MBUS_CSI2_DPHY,
> > +	};
> > +	struct device *dev = ov08a10->dev;
> > +	unsigned long link_freq_bitmap;
> > +	struct fwnode_handle *ep;
> > +	int ret;
> > +
> > +	/* On ACPI systems the endpoint is created by the IPU bridge code */
> > +	ep = fwnode_graph_get_next_endpoint(dev_fwnode(dev), NULL);
> > +	if (!ep)
> > +		return dev_err_probe(dev, -EPROBE_DEFER,
> > +				     "waiting for fwnode graph endpoint\n");
> > +
> > +	ret = v4l2_fwnode_endpoint_alloc_parse(ep, &bus_cfg);
> > +	fwnode_handle_put(ep);
> > +	if (ret)
> > +		return dev_err_probe(dev, ret, "failed to parse endpoint\n");
> > +
> > +	if (bus_cfg.bus.mipi_csi2.num_data_lanes != OV08A10_DATA_LANES) {
> > +		ret = dev_err_probe(dev, -EINVAL,
> > +				    "%u CSI-2 data lanes are not supported\n",
> > +				    bus_cfg.bus.mipi_csi2.num_data_lanes);
> > +		goto out_free;
> > +	}
> > +
> > +	ret = v4l2_link_freq_to_bitmap(dev, bus_cfg.link_frequencies,
> > +				       bus_cfg.nr_of_link_frequencies,
> > +				       ov08a10_link_freq_menu,
> > +				       ARRAY_SIZE(ov08a10_link_freq_menu),
> > +				       &link_freq_bitmap);
> > +
> > +out_free:
> > +	v4l2_fwnode_endpoint_free(&bus_cfg);
> > +
> > +	return ret;
> > +}
> > +
> > +static int ov08a10_identify_module(struct ov08a10 *ov08a10)
> > +{
> > +	u64 val;
> > +	int ret;
> > +
> > +	ret = cci_read(ov08a10->regmap, OV08A10_REG_CHIP_ID, &val, NULL);
> > +	if (ret)
> > +		return dev_err_probe(ov08a10->dev, ret,
> > +				     "failed to read chip id\n");
> > +
> > +	if (val != OV08A10_CHIP_ID)
> > +		return dev_err_probe(ov08a10->dev, -ENXIO,
> > +				     "chip id mismatch: %x != %llx\n",
> > +				     OV08A10_CHIP_ID, val);
> > +
> > +	return 0;
> > +}
> > +
> > +static int ov08a10_probe(struct i2c_client *client)
> > +{
> > +	struct device *dev = &client->dev;
> > +	struct ov08a10 *ov08a10;
> > +	int ret;
> > +
> > +	ov08a10 = devm_kzalloc(dev, sizeof(*ov08a10), GFP_KERNEL);
> > +	if (!ov08a10)
> > +		return -ENOMEM;
> > +
> > +	ov08a10->dev = dev;
> > +
> > +	ret = ov08a10_check_hwcfg(ov08a10);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = ov08a10_get_pm_resources(ov08a10);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ov08a10->regmap = devm_cci_regmap_init_i2c(client, 16);
> > +	if (IS_ERR(ov08a10->regmap))
> > +		return dev_err_probe(dev, PTR_ERR(ov08a10->regmap),
> > +				     "failed to init regmap\n");
> > +
> > +	v4l2_i2c_subdev_init(&ov08a10->sd, client, &ov08a10_subdev_ops);
> > +
> > +	ret = ov08a10_power_on(dev);
> > +	if (ret)
> > +		return ret;
> > +
> > +	ret = ov08a10_identify_module(ov08a10);
> > +	if (ret)
> > +		goto err_power_off;
> > +
> > +	ret = ov08a10_init_controls(ov08a10);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "failed to init controls\n");
> > +		goto err_power_off;
> > +	}
> > +
> > +	ov08a10->sd.internal_ops = &ov08a10_internal_ops;
> > +	ov08a10->sd.flags |= V4L2_SUBDEV_FL_HAS_DEVNODE;
> > +	ov08a10->sd.entity.ops = &ov08a10_subdev_entity_ops;
> > +	ov08a10->sd.entity.function = MEDIA_ENT_F_CAM_SENSOR;
> > +	ov08a10->pad.flags = MEDIA_PAD_FL_SOURCE;
> > +
> > +	ret = media_entity_pads_init(&ov08a10->sd.entity, 1, &ov08a10->pad);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "failed to init entity pads\n");
> > +		goto err_ctrl_handler_free;
> > +	}
> > +
> > +	ov08a10->sd.state_lock = ov08a10->ctrl_handler.lock;
> > +	ret = v4l2_subdev_init_finalize(&ov08a10->sd);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "failed to init subdev\n");
> > +		goto err_entity_cleanup;
> > +	}
> > +
> > +	pm_runtime_set_active(dev);
> > +	pm_runtime_enable(dev);
> > +
> > +	ret = v4l2_async_register_subdev_sensor(&ov08a10->sd);
> > +	if (ret) {
> > +		dev_err_probe(dev, ret, "failed to register subdev\n");
> > +		goto err_pm_disable;
> > +	}
> > +
> > +	pm_runtime_idle(dev);
> > +
> > +	return 0;
> > +
> > +err_pm_disable:
> > +	pm_runtime_disable(dev);
> > +	pm_runtime_set_suspended(dev);
> > +	v4l2_subdev_cleanup(&ov08a10->sd);
> > +
> > +err_entity_cleanup:
> > +	media_entity_cleanup(&ov08a10->sd.entity);
> > +
> > +err_ctrl_handler_free:
> > +	v4l2_ctrl_handler_free(&ov08a10->ctrl_handler);
> > +
> > +err_power_off:
> > +	ov08a10_power_off(dev);
> > +
> > +	return ret;
> > +}
> > +
> > +static void ov08a10_remove(struct i2c_client *client)
> > +{
> > +	struct v4l2_subdev *sd = i2c_get_clientdata(client);
> > +	struct ov08a10 *ov08a10 = to_ov08a10(sd);
> > +
> > +	v4l2_async_unregister_subdev(sd);
> > +	v4l2_subdev_cleanup(sd);
> > +	media_entity_cleanup(&sd->entity);
> > +	v4l2_ctrl_handler_free(&ov08a10->ctrl_handler);
> > +
> > +	pm_runtime_disable(ov08a10->dev);
> > +	if (!pm_runtime_status_suspended(ov08a10->dev)) {
> > +		ov08a10_power_off(ov08a10->dev);
> > +		pm_runtime_set_suspended(ov08a10->dev);
> > +	}
> > +}
> > +
> > +static DEFINE_RUNTIME_DEV_PM_OPS(ov08a10_pm_ops, ov08a10_power_off,
> > +				 ov08a10_power_on, NULL);
> > +
> > +static const struct acpi_device_id ov08a10_acpi_ids[] = {
> > +	{ .id = "OVTI08A1" },
> > +	{ }
> > +};
> > +MODULE_DEVICE_TABLE(acpi, ov08a10_acpi_ids);
> > +
> > +static struct i2c_driver ov08a10_i2c_driver = {
> > +	.driver = {
> > +		.name = "ov08a10",
> > +		.pm = pm_ptr(&ov08a10_pm_ops),
> > +		.acpi_match_table = ov08a10_acpi_ids,
> > +	},
> > +	.probe = ov08a10_probe,
> > +	.remove = ov08a10_remove,
> > +};
> > +module_i2c_driver(ov08a10_i2c_driver);
> > +
> > +MODULE_AUTHOR("Jason Chen <jason.z.chen@intel.com>");
> > +MODULE_AUTHOR("Shawn Tu <shawnx.tu@intel.com>");
> > +MODULE_DESCRIPTION("OmniVision OV08A10 sensor driver");
> > +MODULE_LICENSE("GPL");
> >
> > base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
>
>
