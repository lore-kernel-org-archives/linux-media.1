Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796998417;
	b=N3Fsz9ryW/65uTSHL4qa1o5pPnS7Fm+ZqaRoStlKyVEKSLN15OyX1ewocfnh81dgaTGp
	 hnNe19okywo/0wapRCSEWcjZfIoTef8U1S4GvfnuTdyjTICM447HtBevd1rEsIIHn9CzL
	 Z1IZx4H/buF0UpxMNXDyxVbCKOAbrQlSvfRvdF3hR7luUnVPHNrRroMLY4nj3y+IuioAq
	 2rIaevbN23dqBA8dVXtd7OeZZYi1XzCk9PqnpXX98Q9FoOrk/HE70q5rjHBgyH+BiWFbC
	 EAelpH3bgPhj4UFO8fjgwJBsdCBUq5Kvajkql5U2y3eCEyMyBasaMztvNhwJBsDiQQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998417;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=5SXoaAqW405z8rP2J/6wGopbXUJjULvHCCUebvtU3eU=;
	b=X2c+G1iXV76AEj31E8abZpk5z0+sLy+KcEmyWfhYu/PYWfClNT68Ik6X7LIHpW3GRQRB
	 56prNeIhmNfL8xZsguEod3QDe4ydpHV6cV7TMDwDa6zWOFMfM72eZbKt3FguQVCzefChd
	 mYqx6GuzPgM7eawpSi9TNoyvSL54zUS4JqZ7MdD//z7MZHIIfRL2FlvLeZmwnfcanIvuR
	 wKgWchuwMNYplb39EHQCEHC0y0ooeGaVZNkcZ8I2e5ZrMgUXb5oHQswshHHE+GESTDSi6
	 XAV8nLGATofpTvbiyG4ZRf0ymGIMEWd8gOZoW1LnbouWr8XPMktJfKO8Sjq5I1996Hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8kn3Eo0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF3B3606A330;
	Fri, 11 Dec 2026 14:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8kn3Eo0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796998417;
	b=iSOK498CfiAvWbbdBcK9XY2GcESuy7/jLcHLRn7+iJ3GljsGREL5PjzR7dFtD0TuQIs7
	 BCszIG3H3pfWzVcbwY11uGIVC3khLyltJybo3XpdhVeJKBqxFvZ5gOrTK6ZZZN3V47dXX
	 bK0XnWuCRkE5+/kBxq2CRpc6+HYrWqsJEp2vkNkBW4pCSDVNu3DTxv3T0nTi4/V9GEK8B
	 Wu5I77B3vkOy4pCsi/rSaVbWU67n2nZT+2gWRMjGvi2a0/xxh3OZjxWuh5IkOqKR0BpM2
	 843vmonsu19yJG9YDm8Cl5s37AMKGPYqtXSKJ4k2YDOWOUV0TmVG0aWHak7bEw8Qi+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796998417;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=5SXoaAqW405z8rP2J/6wGopbXUJjULvHCCUebvtU3eU=;
	b=1dzQSbe7zGZlVdKjQpNHK3CqZMCGCizGoXRP9FE+xxXhScvFYnbFMpI93pTwfQqwm0ve
	 YsMroxfxCydMfSIx/KkT9/JrST429YYssuTXfbVpH0dwyyBZYMPqTJfJK6nRdKtjQEylw
	 MeiEuTpX9nTVlDF0voe33vT/j0712c5zhrJA8uCJ0DfjLirqzzzXaRHXjpmGJbuvWw9Do
	 K0BvlCQBuE5dj/Zxl9B1PoNr4pAxvuYSCV73FpHhjDrn0qIIT169xrI0HsVhKDZxt7QTd
	 bAgHbQ2zAtnXwUlqULbtoQ5XyDVnIidUfdoZRu8mnwJEXFGLFsEapttRzOchEtS8A7g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F338E1F00A07;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796998417;
	bh=5SXoaAqW405z8rP2J/6wGopbXUJjULvHCCUebvtU3eU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Z8kn3Eo0HiNcARzpo3j1iVQZqLdEOm/Pp/6QVjJg5eAygvmaZY0eT/LfdFNrO4wrJ
	 7hrpIvclFHOitJIRZ12hIwevx5YLQb20XFtsHt4DRrXwy+4TUpS1bg+ALjQmiv/iXf
	 XuZXS8mAVWQenvPOr84i0/VkLfDg48GZu7yGsmlWVnw4fF1I2icEvLUFUmfRBDUGYp
	 FBsl9XZJwc975dyW+Kg9gAyFP8hp+V66WHFkXqfNMRj8g8kqK4BK2u1yiGHefteC3i
	 /m3mG22xLrMRlJFhWmBqeXV8TSySE0zI2ydebH4PHA03GKvAmt4EiYSenwq0SUeTG1
	 fTPizHREJ/Plg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8064852870;
	Fri, 11 Dec 2026 14:13:36 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Fri, 11 Dec 2026 14:13:36 +0000
Subject: [PATCH 3/5] media: lgdt330x: Unregister the I2C client if attach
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
Message-Id: <20261211-dvb-attach-v1-3-56d466a96351@gmail.com>
References: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
In-Reply-To: <20261211-dvb-attach-v1-0-56d466a96351@gmail.com>
To: mchehab@kernel.org, hverkuil+cisco@kernel.org
Cc: crope@iki.fi, linux-media@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796998414; l=1727;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=ttrfda2vmmKF1PG8dxtKijrfBaDxFt9MH9XeY0bgnxE=;
 b=ACFZ8ltC+7BWdXbw4NXZRX/Q5YgCb6im+jQbKrFu2ZGkm5S6HkQ4Z3FLUDl2p8OiumNAYOY9g
 VP0GOn4PhlqBecVn4lF0/H+JlZXPUTEIUVvBYR0RT47Ej1uOGvGWPR4
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

lgdt330x_attach() creates an I2C client with i2c_new_client_device() and
expects lgdt330x_probe() to bind to it. If the probe fails, for example
because the demod does not answer the first register read,
i2c_client_has_driver() is false and the function returns NULL. The
client device remains registered after attach fails, but the normal
release path is not reached, because lgdt330x_release() is only called
through a frontend that was never returned. The client stays until the
I2C adapter is removed.

Unregister the client before returning NULL. i2c_unregister_device()
handles an error pointer, so this also covers a failed
i2c_new_client_device().

Found with a static analysis tool and checked by hand.

Fixes: 23ba635d45f5 ("media: lgdt330x: convert it to the new I2C binding way")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/dvb-frontends/lgdt330x.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/dvb-frontends/lgdt330x.c b/drivers/media/dvb-frontends/lgdt330x.c
index d90f642e9237..15a0719c0f70 100644
--- a/drivers/media/dvb-frontends/lgdt330x.c
+++ b/drivers/media/dvb-frontends/lgdt330x.c
@@ -922,8 +922,10 @@ struct dvb_frontend *lgdt330x_attach(const struct lgdt330x_config *_config,
 	board_info.addr = demod_address;
 	board_info.platform_data = &config;
 	client = i2c_new_client_device(i2c, &board_info);
-	if (!i2c_client_has_driver(client))
+	if (!i2c_client_has_driver(client)) {
+		i2c_unregister_device(client);
 		return NULL;
+	}
 
 	return lgdt330x_get_dvb_frontend(client);
 }

-- 
2.34.1


