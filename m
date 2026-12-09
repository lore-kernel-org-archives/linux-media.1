Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793023;
	b=AgiS9knNLbnO1bVeG4kTp+tGZiofnrw6WDMZI9Yyubws75jlrqFcXRB2t0UzAJLpXkJh
	 R7btg3OI4IsRz6EMTqPo9WSbD0yvpHJDK3/y1MSVuMr1ddEqVK5LFUEsoRurOF3V5J5pl
	 4sVih+X3xlw1fGDoeYvWwRsoBqArl9GuYChFJ5KBxXclVyDK9aj1z9WGUhAqfQEoA1Egg
	 +yVQxjgR6dYIjGnjS4dRxZcNebHaenJdeZsE/YIIP6TsjaMY2KZ3diVDxeFcBW9YHUWrq
	 T+/I1dGbtQwjCCwHi2XxE2K2iAiF4/3OhCi48WFp74I/kZ1Q4NK7/CSsi546kqKRGOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793023;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJRI/UAS8uFFs6eeTrONghbJUbo/vXNhSchrOK+9xCk=;
	b=ELxGzbPXqC15PqhHfEcnfwmQQTp+yBNr8Ao+wqrTj7UTy9x1ygwUxeWZRnMSWRFbHjtd
	 g/wBpZ0ES2lreZjPAQmAlsbSr59q4SMoqoxwWY69Y+m01GNOxu7Qb9EQhVODk6toLINvJ
	 +akPqT48XGlXhiPaly2efKaLj4d8E7fjux3XKEMJGcSkR7ahZJWZl0eMcktOfz5U59OMg
	 701xhaXPwPFiKWlfJ5wmaw8yzYCET76x/FygmC3Z0GxBjuGFraTvRAmeJ2mI5Q8tVHpzf
	 c7tELY9eXNw7NHy9t4Hpe5Ggq5SBd3TenIC1861L1sGyHf05F0AB0fpdGyYuxajmlVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj0GKMXy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65498606A680;
	Wed,  9 Dec 2026 05:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sj0GKMXy
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796793023;
	b=INQNv5I+H/Xy+VNUEVWMoHuUjr36EMANO+UHda1pVsCBDCoFx5wK80iE6+RVTWVzGtlh
	 OIx+iSAeN9gbHOYhDNNW2kCn82qVwg538WZ96BNBn87lJaHe2sK+PRlS7cREs6JDm2iiG
	 C6WNuJHgTLBCk2hKqOsSVVsk2Ad8KeRPsQcd28XXVILvDb5EMYXodpnCvY6RWa1TMduPq
	 V9MFbfyG1jiWP4FgeDuKbnJMiZXmCV/s3iCqqHAv1BQ9D78DqAlnGRzwsaHE/HmFbkHSu
	 14g6Aax7nTttdG9k7x65LvPuin1u4lh2XrFPdSDWwZjviIUzN8+1BEOe+VuMt4+NZww==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJRI/UAS8uFFs6eeTrONghbJUbo/vXNhSchrOK+9xCk=;
	b=bxFmD437CSRfeKQaiDwp4M5bAwzIahvLoTTSFMwr3L6Lxtf12PBEPv+GrF1NcMfg5nOT
	 x0+kQr98buI8dI85OIglg8fMvEgV+5ACiStXI6TwnHTXCbmCUJfHVSAeTZVkOoAMlvn66
	 +fQtGxX1c/D9hrz9HnIlaRF86A9m25UrkTwlYNoP33j4r89ciJC6P+8AO78DJCr/sb3g2
	 vE0X11djgxag/uiaByp2pq1rfFqZHYuzbVK1/USKY1MX0a+xhSVjC3wzDe3DAyWGeZv4O
	 JvYymo03prA8BOugJEx0DmDbu6XIML6OyNhjFCUIizq+JtVYmLECGXBC//S/+syR/Hg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 99A751F0092B;
	Wed,  9 Dec 2026 05:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793023;
	bh=lJRI/UAS8uFFs6eeTrONghbJUbo/vXNhSchrOK+9xCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Sj0GKMXyCNjQodKu+cxedc5DtUeoJ2cETSymbbNYiF/jcZTdcFqK6S/tXD2wPnPBM
	 1GGHOFO/bifyzvM4itnD6A/wEZTYVAugQzJE6u2dWMUfSlPp2rNzUHxp0dcnqxABco
	 EEqvwDyCfavzwCrvfZgNWVDHJK8BFbdnX1mJc0UfJZlStErk/5fBWWlVkv8jxcUaOP
	 yYHHLLidDNOfcGMlksPpDfBIYh6ltXq+5kXNyG00yX6QCPfyGfmWQTPllFmeuixQVY
	 P/vPA/C7FMXwBHOTPGSqNgjyqJNqXuBhOMhf4uZGgXKBDGCNzaZsfOoSAD6O6eos3m
	 VF6PJWgL+fE0g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 17E5F5172F;
	Wed,  9 Dec 2026 05:10:22 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 09 Dec 2026 13:10:21 +0800
Subject: [PATCH 5/5] media: i2c: it6625: don't deliver a CEC message that
 failed to read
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
Message-Id: <20261209-upstream-it6625-link-freq-fix-v1-5-01d5e1313154@ite.com.tw>
References: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
In-Reply-To: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793020; l=1881;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=VyLckgcnJKGoJ/Fz0+4uxeTDomjb2qWSPXDPMAhF2g8=;
 b=X31RGU0hayrrfCV+Ql5T2GjUrgBDJsr2K6cPTz3zQVIBzAR82VJvPyGYtwlkDDHyOz7e0NsV3
 zVR3WdH8IGXBnNkajwBZD9LbnB6zg2W9ETDUryh1G3zCa2ocmHjbuVr
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

it6625_cec_handler() ignores the result of the CEC receive buffer read.
If that I2C read fails, the message is still passed to the CEC core
with the length read before and a zeroed or partial buffer, and the
core reports it as a successfully received message.

Drop the message when the read fails. The failure is already logged by
it6625_read_bytes().

Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 782502856b676edb72cdb942f6f581201ba88905..e16629c9299a091771843be6c55c4e8eab4f81ce 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -1386,6 +1386,7 @@ static void it6625_cec_handler(struct it6625 *it6625, u8 intstatus)
 {
 	struct cec_msg rxmsg = {};
 	int val = 0;
+	int err = 0;
 
 	if (intstatus & B_CEC_TX_UPDATE) {
 		val = it6625_read_byte(it6625, REG_CEC_STATUS);
@@ -1408,15 +1409,16 @@ static void it6625_cec_handler(struct it6625 *it6625, u8 intstatus)
 		scoped_guard(mutex, &it6625->it6625_lock) {
 			val = it6625_read_byte(it6625, REG_CEC_RX_DATA_LEN);
 			if (val > 0 && val <= CEC_MAX_MSG_SIZE)
-				it6625_read_bytes(it6625, REG_CEC_RX_DATA, &rxmsg.msg[0], val);
+				err = it6625_read_bytes(it6625, REG_CEC_RX_DATA,
+							&rxmsg.msg[0], val);
 			it6625_write_byte(it6625, REG_CEC_RX_DATA_LEN, 0);
 		}
 
-		if (val > 0 && val <= CEC_MAX_MSG_SIZE) {
+		if (val <= 0 || val > CEC_MAX_MSG_SIZE) {
+			dev_err(it6625->dev, "invalid CEC RX length %d", val);
+		} else if (!err) {
 			rxmsg.len = val;
 			cec_received_msg(it6625->cec_adap, &rxmsg);
-		} else {
-			dev_err(it6625->dev, "invalid CEC RX length %d", val);
 		}
 	}
 }

-- 
2.34.1


