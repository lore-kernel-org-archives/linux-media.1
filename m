Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798010643;
	b=HmLGr1dXy0VA6eCgw1rmhobwaAcpOlCpSWbyynd6f4al1zoIcRtdNJTegvSlSG5QlR3q
	 /VOYgzAkfVH0DgrxXNMmw/u23FQ8OACrNVIpWG4mg9W+oSWdVB3J7arlgxeCkRGv5RWkA
	 alwxxRQQwIf0HTdRCgS8CKK6jNEN3qfubRRP4z4d2b+ThmYUfgueAltvIkdqBEMJ0kic5
	 1DovcvLO3EbLSvV8Xmv3nUMugwWDBcI9y0tXoG0nfjlsPxwP0D9/3vUejZ4ZWbUvxfWt/
	 3if261viz1d4aqZh2xbsJ2ObHrYlshBJHDHqIgMfpb8JiWuw21BvqsWNoD29NoCIf5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798010643;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=8NbZyG+S497b+vcfLwK8OMWiHBWLROxbmIIGGnGLFXQ=;
	b=XAqAKyUqfwiTGyB2mDl1hGh72KVkPaPRJOTH6F0QatFVSYTuOcq6/S5dNETX/fv9EAuq
	 YV0v26Fyys+BTSD5SYXeyZ6UH+vzx73dmmp9XFc5Sa+xgzkz+2cNtWMFYoclaWaIj/6Sq
	 T6KbwjBDtQhd1wjMFrm519rUJSkq0p0Vk0f2gW4lqw7J3N9Bk674+LR0CeLX/sKgAGw1Z
	 WMR678IXtA7b0SwkFtmnp23288UI64ZiUsYSBcMGbqq2g1I9Cqya3IWd/2dXFa1F6IGkn
	 2kujjy+Q/v5tYmDhq58jB1trNb+PpXUz0Nj2WuLH+MZyftYrqI9rJ1MsVIytSVeaYHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="I/cN7lyU";
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 737AF606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 07:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 737AF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=I/cN7lyU
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57e3f40cc16so1048469b6e.3
        for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 23:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798010642; x=1798615442; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8NbZyG+S497b+vcfLwK8OMWiHBWLROxbmIIGGnGLFXQ=;
        b=I/cN7lyU/2fnRY5jfav9EnX0TFj24/epJpYW+P2xFrNERjs/8wTrmFIAnx07wPonIj
         HwCLzRiV24uv0y9Zgh5yytM5WMwskiTSp4//VmnLbE6jyeH2zVLe4vKG3Idysak7+icJ
         8nuic86BEFyOUj8i0gtVkSSaTl+wYwYCS1zXvjJwp8OFyeFkpa0ewRHVHxlqmwX6XXrw
         WaaDkU38ju8vYP9qrj0+x0gOZxaHIbEsg2pobya7Xkbk3IdHrruG1vJ/uZLfM0l9na0K
         nARQUuwDPoCvIYmWEEl4LJkeUSpu7DhAvlxudovjHsCk6QgDmobO+PrTruPIto82UKKT
         5icw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798010642; x=1798615442;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8NbZyG+S497b+vcfLwK8OMWiHBWLROxbmIIGGnGLFXQ=;
        b=Nu+Kmtn8TA9nR1LHQ8GySiVADwNgaCM+turAZwCbb3lGwTRgNzPJzOR/OkFIprKfIw
         y1+D4DxzOsfA2H257/NuU9fb93bZf8BpmnUqx7rn+ZnsNTz9lALKRx/8zFVBCk7vIuWZ
         fJhGdeIykIb34x9Tq0AmhsWzOgY0tfhLU/xE1z+13UulJrAbG+TBu7VkfWS7mWg9G0S3
         WA6yRV74d/WeWMxe4A7xKWD9NrKFe6tk1U0RrWKPguPAdKz+QTw/EAeE5MHdSgLcO8Lv
         5zlx358cHH/OXbXLTAT98yC4DhcaQQ32kTR619a5Gf8e9aSpGwdhmzlT3U1IpXa3A4H6
         JHmQ==
X-Gm-Message-State: AB4q+uG/K7DHuZbBXuuA9vnggmfxRud5pUNsidp71Cb5HYLw5DCCOXJ4
	dMZQfog/CaCctXXuo/4SmPq/+eO9wi/MEM6WGdTcr5dtxAub7dlPt/gca/X8Vrchcz85JWI39SB
	5/9GjOAEuJ+rS57yAu1zZvToJTtKZ2B9MxywrqlQJXXEC1c5iIKP/s+Gn5Fxu/+S4gHtuZHBmq8
	pHUdMNEwHd0hWOkWc4300hK0exN1DNTWrTfgi5Am6/1S6JEygR8FM+m1aZUxtPt9RUNer32IZpY
	ho=
X-Received: from iobin11.prod.google.com ([2002:a05:6602:6d8b:b0:9ee:3929:cad5])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:171a:b0:55c:8ee:a9c4 with SMTP id 5614622812f47-5899e5af328mr3954542b6e.43.1798010642184;
 Tue, 22 Dec 2026 23:24:02 -0800 (PST)
Date: Wed, 23 Dec 2026 07:24:01 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223072401.297247-1-zhenwenliang@google.com>
Subject: [PATCH] media: cec: core: return from blocking ioctls when the
 adapter is gone
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-media@vger.kernel.org
Cc: Hans Verkuil <hverkuil@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>
Content-Type: text/plain; charset="UTF-8"

cec_devnode_unregister() wakes up every file handle's wait queue so
that blocked callers can return, but CEC_RECEIVE without a timeout only
waits for queued messages and CEC_DQEVENT only for queued events, so
both go back to sleep and never return after the adapter is removed.
With a timeout, CEC_RECEIVE waits for the full timeout.

Stop waiting when the adapter is no longer registered, and return
-ENODEV once nothing is queued, as the ioctl entry check does.

The bug is in the CEC core and affects all adapters. Reproduced on
next-20261210 with the CEC adapters of vivid as test vehicle, by
unbinding vivid while a caller was blocked: CEC_RECEIVE stayed blocked
(6 of 6), CEC_DQEVENT too (3 of 3); with this patch both return
-ENODEV (4 of 4 and 3 of 3).

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: ca684386e6e2 ("[media] cec: add HDMI CEC framework (api)")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
 drivers/media/cec/core/cec-api.c | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/drivers/media/cec/core/cec-api.c b/drivers/media/cec/core/cec-api.c
index 4507bf081159..44ed8276a629 100644
--- a/drivers/media/cec/core/cec-api.c
+++ b/drivers/media/cec/core/cec-api.c
@@ -269,10 +269,14 @@ static int cec_receive_msg(struct cec_fh *fh, struct cec_msg *msg, bool block)
 		if (!block)
 			return -EAGAIN;
 
+		/* No new messages will arrive once the adapter is gone */
+		if (!cec_is_registered(fh->adap))
+			return -ENODEV;
+
 		if (msg->timeout) {
 			/* The user specified a timeout */
 			res = wait_event_interruptible_timeout(fh->wait,
-							       fh->queued_msgs,
+				fh->queued_msgs || !cec_is_registered(fh->adap),
 				msecs_to_jiffies(msg->timeout));
 			if (res == 0)
 				res = -ETIMEDOUT;
@@ -281,7 +285,7 @@ static int cec_receive_msg(struct cec_fh *fh, struct cec_msg *msg, bool block)
 		} else {
 			/* Wait indefinitely */
 			res = wait_event_interruptible(fh->wait,
-						       fh->queued_msgs);
+				fh->queued_msgs || !cec_is_registered(fh->adap));
 		}
 		/* Exit on error, otherwise loop to get the new message */
 	} while (!res);
@@ -318,8 +322,10 @@ static long cec_dqevent(struct cec_adapter *adap, struct cec_fh *fh,
 	mutex_lock(&fh->lock);
 	while (!fh->total_queued_events && block) {
 		mutex_unlock(&fh->lock);
+		if (!cec_is_registered(adap))
+			return -ENODEV;
 		err = wait_event_interruptible(fh->wait,
-					       fh->total_queued_events);
+				fh->total_queued_events || !cec_is_registered(adap));
 		if (err)
 			return err;
 		mutex_lock(&fh->lock);
-- 
2.98.0.rc2.307.g244b56dba8-goog

