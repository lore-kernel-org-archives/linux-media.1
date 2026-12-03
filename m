Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796298158;
	b=3iq7wFj00j/dFJmg4PvVhHTfLY1hCU1mQ925uCdyTobhL9KGLJWzc9mjLtPgGXoqFv87
	 jLO/8jQ3XmVt+XWLJSwKfM4azjrl+Ju7nXw30uVEB9O5KAqdm3xR3lVq/X/8LuAbj7YFS
	 XXoe1OTeODKXI2AMCcCeLrKUKX3Ar2zNsj7tCcKUuETAdQkrP9+nawJWbwuJSRLhcWAHJ
	 e2UzHp4MBGw/Z8YA25NyK6q0uRfClFUNG96SX5LrEJ9FDpkBAwhMfcTjhfQArovfpXdqc
	 +r9NfXv6vB7s1A80/flw4AXN2KYroy9GfbjV3G6/SMQ4LtbATzYnrBP7YeAuBtXfv2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=qe28CtrTSnYUJIN9Ey5Snc84xxZlrND5jcM3onHLZw4=;
	b=RrLjc5V8T7pGCUcT8zxocteetW+ydEg/ethkRRWGxU1qo6ZY/XQfKcEQLn4WsAEUCUcM
	 ByDkTvXkRZs1B9uxMiJEUS8iczEF7oALQl5yyK03a8hf7Ryy0WL++9VMuebnOQ+2pRAEj
	 WbbGnYDLEwj3TGZYnBxy4zWRjDqRlj8/CXQ5DQSTRn5r1m4L2cpsY+Hudd4zDlYw8tnAb
	 +TPETAO9GswoThlS97eALHmXg0r+qcJahWni6pf9lIegjjcwb+tpZ4bi+Wsu6tpnGgcQc
	 4t4EDTD0BJ/UkSXbq36e31CUoLvscgpbyDoSzCxYQMt2ZC2iBHyZ1ZSFkDJ03to/uRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoKnYCwD;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B1B606A334
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 11:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24B1B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BoKnYCwD
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso6209870a91.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 03:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796298157; x=1796902957; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qe28CtrTSnYUJIN9Ey5Snc84xxZlrND5jcM3onHLZw4=;
        b=BoKnYCwDA+IWjd/D3IQp6wz8qIZ2xZECEWEPCOjAu5Pm0u8SKvpUujeGuxGprx5xO1
         PcYI4VrUz5zOiA3kSl0FIOYSl/TL34KU0vHINcjWkjifZ8WgdM8jMLVDnFc67zJGgrMO
         U2HtgVrMH64L0S/nOwjZgLB+KHmod4tyYs2FxklcfzyW+dv5bcf2sa26luyw8miHD2vp
         vXGbUPId3grPuXEe1tbmzDf9Fh/EEHynkXjet8iJQDY/gmFZha9GTB6QJrMnbJQj9Uc1
         1fVGP77DRcFT6iP5DXswTDDvSI6m67YN+Ie0ckpv/vJCYdxY2cdHT7GETG8VrQi6mYAz
         52Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796298157; x=1796902957;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qe28CtrTSnYUJIN9Ey5Snc84xxZlrND5jcM3onHLZw4=;
        b=TjPPWpgshwYaXofc8nL6Ppfh8y3QhYxRg+l8zpY3flGa8DG3nWRpawpceWZE9c/ys4
         5N/u5npSOT/OZqHEEfgrB/F35seh5sv8ctqSTiqeFFjXvGC18EeK2OCefcOucCN1TpHb
         dNn9dFpVtJsF6VMAsBQx/GuEVd1kA0ofHs8qHvl/94dQXF4uVYumGPeBh7JUfdWTBRZE
         9dpyFc+oiX994J4qpngl+ItD2XREmbUEEyM0QGqnOQgjC1Zgkq8vh929C2b3lln8n+tf
         9SSxlMfWeqYk1wKGQG8NiJ2TRVQWIg3WFMXHknDZX5EYD/HemHDD6f6lUXsK1c7TKUJj
         rj9Q==
X-Forwarded-Encrypted: i=1; AL+hErFrhaJ5/yq276N4iy6V0NNGwiR9UbZAiGvlB1Sem/Wg2t7Wenu3wShRNY/er8irD/rVg3+BifXnTOYLSA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/8cROai5C/aMo4Zs8ff0eva2KSYWcuBzk26jYL2HSQG3vUvUWu
	xBzPcButMV1HlGvFWAO9BRhl5wChVi+/c8l1iH2RUUYXCjWZKY1J7OPb
X-Gm-Gg: AZFdTZfuN9n/xdQNAZVDtt41xnJiSGvCfgEOqGVzTo5Wl3vnuH+Hn6Kul7s2HuBbnFw
	cSWRwphMux505jzZ1Gx4acLAHso3zzNGMLKityx/RVMKt6S3tEV3JRGWTrqTJ0fP/Ofe+IjKiBw
	oJzNrReKQ7zkrIbhUJ4GWLpgafZCgzYxPTIgE0ztQLkH7ZChYZz0UTEMr9vCQ/fRxvpVO3Tc0va
	nGQlZPRzwAgvK4gBvIOySjC/ZAA+ST9OkTVFGGNlVWH+QNmMhG75APs/4+GD56ifScJNIEPtLpP
	6C62aKyOutGyHoaGvB67d1/Bdz/8tUaDHH23oHNBgkb8zR+1VCOY6lqiu43P7f5xxPeuNC+fcvo
	SXip609i4TCXwlmEr3Ab2bQO5RNBkZPvjQe++Ez79qzXFymIkTtCrnPXKmzXwkrNB6hJAqwA7zb
	sGhDzcGFBD48fyjGDic4Y0kpR+cseW+PpA2+ndJVWp00mL/Nk7a2/q4c+u0T5VngK7FARhN6rvb
	OC87cZL5d8p5AFxVAXeyWDYXRJiIRR7/BdCuao0eY6KDJOVSctAJh6daDSN26kiYBmx0IkkJtsV
	tA3kpf1Wtf6xs6eaNObvKbAQYKUhR7u51mYrng==
X-Received: by 2002:a17:90a:d2cf:b0:3b3:b595:2473 with SMTP id 98e67ed59e1d1-3b41c906b61mr41122194a91.24.1796298157029;
        Thu, 03 Dec 2026 03:42:37 -0800 (PST)
Received: from cfe_v1_final.eml ([177.2.22.201])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d9893asm3920259a91.16.2026.12.03.03.42.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:42:36 -0800 (PST)
From: Haoran Wang <haoranwangsec@gmail.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>, Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH] media: raspberrypi: cfe: guard against empty dma_queue when scheduling
Date: Thu, 03 Dec 2026 19:42:27 +0800
Message-ID: <179629814789.16896.15718250883599448511@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

cfe_schedule_next_csi2_job() and cfe_schedule_next_pisp_job() call
list_first_entry() on node->dma_queue without checking that the queue
is non-empty.  Both run only when cfe->job_ready is true, which
cfe_check_job_ready() establishes by requiring every enabled node to
have a non-empty queue, so the invariant currently holds but there is
no guard at the scheduling site.  If it is ever broken, list_first_entry()
returns a pointer into struct cfe_node instead of a struct cfe_buffer,
list_del() corrupts the empty list head and the CSI2 path programs a
garbage DMA address into the hardware.

Use list_first_entry_or_null() and skip the node, or abort the FE
submit for the PISP path, if the queue is unexpectedly empty.  A broken
invariant then yields a WARN_ON() instead of wild dereferences, list
corruption and a bogus DMA address.

This was found by static analysis and the trigger is theoretical, so
the change is a defensive guard at the scheduling site only.

Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
Signed-off-by: Haoran Wang <haoranwangsec@gmail.com>
---
 drivers/media/platform/raspberrypi/rp1-cfe/cfe.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c b/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c
index 8375ed3e97b9..9d0ac4262bb4 100644
--- a/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c
+++ b/drivers/media/platform/raspberrypi/rp1-cfe/cfe.c
@@ -532,8 +532,10 @@ static void cfe_schedule_next_csi2_job(struct cfe_device *cfe)
 		if (!check_state(cfe, NODE_STREAMING, i))
 			continue;
 
-		buf = list_first_entry(&node->dma_queue, struct cfe_buffer,
-				       list);
+		buf = list_first_entry_or_null(&node->dma_queue,
+					       struct cfe_buffer, list);
+		if (WARN_ON(!buf))
+			continue;
 		node->next_frm = buf;
 		list_del(&buf->list);
 
@@ -565,8 +567,10 @@ static void cfe_schedule_next_pisp_job(struct cfe_device *cfe)
 		if (!check_state(cfe, NODE_STREAMING, i))
 			continue;
 
-		buf = list_first_entry(&node->dma_queue, struct cfe_buffer,
-				       list);
+		buf = list_first_entry_or_null(&node->dma_queue,
+					       struct cfe_buffer, list);
+		if (WARN_ON(!buf))
+			return;
 
 		trace_cfe_fe_schedule(node->id, &buf->vb.vb2_buf);
 
