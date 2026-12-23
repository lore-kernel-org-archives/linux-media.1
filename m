Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047123;
	b=RN+cjOpEKkQwOtwWHCqw069SpDFrbnuH4dt+60WguxcVpHoPqDAbzZpfr6gXpIkv3wZK
	 /j/uz6/b8LUTg20PqWYRLVdiaU/PiTNWPRa99PXo64EZAmWnDXqVt0GOSbz9Lo+Gy/X28
	 ZNnVSrCq61oKMDG3LRajNVC1fhc9tD5AY/pHZIFqY0nm1HfeFJjrUYHA6Faj6f4ESuV/o
	 tBsfRjmQBGoKw6Q1hUzVlxuTY5dD4LLo/VUvcYLlfe25Tvv1GIAcENr9KKTOhK4xrueQZ
	 PP/vJ+/m0UgqNBwRYkfNpSWWW0Z+wtz1Ieo+Ed3RnE20F6/iKUuYeRJOOh4qX56ZM4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Y2lgfO9oHcZ8vt9w+kpzIw9cDQBzaJbpBwo3yxHZfl8=;
	b=Qy8/r2TJDeVJ3ZrtwYmh7JxaFk9i+4xdJB/K414G4mmX2/9peBcMSq9hT/liT5OJzhtd
	 YatJL2Vf+IhzH7/X+UEnlU6uGvqHzTQ9701rnxbSGOIc77mx7VZD0mbgl7d/iVXkg4n0R
	 D1S5F/ivC8r+xg6ON3sO8pJfT9KjAOO1uwnL34bQlWFTJLGtohx7hTVMLMKo/CUTvBqDM
	 fCGGd0VJC0aL/QhnfMjaV5VaZdUQ1+MPPT22awnjiNQGPeNiHFggLbb5MEQyRsecvg2WA
	 dUUpTz7KKZPkmMPvb9dyJfJdAE0fZzyc2PmKKm5Qh8eBUQgns8ujjlVo7hcg4h+wfpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLgr63AA;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3673606A338
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 17:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3673606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jLgr63AA
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso3667698c88.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 09:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798047122; x=1798651922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y2lgfO9oHcZ8vt9w+kpzIw9cDQBzaJbpBwo3yxHZfl8=;
        b=jLgr63AA30980Vi6bdpHpUZZlkv26MJc9MPGMLdnGr+Z3rM5dNF63Adwpzxzhetij8
         uGL19r365T4/qf5qVpdXnwowZBalcnZuD3bvTVzZSl4/TR1DB5yl1Ipt46pJXE1A70CQ
         DEl5RMQ6/Fv/rC2/h3Kl4gHQjDxzZ2Ds0Gqs37qorxaG/gn0GNz1x0D0qRu92EPw6Nho
         1sLKQ+kkYdWZf1SEFMqqRBFQWkL30v3ohAXlNsOtUTqFOUCLyX1VJ+z563NsnMU9HdWw
         BkHpXCir81UDPsFVBHsFU6YI6wGLXur8sgPnU6V8r7Pi0P0NC9U5xzH8AkdIBU0eIvhE
         VSBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047122; x=1798651922;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y2lgfO9oHcZ8vt9w+kpzIw9cDQBzaJbpBwo3yxHZfl8=;
        b=0xJ9fS6CPWGgBRxf75oQBtAgbvZuj7c1J+MhrbktdabVB3kyOH4ojhhml18thjYhDo
         UhKhHb674FLe/+xLBdETPDqp2Ud7LCVCC4J0bGJv6fFzeww7uDQ8Nl296Em3LiRDc7hU
         JF86kONfpeRLIPO2uNhyt9nHfBt6wRbmD+8XTRgd0+0MmK4Y0G6+D3l6jXaERu6BqFMn
         YOZHzEMidMFwo7cchEKJ9lj+24B/aU+Lgxr0V2bHx8+TRXg7I84aKJHhZLRRCgH4Q7JQ
         35etOrQbLejauzwxOKUe0UYzcFtJbilJj5pjTAiI9K3dTCPRDz0qnb1DcePpgZRD4jjV
         WRow==
X-Gm-Message-State: AB4q+uE1tR17reQXXc9OxXIhp6lz/2he8L/DXQ/Mm5O0CDqLPsd9YWLM
	sacB+iO0TdQc6Q7yq4U9SEx6nP4zH6hL74Gb2hfj48ZWrX/0lBcFvPHp
X-Gm-Gg: AZFdTZclPEgT4ScW+l2to8spK7IwQcnmhepESWpfuOuuhygkbYzpllnDWcd9lGXwC5U
	Sz5UW4K3xMnud+KXezm+mk2LtcsMthNNe9yjLf4ad1UaQKaBtcLMph0xDW5V/Q2IvFPd1lezTSw
	eS6NrnQ0kRbYuMhmflGDmBshRU0Jx9byQjosUl6qOdDRb6X8IpbO/BCQ7+YKJ5HQqx6nH25NxFI
	al1RlDxdZY1ARsA4xybw5Qa0oFRoU4su3cEBjMIJsZ0brH6DZkNQYHVMJgFc3AVA7n8BgHu3oE2
	DQK+falpexVLsBIa3KB7gVtItkzb7zwd7bQoUrOnrYS/CRQZx/XyqdvLmQ663/GVCLrn4kK8cUt
	eunILonXm3+fwzmibsNKaXm7i1muIs3s3GCEb980OG4zZhIUyZC/dxEsiCEIZElcFVf6eQoqBVP
	fY8nBk/QRQKp0M/O7Al2NXa5KaFUS+v8ZrRaJDmhyX7H5j4mIYRB6x41DcJS3+JklqQ67Qx4VEH
	Beyhi4om4nDROfWcpAkHNG0SdH+LYktQfD7sAAW7YSjvHSA3y28XG8i7zDzYN/zlolk/oVZUPuw
	mE2LneLclBA+mgwaKS8K6KHtcDp7BgO9BtEJZu3+d0PT/2/fX97Gs9d3TXbKV+OsmVjMOnMUkOh
	VbjmkarbV+Sl1rqs/SeiAKwNTmaggAqQ2XvYFKrXP
X-Received: by 2002:a05:701a:6958:20b0:1c3:b66d:e147 with SMTP id a92af1059eb24-1c9b7db1eb8mr5814457c88.23.1798047121876;
        Wed, 23 Dec 2026 09:32:01 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:c46:a473:cdc:7e2b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm47621922c88.8.2026.12.23.09.31.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:32:01 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
X-Google-Original-From: Franco Biasin <franconbiasin+kernel@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin+kernel@gmail.com>
Subject: [PATCH 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Wed, 23 Dec 2026 14:31:37 -0300
Message-ID: <20261223173139.3673586-1-franconbiasin+kernel@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Hi! this is my first contribution attempt. I'm trying to add support
for the rear camera of a Mi A2 Lite running postmarketOS. The bulk of
the work was done by Claude Opus 5.5. I read all the code and ran as
many checks as I could.

These patches add a devicetree binding and a V4L2 driver for the
OmniVision OV12A10, a 12 megapixel 1/2.8" image sensor with a 4-lane
MIPI CSI-2 interface. It is the rear camera of the Xiaomi Mi A2 Lite
(daisy, MSM8953).

The driver supports 4096x3072 and 2x2 binned 2048x1536, both at 30 fps
in SBGGR10, with exposure, analogue gain and vertical blanking controls.

Testing: on a Mi A2 Lite with qcom-camss and libcamera's simple
pipeline handler, on a v7.1-based kernel. The sensor probes on cold
boot, both modes stream at 30 fps, 20 consecutive capture sessions power
the sensor up and down with balanced regulator use counts, and switching
between it and the front ov5675 (which shares AVDD) works. On media/next
the series is build-tested only (W=1, clang), and the binding passes
dt_binding_check.

The board devicetree for the Mi A2 Lite is not part of this series: it
needs the MSM8953 CAMSS node, which is not upstream yet. I will send it
to linux-arm-msm once that lands.

Claude (Anthropic) was used to review the driver against media/next,
port it to the current pad op signatures, remove duplicated register
writes, make the supply power-up order explicit, check the frame timing
against OmniVision's reference driver in Xiaomi's open-source Redmi 6
kernel, run the tests above on the phone, and draft the changelogs. I
have reviewed all of these changes.

Franco Biasin (2):
  dt-bindings: media: i2c: Add OmniVision OV12A10
  media: i2c: Add OmniVision OV12A10 image sensor driver

 .../bindings/media/i2c/ovti,ov12a10.yaml      | 109 ++++
 MAINTAINERS                                   |   8 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/ov12a10.c                   | 612 ++++++++++++++++++
 5 files changed, 740 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

