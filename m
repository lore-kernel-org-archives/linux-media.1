Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998417;
	b=vWKHKPhuytqWZsCXpDypmCafwJON53r51tk/FKHks2NgWw4jLcJROQckWPq50EKjq9D9
	 XWIoFvrQHOgLwUhkvHsyC52rQvS1D3OV/opRVaZGJ92psc72w5WZtr8kmD6SvaQsVrmur
	 PMKcTDAk7U9lomivjhsQDLPd/Nz2dDKMVnc+bE7oBVAXGORJ9oTBQhYuzp53grgpJzhTs
	 wkbftMsYd7mkTqxWAA2MG9+rhmVqAHn01cTRqaFBQrZkl5FTlUwxkt1iKE9ThTs238us4
	 qpS8JN/GLqjEG+vZPmmdfzdQ5EhCVVbSQxgaIOTtNei5h3h6dDtdVGnIQgDNqe4NkOw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=yva9qDbi8JFLGlT6a2hVgM4QX1tM0zJhXc2ZbDHqGcw=;
	b=mzkKrLq2VNZUgr41FTFDQW1SOOs5Z+v//svnfOrAr9HR5Zo+gyQ5fcjijwhgwTqj9mVk
	 8jfkT6pw6Sg6BRE8dA9neHoCBYkaJyfHVnP6G8+nDC7mpFcp6xxUA5CntymtaQbykvf1S
	 hY7YbRAZ+Q5BJjW4TdyE3LknycYQzQ5L4Sva0CVur7hoaCyaCl4F+2f7wY24BwYRxM+9M
	 aZHUysPoMm/gUdogii3xQrrblK0Z6oGjOUzZqC6kPktC5RdniPr6uhJba5n/M62bgzQzz
	 y+/Jpcaw5jq5QiiBQq0IbpOBNa7gbUAo+BAjOW6QK6zynn6jhmv6XQmxMoS0R/wROeg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kag9wG0D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4116F606A32D;
	Fri, 11 Dec 2026 14:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kag9wG0D
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796998417;
	b=SEaO9VeaasdJoe1dvfmDhCXvLUC6MKCDfQ1he5qYfSnnhWbRqJHHc1fxd4/ByOlj3V1p
	 xevaTKrRcZAbfyCb41QEbsgwhoXx2OF9/zxulSye0imVLS1Xu0YnpFgP8fQE1RnNZcJjA
	 /YY3lh1Jj3Mx7La+Rw4zv0dI2MPGVmZxkhMi2tMe0q0WgrMfh1GRto6g/Xs1J4Q5b9r5S
	 8v2qc8SQT4mSFVnHAdNf2yCtTQcbQPkGkMP1z4X5YBXNZ4jQcA+OzEbQoDQPfSJLOMDkS
	 c+7woA5Uo2lEZCnHdDjSep3UxLTUMn2aOYqzsmrEl06TG7uJj3+zkwlTGa/tc9pO3kQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=yva9qDbi8JFLGlT6a2hVgM4QX1tM0zJhXc2ZbDHqGcw=;
	b=k8cpzJ6HJDh8RkaInSU5rtDhUzlGPra4ftU3vzWDqFb3pr4VSBqTbUBln/bVN2FvfcKx
	 t+GxZF7nDpbZqy5kZGdMVWIKCzh9zqZ5e2IqnPI+cAv8oBmu36sKStKqT4l5gKHQueXDH
	 uGpK3awWaxuw2unICBchQtjcnf1ddgeuj89yhRITAbZrud8RrcB9C7r0JnEaepJqgmc/6
	 2Zc81l4BEL9Bx3+8291pL4cX7N6AJN2fDKUf59oaDjSYAPt7FYJL5dYCHBDJKWwju2LB4
	 GjxmK7EZzsU32BrfktZMrlgYUVzJYhwjdZze3is4pAmLVQKkCSK4VqD5MRORyFrojOg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 848451F0093B;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998417;
	bh=yva9qDbi8JFLGlT6a2hVgM4QX1tM0zJhXc2ZbDHqGcw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=kag9wG0DeDxvN6u83+7KVpZmPsWE+WzQDb8UuPfD419hXEBZ8ydXzrKmGKEA6Xg/L
	 0m8MlFGuF+82G/91qdimTTMgx2zTWWMrsFXjfJVh1c5y4fLFMCfPUi3Dh97tB8bC0j
	 0wXxPVIRlW2Kdffsu9z42GQoP+LUrDWyp+BFmsp1UTBZHj05+CTP9k2QzgAlOE06pU
	 Px8zJj+uQpfEbm/29LBGVwQOzUHpHGyqyTIwIMSdXD9oGIeSJnePX9ddKN4p2YRBwC
	 IY02fRQT1G2zesZMi+WYTLbB2b18nImnRygoFQpJJamfDkir9GGjSujpZiWtHsejAk
	 C472k4UgpOBcQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 15A0F52864;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:13:34 +0000
Subject: [PATCH 1/5] media: dvb-core: Unregister the I2C client if
 dvb_module_probe() fails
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
Message-Id: <20261211-dvb-attach-v1-1-56d466a96351@gmail.com>
References: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
In-Reply-To: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
To: mchehab@kernel.org, hverkuil+cisco@kernel.org
Cc: crope@iki.fi, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998414; l=1541;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=8lN8Zx+74komyEBnm+uyOxF1oPPGDe9pXQmwnlMv7Bw=;
 b=wDyeyOvzhyBf9uFw7fRGd4+4XWavazRqTlMw7C5hN01IshmJAx+XooPfqbaqhxBAnfl5ikB9j
 8DtUYAOEiZkDL166IgNuN5MUGgZ3m+fzoOyRKTCBbAB/VmfANIAEjAN
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

dvb_module_probe() creates an I2C client with i2c_new_client_device()
and expects the requested module to bind to it. If no driver binds, for
example because the probe of the demod or tuner fails,
i2c_client_has_driver() is false and the function frees board_info and
returns NULL. The client device remains registered after the probe
fails, but the caller can't unregister it, because dvb_module_release()
needs the client that was never returned. The client stays until the I2C
adapter is removed.

Unregister the client before returning NULL. i2c_unregister_device()
handles an error pointer, so this also covers a failed
i2c_new_client_device().

Found with a static analysis tool and checked by hand.

Fixes: 8f569c0b4e6b ("media: dvb-core: add helper functions for I2C binding")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/dvb-core/dvbdev.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/dvb-core/dvbdev.c b/drivers/media/dvb-core/dvbdev.c
index d753d329502a..e3d6a3927d6f 100644
--- a/drivers/media/dvb-core/dvbdev.c
+++ b/drivers/media/dvb-core/dvbdev.c
@@ -1038,6 +1038,7 @@ struct i2c_client *dvb_module_probe(const char *module_name,
 	request_module(module_name);
 	client = i2c_new_client_device(adap, board_info);
 	if (!i2c_client_has_driver(client)) {
+		i2c_unregister_device(client);
 		kfree(board_info);
 		return NULL;
 	}

-- 
2.34.1


