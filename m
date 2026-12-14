Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220612;
	b=2f+neGTpZBIojMstyb1c+swlCU53M2wdYJBkjaTVYDppBDwg2QnPp9dR7rzNOlJHq5pK
	 9c4y87dJN9ZfJpvvjXhfPDMtNL/goPDAVhm/H0Ij9GaUj+Xk/pQrF5k6NNG1eqVvpwhqa
	 bvv6/5UVtDcMxcjv2m5CYY822PtHRFjQtumeNgbxtA6aXTXKihJ7dU8c3JLPutLBBOekK
	 punp4XyPD5qVu1z7n7s8+DOtUXCyrZUvFPfL4cc2QaHcc5l6Mobo61ocZ22lYg72sziy8
	 QEVkYFneSeJtZ/8vxJNc36ixFVSXYYifARfvvYiqH+Gf5oVieBVyLwJNZF2gUYnyhLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220612;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJRI/UAS8uFFs6eeTrONghbJUbo/vXNhSchrOK+9xCk=;
	b=FdKtopLZf1dihgnjqCLSYPr3cPnFu3NVlFvVicqMFIizjQ3dftznJRNmTyuslb+8as+0
	 4vtKWmrO6+lvkkv/kfVeIGSb/GVTgFdTcqKm6zhMyORDowZN8MqTTpnmzE/6P/h7m+Qqn
	 Fij+kOqB4SW8k/v2DBaNl3fiMuAdSaCmUv8hDSXjpwaji0lCElq8KC63qYXnGIeCNeILA
	 5kvjw2d24BvB5G1jSFTsJVlgaRs07zeOZlxlDWKU10vn78fG/LucdIk5I2XnvpseQXKAa
	 pBQAlx+Lzg83IFBsmk6lKZSnwKItfzhmDyHk+btRWM30jXlH5lAV/pct1Ik+e5Fcxvw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhkAIobI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFC67606A68C;
	Mon, 14 Dec 2026 03:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XhkAIobI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220612;
	b=1vsFeZ0nt1ItgeKSGFSBUmiK8agsjlE2/IGC5FY3DSlP3p0sM94ihDyRuSrli2P8JpKQ
	 1XHsj2oDV5N/Ffv6YhJHfjla4KwNiK6mKV8vjNY7OK8bKVVS7Nstsp/zBiIzvYUivrooe
	 SSpT7Sdqa01jv5gOKgEcPHzBB9to/HKVEoLVR0QIBpuasAa9IeMN1TPgQslCg1Nyysj2f
	 P32vTEzGUe4HVbc09N0D/Ks7XzJJvsIj50uGQiNQeiF72gqX1yoc2Pngdt9gAaQI7dG2K
	 KT9K+en4pzlYh+FTFJtRiI6WcMGkXc7pobwd1kUs2b86MkjCQ9lTMGmlLEPVh3A43uw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=lJRI/UAS8uFFs6eeTrONghbJUbo/vXNhSchrOK+9xCk=;
	b=iT7hD8OsB0lQ8WrJtO4ll2xzQ0ex6aQQFiM3u0vXJETJE7g6UuIYquqr/KlbD78G7kvv
	 +fh3GmH0tB7D3Cu04dSf2vJbBy14/D2/OU/njkt5nwc1N69Kp+fq/TbRHAdAxi5ZUn3Uy
	 /bqKEa5tCcZvg8rh1coA5GlzoYdTrYJwBJZOAEDSQHbuKYhCycTSob5A6wvC6CMY1xQ79
	 7pFU1GndVFWUnQy2w1jRsXNyN9p+Ete7OkEdbVIjQ6I54JNsZzaPEvZ+zDjjMzFsj6JlN
	 LNRtvoc6KDWpt8o4BNbvTgdu+mtEoUKQpt/4PmdgT85m+S4M8x//i2lDo5olJE46jwA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0BC541F01569;
	Mon, 14 Dec 2026 03:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220612;
	bh=lJRI/UAS8uFFs6eeTrONghbJUbo/vXNhSchrOK+9xCk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XhkAIobIkBQyoM8IKqq+ZKXwfHByK+RbeELMTg/Qc+iU5mub/SqKNrtA+cFGX6GWT
	 TUeSJXrWpRM6fL+L3Ke0Ly468hiCMrS+EnlCJD7v3Jm9iOM0QQQUDjW67TFaJPShy5
	 lmiF2ELv3JTwSInLY6VwphYXL85bQqpHCA6OG/bqsU6B5e/UIB9+RTryF06x1S+8gp
	 8HdqmL47C8Eh0gWpwzcfxQXPQieiBH+id1nqZ+oYcJosOt/6lQqo60MeMzZgJWPh2y
	 qAAWkv+78fwMjCUvxtxpKxAKm2XgoAWZRxH5I6jD+nJget+Z3IgJUX8PbU7IUz/qB2
	 S2QN+QYKltOMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8A5B853921;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Mon, 14 Dec 2026 11:56:49 +0800
Subject: [PATCH v2 5/6] media: i2c: it6625: don't deliver a CEC message
 that failed to read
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
Message-Id: <20261214-upstream-it6625-link-freq-fix-v2-5-0054c464554d@ite.com.tw>
References: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
In-Reply-To: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220609; l=1881;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=VyLckgcnJKGoJ/Fz0+4uxeTDomjb2qWSPXDPMAhF2g8=;
 b=RcSKIRku8dtKvTZYVqJg7RTn0v94k1B/k+j+u2u/OkJFEGVIgj0hU9x1GkO0+lYNHxtN8W5yp
 OL4xiSAMjrNB1w7C14iKOpRXxhAWQsG7M9bDAXkEJvmsPPd/waKiuB8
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


