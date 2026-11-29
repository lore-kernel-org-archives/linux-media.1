Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795937215;
	b=Lvx5fZF+Z9L7SUUxXjP7fNCgt/yf++H0AAgmhENF2lDfgkSe5udWUXaN/GNMlzQq1ZfN
	 4HUflJP+LWYHAK4xGn2kt+09zQsHOMMhqP4bg5KlpNFcDZQPfnxCctHDXhYIHKfPo/lKy
	 SPT1/YYhKeHWccZB8WqLB8Y70cky3Yj5X9gTnqC8R5Q8F2/Afb8g/Mc6yNFQUrdPAxFmM
	 uahyhY/hJYLtZPEdXHwHXpbVFrosKdpf0UocahHxBxtVCOeeY4XIy5ERPs4luyPPPouyh
	 7SOitHMVAZ+N86av63kFlaeFGTvWt7iaTrsmIzSd6Z36XkPCAafQzI92fAK3fHJC/XA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795937215;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=etQe/3CxkzeTcJB07vEJOMnv//sancloIHVmnvpOnKU=;
	b=Kxkc1GbCzEx+KQTflYI7PeXNejDITP3SgqR32XDypoiKEM0YIZyY9fMlWvnbFbg2s2Oq
	 ZTj4KPOp57T4f9VWCVTcUVPB1aUfwwoENEEDIDeDg4yfX7Yh+qJiyAy2nKsRQ5Qng9Qvg
	 2jWUlVPRwFFRx2JXn1oH/FfTg1KIIhoVguTn3CkvKteQ+h4ndWAcR926/slRKsi7HiQ8t
	 HfX2vKhDup+E4jJCztLJ7LgMvWtn3YLNkNxatVXkKvsvkWaG13+LsAWDiZFtANTq7cTfr
	 JxA8C2CMEByeDahWBP8LUn9zwsRwNF3ab1/NXpzSi9gGKp0NxCZyKIBoJDfArXB2+sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwsmfD9c;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E0C606A31C
	for <linux-media@vger.kernel.org>; Sun, 29 Nov 2026 07:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XwsmfD9c
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795937214;
	b=vUDOPxt5APj7ir7EAW2TFTE+KLh8X6hFBrRrszWnaoCN0JqsdRuUOo8IR1jbb4VcIiGw
	 FWO+UddZACjZ4uvBhIykv9YbFQXW9BXwGxwhTSJQtf7Y1ECe5CUHv5aqWypMKgSB/xhFH
	 qtKTYCbitInpNOkhRddvvzpQ5Tksr7M+9V+t18KMjqOPo0vHVt9JXUJfdxfowHRPOCih+
	 0PbXfHLHIZIMmaQhSkHkp6Zw9cG8k2fCGpPjSYvvM1thCkLRn6Gy1alZgxC4hN2UNKlA1
	 zgzWAzKO/NMuguW1ZZYgt+fOJbe6rtE6XbOOUYJAJeIrNFnSCnUsd4DwGyDUgZcWzwQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795937214;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=etQe/3CxkzeTcJB07vEJOMnv//sancloIHVmnvpOnKU=;
	b=AgReHNZVWREC6NLlEGJ5tktXMuClD9Pt7ojDY4uphlBA3pEYJqPV3JER5OEvQkfvAS7w
	 U39fdCI9wWxBu6vqklzTQhKPAboZUiS76I4VOPrmnmyCQUigx7N/U5sB31V+F2NFNcOV2
	 dKVCG20qWzVrGYQXJCIM9X5uPOMqkPt+1ddYEEEFZfhlP7d+X9OyJwSyV+cA0r5or5Q9C
	 Uaa5rp1SDCS7TQoSRn31uQM1hUEKd2l2CCcIuywhkcJ5yTWCpINWkFJ+1l2gy2/0WZ4e8
	 eL835rTNS+5Swr/6lMdon/dTuZlzLxgYmc+55HQ17Hlwizz3SuAde31D94jE1hXWK8w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1DE41F00924;
	Sun, 29 Nov 2026 07:26:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795937214;
	bh=etQe/3CxkzeTcJB07vEJOMnv//sancloIHVmnvpOnKU=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=XwsmfD9cxZV51Y08tLZLrka+Q/smUwEQ/K1Zb+9+0XKlbXSLDpR+1ZUG58Qzu/WnT
	 diLMHXm4liQWc+t+p35LO/mOzUqXid7w7WtHgQmWiQ3QUsGDyCAo0BD0ZQuw6jIa95
	 54TB6x0gm91j5lMMrskFlXkO1/sSZzXr36gP4Eznl+L2MOxOxbL4045CBvBz/ESAGs
	 doANASFHKSmt2jlJ2/Gylk+H54FHwEIWlb4Um0GI4R5fqJGZ9vC9wn9hpumJZ6teUZ
	 q59Yg9GkYPx+qwB4+kkonjaCmOwg9Z2VzxA4SX7Monk3URdzFpKBJJW7cTV6qUdv6D
	 erTLDRvRDYx7w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 496464E390;
	Sun, 29 Nov 2026 07:26:45 +0000 (UTC)
From: Arina Kharlamova via B4 Relay <devnull+arina.kharlamova.mbzuai.ac.ae@kernel.org>
Date: Sun, 29 Nov 2026 11:26:43 +0400
Subject: [PATCH] media: i2c: ov5648: Fix runtime PM leak when s_stream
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
Message-Id: <20261129-s2p-c23-v1-1-efebd0e28e01@mbzuai.ac.ae>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ5AMBCF4avIrDXRaZC6ilhUDcYC6SAScXfF8
 kv+9y4QCkwCVXJBoIOFlzlCpwn40c0DKe6iATMstEarBFfl0SjEztnc2NL0BLFeA/V8fk9181v
 2diK/vXO47wdjBXM3awAAAA==
X-Change-ID: 20261129-s2p-c23-22da953973fe
To: Sakari Ailus <sakari.ailus@linux.intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Paul Kocialkowski <paul.kocialkowski@bootlin.com>
Cc: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, 
 linux-media@vger.kernel.org, 
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795937204; l=1421;
 i=arina.kharlamova@mbzuai.ac.ae; s=20261123; h=from:subject:message-id;
 bh=Lc2QEpqtjnUmcudSdnR+5zGImX6sDLI5XiNKaQuYfhI=;
 b=6zNoWe+B2U0/QoivepzOxW4zCUai3dhPeow446ee7eVFs7KqydsvtzPhwawKRAG0K/KnaCBVH
 3alOhdnauvLCr6PxxujEEjh6hdpScz91VbRuuaNiT41kYyytoIjiU8q
X-Developer-Key: i=arina.kharlamova@mbzuai.ac.ae; a=ed25519;
 pk=DzQWwMpUtJvSDuzprqvRdbrC72n4Sq8dW6cq3NRt2Mk=
X-Endpoint-Received: by B4 Relay for arina.kharlamova@mbzuai.ac.ae/20261123
 with auth_id=1625
X-Original-From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Reply-To: arina.kharlamova@mbzuai.ac.ae
Content-Transfer-Encoding: 7bit

From: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>

ov5648_s_stream() returns when ov5648_sw_standby() fails without
dropping the runtime PM reference. When enabling, the reference taken
at the start of the function is leaked. When disabling, the reference
held by the stream is never dropped.

Drop the reference on both paths.

Fixes: e43ccb0a045f ("media: i2c: Add support for the OV5648 image sensor")
Signed-off-by: Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
---
Found by checks derived from the spec2patch kernel API specifications,
with the help of an AI coding assistant (Claude); I reviewed the
analysis and the fix.
---
 drivers/media/i2c/ov5648.c | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/media/i2c/ov5648.c b/drivers/media/i2c/ov5648.c
index bb06e66d28e0..6b27ca35a6a6 100644
--- a/drivers/media/i2c/ov5648.c
+++ b/drivers/media/i2c/ov5648.c
@@ -2149,13 +2149,10 @@ static int ov5648_s_stream(struct v4l2_subdev *subdev, int enable)
 		state->streaming = !!enable;
 	mutex_unlock(&sensor->mutex);
 
-	if (ret)
-		return ret;
-
-	if (!enable)
+	if (!enable || ret)
 		pm_runtime_put(sensor->dev);
 
-	return 0;
+	return ret;
 }
 
 static const struct v4l2_subdev_video_ops ov5648_subdev_video_ops = {

---
base-commit: 25faec9ce61c01fb45abf812a222c5b43c3cd5c5
change-id: 20261129-s2p-c23-22da953973fe

Best regards,
--  
Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>


