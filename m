Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797220612;
	b=5d2EKa613hXiZrf6Iel7lWeSYVzoC96BjKxNRNVXBkbh0sDJUxYjp5miiyl2feKnvl5O
	 RWMT55hKzFf/jNdnWPzPy2f3zzT/VbVIgdEmNLMDRckqcrZEZT0lL6ri3sLHi/cIkELrA
	 MItUaiaQ+HHtwtIOMPyF0iyiIhkAQkWA3rmkH1BBaSr2sLIu8AVeWG6Lc9X1KSYLyDnmC
	 R9KhX+NEc8EWXL8NvMWOOFUYjXfDDndn+mUO9Dh2iG/6ZRLttx73vwrYDbeFzithBLOYn
	 3ZiH4S71Iml2UTt+xvQYyXLWQuBi4imqXzUKUU050TmbZY8PtjtTUCiKXpMk3Jw5yrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797220612;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ZlHl73aAnA4RxpSdKGKNALm8Q5CUb0gfhTRWm/dUgo=;
	b=UUtyiYn55Ka9rTJN9tHRZUUhRoGpigWpEktXUUv3uQExCwFmYCQUgHF0UMUwCd46Whsm
	 l+cVfrt8+dZ1gz6BZIwticR1vwP+PGODfFyZhKN9y9H+DJS2RgbOmgeTOIu856PsagQB0
	 1hALNjROTsfLumnvykc+Y2yV+7ny3Jdm2U1y8q+BJtwlRsF1qxhbXUJdQJfh9hndeaqYh
	 ccaepkj6DEHqpgHI/GbaXrogdEkC08QSvbH3pSnVXRHUeKREK4A+lvyb7b4nYvAmHNtFm
	 PprOlowTNVpoZsYnyhFmd+48C6gAd5m9eLduap47QYLrK83OdGhZgOILfGsVMmC010A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clgIrzVm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C641D606A687;
	Mon, 14 Dec 2026 03:56:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=clgIrzVm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797220612;
	b=PGEhaIDIIozKNaNJm+JtobcPgLcntsyZrzufclIw+ObGyC1KezYQauy2GppINjV/Yc4L
	 IcQvtOttwNs+z0kFNJalaFmB7ul9OYFD0uHePSVeKW3xrIYCquilqMm7IsLaWmeQ4xMf0
	 R9Y6M6NDM/mOV6dR9m08ypGZ5PjxhUEaXw9NZZH1Fk8kz0PrStEWcCVxpfMEVpCAo65xo
	 GqBS8UbUtK1eU2oKimPGwQDyhXByhou929Q4ss0Pnd8JH+iWeDHXTTifbBRuK26NWvLYi
	 3y+G0KmHRHMu9sOX7I+5xrlfWsbpIaC+24buScEbZ7lZKyd8S1Vf7LC4ky501LvPzPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797220612;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8ZlHl73aAnA4RxpSdKGKNALm8Q5CUb0gfhTRWm/dUgo=;
	b=L7A0NHT9NpXNmmznSZte2KUIl/DBwNopK8GXV55mFQQ0UEjACl+JDFshKQsXlmlVmxT5
	 7IORflAWTquvpezGUj3lGcPOt3OCW3eW5lFEMMsEzwRtrDhoh4Yu5T+Z2L+ExIIa+0cPq
	 dpQOjcCRbjsZgTNJJWQckFXZAs/QhsAMiSxwdbvdC0PqdbOTeB472GaZsTuBHm3fZFcow
	 egC9+bijlu67Q4ra9403bbyzg//Te2+O07grX4kGcpMhZ94SMqBZlsCwkjfNTT6EV/UM0
	 ubV8GMtmlMHDD7UsEHoi+UBbk8nzGCJuC8WdVpPFH8sfHODimd6WKgp6+6x6hosbuLg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 9D9091F01565;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797220612;
	bh=8ZlHl73aAnA4RxpSdKGKNALm8Q5CUb0gfhTRWm/dUgo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=clgIrzVmiGlLw5ujHP7OQJ2APwjAitessKVDx3yDzhJVN/z/IP+gsqUGVZvRtmai6
	 87tDbyvm7yQHLILAby1qOPDJXQyyVQ+qAfVYtAbtJcIlrHgQnhFNEoi3aFVWbMYSgA
	 /HQJ/2rOsaEG9gAdUqFD6btGNqkQH9fp38DV0rejcR2bt/MRbPSRnmmcUCZFigBQCf
	 aIFm7NHBs6SWuccDxj60O1g3v3IEEvyf70l11cWItoUD0XtS8QDvmFvlx5k4iE9oid
	 NTj75ns2RfLx0G80YRiuZKk28otjgCUfQ6azQgmN/Wfb9svw5DY7F1JaUMSCp0UGT4
	 wWjDi7b3ZKaHw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 2B13B5391A;
	Mon, 14 Dec 2026 03:56:51 +0000 (UTC)
From: Hermes Wu via B4 Relay <devnull+Hermes.wu.ite.com.tw@kernel.org>
Date: Mon, 14 Dec 2026 11:56:47 +0800
Subject: [PATCH v2 3/6] media: i2c: it6625: keep the HPD work disabled on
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
Message-Id: <20261214-upstream-it6625-link-freq-fix-v2-3-0054c464554d@ite.com.tw>
References: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
In-Reply-To: <20261214-upstream-it6625-link-freq-fix-v2-0-0054c464554d@ite.com.tw>
To: Hermes Wu <Hermes.Wu@ite.com.tw>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil+cisco@kernel.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Hermes Wu <Hermes.wu@ite.com.tw>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797220609; l=1180;
 i=Hermes.wu@ite.com.tw; s=20241230; h=from:subject:message-id;
 bh=5ytO3l3SwtgxFnOlSyfpdId2/Q+k8uPFfXhV6IPB/sE=;
 b=kYXhPhYrefNSS8RA/tCCSN/XDzQNI7eQjLdbZHo8qTJwvmliqVMXrt/yL5pCwvCKit7JevMO7
 RoUO36W72KFC5GkUaj0/0NunVrpTHB5YR1YKT5BzXBb4eJ7wUW/IiZh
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


