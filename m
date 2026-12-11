Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998418;
	b=SlFmmL+oU9MvR+KpvSCTH7o004BoMY0ye+bmKibi0a7C5ksY77Hqd/Od3vVx9RlwnBet
	 i+2Ja+sg25AiSZEQI6qTWHvXo+aMQ4OQfYdUhdOo36XuxIOeNqfAqDvNyj4n8p0KQnxLb
	 TrOIiyILHtDSoT+RnxFPm4MNkTvHNOu1VytwWcztdh8fsl9BOqUToNTLDnh0FVowUuKre
	 RO2PiJNaICVISOzjusRhSe6KqKmYMMDk1uj4BkCw4dH+tVex6n0+j/ewazDfqe1iqM5gt
	 9Izq7ayfBQPVxu80ZUwNhx0a2C/Q/GXVtUIH8yCC0kxdSsxLah9tdE/QgP2I+mGIwLg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=pabp+UC6TByiQh0HRp8xcRg2HTxSEZd1bTjwks9SDns=;
	b=E6Vsq3k/oNgRC+MPOo7N/4DCfXjmiN4iAS1C49iyIpYpm+MmODGBdKaTvVZyP4u9olKv
	 a5upWXSxFnfXI3RPOx6uHodwxR2NuEFdBOwcf0g+hJSEGmOyQBygbnrDUrWPL+8fUtmzZ
	 Pb0shREBU5SZ6C7voyiUjA08QoBlRFT0m4aZt/9SLekmM3yNZL9sutp8U/He6GT3T3lH8
	 8vDOdt2O3kak01oHeX6VKNaub0ULoQNWAkzPFhjhvLvOL3Vgissl53SEwY+9+D/OfZ6GD
	 oUg5BD2s9x0VqEdFdqw21/M3hLhL95GwgNsPFTgWyqzqDX4UPM+Ie7MJDvtTGpYPcuA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gAoSS//U";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3317C606A684;
	Fri, 11 Dec 2026 14:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gAoSS//U
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796998417;
	b=1FzLAL5QtbwnPasxky7yTVJmXwxEDr7+DQDahBR1+3lBForIQVBFYx8LSVcBOfCcRm64
	 NqU+q9X15UiI5/tWhMbYJOY0/HLYtHhLCmzUQBRsJUbMV4L5gb7YChKbZ5GvjZrr/ruAQ
	 L7pr298j39kCHLD9vQHUf6sI2pHeSRP9vt+aBw+VB2Qg/BmhqZu3HsyNkY5PAKFdzp27I
	 LK6GiPD/tPiD/xuvWYA2ZxjtwcUbD+Mj/CHElBBVMvdWzmkh8Bw0ZqcR1L7heuQYUcQaq
	 AUcZpnU7hJTg5EGPdfM6q4sxuIf1q2INYc/yoxDnhd1bUapIF6N9V5j6A+xPbdBPM3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=pabp+UC6TByiQh0HRp8xcRg2HTxSEZd1bTjwks9SDns=;
	b=qlWLey116O3oIGYVcrTyD4oMP+Ofme1E4kvLFI5tTMK6QZPXTs5il5/IishqK0qCtnPG
	 ulIZ1N3SqziRQ3lMWcUm48Xwc5gtCm9g0ndJPfMzDxiuXh4KpyA1pv0scvI7J9xqpAAFI
	 JLYh43S7hs8gn8NjfOMC+9chESol56wpIGl7O90RfYt4Sb3Vjldecq4fZfy1nrUTjxqcg
	 8KVRUiM2EM2Ew+/e8BX5WOgTsfCu/Qp92eRBOZO8SVt4MFUBhGzhtIhd9jUjAu1+g4/FQ
	 xplvkKqcEUxqrTDN+k+k/S8iGURI/A9g1uKRXRzIp7Pg2Rvn7XbTz+ISOvFcx1iDI5A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2BBBA1F0092B;
	Fri, 11 Dec 2026 14:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998417;
	bh=pabp+UC6TByiQh0HRp8xcRg2HTxSEZd1bTjwks9SDns=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=gAoSS//Uk3EQ6MBHNCpeLSOPwxfL6o1H7xQgWcweS8jk1CuRNuCWohbsh8QauIAQq
	 Ocpr0KnMbZt0D+LmJpUvE73b7cKKaHJxyhH3CVcxkUcymPK/Sn4xjTXai/cjCwwoNI
	 8xjYnRD22YkYyw+vsatm0SGhPvXByjd5phBmHUaywExgubASQkZN0FOGEOXc9cG6H2
	 Xfq3e16XDakyLAGJz1MfM+F9LVhiJJWgiOXmc2uArzAGeNnLW2d2Rw5H1aq34hVP0t
	 bUyHHzWo3WFZ/7uufHx88DOq+xq2Zd9w1rT+bwuWerzLjymcjL/YdHBcUTwaG9AgrM
	 0x8BTQobBwdmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AF67E52874;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:13:37 +0000
Subject: [PATCH 4/5] media: ts2020: Unregister the I2C client if attach
 fails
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
Message-Id: <20261211-dvb-attach-v1-4-56d466a96351@gmail.com>
References: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
In-Reply-To: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
To: mchehab@kernel.org, hverkuil+cisco@kernel.org
Cc: crope@iki.fi, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998414; l=1686;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=y48+8PTIWW3b5rj4HwMY0Bsn5msx6xFlbinT6TNuXww=;
 b=L5Luvv/kTSyeDssMzk+fPLeqbNhk9lnaIjKWsANtJOM7vG4ckii/gyGaUDFeSp8qththJvxHZ
 HlyF7O7p3kmDyTryfFfsSONDwCmeM2MWREiymnuiQLCn4EJQr6MwY7k
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

ts2020_attach() creates an I2C client with i2c_new_client_device() and
expects ts2020_probe() to bind to it. If the probe fails, for example
because the tuner does not answer the register reads,
i2c_client_has_driver() is false and the function returns NULL. The
client device remains registered after attach fails, but the normal
release path is not reached, because ts2020_release() is only installed
as the tuner release callback when the probe succeeds. The client stays
until the I2C adapter is removed.

Unregister the client before returning NULL. i2c_unregister_device()
handles an error pointer, so this also covers a failed
i2c_new_client_device().

Found with a static analysis tool and checked by hand.

Fixes: e6ad9ce3e96b ("[media] ts2020: register I2C driver from legacy media attach")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/dvb-frontends/ts2020.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/ts2020.c b/drivers/media/dvb-frontends/ts2020.c
index 8775083f4dd6..4ca36cb3e9ec 100644
--- a/drivers/media/dvb-frontends/ts2020.c
+++ b/drivers/media/dvb-frontends/ts2020.c
@@ -520,8 +520,10 @@ struct dvb_frontend *ts2020_attach(struct dvb_frontend *fe,
 	board_info.addr = config->tuner_address;
 	board_info.platform_data = &pdata;
 	client = i2c_new_client_device(i2c, &board_info);
-	if (!i2c_client_has_driver(client))
+	if (!i2c_client_has_driver(client)) {
+		i2c_unregister_device(client);
 		return NULL;
+	}
 
 	return fe;
 }

-- 
2.34.1


