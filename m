Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798370946;
	b=WNKO6BcX5sv08XQvbInxTNjni5EnMTag6uzNHU4PayP+ZiRs9fRlM6r3YqX83TquFa2h
	 ILlrG1UIQzGZbilDUtKvoxfHm9XzWJCPymflj9ZWGjLAPyzHa3eAJLtr18BwRwUNfRcEN
	 iJiwW8McmoEFmK9wrboHsETemE/10imv5Hu3VN+NN+yN/TWm+LvBdXVOfWPk69TjDQ9B5
	 3cpFCdtcHtp5veHFAgcsqnhsdPSgklUKQfBZ2Km+jtNwzrH5Ra+iO1a7W4YVtrqM1H/XX
	 GS2fkufVf1I5hi6YRzLpmPtLiwBD0L99gUe/SgJiKHZjl/xgUsvQjkxd3/zkQ9kPDIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798370946;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3me3xLX8s+Vgh8dlbByhgxWUj+HAaXWPuZCxLpQclMQ=;
	b=id26jrXzeFNB3u50r8cazcP+femrpCnn/3ICuEYwyvp/2F1qmlwTUc/fwwQqnpbUwZhQ
	 q1I8ix8GTZ3/MmQVKGI5O1QjWr1niq5nW1bq4Cb8Vy5oCiVj0poWgp3MX8hPRl+J+M4QS
	 XQQHMzhdrcJeMafgFlDFKY1w3w+5/7aMT7FOqu4CGIzoCZfxXGRIyhCtsJ+rpV4jPvACA
	 54qsJJBkFOdixAIuXlYGgWYxJFnssd9BE6HzsZwubVQ0kzXEhGwVyJiUJJEMKWn6fN8y6
	 Jy0tvEPKzEhTuT+/kb8Wmhwivc2R0NfIaTL02S5e7f2HPf8aNRi8S2z56nimh1Q1gjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmVsQOjo;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1471606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 11:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1471606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cmVsQOjo
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efb90d8790so2835161f8f.0
        for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 03:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798370944; x=1798975744; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3me3xLX8s+Vgh8dlbByhgxWUj+HAaXWPuZCxLpQclMQ=;
        b=cmVsQOjoOy5zmWTfsiE95AqGMRyHdsvCtqA8jpFOCW6AO2vH2F/vL2GRBsdwB3XDZX
         baKoiaUVrd66zn+N2M6+0YXLcEAugn+n5F+MAvcmo0TZHY64uN6znUZEpbLhtGOkq+79
         9mJ1JkVrp1SGM+wc46qzfMdYVU6lPLIAM1SWveOKEjdjKcAVRKloxlxeL25H27PK9dFg
         XY0AJZMOjjjkvBB0FRaKj3GfBq7nf1Wu4l68UKO7uwsn2h1UyWomQFVGXNspkkd23PP+
         vGyAa3ivvt3dkAEbC2FozgxXiw7dxVBecmQttyK96h5U4jUaIPl7MRQ2SVJWIEJbTyCW
         ACCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798370944; x=1798975744;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3me3xLX8s+Vgh8dlbByhgxWUj+HAaXWPuZCxLpQclMQ=;
        b=N0Cg7VLHh9qH4fcTCT6G2la9pKtvuA/e+zlwzZ+u7v5zRGaO76Smlym8Z7rPeNidiO
         7+HZxtaiN1S8xHbJPY8vgj5owm3EuFyurPaWlYDn3LogjzeR63qg3DyLZkl5vOi/1S9d
         rRwJMaJXDTDbKu+3OQ3/P6pUE3ISuGL/IPcGhRI9CLf7j3+TJPkrQyt7LAWMXn12QGa8
         RAFD+vroYRNjSeKqJTeYjryT/n9Ros3zB5NdF2MD6kQxqLJpwVU+zvOYUd5qcUoJb07F
         deNGoHoURCzWtHDS5EqOlRTerfiwG8e8Dj1L3lHKiqdy/4Ymnsdien/3qX0czzpVKPY8
         QdKA==
X-Forwarded-Encrypted: i=1; AL+hErHjmgNDSc6oTbmYv4+k5furG2rP+mN17QhD3emkurMONswuDC8wV/nn9C2klx8+2GZtoGUvt6WFpKnW6g==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6yP02znQfCqGvwICoEAjkxoE5HxOJxAZf2ZLNlPS7sI2H8Q25
	3R5lqRgNh4x9VzjN3hDyk81FXHlj7LRzjroWT2lilJ6+9y6IPDeFGOF1AQuTPApC
X-Gm-Gg: AZFdTZdOMXhWik+xpNbFD0o6uVHNn0cER9bRhikIECZbIXgs4unOKCzJYFLoK9TTkNA
	xAb7Y/XQVDIbeXdutqJWGZmohyO2DOA53S6Obl8lNThvroO+09LMdy1J3fcFJp6I6ML2QtkgKDB
	vLQqD5o8Yc2XgFzZszv7bBIJaCTdz/P0x2u7Uy/O7hFto4xxL8XbiJQ0eyrguX94kaqcOOXiH2v
	PMBU1e1kbdLYdlLClsY8XDsYfNwrcE46Bd1B2sS7MnXpniqQ4aI4GpLVByxdkJzYrWE694G1OaI
	iRZlqW/c8Y0N1UBpPqu0Zhon6jUX/UJauaSMIydxjdM0Oc9cgEpf1okMnXC3bQuelJYyzItPFg1
	A4LoxMBsPbdQa23AEa8F9fvSwgtenetyoJAtUdkShzxoctn5LxDj2UYaY9sdX+5eBkXs8sUf5rd
	iZyyosX63XCCC532zH1qTem1K+kg9v/nh9zrbEM/BSEBIqHajyy6kCK1clN1axkVjpRX0Bflp+y
	EVsLJPReyJeYgMEi7aySCQG3cJt3MK2agP8CTk2UDe2wCGF8HBFiCz5DU5anTbfqw0UNJFN09nR
	Al7Y5WyV2G6NH0oXszoZf5VskHdTTvkpSRmcsWcPYY+Es7d4p6rwyd1zSXHskpAWtWBmHidCIPq
	bz7GaHryzW4qRkh5NYRk=
X-Received: by 2002:a5d:5d10:0:b0:4f1:5816:3454 with SMTP id ffacd0b85a97d-4f1581635acmr10885803f8f.4.1798370943940;
        Sun, 27 Dec 2026 03:29:03 -0800 (PST)
Received: from laptop.internal (p5b38b499.dip0.t-ipconnect.de. [91.56.180.153])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm12172295f8f.4.2026.12.27.03.29.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:29:03 -0800 (PST)
From: Fabian Lippold <fabianlippold1184@gmail.com>
To: Hans de Goede <johannes.goede@oss.qualcomm.com>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 0/5] v4l2: Add v4l2 mode-list sensor helper/framework
Date: Sun, 27 Dec 2026 12:28:52 +0100
Message-ID: <20261227112902.73963-1-fabianlippold1184@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
References: <20261226114140.45586-1-johannes.goede@oss.qualcomm.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Hans,

as promised in the OV08A10 thread [1], here is my feedback from
converting that driver to this series.

The conversion was straightforward. The driver went from 910 to 546
lines, about 300 of which are the register table. It works on my HP
Dragonfly Folio G3 (IPU6): streaming, the controls, v4l2-compliance
and libcamera. I tested with the helper and the driver built out of
tree as modules for 7.3.10 (the helper needed a one-line adaptation),
not on the base of this series.

As with the driver patch, I used an AI coding assistant (Claude Code)
for the conversion, the tests and the code reading. I checked the
points below against the code myself.

One real problem, a few things I noticed while reading the code:

1) Sensor stays powered between streams

With the 1 s autosuspend the sensor is still powered when a stream is
started again shortly after the previous one stopped. On the OV08A10
such a start delivers no frames at all: with back-to-back starts
every second one fails (the start after a failed one works again). A
start after the sensor was runtime suspended always works. My v1 did
not use autosuspend, so the sensor went through power-off and reset
after every stream and I never saw this.

What I tried before writing the register list on such a "warm" start:

- nothing:                           every second start fails
- software reset (0x0103):           no change
- 20 ms / 80 ms delay:               no change
- 100 ms delay after stream off:     no change
- 1 ms pulse on the reset GPIO:      works every time

So for now my enable_streams() callback toggles mls->reset itself and
then waits poweron_delay_us again. That works, but it duplicates a
piece of the helper's power sequence in the driver. Would you prefer
a flag in the desc for this (something like "reset before each
stream start"), a way for a driver to opt out of autosuspend, or is
doing it in the driver callback fine?

2) v4l2_ml_sensor_set_crop()

	crop->width = width;
	crop->width = height;

The second line should set crop->height. In the same function:

	for_each_set_bit(i, &desc->binning_factors, sizeof(unsigned long))

The size argument is in bits, so this looks like it should be
BITS_PER_LONG (or a smaller constant).

My driver sets mode->crop explicitly, so it does not hit this. To
confirm I removed mode->crop from it as a test (3264x2448 mode in a
3296x2480 array), VIDIOC_SUBDEV_G_SELECTION then returns:

	crop: left 16, top 16, width 2448, height 0

3) v4l2_ml_sensor_enum_frame_size()

	fse->min_width = supported_modes[fse->index].width;
	...
	fse->min_height = supported_modes[fse->index].height;

I think these should use supported_modes[i]: when
filter_mode_by_mipi_cfg() skips a mode, fse->index and i differ.
Again not hit by my driver, it has a single mode.

4) Questions / small things

- init_state sets V4L2_COLORSPACE_SRGB. For raw Bayer formats I had
  V4L2_COLORSPACE_RAW in v1. Is sRGB intended here?

- The OV08A10 counts exposure and frame length in half rows. I handle
  that in set_ctrl by multiplying by 2, which is simple enough, I just
  mention it in case other sensors need the same.

- desc->cci_lanes_mask describes the CSI-2 data lanes, the name made
  me look twice.

I will send the OV08A10 v2 on top of this series once I know how you
would like 1) handled.

Regards,
Fabian

[1] https://lore.kernel.org/linux-media/1ae751e2-32ea-49b1-ab23-d992a4b410ce@kernel.org/
