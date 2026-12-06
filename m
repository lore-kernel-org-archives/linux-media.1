Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796585486;
	b=y0c1WJfGEsGmh5VNQIVaNrxMc0rbVMXoxuzZ55ngS7gYyTmrYrzzPUJkJgbVL9r6r95T
	 lruYpqquajLVrBIy6HkOz2WiQA+pQBL8wnrxwHF1rH7vqJKV53myWAjcFWy2tfOMh4O/i
	 KTkqm+H+e1226qAwQ5Se0w60bR83ue7S7y7oQqz6E50MBcy0IHfgIE4FbcJjn1dGsFAfz
	 H2cBSWHr56g/GWGkXpqfRrWJqIXkHUzq/1Sj+L430HYdbNKycEeryXs+hi8/2CDgWPmIn
	 L3+iijHbkS8YhglpIPG7BDwAswxMGGqZqWDIx+vu+lijaWShqwA45z3tTbTkSIdqiCw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585486;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=XEta7yoYrGf+l7Z/XNFb8Iwclvpw8U0HB85IyT4+biw=;
	b=N+vvQQhdFkjsk3Sjny4jdgWPnLnf7SHkY+hwuxKtW6et3Dcn+mMHwRgS0RCABs/oyAL/
	 9lsENGj3ARwrTI7vM5OAvyV/g4HMVCF8Hyp/x1vqQ5ZEwbgZV6wsfAwNO7ylDmmqMFSZj
	 DgTgv1R2P4f2I1pYwhWkxvX/8NbYQBFFfJE0xJsr9I/+qhMq++IcmYRQlAyHAVAkrwuj0
	 alqNgeGXQSexAKNBdt/JFcnUCGogvGz9cOiXB9040ASrUZ3D9OhM4r7ZWOv6m/DvHTK6m
	 3C2yal0Vm8jUV57mUIRaQ2nsSj+bw9mdGmP+oqHpnwrBMAvqbkPMBg5TwvvR8VWlMpw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CM5WhzF3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E146C606A324;
	Sun,  6 Dec 2026 19:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CM5WhzF3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796585485;
	b=16cSB7yarK+/5Kagc1oOj+dYGQ+DZ8wXs+CmqTHitREwvXQr429paIovDpg7t3uGAijY
	 65/FzPDTwJTl+2gUF5tT88qCM/xsZkiDoEPFpHYGr4WuE8K8ffYAqxkcIHGU2Xu5BpPnr
	 vsXAyc6dfrvwLMb0FZKyr1aLbqO94Nykcpn9Thmkm9hVMzzfRieP5d9RfgvDMhRDDXUQD
	 Hmz2KxC+LmggJn2LphyzlnxdUntGxZPGTI5fCHEsh5Zl90PQeTR3zYHkNGhs2lWua/mEW
	 2Oz8No7sqd8pu0J1ETPtvv+3wbqhQEN9+oGtdFWx7hF8pxLTXN7ZU0vhK54kOxprkDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796585485;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=XEta7yoYrGf+l7Z/XNFb8Iwclvpw8U0HB85IyT4+biw=;
	b=C9vH3Q2PZDGb33d1gh+hIlhmVqyfIqqfl7ond9uNSF34aoxKaEzZ87hFcQNtfY4enKfa
	 do3xXDr/icPFjCzyrJ5QjPRQtzm7W/oGzGQHNsSIm35Pr0wS36hdefkBnTphMQZhmShOG
	 8KtWS39xEBZX5GteUsWopB1V8U8kuv1PNUFoSgBn8vNxBYGq3wIH7lXptybZD5mnxe1fE
	 xR12lRW3rllZxQpve4na0nkYLfsrlKvBYMc3BSu2nmrz/Zq/1Joj1bhJbKORw95gmcyV8
	 ct/8mCKPajMOZ2Irn7teTqJ1zVpecFjtYRZlzpp7Llm5qR465cvrOE6sLC9jYzFecEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 428761F00A10;
	Sun,  6 Dec 2026 19:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796585485;
	bh=XEta7yoYrGf+l7Z/XNFb8Iwclvpw8U0HB85IyT4+biw=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=CM5WhzF38DKRfeqHiUPWWo/zhcdaTDDK7GSTsxO5WwoxhcJrn1Lzld9yh9EPVL7xV
	 +Xpo+mDomMrp2gat+cym5c9uwLM9ApYm52ON/38DwJV84XClRdkA0djdk5sNOUkuqC
	 mlnIKTXKzuNJxzJdysdC9HIY6NS94cn8zbd8iBm71MTAtCcvKH0C5z3jiOZUJQnVVE
	 Zxb8a/Kgcau229GTO2K4arpdP8CPYJWpToER6IGaLl60N7lM0cUkPuT7ZOhGfXv6Dr
	 b3i5x2gbiVQLJvoEVEwtltx36KLBAJ5y2KI5LMhqXoumaqhp81PDejuGWcaJUpM5J6
	 q1TfI7Sz1DBmg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id CAFB850897;
	Sun,  6 Dec 2026 19:31:23 +0000 (UTC)
From: Robert Ijtsma via B4 Relay <devnull+robertijtsma.gmail.com@kernel.org>
Subject: [PATCH v4 0/4] media: i2c: ov7251: software reset settle,
 autosuspend, and non-continuous clock
Date: Sun, 06 Dec 2026 20:31:21 +0100
Message-Id: <20261206-ov7251-strobe-ncont-v4-0-f4562c3cf5b5@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33OQQ7CIBAF0KsY1mJgaAFdeQ/jotCpYhQMVKJpe
 ndL3TTGuPzJn/dnIAmjw0R2q4FEzC654KdQrVfEnht/QuraKRNgIDkHRUNWUHOa+hgMUm+D7yn
 XGipu6loYJNPlPWLnnrN6OH5yepgL2r5QpXF2qQ/xNc9mXnr/FzKnjFrsGm2lZcDM/nRr3HVjw
 42UhQxLQ/82YDK2FWhjjBSVwm9DLAzBfhui/GEVk23LUHG5NMZxfAOpyEZlUAEAAA==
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
 linux-kernel@vger.kernel.org, Robert Ijtsma <robertijtsma@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796585483; l=3156;
 i=robertijtsma@gmail.com; s=20261122; h=from:subject:message-id;
 bh=YsSC14jVn3RXIZex0Y9HayCqPtXZnrzHaMIFLPqiRjk=;
 b=dCQLgebyc34TKck7fvDpMpG3WaDVMPdPOuwqrCSgl4P6vU1+Gje2PC6E3OqgniEVvTyiSYAYC
 JwUz9uJEX0bBzhMyeGvdhaMcVw0G9uVvNZ+FH1oD9K7VrdIkWfbBkLC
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
   ov7251_set_power_on() and sleep via fsleep(5 * USEC_PER_MSEC) before
   writing ov7251_global_init_setting[] so the sensor settles before the
   common register block is programmed.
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
Changes in v4:
- Use fsleep(5 * USEC_PER_MSEC) with <linux/time.h> instead of
  usleep_range(5000, 10000) in patch 1/4 (Andy Shevchenko).
- Collect Andy Shevchenko's Reviewed-by tag on code patches 1/4, 2/4,
  and 4/4.
- Link to v3: https://patch.msgid.link/20261130-ov7251-strobe-ncont-v3-0-cc706dd0e716@gmail.com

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

---
Robert Ijtsma (4):
      media: i2c: ov7251: wait for software reset before global init
      media: i2c: ov7251: use pm_runtime_put_autosuspend()
      media: dt-bindings: ovti,ov7251: allow clock-noncontinuous
      media: i2c: ov7251: support non-continuous MIPI clock mode

 .../devicetree/bindings/media/i2c/ovti,ov7251.yaml |  2 +
 drivers/media/i2c/ov7251.c                         | 46 ++++++++++++++++++----
 2 files changed, 40 insertions(+), 8 deletions(-)
---
base-commit: 299860c8390892ac175e8d3e13aa5b086c735dd1
change-id: 20261127-ov7251-strobe-ncont-188241b553be

Best regards,
--  
Robert Ijtsma <robertijtsma@gmail.com>


