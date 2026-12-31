Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798734917;
	b=eFs6IhnlPi/rac8l38wLShAPts5It+ss4UfTY2zA3jKuj2zOkCYVW4EU/EDB3SuXx19p
	 pCu2cFiaFVUXZTYPwGcRiHWMNb3o53oUz3rI5fVvKZaKO6suAzLX73bU9fzGujvH6nVUZ
	 DEuBDsinXMEqNIHKI+HAnO8qk2kv6eiTvLulPPulCkp5Aw4swzZWB+8MwpubFlpIgH8Kk
	 2/3tU7wW9mJyHQR5noNRFDH8ijFZV5iYc4tiwqYksvzVh8w28Y4XOGa/7P3b2W7OXbgaY
	 +TmQnZQF5zDaxrKqnLiS6VatHoSZswlOKe4bPtCL/iwcqKn6jzm9F+U0RSBwpzoG/tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734917;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BO2tN49BHbpSU2dro9+WvgMnlnT06iH9VgY+LaINfXE=;
	b=WWy4SdxPnpVsx0sCE7YslmbApuVJmEjp7JjC5sU2f+17O6t8ObCxLDNNqpC1aVfKB3hu
	 ujXnib2sd5K0oStDZPotAFSjUZ3mKVAIdWw+MxIosqX10ZHowqSawXg2r2sPjIZ6Aru9D
	 X3JE3SUeYAJ/NWh6TWzXZ0wecuyFhSctdGbG6S7WF8egIue4B6YEJ8/5eiekFz5/7HkcU
	 mN8gqucLYMTSi11Zd/4czihyzH3WA5dVr4l1sx4jtE1oPXOI41zj9mnFaz/1jVH+1Vcmy
	 eTt36Ayu6CxPUU+ROJeHh7fvFNa7zWHL+pahDA3glop/tm9vhTGpoA1ZfcqxC2np1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjsSpnzJ;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5204D606A31F
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 16:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5204D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OjsSpnzJ
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1bd2ee5cfbdso12948660c88.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 08:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734916; x=1799339716; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BO2tN49BHbpSU2dro9+WvgMnlnT06iH9VgY+LaINfXE=;
        b=OjsSpnzJERUDK0tGoLFdkLz7HOB7s5BmZpsL90HZQjwa7PeWDWY/X+KL9+Y3gn0MDr
         rEXfUqFCdyfZ0QAOldO7xb9SyRVx2tPomjQyD2n2/rI+4RApB0KA9zy+8FTCaptWxSbq
         t9L9+6Xkp/hBJpAvDPlZVI5ryKI37twYkS9GyFtc3He0mjcGpOA7kQGqNL751fYTDDOI
         vj/tH/DA6UASkmzj7mg/pQTAuWFybrKGYT3NQxeCdv7v+EWwgGuWI7GdgsNyb/DZ6YzO
         B0Fqvwqa736wldY2N7iK84fNwx28cE3HzYPGYJbivuB//CUQ/Wtgxo6FXYOuqPDLMtbN
         baQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734916; x=1799339716;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BO2tN49BHbpSU2dro9+WvgMnlnT06iH9VgY+LaINfXE=;
        b=LJ60DLBNnP7OK4rMAu8vvrb9LE0oKSeppsXW0FqbKxUQrl+YjYdXq54vumY+7clntm
         +gclAOJpRtC3RjqqKj0/aSSjH+tP0KJg7eLge2ZWOwy0s5n4MAKdaGpZXi9qhbu/GjWu
         3pthRTe3gkbpr8kAK6wqsn7FuEUcKzEIXYVSWeUFoLcqE5pYWDVOzSt0xAZM9eUze6Gg
         lOtHU8in57e48GeVB54Agarw/qYvgxNEkTTeYvARAyhJbDBdEekH2YdmpLvDgBrM2MOV
         uXc5TqOKXzY4W+wvUqEkuMHmT/0wesaLwvRE3sQ37jytK8BtORchB/aYN2foWSBphlDt
         bQgg==
X-Forwarded-Encrypted: i=1; AL+hErFCSWftZ61oe7xgCu9P4OZYRjsv0/WaoySbDztvpnt14O5FLd2ktghlysUU1Am7QTYhocgi/CANp6ElQA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHr7mjdspofElFWE7CA+jumcvg9FD9a8iR7GbvTapy9KXUReMu+
	JJrVKfUj36M1leV6q6M4Xy7tHIudjkJijTrZSvGusgfl+odR0BDVVO95
X-Gm-Gg: AZFdTZeAuoDoemrN+j/uUM0lF+E5IlvyIWg+sPikmiCiW6KIrdthHbn+yBFOH4ZQxI7
	Goz7esKbwTA8wrBUAMx7H5nasWzQH07+KEmOH9icnc9jXUizARN/OymdE8Clh5RQUOesFkrrdKT
	T8NsLAVJ9pGMLcXEZceiesTBb0oU/JHi0rAR0eeIDFee0hZyBmEO7IncmwWWFGFh0a/Jgl1d/Mn
	8EFr/oKpDLp7po09cp/xScykQODCqwK4qh0FHxEKD7PrCV72ywCiXsiHpHoUMfdUbs6eG/AIJxt
	aZBx8mkGYOnjZ7BjlTjh6zcT1vasNFSCA9mvQe0acq1XktzBvmFNemIk/oPnrLO9xnj/oirL0Gc
	YxSUCPVfMD6l9pHpwRw5stuVY5ojsUfOG/mT4nDq85TU22vs+GVfWMtY76UvzP6pPzesRM9v1JW
	Ovhya9EiGcDU9enylrfrKx90fbaMeabgvtFQ8mpV7Oh+5te6FCaN4CLZ1OOIHXoaZ2GdbSKUbPo
	7vsK3+IDSfXiLmWeDGmz8aRZl4hb8NJsHpjddG2MdYg3niT1Pm9fV7dN1AXlOrLM1A2tou4wTzf
	SyLDf4ASkPdD4ewwb4rnfpfKv6Tyl+m/uwJIUyGZfiBPWDSS7/3h0VHqY6v0p9pNkSXhX7QNGK8
	v9nboYwTfPVDwrRY62w2ktNrZCiDFKpfoKA==
X-Received: by 2002:a05:7300:1345:b0:38a:c470:1ed7 with SMTP id 5a478bee46e88-38d7240d5e3mr11464397eec.1.1798734916163;
        Thu, 31 Dec 2026 08:35:16 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24c0asm54705107eec.18.2026.12.31.08.35.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 08:35:15 -0800 (PST)
From: Franco Biasin <franconbiasin@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Hikmah Gumelar <hikmahgumelar@gmail.com>,
	Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	linux-media@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Franco Biasin <franconbiasin@gmail.com>
Subject: [PATCH v3 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Thu, 31 Dec 2026 13:34:16 -0300
Message-ID: <20261231163418.609454-1-franconbiasin@gmail.com>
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

The driver supports five modes in SBGGR10: 4096x3072 and 4096x2304 at
30 fps, and 2x2 binned 2048x1536 (30 to 60 fps), 1920x1080 at 90 fps and
1280x720 at 120 fps. It has exposure, analogue gain, vertical blanking
and test pattern controls.

Hikmah Gumelar has posted another driver for this sensor, as part of a
series enabling the cameras of the Xiaomi Mi A1 [1]. I'm Cc'ing them so
we can agree on one driver. This one already uses the CCI helpers, the
subdev active state and the streams ops. I'm happy to test on the
Mi A2 Lite or to merge the work in whichever way the maintainers prefer.

Testing: on a Mi A2 Lite with qcom-camss and libcamera's simple
pipeline handler, on a v7.1-based kernel. The sensor probes, every mode
streams at its nominal frame rate, and repeated capture sessions power
the sensor up and down cleanly. Raw captures of a red and a blue screen
and of the sensor's colour bars confirm the BGGR order. The Mi A2 Lite
ties PWDNB high, so the powerdown GPIO path is untested, and the
rollback in set_fmt() can only be reached with CONFIG_PM=n, which I
haven't tested. On media/next the series is build-tested only (W=1,
clang), and the binding passes dt_binding_check.

The board devicetree for the Mi A2 Lite is not part of this series: it
needs the MSM8953 CAMSS node, which is not upstream yet.

Changes in v3:
- Collected Reviewed-by from Krzysztof (patch 1)
- Set vblank before the exposure range on a format change, so exposure
  is no longer checked against the new height with the old vblank and
  clamped below a value that's valid in both modes.

Link to v2: https://lore.kernel.org/r/20261230160959.4030891-1-franconbiasin@gmail.com

Changes in v2:
- Use my franconbiasin@gmail.com address
- Binding: make reset-gpios optional, add the optional powerdown-gpios
  for the PWDNB pad, use MEDIA_ORIENTATION_BACK and a 1.2 V dvdd in the
  example
- Add 4096x2304@30, 1920x1080@90 and 1280x720@120 modes, allow
  2048x1536 up to 60 fps
- Report the 4112x3088 pixel array and the crop of each mode
- Read the 24-bit chip ID (0x561241 at 0x300a)
- Add the test pattern control (register 0x4503)
- Handle the optional powerdown GPIO
- Update the exposure range on every mode switch (Sashiko)
- Hold a runtime PM reference during probe, so the error path cannot
  power the sensor off twice (Sashiko)
- Restore the previous format and control limits if set_fmt() fails
  (Sashiko)

Link to v1: https://lore.kernel.org/r/20261223173139.3673586-1-franconbiasin+kernel@gmail.com

[1] https://lore.kernel.org/r/20261127134507.125513-1-hikmahgumelar@gmail.com

Franco Biasin (2):
  dt-bindings: media: i2c: Add OmniVision OV12A10
  media: i2c: Add OmniVision OV12A10 image sensor driver

 .../bindings/media/i2c/ovti,ov12a10.yaml      | 114 +++
 MAINTAINERS                                   |   7 +
 drivers/media/i2c/Kconfig                     |  10 +
 drivers/media/i2c/Makefile                    |   1 +
 drivers/media/i2c/ov12a10.c                   | 763 ++++++++++++++++++
 5 files changed, 895 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

