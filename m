Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793023;
	b=e8lMbunU2tW344oZOVMT3D09G/3fD0OmZQLlBkJJSeaI4OK0qfx0rQKiF83jQbRYqa3C
	 N9Z6hyWzdssBkQ5/gxf3DhIgMKQe7CJ8X5ud8JBh+5a5hrBS1MT+z6KpQZhd12vodNr4f
	 AEIKx1LeUN5ini2ZVEfMlj+3WRdpjsk1RSEO3zjung152rCkQm/yqEHOKfHYcK6VLKqlt
	 Uo4mKECxqET71Xjy7rMXJoSRI3Jse8f0EEB/y58vycPY4GNbkoCWw2Dcuy+ZnqlRfeFDn
	 +cI2PV8OXbxHI+kLeQtXmdz2qW/DPIR7JqCFGrmJhOInxRrlz5GkmNeFDBTNN104/PA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793023;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PsSSvZ+MfxunCPOqsY4s83JqNbvHX+9zu5lYmDkMgbc=;
	b=qYKJpIhdscoAAY4QJEQEHBNBvvypsTZpdbpdzlS+TNANjxPFaOJFwrH/mUiLpbGHhCil
	 1olPjd2QzQr/Czvuq8XmzFCUplxlvKbgt0KiQlD89fDBWZ+kq5m5u9xPqbmfDSTfpvtyH
	 q7CIWOIrC2QKH/pTRhdOpLNI1/taWv/KqoRf2u5YZ5GKX54FPI2Xdh4Ht1rP4tEHjHfLh
	 jYQ+FSgb9PiIxAMCqWdEh7xb0EZKHUmDOpDBuOMjcU9Z+qoTy3ZlXP7/pFVYSz47XJM6p
	 32h78LeGljCJb66dYL8XOf+h1i1M4/HX5RJBsRKIfl1rhClYw2xNEAyXtbvIULPSQ3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIf2JQL+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FF4B606A33E;
	Wed,  9 Dec 2026 05:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIf2JQL+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796793023;
	b=cyf2+vcfJ5vMUpCWYTDGkPGKp6Wedlqd+vfUvMLHW/FI1IAn8wX620OMII2e/GR8ELVw
	 7SUn4/G1oAcTb+hOwHkLPpi1Z5bfWaFb+DkIaGuXwvly3wEtl01L3k3CkcijEFO6hIKO8
	 F2D1fvD3nd9C2Z8BusWx37E964kX5HH9kVs0/ITi7qBV+KgZxabn0X3hNqalMU1t8ZOc1
	 iHQiUP1BjRp3xof9aRaIzvMMGneeE0DPtTkdrLFs8oo9O0i/Zz0nFxU/EiR3sS2iE1xJL
	 ZHBCUHuwtRHkLk9Lumm0tAIYBnNDX25Xc9RqlEe25j53hyFu/sa1/sDO4q1UghYI8Ag==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PsSSvZ+MfxunCPOqsY4s83JqNbvHX+9zu5lYmDkMgbc=;
	b=qrCGL8Sgzc329VP+lS520zljpK+df+R+itNPBxkOVBmRXSxyHnOJlrljsbA8/57FUFih
	 szOX2iDUG16TzKID/25+ODmXJh8Tm3iF7gxKxXtk0tZmaxppCH0pHH19ucihY9PTwzuV7
	 mpNV6Mb3OM6g01VQHzXcRfT7c9LHYx6rYeVIqdCMfFqiFhNBp8A23slPi2ztKknJrCO5D
	 8eHCaru1dog4oZHr/4QSRZ/KoYClSniHdn/E43I4HS85ngPn+TvdoHF8farfsZyUQUO3f
	 NYlUFhYOoR6LqsgHS78W6gdeygyXiZJSzP5+gTDUKhFqFVMAkUoIZ8a4BkEJD15JVaQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5EBFC1F00A10;
	Wed,  9 Dec 2026 05:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793023;
	bh=PsSSvZ+MfxunCPOqsY4s83JqNbvHX+9zu5lYmDkMgbc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oIf2JQL+UzUR+S7sCCCf6mlsyYlMmZln6Rv3p0vxdaXo3vI7nJUQ/3brHPy5caUp0
	 38PN+0SoWKRzdaTXrBbgw609FaasZcPmxpaU3P6gzIJBE6RoviebMZ1kgc69BFlTu8
	 jNy8UnWvq4o9D+ziNrNf/9w1TAAzA/4rRwZKZnT5lMdnOYtZ3gtCPX9ac8dVzYP48I
	 XzVmr1fWbzvTm927pqmg/GircY9m26oq/pEwKU1/k02TvSb3eRbNDwEtVXko8nFGG5
	 Dq93F6D6LjzrW2EoVKG5pDt/ARZfkvsVmDM1vcFCrpDDFPuEqhrdULF6UNiOhhBvL2
	 0QalW3ZBdNTQA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DF9885172B;
	Wed,  9 Dec 2026 05:10:21 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 09 Dec 2026 13:10:20 +0800
Subject: [PATCH 4/5] media: i2c: it6625: complete CEC transmits before
 delivering received messages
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
Message-Id: <20261209-upstream-it6625-link-freq-fix-v1-4-01d5e1313154@ite.com.tw>
References: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
In-Reply-To: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793020; l=2757;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=OPLqkANH/krm6B0toNrM5UJ/Zs/uIIKHJ+1nQYkyViA=;
 b=4boPQa87gRYkBM3UGOE1ugLg/Ep643SywZ3agqxX01oBop2/J6Vr3DluwXNVnlmmL3VzBMOqb
 mKwIYkTq/i6CeSQ5TU1IQzindxAT3BT5EQplDLi5rdnWrkloNm0BQB2
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

it6625_cec_handler() passes a received CEC message to the CEC core
before it reports the transmit status, when both interrupts are
pending. The CEC core matches replies only against transmits that have
completed, so a reply handled in the same pass is treated as an
unsolicited message and the transmit then times out waiting for it.

Handle the transmit status first, as the CEC core documentation asks.
A failed status read no longer returns early, so a received message is
still delivered.

Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 37 +++++++++++++++++--------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index f54f6c561b25f7805052eae21ac78011a8c83b3d..782502856b676edb72cdb942f6f581201ba88905 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -1387,30 +1387,11 @@ static void it6625_cec_handler(struct it6625 *it6625, u8 intstatus)
 	struct cec_msg rxmsg = {};
 	int val = 0;
 
-	if (intstatus & B_CEC_RX_RECEIVED) {
-		scoped_guard(mutex, &it6625->it6625_lock) {
-			val = it6625_read_byte(it6625, REG_CEC_RX_DATA_LEN);
-			if (val > 0 && val <= CEC_MAX_MSG_SIZE)
-				it6625_read_bytes(it6625, REG_CEC_RX_DATA, &rxmsg.msg[0], val);
-			it6625_write_byte(it6625, REG_CEC_RX_DATA_LEN, 0);
-		}
-
-		if (val > 0 && val <= CEC_MAX_MSG_SIZE) {
-			rxmsg.len = val;
-			cec_received_msg(it6625->cec_adap, &rxmsg);
-		} else {
-			dev_err(it6625->dev, "invalid CEC RX length %d", val);
-		}
-	}
-
 	if (intstatus & B_CEC_TX_UPDATE) {
 		val = it6625_read_byte(it6625, REG_CEC_STATUS);
 		if (val < 0) {
 			dev_err(it6625->dev, "read CEC status failed");
-			return;
-		}
-
-		if (val & BIT(0)) {
+		} else if (val & BIT(0)) {
 			cec_transmit_attempt_done(it6625->cec_adap,
 						  CEC_TX_STATUS_OK);
 		} else if (val & BIT(1)) {
@@ -1422,6 +1403,22 @@ static void it6625_cec_handler(struct it6625 *it6625, u8 intstatus)
 						  CEC_TX_STATUS_NACK);
 		}
 	}
+
+	if (intstatus & B_CEC_RX_RECEIVED) {
+		scoped_guard(mutex, &it6625->it6625_lock) {
+			val = it6625_read_byte(it6625, REG_CEC_RX_DATA_LEN);
+			if (val > 0 && val <= CEC_MAX_MSG_SIZE)
+				it6625_read_bytes(it6625, REG_CEC_RX_DATA, &rxmsg.msg[0], val);
+			it6625_write_byte(it6625, REG_CEC_RX_DATA_LEN, 0);
+		}
+
+		if (val > 0 && val <= CEC_MAX_MSG_SIZE) {
+			rxmsg.len = val;
+			cec_received_msg(it6625->cec_adap, &rxmsg);
+		} else {
+			dev_err(it6625->dev, "invalid CEC RX length %d", val);
+		}
+	}
 }
 
 static void it6625_irq_format_change(struct it6625 *it6625)

-- 
2.34.1


