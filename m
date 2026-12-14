Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220613;
	b=AX9Gxj0F1QSLV5t1zTtRfJZI5z9t+e2HGUS0PrLOfAttV/tsfsv1nghwYgCPF7LpNgP9
	 I8cO2JpzoSxAT0pGWQ91Y1zzXMGJi9mDfa6+KE4MPhA1TzdIUKRbWk4LwkzZeazDDOGa3
	 cBmNd9X7YXylon9e+MFdZi4ijH0t5CSoLmXzaT0zlHcPOFhM8ZHPU/jZC0aRuOijQX5Sn
	 HGdWOQCCBM0IpTPnKOUbTYiJb0dymX7ci6qnr2GfdjlZozsv7OCp6PFD5wdbXCtzf3LrD
	 1xZKGM4wv4Ao2dYDF2uSbxXnxtViMPhj0w0gLhI5Q5rmnnkdqlO6e7JQp3wBpWp6pKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PsSSvZ+MfxunCPOqsY4s83JqNbvHX+9zu5lYmDkMgbc=;
	b=SMu+OTY5w2s55BbAkEUC3Xyeet+8NgpiWxfx9cApdJnqkAMU2O/Ffc7150HReMPxtOda
	 JDILgyQE1VAZRgdJ1CzbVjl0dhIsWi4OeoppY1g3rTPalGyR3i/Jn81RcmQExZ92RO6iE
	 4AJtpIbmgTriP8ZCuz9CknwG+Qb0YbUOeuMBdpRXPc8K2zD3/uLGATXlu9gdUY3nbTAWy
	 GBJGy+daMyEWQUEYotEwa82LY5xoAfi6ow+8ZCkfnCi56cTVLee4MvctXFbbyrAWWTD1w
	 GbjqgLgmhntlftKgRwkvRRsc7azfKCHX+lbydp0mgvMX8zXKA0ZjcmYYtpC07m+osww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVPSJWz2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 237B3606A6A3;
	Mon, 14 Dec 2026 03:56:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RVPSJWz2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220613;
	b=Hhf21CG6/5fickiVzsWDDxyjXlLqUY+eYyK73/6YifQWkjrlh2YcWbfpzAtP2awLZIEg
	 IuabNLD4b2qhK0BJUMhuJH03c+FdmCZ5H04yK3Cdr8tXCe5kHIl20dZKM4iojZlmePTEw
	 T8vGW/d/VonaRrBWxuhaHdL0CoR3B77DRguT3akq4j02llth/G0lnfLoGev03QcvcXMuE
	 xkM3T3PhfkJ+cwM979k/A/WrKG5ORQQ7ZYXw8HFoC24fXyR+Ag3yQTp7C/4C+sXP3zGJv
	 jNdNNTaWI1ijU9EMBT+N58q6eYvaw2xxZWmvumpA1eBXzWy4nMGFhHzKXcXLO3p+5Fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220613;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PsSSvZ+MfxunCPOqsY4s83JqNbvHX+9zu5lYmDkMgbc=;
	b=CQb3HeDANdlnSqwyqO4WXAks1kwv3FNxpbCUHFjjUDMT1mzvcD4uRzhpQOxMphVKTBsO
	 Q2i8nMeBed5mB0DGipuViE5DRWJpsRm01Tz/Of/581t8LtgAL+gV5VQaYb6t8IQ9P5sg6
	 LXAS9GChb7CyH2pkUpf/E2xbX6BOXih2Lg/Er/iq3fhMe7qlPnsoV8lJfcpdM7to8Fa35
	 udVtTtUGNR9PiUc/wuHnByM1wciT5edVoyV6QvKu8MYJY57i6CqcOsT+gYeTksxwCe7fs
	 8vYU35utl8sk1sehAWbffUMn1tGVwMvKG82MBaSICyv0JYIUX3kT6R0XjHwnDz6Ipnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CB13A1F01563;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220613;
	bh=PsSSvZ+MfxunCPOqsY4s83JqNbvHX+9zu5lYmDkMgbc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=RVPSJWz2KTNG6O2TA1pc1vtxmMyLFKoKKUhWH0VcFVsqjyzsGGBoObghRYeUL/KwE
	 etWiDv8FFi6MTTT/rnGhVuqU8m6x4SOCDOQ79YsCZ0SApjvvLfs1yf0Al0nRKlriYY
	 Wayvq7xJh0iu5wDtfDcjsuiibreM6attCFgZRSINtPwaWh0YH2Ugj3y5OKz9mCUG43
	 nHbXZG/Yc4k2So+91Jibv3MOObuSirqpJE/HsZscbPCs3WxAGebgNJiNXsZ2AWzGZQ
	 T64vdgVcuYHKzd4356AO2XmP2ZhE5VJRyMOy4x4Wua6fcC+zNJW6s3PxUGLpDH5eyw
	 vzf9OOyBCQIRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5B9B55391E;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Mon, 14 Dec 2026 11:56:48 +0800
Subject: [PATCH v2 4/6] media: i2c: it6625: complete CEC transmits before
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
Message-Id: <20261214-upstream-it6625-link-freq-fix-v2-4-0054c464554d@ite.com.tw>
References: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
In-Reply-To: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220609; l=2757;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=OPLqkANH/krm6B0toNrM5UJ/Zs/uIIKHJ+1nQYkyViA=;
 b=f6SMki2koO0FVNyM2u6/DFZo8grv/ENVe/D3NRIvduHI7jVuJpUuDl5zaVg8vMSpP3W0CHrMX
 QTXF60VU677CNDnkT2Lasp9ddcciNfFZoiqXJH79PVZtjkBJxDgWEzG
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


