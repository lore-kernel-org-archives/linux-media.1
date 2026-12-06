Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586007;
	b=zXWthiHFQI4RgGiE441FlAusJPCiQwyf7zJ0BXovUpu2P7J/WhedEWSm1wKMRWDOQZX9
	 M0t7BN60YmqYeSqBt2BgNt6/sGARMBam8/hB1+m+GUpo+Ig/G/Kb/XAkMcFF8TK6kY+GJ
	 CYHfJPQvpGBiKCCErDqhhhbY82jzx+fJtbO2t9414/OYTruhO4MwbcaWs2akgQ1IWqsDG
	 FhSGKHltKRNHALjuEcMpSl1OJnZwC5Vd7MLDA+wcuPAR4GPb3mZFA4tf0qzb7J23qB8RA
	 rGeVZEflMtqq4Jahz8teeWmABbE6PQmFxWtSDQIJa0Kquk+bawuHhUtnbwoR5TRB7Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586007;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XqusFCn94CTrCRek1kpbWg3QY1UNCfQZR6DN8RA05kc=;
	b=l5GA9gCSTfbsPJdwffsQyNFrpEMzgANsUNdwas18zEEU7w8gfSRoPy51c8gFFwxGJ2OX
	 mVwBOanevO1e6VEsIMARBuhMFB/unc/qJnphWNsrDrDoGQYaFsowOE6hBG4+w85T5Fi98
	 E8s0WsS5Vl0CBTSE+xRCz7Zo0D5oWT9jUwWykr+sjq35WItgJYZdZ2ItYR5T35g8JIQ3x
	 UzwTvmL3iWMc2u+dov1o6e0F/+VD0XyKFjH0cFgVZ0KpNhlwpITMTj/unTj8gkehDKyeO
	 Ulrgzibaj1SEtKpg+o3KG3Ci6i7KaUQYri8GRb7gEcOruPmygcqsJfpBk6rySpGyRaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLuwqCQv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38934606A330
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 19:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OLuwqCQv
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796586007;
	b=pJPv1ax6mpG6/hf5IDRRj0+QKug/hGrR2OkYrzm3EM+lehUXxrfqguHkm7ktsw0IE9Tk
	 C5RmnxosfLOtyfkQ/ShRwKJxmaefRG3Km7bXUKpPxdys8KKPtvhf/J1zoSK66UKBGMSMK
	 vZlfuUZsiw2HE/OZnnrjQCoz1Akb3BQKcRQnvPF+qcJeycvNmFu/7j7JRYP2BOlUSOK95
	 O2TlSWso5TvWrZeMTdMk0BAUUacRr3hRHCJptXQLV3ZnWHlyPDf6WOVTq4vbC6xl/4vKr
	 3zhuJDbzyIZb+WvgzByB8xXpMi9VqmE7rrgy8BwBLQfbbTotLKKkFLzRe0fZQXiepgw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796586007;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XqusFCn94CTrCRek1kpbWg3QY1UNCfQZR6DN8RA05kc=;
	b=gqU2LXrkWY8DLSscWBkCZeFlnWcnsNLUAA2R+9uhBetszm0UrJ/ikeavxduaRIhVoaoD
	 VsQxnwEjsMG8JSYdNHiHYFY4E9qJUt5cWFKdryK9Y9zhXSjC/+bgmDv9tQ0kF2H5f/S4o
	 dssGZdtOa8mA6m8wq7xbS/kPvD0Mgbo3Bb5i1uhIVd4R8Ln6fA/w960R3nPxCd6BIP7pJ
	 I9DFZYi97mMnt0/ssePjeFU1Ey/Rfi8YlQpLQlA4qwIdlSrwATFMKBq1DpJv8Bc83NxdG
	 KlScM2Ws2i1ZtYhTaIdZ9Ghzjs3JZFbvtOnR8zjsXhNa5gBoQNs48YOpc2UvhuppIkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7E711F0093B;
	Sun,  6 Dec 2026 19:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586007;
	bh=XqusFCn94CTrCRek1kpbWg3QY1UNCfQZR6DN8RA05kc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OLuwqCQv144Qwiv9oMZhCVALd5UnrtWnTrjymnVGybz2/dl6n+aSThQLVyMDQCKh5
	 nmGM0RLxxrt369ZBHOoxh3p2608bNQ5S3oeMn/axxUGus2fmCeDjJ8IBnr3a2FET2Y
	 RYoqe4QEhJqI7bTBq0qVi9M70uceLAQovBZ+l+LaW2l4z0quXL9Go1mVNIAnrLF120
	 szX8QwUSoFkqGyxNVkn+WkMXsWwH5T6k3JWMhRhR7GLAC1AO2PaG5PVFFciRe3Gyq1
	 hPwjuPyBuhqdWxi2DZVePuigAO9MOlTaOlzA44cOW0dA2+0irRNvNjFeIcoXWs9zev
	 EZV8hsKr0IRUw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5E94A508F1;
	Sun,  6 Dec 2026 19:40:05 +0000 (UTC)
From: Zack Eckersley Pallett via B4 Relay <devnull+zackary12389.yahoo.co.uk@kernel.org>
Date: Sun, 06 Dec 2026 19:39:45 +0000
Subject: [PATCH RESEND 1/2] media: mn88472: ignore PER readings with no
 packets counted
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
Message-Id: <20261206-mn88472-stats-v1-1-e780bef4eaec@yahoo.co.uk>
References: <20261206-mn88472-stats-v1-0-e780bef4eaec@yahoo.co.uk>
In-Reply-To: <20261206-mn88472-stats-v1-0-e780bef4eaec@yahoo.co.uk>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, 
 Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796586004; l=2275;
 i=zackary12389@yahoo.co.uk; s=20261206; h=from:subject:message-id;
 bh=A+8eoQXCf7IdU8L2HPIrG8nC0CuPGodT2lnS0F9KcqI=;
 b=rX0bWw3UzjK1cEpcGhpSG84TKQvlvLIrV4BjPugoAjVcbunnf2ky3D7gQEX6IkFwBVc8aW/Wp
 9R079LN38/LCEsRPInjLMiBoKkgVOcC2RIQVS9EHGiciT4xvWbfqzit
X-Developer-Key: i=zackary12389@yahoo.co.uk; a=ed25519;
 pk=yRSeMhBHcIKS4OJ9N5oEFPFHnV/c552TaZ1tgN95lzw=
X-Endpoint-Received: by B4 Relay for zackary12389@yahoo.co.uk/20261206 with
 auth_id=1768
X-Original-From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
Reply-To: zackary12389@yahoo.co.uk
Content-Transfer-Encoding: 7bit

From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>

When the demodulator has sync but has not measured any packets, the PER
registers 0xe1-0xe4 read back ff ff 00 00: 0xffff errored packets out of
a count of 0. mn88472_read_status() adds both halves to the DVBv5
counters on every poll, so block_error grows by 65535 per poll while
block_count stays put.

Seen on an Xbox One Digital TV Tuner (MN88472 + TDA18250) locked to a
weak DVB-T2 mux that delivered no transport stream packets:
DTV_STAT_ERROR_BLOCK_COUNT rose by 131070 in 4 s with
DTV_STAT_TOTAL_BLOCK_COUNT unchanged. On locked muxes that do deliver
packets the registers hold a 512-packet window (count 0x0200), and the
error half matched the transport error indicator count measured on the
TS.

Only update the counters when the packet count is non-zero.

The register readings were captured from the I2C bus, and this patch
was drafted with an AI coding assistant (Claude Code).

Fixes: 0fc66c1949f9 ("[media] mn88472: implement PER statistics")
Signed-off-by: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
---
 drivers/media/dvb-frontends/mn88472.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/media/dvb-frontends/mn88472.c b/drivers/media/dvb-frontends/mn88472.c
index 42b78b9ab..5f6d9a72c 100644
--- a/drivers/media/dvb-frontends/mn88472.c
+++ b/drivers/media/dvb-frontends/mn88472.c
@@ -181,10 +181,16 @@ static int mn88472_read_status(struct dvb_frontend *fe, enum fe_status *status)
 		dev_dbg(&client->dev, "block_error=%u block_count=%u\n",
 			utmp1, utmp2);
 
-		c->block_error.stat[0].scale = FE_SCALE_COUNTER;
-		c->block_error.stat[0].uvalue += utmp1;
-		c->block_count.stat[0].scale = FE_SCALE_COUNTER;
-		c->block_count.stat[0].uvalue += utmp2;
+		/*
+		 * With no packets in the window the chip reports 0xffff errors
+		 * out of 0 packets. Skip that rather than count it as errors.
+		 */
+		if (utmp2) {
+			c->block_error.stat[0].scale = FE_SCALE_COUNTER;
+			c->block_error.stat[0].uvalue += utmp1;
+			c->block_count.stat[0].scale = FE_SCALE_COUNTER;
+			c->block_count.stat[0].uvalue += utmp2;
+		}
 	} else {
 		c->block_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
 		c->block_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;

-- 
2.43.0


