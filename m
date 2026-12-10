Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796914713;
	b=oFzHSYu2zDjWM3GitXTB5o6wsigZeCmXWyYqi6MEbEnnGwH/urEbxBAA5G64U0VNGcGP
	 Hcd4KgC70F3WRc0QXALiZt6q2W+ZyeUCvWRHdziRBpAgF+CVyAnyzBb0cVxKEpf7dLY2z
	 op+UwTF0ieeV9BRwkZ7LYSIJP13+yHVL/XERhhOZGaywGVzcANqZg3ES1s5pr26Su1Ln6
	 nAz5yNzZreEB5cpWZMmmfcYu0o+sah56ZwC1APOWpUMbwPzm+6i6HxupsldaIp90CPdS+
	 cP2NtzSovmyrp5qEM/xEAVwHAPpY6UJvgy2a5tmAktzom80O2Q2HrYfyffAKaq2tyvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914713;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=1JKomvocCwCvBghXhLd93eVKBgPiV36sX5zcIZ+mClA=;
	b=qGN9KIEKx9rNq1WoZyV8QbGiVfEgKhRYya2l7huqDPnAUnN2LwxEpYoMr+sJDVox+42R
	 PI5Kycvt2iVi0XXfr9ctFU5ODjal5ly/rOFn9a8qX/+KHaBJRIVInAC7JU+WEtX7nwvn9
	 wh/f97tKpaEg71dT3K5hFkGsSkcRazOPM1P3c/yzKVqLgDyWwiXXBkWwwuAX5sZsvdvM/
	 DmNGNPGNi0p8rp/LIoEjBWw+FAsVexFiC332+KQ2qoP7sFBveTLQNfqGmhmklA/OJ1eo3
	 Mnxoplw+Uf/s1KYMbU88YmBNyHdhzdfyuE7GV+Fh8udrbbXyP7NOy/SjRiT1aKRAV5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFIbPsP7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262D9606A6BD;
	Thu, 10 Dec 2026 14:58:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFIbPsP7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796914713;
	b=m/HDCm7057Oo39xUQOYB0E6mxAFUkj1UzZk6XC7L39/aTa0skI9L76iPSyHcCNWkwSHu
	 IwKjJ17bBtM/k7qHL+p78bQ9BJJOzziskIOXjd1FmviDD9pMypes+sDFuX4fOLwuyOevy
	 vfXwd2MPiUM+ZM+/WAoJDEOggaP86xLg9waUBsbSiFhgngrkyThdLxvVjBRXg+PxGZlOZ
	 KBXS2mpeAtZzKvbbCdiTSfoASDvR5M3+o1Y2y13HiVOdgnPuRLvungjNcNP61qEIJQyv5
	 m0UKEa6SWyK+M5dDyhnQlBkDwWIyF3tyKWncIyd1KBDl6xYxNTgm1i9pyv3G6mVZ/dA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796914713;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=1JKomvocCwCvBghXhLd93eVKBgPiV36sX5zcIZ+mClA=;
	b=LKSqKGOG3Rrl5ieX9zW8eO4WOkHl4MExpjCQU76AUefzmUuI6v1Ydxq39heCrLboqsnz
	 A9ocTTydcnzMQhFLY95wD9YOzlLVo3F2H4UuEoRBBF2rjhwGzZU6w53nOlR4o0L3kW+Cr
	 gXpK0skLUmaQb8sEuXZKMaNAKKomjspB2j/XysBCS4yVQ2FNw4ZEUNnCuJBXFxo0pJP4n
	 3UU2RW05Q57fEapi4cmN0jkNVtUCUFBBNRwjvCMyScU3SfO7MStq5SEiQnMh9Y5SMCbNw
	 ddEsoyuc3wFM0PfpeFzrbcfq2Y5VQb7D2MTsrc4Clc880BMYyOa0jiydJZnpWtFmLpA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C1E0F1F00A15;
	Thu, 10 Dec 2026 14:58:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796914712;
	bh=1JKomvocCwCvBghXhLd93eVKBgPiV36sX5zcIZ+mClA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lFIbPsP7uVfS7TIEG2YEXcH8CSacjV3QKNTpvMfjb7r4cR51cwdG11n1kgIsI9zeP
	 ci16I2LjE7GIiOom1nddHQT762BlmspExoL31DmIh+05hWJ8tGxTOFTAd0mZaD7BvP
	 D5uSJAQCKRRIb+M3bYz/3YUt7hkyGh49rfw3FhvY+j8SUl5IKYGdQqQAFO+M9s4y3k
	 6ZtQJpvXJKfA5iHbGySJu+lnORk6e2rogB7BFb+0uPwQwnVJUX//bBM7y04mIL3QEy
	 anJjToeM9D0qNGZBw1N0Gj7kn0WlKf/9892uk0/YqcWb2BV3cZ5qFEyahdxprDDu3n
	 DRq0Pjppyx2EQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4C59E5210F;
	Thu, 10 Dec 2026 14:58:29 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Thu, 10 Dec 2026 14:58:28 +0000
Subject: [PATCH 2/2] media: i2c: alvium: Free the endpoint on probe errors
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
Message-Id: <20261210-alvium-ep-v1-2-62c4dfbc2289@gmail.com>
References: <20261210-alvium-ep-v1-0-62c4dfbc2289@gmail.com>
In-Reply-To: <20261210-alvium-ep-v1-0-62c4dfbc2289@gmail.com>
To: tomm.merciai@gmail.com, mchehab@kernel.org, mhecht73@gmail.com
Cc: hverkuil@kernel.org, linux-kernel@vger.kernel.org, 
 sakari.ailus@linux.intel.com, linux-media@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796914707; l=1984;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=G+yVjeJWcJw/6mpdQsfzTqeZO2UaZ1VKsyIPyQBGyfU=;
 b=YWb+KZ/pL8N0WbDfZF42QyXvgAfM2MRA9c/CskHZnmszPlfv2Ljq3dgXD1sSk9FB1rYze79sQ
 3YTTaRv+MyzBIUN0j3eJHWq+HRLUo0o6gnDRTe70RFBUBK8CctZj292
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
Reply-To: shyckless@gmail.com

From: Suyuan Wang <stevewong@hust.edu.cn>

alvium_get_dt_data() parses the endpoint with
v4l2_fwnode_endpoint_alloc_parse(), which allocates
alvium->ep.link_frequencies. alvium_probe() only frees it through
alvium_subdev_cleanup() on the err_subdev path. All earlier errors
return without freeing it: a missing or not yet ready vcc-ext-in
regulator, a failed power up or detection, and the err_pm path.

With -EPROBE_DEFER from the regulator this leaks on every probe retry.

Free the endpoint at the end of the error path. The err_subdev path
then calls v4l2_fwnode_endpoint_free() twice, which is fine, because it
sets link_frequencies to NULL.

Found with a static analysis tool and checked by hand.

Fixes: 0a7af872915e ("media: i2c: Add support for alvium camera")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
 drivers/media/i2c/alvium-csi2.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/media/i2c/alvium-csi2.c b/drivers/media/i2c/alvium-csi2.c
index fa6fa342130b..14a935ad89cb 100644
--- a/drivers/media/i2c/alvium-csi2.c
+++ b/drivers/media/i2c/alvium-csi2.c
@@ -2445,9 +2445,11 @@ static int alvium_probe(struct i2c_client *client)
 		return ret;
 
 	alvium->reg_vcc = devm_regulator_get_optional(dev, "vcc-ext-in");
-	if (IS_ERR(alvium->reg_vcc))
-		return dev_err_probe(dev, PTR_ERR(alvium->reg_vcc),
-				     "no vcc-ext-in regulator provided\n");
+	if (IS_ERR(alvium->reg_vcc)) {
+		ret = dev_err_probe(dev, PTR_ERR(alvium->reg_vcc),
+				    "no vcc-ext-in regulator provided\n");
+		goto err_free_ep;
+	}
 
 	ret = alvium_set_power(alvium, true);
 	if (ret)
@@ -2510,6 +2512,8 @@ static int alvium_probe(struct i2c_client *client)
 	kfree(alvium->alvium_csi2_fmt);
 err_powerdown:
 	alvium_set_power(alvium, false);
+err_free_ep:
+	v4l2_fwnode_endpoint_free(&alvium->ep);
 
 	return ret;
 }

-- 
2.34.1


