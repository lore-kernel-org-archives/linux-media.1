Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796793023;
	b=n1OCkMgNLLYOqn34PGfPlcVbq2ptbkRPg78tHtKuNb5AlnNL3L3VGQCyf3VcdwIhzsc2
	 DPlpL7+cIzGK3vdoS9SEYswmaeFkrZoN4y+i3y/BHZB+hxoxckXyzqG/IqlpNdF71Rc4z
	 EO4D28JiY4HT2zfVZ1abaMu19otrM9m5TzJ3h7RyHcji6VVoacjco7JDNPlR/Tkde7OqI
	 y3OcEWCAOaj3q36Bc9R8yQyLGKk2NxeRQYoyj83UQI19HBcrIQS5IcoVe1rnvQES/x7ud
	 aGr3TMa+60GUwOHDKHltIddUCcOxrPJ/C/T9ZTXkYLG96g+g0FVc9VM9hfs/MsfrL1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796793023;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ZlHl73aAnA4RxpSdKGKNALm8Q5CUb0gfhTRWm/dUgo=;
	b=TqDFMgyKdclJ576pF+HvapvoI9SVZueo5y1k4KCFr28aW8ICXhugn528BqvWUOGH9Fnp
	 eX9Ux5SaL6PVOUjRD/iF+UyUEQHVk7kqaMUoGuAkD+dXmC8LH8OgJgFwyiOfMBBNKL8D/
	 gRS356Fr4R7cBFZXpuBFfkE8kFhMj+odDegbiOYCW+KwVLO3jx6izV3h4mvqRmg+vHQKM
	 TFqhKl04NfpZ2SshUI34GNbvYHoiDnsVFYNK3kRQzXjKK+e5QfMzS7RzDL7N6HKVbrqFR
	 WKOXBD/M6npTCfEefOx8RfihvbYv1OpIkQ6OaQQmZd/2Al/iItp8iHXW5n4zhWjb87A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBO029LX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65614606A682;
	Wed,  9 Dec 2026 05:10:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBO029LX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796793023;
	b=ltpgYk8IzYNBbUScogThnBuvq45cQgPf93KxLkL0ifKkdtWqZK8m4Egcg20wQyK4ghdl
	 1vYoXaT60wJbSkS7cmZHGj54UVz3O8inxEGdU8pA+MWrHZHqo3qQH6xjzs9vL4mXvtPpa
	 6wnLB1W8lwlo26NR8Z+9RKyxAlMD+bjkdj473T1lQf3DoQSn/3Zdvj12Ocn0aLK0fFlgK
	 mxODs8Cb1dq4n4GUmox7HGzmMp4p1IdNunX5HZ2kPCS1UhRQYchOHFLfqookyMrzcWb+U
	 HAazb/5FreTbkfokyDFUvYjH2KsjRnNsGA+Xu3jFOz+drzhi7IpzEAJ/UhOXOYBFtjQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796793023;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ZlHl73aAnA4RxpSdKGKNALm8Q5CUb0gfhTRWm/dUgo=;
	b=dKFyMoyrGNBsdIwhyGEILjveygvb8rzhFB+cU7nYTK6qOD+bZldDm1N3UEcpICzMCFnw
	 sexY3bGt8WoMjeg/W+fOu8PAgKu2FFZsICeLeac088GUML3nM9avQWD6l63X5mCZbUArm
	 PdGIqmISHqSNeYBl8vknn0g97/MFDbmX1EEHxQJXVhsiClbugHVrr/6y89ZOZlU4rarUC
	 ITTl7ytFr3STVdBU0/JXz5VTD2ywipSz7ye6vBbZnH/2I0HHS1VliEeOpod3GxOjXx3JQ
	 VrhkDrm/kAsKUMtneDMv89/grUw9yqBVH6hJJqjvdxkmb0MOFAIKnFaPIItOJIprgzA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 33E211F00A07;
	Wed,  9 Dec 2026 05:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796793023;
	bh=8ZlHl73aAnA4RxpSdKGKNALm8Q5CUb0gfhTRWm/dUgo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oBO029LXcuWrD4kAu1A1FSw7k21kX/myuLCVW5ssBxVvfoSvWdSSEkpJ4nMBpy1oc
	 /F8psQmFMl8IUTH7NSIB+Y/gcbnPJBKhoEhKOm0/ltTISnWIFQRX8wzseT6w8Ptr93
	 s7b7gWu/qzTZE9xxlMezLOyHwqJI1LC9Gzl8MuAe9nAmQh1Lif7O9N9goS6M5Q9I7r
	 b1pji7VEmXbDPIyVWNBLU53WWQCWP+R5D7v434ws3iLLbftBAiAGPkBdlNLcgtwHI2
	 EYf2o295yEUkREjGB660qgxYIFnHqgCjZ1kCxJfR0cc20gKrLINMRqsBsEjfjbGItp
	 HdPoF1iBkknOw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B4D4651727;
	Wed,  9 Dec 2026 05:10:21 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Wed, 09 Dec 2026 13:10:19 +0800
Subject: [PATCH 3/5] media: i2c: it6625: keep the HPD work disabled on
 remove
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
Message-Id: <20261209-upstream-it6625-link-freq-fix-v1-3-01d5e1313154@ite.com.tw>
References: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
In-Reply-To: <20261209-upstream-it6625-link-freq-fix-v1-0-01d5e1313154@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796793020; l=1180;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=5ytO3l3SwtgxFnOlSyfpdId2/Q+k8uPFfXhV6IPB/sE=;
 b=+IE2VLGAXr2CYChZ2kYeFxXOaU74EZXJtBsYUIAhSVoow3LRHVf2+0lkOExYfizU1Lp5/17Ms
 dy9Mo6ZhL/rDgJ/YSJmfHCbz3Wee8hF9PgXqT7m117YfJkhS5GI/OIY
X-Developer-Key: i=Hermes.wu@ite.com.tw; a=ed25519;
 pk=qho5Dawp2WWj9CGyjtJ6/Y10xH8odjRdS6SXDaDAerU=
X-Endpoint-Received: by B4 Relay for Hermes.wu@ite.com.tw/20241230 with
 auth_id=310
X-Original-From: Hermes Wu <Hermes.wu@ite.com.tw>
Reply-To: Hermes.wu@ite.com.tw
Content-Transfer-Encoding: 7bit

From: Hermes Wu <Hermes.wu@ite.com.tw>

it6625_remove() cancels hpd_delayed_work before it unregisters the
subdev. A VIDIOC_S_EDID that arrives in between calls
it6625_enable_hpd(), which queues the work again, and the work then
runs after remove has returned and the device data has been freed.

Use disable_delayed_work_sync() so that the work can't be queued again
once remove has stopped it.

Fixes: 142e5f00bd57 ("media: i2c: add driver for ITE IT6625/IT6626")
Signed-off-by: Hermes Wu <Hermes.wu@ite.com.tw>
---
 drivers/media/i2c/it6625.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/i2c/it6625.c b/drivers/media/i2c/it6625.c
index 34d3c44d1b30e39f9870e9da63658e2c4666a35e..f54f6c561b25f7805052eae21ac78011a8c83b3d 100644
--- a/drivers/media/i2c/it6625.c
+++ b/drivers/media/i2c/it6625.c
@@ -3176,7 +3176,7 @@ static void it6625_remove(struct i2c_client *client)
 		timer_shutdown_sync(&it6625->timer);
 
 	cancel_work_sync(&it6625->polling_work);
-	cancel_delayed_work_sync(&it6625->hpd_delayed_work);
+	disable_delayed_work_sync(&it6625->hpd_delayed_work);
 
 	v4l2_async_unregister_subdev(sd);
 	v4l2_device_unregister_subdev(sd);

-- 
2.34.1


