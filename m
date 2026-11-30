Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796069446;
	b=39hRIe7YKsJp9UdJQjeClKPoY9JYswIj4CMHrSzeivwGu8z7NCME/3ry7MTX7th7XvGP
	 204D6LUaZvG3luICCKajwa6b7iReiz/clxqIco0JonAIuOzESYp6aAreWHdc9tSX+iWfZ
	 Cv8wuzEeLrF1CTTsHOV7NLtsc1bBMCCV1AAcxCLQRpnBgrDmod8zgkPQ0/1ROe0niFyDv
	 OpyX9i5sqk7NvmkKF3OySXXxYx7hG4Uwp6jf3IWcYmi1rHWozcOuxPM8kR4/USBlJLji/
	 Gry5Vm1Xbp9njGi+s7HWi/1wYORlJ5hfr8S4vFMSX8hpFTBdOkC5ysnt/W+Xcqvga7A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796069446;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=rZZN6UWPYZZbMlQ/MQlnxEy5JItWAuwfp+tZoRZWSWs=;
	b=qIxjsp/umBLpHRH8GJOtj95VSRXTafbjgJsi+OPZAygLFH79/GknP8jxXkllsP9D/iIT
	 fBAZ2ugnxuSZQjNiN50RTZJLPtxNamiQoER0vokk07cAl4/J7xZlRY/5MUoaAnug+kNXn
	 S+4y1qFey1izbojs5lUiVWarsOIHNjhmC2AStwjpwM9ghAzhJ6696oo1+rkOBCsgkjosP
	 KI+5xOwjAzNMVjfhh8BBmy+BoxzSEZ8/AFl0MYTivQLtuCoAiTGR1cMu/2aQYnoOaQoSr
	 0NRtsmbkRirX+X7cNjw2EsbEgRNkd9XWYM4ELPd9zLMoJSWz9DiXnSaV2GR4MMuRRWg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmEBTSoZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91C1A606A331;
	Mon, 30 Nov 2026 20:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JmEBTSoZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796069445;
	b=XF58/PUUruzWIy5WHPDIVnaSZkFoXZJcCs95rlCeFBMpl95aOZ0BvXDk1tE+R3fW06hR
	 39KQzoEdq0vBgaQYZx4Ug0IkpZjIcUeCAZ/voSFkRoi4YM2A/rI7PXIKJzcTY7Gt7i2QP
	 T1d0iuTakurFFDwm0RduJWhIxpSLaUZimyZ5IBZx4GWrUO660WgV68Y+rP0IhDn2YOjIR
	 7WQNhae41n0E2CDDUZTxzHnzwCAKjerSxiPswXLm7cPKioHg5NkgEQlPc66LcDCgLVONQ
	 qJP5cTRaHHiJP/HDSN79pPtqiZKhERRQbZLu/ZfYKK5cuEX+vNN938s3IvdD8NWG5hA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796069445;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=rZZN6UWPYZZbMlQ/MQlnxEy5JItWAuwfp+tZoRZWSWs=;
	b=WND0ZPwo5Tsnfktaly+2xGrP7onzzfSrYa+JXbCyfuU0ZL9oGpc7qgtoQos/b/GEwqyr
	 9/BodV8UDheuHhYtzVQEvXCVItl+gxIMi2O4Nd2rF5Vvw/0Pd1+i0ce7x1po/wyfeZWLW
	 QyVtPgz4wlT0t+w3CyLY6em82qfnMCS96rQGwvZlm9Yjdr1C1mwkSeunpFDnQM1aLJHP0
	 vaXcONTcIlCzLOhNkr+Oplq1wmwTnbTM7fDxap/xMmNFZQCxwdF9pq+/vuphNKFtj2jN8
	 6jea71q1aXIApoCVapUuHKTY1CArxv4XTkoAhQC/QY1eO66VzEo5cTa6+X+/d6D1eNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E752C1F00927;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796069445;
	bh=rZZN6UWPYZZbMlQ/MQlnxEy5JItWAuwfp+tZoRZWSWs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=JmEBTSoZXg14jq5Hu6r3uLB2IIT2l35fCz/ZcBEm9wPG/dMFqTJ9+S4/ooqFgYTK/
	 x8FfIn+YyhpPtWE9WZz5SCLPUrmm1P/j0RgeXmOFgz6GtRjE7icJQSiaIjOcukHx8S
	 pMdHcNkUvwtOPDN3kZkmJiL3lJNS2vi1sJ1ZjFNulf9ndzIGMWMeOmaD6QaO0i4TQ3
	 cSZpuaufxHwbaaDKuEMZP5y5i0T8j48R6ALZGqCfEXLNuy/T7VA95yukf/RHUJIpA6
	 Yw8y1ym+4pW3PeSbOqhkilmZbrVQoPGN7FAx8CrcDk3cQfmanGBkHceVHtjiotKjGC
	 jqRv0qC2pLtoA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4B9F04E9AB;
	Mon, 30 Nov 2026 20:10:36 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v3 0/4] media: i2c: ov7251: software reset settle,
 autosuspend, and non-continuous clock
Date: Mon, 30 Nov 2026 21:10:32 +0100
Message-Id: <20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw7CIBQFf6VhLQZuX+jK/zAuCt62GAsGkGia/
 rtQN10Yl5OcMzMTj06jJ8diJg6j9tqaBOWuIGrszIBUXxMTYNBwDi21sYWaUx+clUiNsiZQLgR
 UXNZ1KZGk58Nhr1+r9Xz5sn/KG6qQVXkxah+se6/ZyPPufyFyyqjCvhOqUQyYPA1Tp+97ZSeSC
 xG2DvHbAclxqEBIKZuyanHrWJblAyQyqiUMAQAA
X-Change-ID: 20261127-ov7251-strobe-ncont-188241b553be
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jacopo Mondi <jacopo@jmondi.org>, 
 Todor Tomov <todor.too@gmail.com>, Daniel Scally <djrscally@gmail.com>, 
 Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Antoine Pichot <antoine.pichot@gmail.com>, 
 Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>, 
 Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796069435; l=3326;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=UUisDJGggaLfrMHQw3kjDm4i+x+6DHjav/tyIDMfb/w=;
 b=UQaukK4A7a8DYztZ77zBVbakMbkL4jxj4DRn/8b8A3nx9d5b4zzWtNaSykJtXuagaGr9TVMho
 YXIjadXBNdLDR3yFWJy5SBtKK0tiSJCAEQbQ/yckaeg/in16OMc7A4U
X-Developer-Key: i=robertijtsma@gmail.com; a=ed25519;
 pk=qiDyKVqFicxFIR5sB5m+p9SWPKL2/+mMoiQnUx0C9P0=
X-Endpoint-Received: by B4 Relay for robertijtsma@gmail.com/20261122 with
 auth_id=1604
X-Original-From: Robert Ijtsma <robertijtsma@gmail.com>
Reply-To: robertijtsma@gmail.com

This series adds four small fixes and Qualcomm SC8180X enablement
changes for the OmniVision OV7251 sensor binding and driver, rebased on
top of Antoine Pichot's v3 OV7251 series [1]:

1. Issue software reset (0x0103 = 0x01) explicitly in
   ov7251_set_power_on() and wait 5-10 ms before writing
   ov7251_global_init_setting[] so the sensor settles before the common
   register block is programmed.
2. Use pm_runtime_put_autosuspend() in ov7251_s_ctrl() and
   ov7251_s_stream() so the 1000 ms autosuspend window configured in
   probe is actually honored across stream restarts (preserving the
   common register state introduced in [1]).
3. Allow clock-noncontinuous on the CSI-2 endpoint in the ovti,ov7251
   Devicetree binding.
4. Support V4L2_MBUS_CSI2_NONCONTINUOUS_CLOCK by setting
   CLOCK_LANE_GATE (BIT(5)) in OV7251_MIPI_CTRL00 (0x4800) during
   power-on when requested by the CSI-2 endpoint.

[1] https://lore.kernel.org/linux-media/20261113024059.1087031-1-antoine.pichot@gmail.com/

Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
---
Changes in v3:
- Add patch 3/4 documenting clock-noncontinuous on the ovti,ov7251
  CSI-2 endpoint binding (Sakari Ailus).
- Collect Antoine Pichot's Tested-by tag on patch 2/4.
- Link to v2: https://patch.msgid.link/20261128-ov7251-strobe-ncont-v2-0-9428bbb6347e@gmail.com

Based-on: 20261113024059.1087031-1-antoine.pichot@gmail.com

Changes in v2:
- Rebase onto Antoine Pichot's v3 OV7251 series and drop patch 4/4
  (V4L2_CID_FLASH_STROBE_OE) in favor of Antoine's strobe control patch
  (Antoine Pichot).
- Move the software reset (0x0103 = 0x01) out of
  ov7251_global_init_setting[] and wait 5-10 ms before writing the
  global init table rather than after it (Antoine Pichot).
- Drop redundant pm_runtime_mark_last_busy() calls before
  pm_runtime_put_autosuspend() and point Fixes tag at commit
  207f4162f1c9 (Antoine Pichot).
- Program OV7251_MIPI_CTRL00 non-continuous clock gating once per
  power-on alongside the global init registers.
- Link to v1: https://patch.msgid.link/20261127-ov7251-strobe-ncont-v1-0-cefa8c6c020b@gmail.com

To: Sakari Ailus <sakari.ailus@linux.intel.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
To: Jacopo Mondi <jacopo@jmondi.org>
To: Todor Tomov <todor.too@gmail.com>
To: Daniel Scally <djrscally@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>
Cc: linux-media@vger.kernel.org
Cc: devicetree@vger.kernel.org

---
Robert Ijtsma (4):
      media: i2c: ov7251: wait for software reset before global init
      media: i2c: ov7251: use pm_runtime_put_autosuspend()
      media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
      media: i2c: ov7251: support non-continuous MIPI clock mode

 .../devicetree/bindings/media/i2c/ovti,ov7251.yaml |  2 +
 drivers/media/i2c/ov7251.c                         | 45 ++++++++++++++++++----
 2 files changed, 39 insertions(+), 8 deletions(-)
---
base-commit: 299860c8390892ac175e8d3e13aa5b086c735dd1
change-id: 20261127-ov7251-strobe-ncont-188241b553be

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


