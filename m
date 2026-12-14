Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220613;
	b=0VgC72QdgTUBI3nYBxaecQIO/u9fvr4m8bhJKV7oNNZo4Nfxc1X0OKZnSECCO+Wnuho8
	 MIi3bo8/Sx6lFdTYgV4RKGY/aEyrktmBMNxjbz7Ow/PSViUg7DiWnChoybFSSjgkKSE3k
	 EBqX3JZkG8Vxe+W2IYiYh8GLSRR+eUKGixQmfXpANxNZ1Kqj0VTIG7R6doelUDnbRmbix
	 AYV9vvi9kwx9JU2nBNLEBKYVQBNfDmNDCBUyxwP1TQoYvWT7hboMK5uI1qF3QNpxLTfz7
	 Cr74/rLn2uzADDq4aQ7bSTzhyyYMeLHLq73T/wT3cJig8UWVw4LJqqw5IgENDbBMd6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220613;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0V6wExS0alQSixjxf4QXnqvorDMk8im+SC+/yit7BYE=;
	b=xFqs0400A8nTOF0SbI6rA2BexNjHlm68irnlzngl+/6DZqM1vSQ0hQ/JEZFmFgn8BU5j
	 KjRtJxGjtvH0TLNHLCcXJaWaq8xRF9FnXoZhMdB7DPrE2p8xPpNkXxw9YGPQjMEAfBUGn
	 51HyU8RkykpireUtS3tNIFF/A2zPGvjwY4B+nxbDTSUs5bKZZuTLK4qUXDVwSRxiM+Q91
	 iKjDC+Ly2lfxFinfIUaqbmBRxdmZhjNDoAzO5iqcmiuxylX9tZksYauopwY3/WNGM6faJ
	 mDTf94AcaIf4KwoFGjhC0WLCzJpST9kxfeBi0RvoZI2Lw93dVNrwnTQfwMJmqapXnZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSkoBMVW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF787606A693;
	Mon, 14 Dec 2026 03:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSkoBMVW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220612;
	b=OivrAk2poLYmedUjR7NlyQD5kn3ItnQsPXoOg3Hx/xdd3W5KZZsdmHC8muFH/6tLJd2B
	 TctNNKbd90zZZGi3pSbl1qoFtDfmDFlLTXm9QFHn2VkAOUq3KTVi162rcuSliEJALM+rt
	 wXpRcGoiK0gSQNQyRAl97+D8oQ8uRlfRDb16o3WQcXUSdgdZIDVGNcN6tUgGLRdE1B/TC
	 uax6BesBykb2C/MQJS7lqFyoDza0XJuE+tTvoLvsHCKVqvNrEcCuxE+cVIQopDdT+ZRMD
	 3PfEqbXnZd8iZfR+lbJduuXEFnFFSFf4dtszovwWrGGUeZtnM45o8X5MrB4bSwGHMhw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0V6wExS0alQSixjxf4QXnqvorDMk8im+SC+/yit7BYE=;
	b=ZUURQMTZd1lHhNw0z7RskqFQ9GAL5BhafsgZSK7kEpfE4ArmdLMELP34rDmScz6Ej3ut
	 Q3KDe9DVO0ttNXEMAQ7BS9dCOysBJZ8gKDB58YuGhcl5uqEogXGDyrJJxA0DmbI74RQgG
	 qsE43qMP7GRZgrKU3b/jHkz16xbbbcVXRlGb5ukSzgUZsJNT6Y7MB7juo+EauyajNRrtP
	 ylZ7q6RrGzYCbZiaGj4yCDHDJV0R3cIrxw9ryBS8MEgXoxXfh8zY3ydg0PE7CyNRj1YWY
	 4I3+GEIe8GM7Ap0b7W7SuyOqwhQscjKV7cHpE7P9SEAM9FXAD+2pDidjQBTdrrzF7dA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 397691F0156C;
	Mon, 14 Dec 2026 03:56:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220612;
	bh=0V6wExS0alQSixjxf4QXnqvorDMk8im+SC+/yit7BYE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=CSkoBMVWIL1clFOSnZbcTOmFPM/R9JF8QyADWR97TudYcF5Eig5J2KRAEcWngyglb
	 LtuaaYpwbYV1aiCS3swiDyNkhnydWwhfz7kvZQo99Hnc8Z5rywMrM7+VebdACeF/I5
	 yz1TyodCMUUHqpLxE886JPoOb+r7aT39ok6cKKM79HWT+hpEZ08f3yoZnSxuIlPD3S
	 1EZUO82tSt3JfkAlO0/HjzAVF/Ocw9avf+R69FK5AQhKmTS+3HdP9jIMBb0RuGj5Iz
	 rIu6wktCTa9q6Y3CMsfUnsD7JGQzzjC/hAmmQmTrN7vJW/Y+ZFmohF/g/GBXaQLcNA
	 9XA90pDBLFowQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BA4F353925;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Mon, 14 Dec 2026 11:56:50 +0800
Subject: [PATCH v2 6/6] media: i2c: it6625: create debugfs files after the
 initial control update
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
Message-Id: <20261214-upstream-it6625-link-freq-fix-v2-6-0054c464554d@ite.com.tw>
References: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
In-Reply-To: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220609; l=1761;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=eauOXlKPQs3mDHGGG15g1QHqAAdcoosZQEZPdVnnAeI=;
 b=FlN99hnwTjCDI4oFU6njs4EORdDTT44rcTZndgw1L7TeG33JiwxoRse3Ndotbc57VAYOeFMs8
 Doew+RkNK/hBz5fv5AiBRK0QEZdbA1UqusWgHhK3QL/i8BeYM9ieq/e
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

Probe creates the debugfs files before it reads the input state into
the controls. Reading an InfoFrame file first handles the pending
interrupts, and a 5V, video or audio change interrupt updates the same
controls. If such a read runs while probe is between reading the input
state and setting the controls, probe overwrites the newer values with
older ones. The interrupt has been handled by then, so nothing updates
the controls again until the next input change.

Create the debugfs files after the initial control update. The error
path already copes with files that were not created.

Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index e16629c9299a091771843be6c55c4e8eab4f81ce..62a1100b33667685c639d9fdcaa1410b30a61379 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -3096,8 +3096,6 @@ static int it6625_probe(struct i2c_client *client)
 		goto err_clean_state;
 	}
 
-	it6625_debugfs_init(it6625, client);
-
 	err = it6625_initial_setup(it6625);
 	if (err) {
 		dev_err_probe(it6625->dev, err, "failed initial hardware setup");
@@ -3110,6 +3108,12 @@ static int it6625_probe(struct i2c_client *client)
 		goto err_clean_debugfs;
 	}
 
+	/*
+	 * After the initial control update: an InfoFrame read handles pending
+	 * interrupts, which update the same controls.
+	 */
+	it6625_debugfs_init(it6625, client);
+
 	err = v4l2_async_register_subdev(sd);
 	if (err < 0) {
 		dev_err(it6625->dev, "%s %d err=%d", __func__, __LINE__, err);

-- 
2.34.1


