Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796672608;
	b=p1Y7UeRT21E8AaqNy0XT+K888RfFplEQptV3wzpaIn7YELPkbWb7/4QfIvtz1wUMBdDQ
	 J8ST18LKvyFa6z8ScN7XeM18kajxkrK6yTGDGhr2Vy/2lE87BKXu5j+urt+GXiZoVmmB3
	 22kOuzAZmaV25+8t8gOdwmTL8JctS7p8HyBZf89C6ioDVWhg7vQxHN7difJD55g7J8SaJ
	 tp/eAhfoG7d+qEPmQGGkFF7zn/140wVJoC2i/lO5CwEBTpJ4nMs9j6Ocq1uth9ZxcEs04
	 MWyf0VfI4gTEI3GPpOF0fTpbImME0d/Xrr4awbHWlujbL1cfp+CYtCIFPn+I2JAvb6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672608;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UIlZEncQftVk7HjcxawhUGvq/aBA+3uxqheWkT3EumA=;
	b=AbW7W95EBWuQ+up4MBndOY5j3+xYZT5aMYOxHWhRWp5q75rRoKvaJ3/5gtVkwsAaqx2t
	 uuTAM7wKT81Rs/imBMTLT7/Z7mkBd5saZ067YeE8cq3q5FcqJuadccR2kigFQYjbKuAW9
	 GZJt2212u07MH0iLOXEotZCR4pWWTCZ/2D9OQjnVaQ8x2Iu47P2+2hspotr+NnFnr97qy
	 mzv3PnDQmxGPUbhWTsMZJkSBq854sckd1coi5FfKS1aKwN8CDdneCbXyujwkfEtEllgZ6
	 h/RNtRSYoDOQTKzBsXbCkjN4+/mK9oWBz0mQU1gKmZwNjQNBmfxoZNuSmZvln7Cklgw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="QouKA7/k";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CFA3606A31C
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 19:43:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QouKA7/k
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796672608;
	b=3SlE8s8rBL5oeLJcEUSdpVHaJqFWQtNvyFG1Smler/Qu1x+OBsH6JDzqNcisFSeiF8uC
	 ZH8XiplOh1yJMJAjmWmaY8JKA3OJk46CCf5w1+Jkf1ycnFbEvbOJDDpse99Uvxy02J602
	 oRsgGRtJ+5+cJ+rwsLVLS5YSvFGxW2YXP1VCZIHIK4Jy9+XRLvNH1XbB2YJQtlXDpsltL
	 LEy6yfHd2F46LZSsudxlJdudICPnY8FLLNZJ1XD6cm6vrypfAo/IlZFwLX/JD880Flkfz
	 NsvwL/gk0y2j9onj6MZzPV/a/iJbW8Vy12Z8Qphl4G4ZWMCLpk6viDDfREIeMLEiCHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796672608;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=UIlZEncQftVk7HjcxawhUGvq/aBA+3uxqheWkT3EumA=;
	b=sj6OQpZyiO9RGeZ9SwYBseoJIyryXtDmxOC+SDUx2AgGPC6mDeix3xqWuKFMrVkABaZw
	 cJ1Acs+FPzqnR9QmWvM6HOXzc5NcV1z5wGTi5gowQqPL+8+L7wyS1nDA1YdMxNmDfi8Wz
	 VUe5vYt2L8B0GSVOECeuwM72hg201ezeU08WbK+cx8Jv21DizuKX29C/byMEJTATHGPSX
	 G4n+UlDZgZREhmrm1VEqxftvk4+7/yxaHPv8KcULnm8fbKoy6/OVlQthZavTOtcD20lzS
	 yKGXpZgvqAwGJPUUR5SrKUrEng8qFk5leL61Z60B6ycXAtWLD0laPZ3ut4gJgu5Ducw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A28FE1F00A17;
	Mon,  7 Dec 2026 19:43:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796672608;
	bh=UIlZEncQftVk7HjcxawhUGvq/aBA+3uxqheWkT3EumA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=QouKA7/ksCEM2xIo0E2aIiCo7I5KVJVSD74OXl2iv2QOLs0KcKL1jQ7dsw7BIODsW
	 5+kiIv43T9J1W5KOEweQZCOLnzd9JsS0Upof/djqRQo6a6wYPHDa+GP2WbTq6HjOLr
	 QvHqzqBhg04kOtmsb7jBvOTH7BKIs4A7iF3cV6nM4TP35nhjfWLU6ZZGUIxenEf7w9
	 BNXWtkn7YHd6hT2I2gh4Ms07dtcMfLLCV3nJ/u1ZsZjKB6262BlMzq6VQDfp5wduot
	 KSosW1BFlusYLnUjErwM21sdNk4XzlC2rALJXAop88Wd8gNog2/W/FRFScBc5xbgUC
	 /lXomgTsnyKFw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F288A50EB2;
	Mon,  7 Dec 2026 19:43:26 +0000 (UTC)
From: Zack Eckersley Pallett via B4 Relay <devnull+zackary12389.yahoo.co.uk@kernel.org>
Date: Mon, 07 Dec 2026 19:43:12 +0000
Subject: [PATCH] media: mn88472: stop the firmware download spilling into
 other registers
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
Message-Id: <20261207-mn88472-fwload-v1-1-3f95fc35d2b0@yahoo.co.uk>
X-B4-Tracking: v=1; b=H4sIAE8MF2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwNz3dw8CwsTcyPdtPKc/MQUXQPLZCNjy0TjVBOLJCWgpoKi1LTMCrC
 B0bG1tQAhSsD9YAAAAA==
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Benjamin Larsson <banan@ludd.ltu.se>, 
 Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796672606; l=4561;
 i=zackary12389@yahoo.co.uk; s=20261206; h=from:subject:message-id;
 bh=Lm1l6TQGEfeaIDjGesZzBylvfmePDPVSODSRUwcLI4U=;
 b=VZHdtP7NuN312EyAgfTc+lQszuoFKaF9oOFDrjCVDya+zN56nUc6eVpGAcBCZEgYM3IAnaBwy
 GnQwGjx/3zxDVILms/vAPlwZ7f62OqmqMU8cMOroV19u7sYBdfjIQ0h
X-Developer-Key: i=zackary12389@yahoo.co.uk; a=ed25519;
 pk=yRSeMhBHcIKS4OJ9N5oEFPFHnV/c552TaZ1tgN95lzw=
X-Endpoint-Received: by B4 Relay for zackary12389@yahoo.co.uk/20261206 with
 auth_id=1768
X-Original-From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
Reply-To: zackary12389@yahoo.co.uk
Content-Transfer-Encoding: 7bit

From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>

The firmware is written to the program port at bank 0 register 0xf6 in
chunks of up to i2c_wr_max - 1 bytes. Unless bit 5 of register 0xf0 is
set first, the chip auto-increments the register address within each
write, as it does for any other register. The rest of every chunk then
lands in 0xf7-0xff and wraps to 0x00-0x0a.

Two things go wrong as a result, and neither is visible to the driver.
The parity flag (0xf8 bit 4) is clear, and the "already running" check
(0xf5 bit 0) passes.

1. The firmware never starts. Under the current driver, on two Xbox One
   Digital TV Tuners (DiB0700, i2c_wr_max = 22):
   - 0xf1, which the firmware's main loop sets to its revision (0x22 for
     dvb-demod-mn88472-02.fw), reads 0x00;
   - 0xf9/0xfa, which read back its program counter, stay at 0x0000.

2. The DVB-T acquisition settings at 0x02-0x0a are overwritten with
   firmware bytes. They read 10 00 c0 07 d5 26 1f c0 07 instead of the
   reset values 80 ba 91 40 e7 26 ff 1b 09, and nothing writes them
   again.

Panasonic's own driver, as shipped in several set-top box SDKs, writes
0xf0 = 0x20 before every download. With that write first and Linux's
unchanged 21-byte chunks, nothing spills: 0xf7, 0xfd and 0x02-0x0a keep
their values. The firmware also starts at once: 0xf1 reads 0x22 and the
program counter runs. Without it, a download that does run needs one byte
per write.

This has been seen before. In 2014, single-byte writes were found to be
needed and the parity check was found not to show it. In 2015, a smaller
chunk size made the download work on an Astrometa stick. Both were
treated as I2C limits. This patch keeps the chunked download and adds the
missing setup write instead.

Tested with this patch on v6.8, on a cold Xbox One Digital TV Tuner:
- the driver's own download starts the firmware (0xf1 = 0x22, program
  counter running);
- 0xf7, 0xfd and 0x02-0x0a keep their reset values;
- DVBv5 CNR reads 24.8 dB on a UK DVB-T2 mux (32K, 256-QAM).

With the firmware running, its adaptive control works as the vendor
intended: P1 search, interference canceller, LDPC iteration limits and
DVB-T filter modes. On the author's UK DVB-T and DVB-T2 signals, a
side-by-side comparison with a stick without the firmware showed no
reception difference either way.

The MN88473 driver uploads its firmware the same way and probably needs
the same change. It is left alone here because no MN88473 hardware was
available to test it.

The register readings were captured from the I2C bus, and this patch
was drafted with an AI coding assistant (Claude Code).

Fixes: ca25cb54ace0 ("[media] mn88472: Panasonic MN88472 demod driver (DVB-C only)")
Link: https://lore.kernel.org/linux-media/1417990203-758-2-git-send-email-benjamin@southpole.se/
Link: https://lore.kernel.org/linux-media/1424337200-6446-1-git-send-email-a.seppala@gmail.com/
Signed-off-by: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
---
This is independent of my pending series "media: mn88472: fix PER
counting, add DVB-T BER" (2026-12-06) and applies on its own.

In short: the MN88472 firmware has never run under Linux. The download
leaves the program port auto-incrementing, so most of every chunk lands
in other registers. One setup write before the download fixes it. The
commit message has the evidence, the history and the hardware test.
---
 drivers/media/dvb-frontends/mn88472.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/media/dvb-frontends/mn88472.c b/drivers/media/dvb-frontends/mn88472.c
index 42b78b9ab..3ef78b832 100644
--- a/drivers/media/dvb-frontends/mn88472.c
+++ b/drivers/media/dvb-frontends/mn88472.c
@@ -428,6 +428,17 @@ static int mn88472_init(struct dvb_frontend *fe)
 
 	dev_info(&client->dev, "downloading firmware from file '%s'\n", name);
 
+	/*
+	 * Keep the program port at 0xf6 from auto-incrementing the register
+	 * address within each write. Without this, all but the first byte
+	 * of every chunk spill into 0xf7-0xff and wrap to 0x00-0x0a, the
+	 * firmware never starts, and the DVB-T acquisition settings at
+	 * 0x02-0x0a are overwritten.
+	 */
+	ret = regmap_write(dev->regmap[0], 0xf0, 0x20);
+	if (ret)
+		goto err_release_firmware;
+
 	ret = regmap_write(dev->regmap[0], 0xf5, 0x03);
 	if (ret)
 		goto err_release_firmware;

---
base-commit: 55b53566aca7ffffa2b0447ffc02e6b1dabca634
change-id: 20261207-mn88472-fwload-09c239a3e48b

Best regards,
-- 
Zack Eckersley Pallett <zackary12389@yahoo.co.uk>


