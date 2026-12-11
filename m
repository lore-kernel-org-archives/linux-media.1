Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998418;
	b=eu57V46OXZSeyF4XbtiHKSqgQ+gMaKKws3pdy9dki1u9ONsRK6JOLpHKDQkSRsLvzEIJ
	 RP5rT/4aRcsMS5krTfDZXNwD/5PDb/gHCizdI8ghFQzy+cwyHF2aX3pnP4Rk7aS6/5AMe
	 eu/BVxEgOgAmavRAkKLkcCIa/ABjl4Ff2N4jsL8TRmC2KMoKTf/00hUjE1bWiLsIRSUKP
	 4nWy9rvLlf+44bs0ER5GeIjnJUPYEPL8DSjJo59gSRzDlIJGXFjDmhp54AtlBqSx/ZtXM
	 FrPiNewfF/kbHCYgdph8dPoE7D8rbzpAzME/J/2bhHHsG5YxviCjajT5mI2N9FA/Q4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998418;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=S5PI4d6MHiwWkF769bG4fKfSkkK/kWUWUL7cKqsxu6I=;
	b=AwxzAZQz7p4MDU+MLQudyYGlUF6r6Bus5+lTV0t78bjxcJ1rmOQQlcnN5hVXKXtXQe6Z
	 +MIHLIo90u5zZ1VzT66z/nhVFRqpWjgGYBhc+yy4MPN+8xbS/M8IUaaGBTsdfIqjWR0na
	 96UNlctDyBYRMthVZXmqFAi6RwyNfbfltVwYH3+nrSUaQSaxiRUDgMX/VkpRyT29is8oe
	 POpe+alyrLdNeyYGHX8OVBy2hj1RUVTBRWKkuOnB/8wdbiCibxyDXatQZhIApt03GUjKI
	 xlbmfBJTrx69LNYHkDZ9wa6bKfdDghQ367jnz/ORfuDhdkqEG8gofaY420h5lm2KRug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWKTviSG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A32606A685;
	Fri, 11 Dec 2026 14:13:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWKTviSG
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796998418;
	b=wpo0e0pA7eMIl1kDa8MCbWDI3BuHEDTDyfHvzUrfxz1vfvywc+QUwTchte6hg14KyDkX
	 jm4UFOHqwV4xHtzsXiAV9hTnXU7g+W2nx/cyWAm8M40mUalBRaSQf4BZ+z+DvsRHEq7h8
	 6M9JRuZ9X0y1L5eSucxJDZlW17NISh8XfR16OLAWAgAYlrfu37HH3gsGgT6FyG0X21wu/
	 RkwHwukgIeneqtja9gjjwbxUtuxBQeEhQLmQ4cMGYU6SGFT1fsx5jIiWOn2XyfljIvpru
	 7WmJP6TJRisnO9h42jSkx/xSsBPhOs1CuAYCTJ4gTYNQzqKTOpiZ6ZCbg15qZG4W5FA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998418;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=S5PI4d6MHiwWkF769bG4fKfSkkK/kWUWUL7cKqsxu6I=;
	b=eI75vPke0RcCEridGHhFTdxzgAWQ4KCx4N97vzuLwgzFoPEb9zrR4sx16PV8/5RsEtZP
	 5yGznk9tBL9gwBWKImL5r6CqWV/A8rGJ+4WlxtbUYwo3FOKbc6+9Asvpq0If9WEc/LK5q
	 CKBnxzGc7mHN5T1sDXdIN2TNA6XPv2ZSe/wOm7zchHdWCcInR73lQWXR+ZNXnxz4Jo9HD
	 Tbv7lUdQS70GtY+HdAMhDvarFY1F+/bXA7C83t5dx+6uqGIMOCAd9Ue4eP9Ij4lBSPt6H
	 zK3D0VG1Y7DEBtagCziaXg6iNlcSZ+01cXSs/I+o4EIOdp2IM6NC8vuJ3+IZq3U6k8g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5A6741F00A14;
	Fri, 11 Dec 2026 14:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998417;
	bh=S5PI4d6MHiwWkF769bG4fKfSkkK/kWUWUL7cKqsxu6I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=UWKTviSGJtwIR5H9TuECwT4n7PbDpegw2dxLUpMZ1goM8lx1ao24FJ9k4knWIBw7V
	 uDmtdk9iSuiw2d4pXPTl+DIoz/ju3zXfOGVJykbGFe7jnQ/LY8zOzg4zmsW2/bVvxH
	 CMwdGzrFrDAsTU/dMuBMnm90ZVUlhhtUZhZlLTRGUo+54V5IHKoNMJjIIZVF0VUcy9
	 145CdntFmLbrbBpAeSURBhAzV8KG54IDhdW4u0RxIsb/D4G4tzmpRVASr7lPmojdb3
	 cVUDt8GAAsm68n1TjjxHpE/3vTJEMf8cclIRFl0YgEfeK09paUN2jijf9MR4/Znl/E
	 XlPViVK2Q092A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DEE9452878;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:13:38 +0000
Subject: [PATCH 5/5] media: cxd2820r: Unregister the I2C client if attach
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
Message-Id: <20261211-dvb-attach-v1-5-56d466a96351@gmail.com>
References: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
In-Reply-To: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
To: mchehab@kernel.org, hverkuil+cisco@kernel.org
Cc: crope@iki.fi, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998414; l=1735;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=7qucWyNW4vqiCmg23FvGgKYVLFCGnpk43PI1s8/c8EE=;
 b=PDGXjBrwKeSxMBMXDPMOCoWsF6WZAAjHdFKk1+kFTWuWLlx2TQKa7rjn7l82jJ05lftITQLXS
 y9OyIYq6zl5CcM4a26iKg4CYbNlphNcPLVnBMw57u9pF3+tEuRgZ7Rm
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

cxd2820r_attach() creates an I2C client with i2c_new_client_device() and
expects cxd2820r_probe() to bind to it. If the probe fails, for example
because the chip ID read fails or does not match,
i2c_client_has_driver() is false and the function returns NULL. The
client device remains registered after attach fails, but the normal
release path is not reached, because cxd2820r_release() is only called
through a frontend that was never returned. The client stays until the
I2C adapter is removed.

Unregister the client before returning NULL. i2c_unregister_device()
handles an error pointer, so this also covers a failed
i2c_new_client_device().

Found with a static analysis tool and checked by hand.

Fixes: 07fdf7d9f19f ("[media] cxd2820r: add I2C driver bindings")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/dvb-frontends/cxd2820r_core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/cxd2820r_core.c b/drivers/media/dvb-frontends/cxd2820r_core.c
index fbbffe9e7251..b5029a78d28e 100644
--- a/drivers/media/dvb-frontends/cxd2820r_core.c
+++ b/drivers/media/dvb-frontends/cxd2820r_core.c
@@ -531,8 +531,10 @@ struct dvb_frontend *cxd2820r_attach(const struct cxd2820r_config *config,
 	board_info.addr = config->i2c_address;
 	board_info.platform_data = &pdata;
 	client = i2c_new_client_device(adapter, &board_info);
-	if (!i2c_client_has_driver(client))
+	if (!i2c_client_has_driver(client)) {
+		i2c_unregister_device(client);
 		return NULL;
+	}
 
 	return pdata.get_dvb_frontend(client);
 }

-- 
2.34.1


