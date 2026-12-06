Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796586007;
	b=HJ20ktvRcjv9U/pv5WwF9h5A2wl6ens0ez5+DeGKzjkiWaLw1ICc4u6I2G6mAO8s/jpk
	 Y7IiUB3drNRRQ3eLClKxwKVl1fmTeJTroZRlDT1b9FEd/R4HEMtxinp2SaKp20sfQ+hAg
	 HdpLmiVn5ZEPECkPXEq0HusNFVMws6bUJtqLUtkgn3fWHiAtwbon79tUJUNT8Y7rNFgUy
	 pDq59hDYKKCzQHw+K6TJNTY1J7S2SpTmvxIuavpGVkLPz8OuIshGC5YBOZ4SArvJ+vHnq
	 1jM0Ae4vmIVIWRnckwu8oZlv98uCobybh5prG0K+mO1Aq7GN9sxUcnoW99cNyjg1Zlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796586007;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OB+BSoijesAgQ7Lfpd+WZbsBElWYj41DPf7vA8Ujqsw=;
	b=HFZBKwowNxMYNGqsd1f2ciA3yBeJovZgEcIbJYhcotlnuqIJL7smDSxUV+pXPLV7TpYS
	 36nEV5RiOU3TzlmQgDWMEdSbggsOvvvHtoSh0UvPzkD6XUvVocgu/MHiyYsBYqY4TrOXY
	 TDrgqL8NgBgLfJ0zF95uZGDMDvjMa3/vtI8B4qqycAeVFPjHHuur4PJH/CMMcaq5ICwHc
	 ysgY8qF9wO0+bMyf7mAE3lThS09nWsjPf52FWoqgedywsrp63Uio9UFntLbA1YHXcsffm
	 B56nkbrc7j5S78x4/2B23GBPkhbFf6OrIEeBYhiw0e+tdqVGirepUspCrHL32/weifQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kArHNGlP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D0B8606A32F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 19:40:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kArHNGlP
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796586006;
	b=AwcjI62I7MrvR+eXBcaGjSXu9UZyDo9/O9V4Y38Zse4Jv+5NS/qm4m8pfQNLkopFUxqX
	 5cD/zVTPc+XWDYHMlelxhOk7JF3Nq+csdUxSe0+c/f+P+ksZ5wLQDXsmCBMs2Dv+HON9v
	 texyc2B0rRFDErbEBM4JsAHfrNY5ZwCk8ogz26AB1C8t8PWs+B7imzTmFScP6EBtWwHI6
	 aiBzs2lgpLimpSFsMRrgSm/3I01wBHiXYlYeZzCGoHIymrXGvrSH1qadel6cFQAgne/mv
	 4fGD242GgEo5wMb5mB6QGoOAh9K7uYCIHXG4GRQSk5BzTheehN5+hHnuLBS6H/JQTeA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796586006;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OB+BSoijesAgQ7Lfpd+WZbsBElWYj41DPf7vA8Ujqsw=;
	b=2sh+3QyCKvEK4fcmVCRJwYmMGxpH7DJ/2O93P7QlN3YXoJLLUxgqqW+Dig+JeQZnr01E
	 Wj1wLukcTDCS1kYAYclffA+WrN09WZvdbh1x7vdQZq6YyKBnBBJE76gBH3wzuDDNILppO
	 rZZF+/qXA1/sqF32nJQCTzKgdg+kx/2o9FD2BB/DakI+7UVwa8JTyZCPcwidjPVEC9Jwu
	 drnOhdaZAYmfmGIGHsULC7BacXj9GmFcvmc7P8NdhtkYDhLkzUWwzSsGoykEbHlKxf34H
	 f5Kit7YT3gvqXTxv9dfRSmNWytZvgCrwMlKOmQ0B3TueTLVyetAnovzZmtVjvqnHZvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 06BC31F00A10;
	Sun,  6 Dec 2026 19:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796586006;
	bh=OB+BSoijesAgQ7Lfpd+WZbsBElWYj41DPf7vA8Ujqsw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kArHNGlPmoyI+vLf4oYkG53mVVigCZrb3KH4PEmFX3wQGEDjCyxRlfXlnQD48TNKP
	 b/+/uHj04bxkm4saXKHZzrQ18MIaifDmFXULjP4k9xjN9kEpXFlAepg8j1Li/p+++Q
	 Zt5FARKDeER8983fPTSd7/DaRzvcivEd+RZ9a+v/qHCvNbCbzJIxBxuEE/jq+48TlE
	 WdA0WD42Y1DR5DKyF2cUNfo+M/WSCgdBwaAgbkVk6LlBdrhvOe6l1IJbInC09jBM58
	 CDg907k+lW0PQoefsFpzkFs3RUfUlBgjOTIMg4auSNhFxZgPP4Bf2xKRfdulHzeHWw
	 GUI0ZkSAv4OvA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8365B508F4;
	Sun,  6 Dec 2026 19:40:05 +0000 (UTC)
From: Zack Eckersley Pallett via B4 Relay <devnull+zackary12389.yahoo.co.uk@kernel.org>
Date: Sun, 06 Dec 2026 19:39:46 +0000
Subject: [PATCH RESEND 2/2] media: mn88472: implement DVB-T BER statistics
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
Message-Id: <20261206-mn88472-stats-v1-2-e780bef4eaec@yahoo.co.uk>
References: <20261206-mn88472-stats-v1-0-e780bef4eaec@yahoo.co.uk>
In-Reply-To: <20261206-mn88472-stats-v1-0-e780bef4eaec@yahoo.co.uk>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, 
 Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796586004; l=3197;
 i=zackary12389@yahoo.co.uk; s=20261206; h=from:subject:message-id;
 bh=pPi/sBYyERfPfsYU7mOgPf7hT4OwC+4uRLhHH6tElik=;
 b=R34xOiz5NUs3+M0TUuam6hTOcg2h4evho7wX+WDfl4kWK7FrMk8whwo2YfmAbvVQEsLKgbj/I
 ueSPsUg7uhtBJFGxp2VVT/FW6UaYdCDkBuxjbtlJSbguo2hmK1pAtyV
X-Developer-Key: i=zackary12389@yahoo.co.uk; a=ed25519;
 pk=yRSeMhBHcIKS4OJ9N5oEFPFHnV/c552TaZ1tgN95lzw=
X-Endpoint-Received: by B4 Relay for zackary12389@yahoo.co.uk/20261206 with
 auth_id=1768
X-Original-From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
Reply-To: zackary12389@yahoo.co.uk
Content-Transfer-Encoding: 7bit

From: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>

The MN88472 has a DVB-T bit error counter after the Viterbi decoder at
bank 0 registers 0x9f-0xa3: a 24-bit error count followed by a 16-bit
measurement period in packets. It has the same layout as the MN88473
block at 0x92-0x96, which mn88473_read_status() already reports as
DVBv5 post_bit_error/post_bit_count. Report it the same way here,
scaling the period by 8 * 204 bits per packet as the MN88473 driver
does.

Benjamin Larsson identified these registers in 2014 in a patch for the
then-staging driver. It used the legacy DVBv3 read_ber() callback, and
the review asked for DVBv5 statistics instead. This is that version.

Measured on an Xbox One Digital TV Tuner (MN88472 + TDA18250) on three
UK DVB-T muxes (8K, 64-QAM, 2/3). The period reads 0x37b4 (14260
packets) whenever DVB-T is locked:

  mux       CNR       BER        errored packets (PER window)
  482 MHz   28.7 dB   0          0/512
  634 MHz   19.9 dB   ~7.5e-4    0/512
  658 MHz   17.2 dB   ~3.8e-2    ~490/512

Without DVB-T lock the block reads ff ff ff 00 00, so the counters are
only updated under lock and with a non-zero period. DVB-T2 and DVB-C are
left unreported: on DVB-T2 the block reads the same no-lock pattern, and
DVB-C could not be tested.

The register readings were captured from the I2C bus, and this patch
was drafted with an AI coding assistant (Claude Code).

Link: https://lore.kernel.org/linux-media/1418429925-16342-4-git-send-email-benjamin@southpole.se/
Signed-off-by: Zack Eckersley Pallett <zackary12389@yahoo.co.uk>
---
 drivers/media/dvb-frontends/mn88472.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/media/dvb-frontends/mn88472.c b/drivers/media/dvb-frontends/mn88472.c
index 5f6d9a72c..9a180dceb 100644
--- a/drivers/media/dvb-frontends/mn88472.c
+++ b/drivers/media/dvb-frontends/mn88472.c
@@ -170,6 +170,29 @@ static int mn88472_read_status(struct dvb_frontend *fe, enum fe_status *status)
 		c->cnr.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
 	}
 
+	/* BER, DVB-T only */
+	if (*status & FE_HAS_LOCK && c->delivery_system == SYS_DVBT) {
+		ret = regmap_bulk_read(dev->regmap[0], 0x9f, buf, 5);
+		if (ret)
+			goto err;
+
+		utmp1 = buf[0] << 16 | buf[1] << 8 | buf[2] << 0;
+		utmp2 = buf[3] << 8 | buf[4] << 0;
+		utmp2 = utmp2 * 8 * 204;
+		dev_dbg(&client->dev, "post_bit_error=%u post_bit_count=%u\n",
+			utmp1, utmp2);
+
+		if (utmp2) {
+			c->post_bit_error.stat[0].scale = FE_SCALE_COUNTER;
+			c->post_bit_error.stat[0].uvalue += utmp1;
+			c->post_bit_count.stat[0].scale = FE_SCALE_COUNTER;
+			c->post_bit_count.stat[0].uvalue += utmp2;
+		}
+	} else {
+		c->post_bit_error.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
+		c->post_bit_count.stat[0].scale = FE_SCALE_NOT_AVAILABLE;
+	}
+
 	/* PER */
 	if (*status & FE_HAS_SYNC) {
 		ret = regmap_bulk_read(dev->regmap[0], 0xe1, buf, 4);
@@ -670,6 +693,8 @@ static int mn88472_probe(struct i2c_client *client)
 	c = &dev->fe.dtv_property_cache;
 	c->strength.len = 1;
 	c->cnr.len = 1;
+	c->post_bit_error.len = 1;
+	c->post_bit_count.len = 1;
 	c->block_error.len = 1;
 	c->block_count.len = 1;
 

-- 
2.43.0


