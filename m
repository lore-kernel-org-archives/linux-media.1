Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741370;
	b=5fb0i8/Pq7baXaZ/h+QcNGO5c+g8fMrG9QSkIgk9DP/tpItiHgq3dJ7zYeFcr8ZE7/NZ
	 sfXG622WfaDtxx6MHia0mqaq8poc0Cy+Fdc8Uqs2H4mq/2JM1T1AxKnA4xGhEc+cx2L6O
	 ja8r1/tWUCgeBvvpsAuvp7GNr5MyWdfCEjqF2CaZtfdkfRTrppjbnZxzJvlDS4nxwxG9T
	 hbCdUP49ukP74L7ElZ6Sa/Cjjf2ivdVmqc90SlJ5gtRNRynhKkocNNBg4+CQn9609X6H/
	 SUmHc3IftVGpzh0VYjhhb5ks+vG2KJ/2nGIe1IyQjBtwA4++EGsT/03tl8F0kZS7pbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zLu9B8h4u4kR3ijdZR8etQlNFimB+sjZOMVkJOdXPl8=;
	b=nkeJiO0CbqZM7SCn8PSFYMomxuEPgP3nE92Pvthbq2A6CQrGFsVngJpIuZaYdYPMOzGR
	 64fqed1LmQmUUsnzfTVd+Pw7tB+7LUkuEWcao6XVb/Rg46pmj10fTTRscYdEpQy13L8Pa
	 /KNqfslXrIthZKJgU7oStd/8sF4RBshNT3elxaWfmwYq3AtDZTQ98HFGLw2iwzd3KgAz+
	 T9GS1aCbZyNLIuEEezTn4kUVhLTsphDvyTmXb7UPSVJDsiUBE122yWE1wXcnfk01/CSk5
	 NPdpNvzvPVzm1aEWdimfLs3hYDd31gVVlZhr0B+TuXcwMGIhJXFS3mrBUCUOc/k0BRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Cgd8lag/";
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D45C8606A684
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 18:22:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D45C8606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cgd8lag/
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1d6231bbce7so5263463c88.0
        for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 10:22:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798741369; x=1799346169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zLu9B8h4u4kR3ijdZR8etQlNFimB+sjZOMVkJOdXPl8=;
        b=Cgd8lag/ZHdOZf5TXy94y3vKHfMPvWK8mo5TKAfl8M2iBgevLsGMAuGmcXSQp3/Rep
         ywNIiWbvwwYkWyJRQzEMiJnd7F6+MNGZuRc2K90YQyTXz3l2GzvOg3dj4pY05B2y6kqn
         Jxb4xluqyXdStMhBCyVdlevmnP8Otj0EgFVvS2qpy3stqGj2/Ff6YFNRZLo6PglaFBuI
         GR80zbcATUa07r0tSD8pgVP3QSCT2Ejb/AAFOzYmEMo8EV9jb6FoglDsHG11mrqUjWyG
         Le1pWbTEUKdfnBK67BKWcrsA0HJtlVXmTE07CVv+ibWPzzPGmg5eiM0xWkJbvdqyVINV
         /mgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741369; x=1799346169;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zLu9B8h4u4kR3ijdZR8etQlNFimB+sjZOMVkJOdXPl8=;
        b=RRu0lCsXnGdalMgv+gngTiILDfpylT5cS5pWgPqo/EnYnDlIfdUAjUzFhEUxzRGmUl
         nuwSRs8hawu2knuEUfgMY1mJntF6E3EM5eZG57v1iXfx1sZnLCql0Q7tvlFbRfO+DbcR
         Z7RyBIUnQkxztRTD2gv7+J6X6rrzlkO+hGqyl1OkDD99ln0UjfrPEXv4vQYFY+0EB4JH
         xGeI49iNo79CXeH1wggJl0U6MUBjHMyDzGm44eeR5ziOU2MGSUbcRWKhk8nxDXNSr+ho
         HFeI0KppUE2vDRy77toOc38e/X5dIk7LuNRBWTzLG8Evs2QSrIGDpZnmdU4P/poGAKqi
         JREA==
X-Forwarded-Encrypted: i=1; AL+hErExe+tA9IFsnXc23K5ZPWRYUGRs4fApQhwPT9sTAZH1zA4IqrRu9aA04wZqPy31dc7AsyPosYYySaHhrQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGqDIVEyZf/NPE7expbGIvkQwOSXtylteu/+eKIS4WPXXPApmV
	AxGsp5bF1gWnoxRG/qMZbXfAPSbTQrnhAvipiDm/RMWEkAP6iDGZUyPx
X-Gm-Gg: AZFdTZe+T8oauFHT4vElaSYZa1GinotYOZThoeO4JM+k+LYTSzvUVo3nGhcPVjiGbye
	QRO0r7dBD4F+uS5ckap9NeLWs2Hzoh4qMuHQ6AQaQszwAjyrNVqi2Hu+uF2RxnQVHbs5v90g7X0
	+JFo6S6PzwqSoI6wWHcNPO2sNnV55Z6xz0qpJamDbJrUF5eANPkhze/DHm9LE3N+aii9g9XRfSj
	laWtG1NHrR53B11byCdhUdLAZCOTT8sbqXiYeUukxwFJxv6Z5vQRnrcOKC70g0noXUZ+n9J5BHo
	ldQbW8G22liudhZa+8W5cz8ATtBQQE5tTkRj+D91BfQ415xfWe1NaTouzf2GMvZIKz0pWwWSXe4
	ICwOQDH92rSWmlsS2rLER2gUMHQN4ma/e8FYze/MWLryOePFcnC8amgwMnwdxPRdbZbejz14/17
	6ovAAWVYbfX/rveSHVox9uBvLU07vL7Vf9ONBocTb0uSrQAPt8BGaeMaHMokCWyyf1oKBmmBjzm
	ctpczWqggWe1JU4abxpsioXSbGVaEhJkynWDnPlHZ1z6jC5m3/wDOHZlEHKGHGniCTmlXcsTLy6
	VjKaiATN3W/82nCCh8+mIBNBO0U4RVGRMFHYoH9xbSqDqoYr8Yw67J1/hFfra9hL/q37Y1Lt2sR
	wShC86dubkcc/hnUb8FSS27IMBWX/erAeFR8=
X-Received: by 2002:a05:701b:4509:20b0:1c4:cf99:8beb with SMTP id a92af1059eb24-1c9b7414440mr26547938c88.11.1798741368784;
        Thu, 31 Dec 2026 10:22:48 -0800 (PST)
Received: from theseus.tailc17344.ts.net ([2803:9800:98cd:8e7c:65b3:7295:2197:5836])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm109287368c88.1.2026.12.31.10.22.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:22:48 -0800 (PST)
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
Subject: [PATCH v4 0/2] media: i2c: Add OmniVision OV12A10 sensor driver
Date: Thu, 31 Dec 2026 15:22:29 -0300
Message-ID: <20261231182231.675655-1-franconbiasin@gmail.com>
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

Changes in v4:
- Use runtime-only PM ops in place of DEFINE_RUNTIME_DEV_PM_OPS()
- Set vblank before the exposure range on a format change, so exposure
  is no longer checked against the new height with the old vblank and
  clamped below a value that's valid in both modes.

Link to v3: https://lore.kernel.org/r/20261231163418.609454-1-franconbiasin@gmail.com

Changes in v3:
- Collected Reviewed-by from Krzysztof (patch 1)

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
 drivers/media/i2c/ov12a10.c                   | 771 ++++++++++++++++++
 5 files changed, 903 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/media/i2c/ovti,ov12a10.yaml
 create mode 100644 drivers/media/i2c/ov12a10.c


base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

