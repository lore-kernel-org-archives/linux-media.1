Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796404115;
	b=2DjO+BNAucQp3vyYvkGqjP+5k75W32k+IK61z2H1wSdZbx39oR3gaipqYMJ2GM7jmcl7
	 w/KspQV+T88ucWzinmfZls6aZnnjcnsUg9BkEOgoxXIcBcy0Kai+QqOiAJBDbWpKf9dWB
	 YFGyNPvTUZnKdTvr/UcoK/jqO/Sd0uneq6i5MSD1Oc6tSZfNdpl3C719AB+56/yWg1FxB
	 bqQzWRS4ANI7ssz4NExouOM3ZVpS+G5ca7HyhE4yzgWCRr0jtJyL7q7UCPTCZaRUinPGS
	 GdqFrswCzToS5sMMK7nhx3a9N/QNAN3wAAKUgRuZpXLYvlxeKytmYu4cY9UQrqRi6yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796404115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
	b=c7AnQiBeok2Nq/LUqGxdzzb1j2y5FrSMWapQNih64w38cordKzzVtVgoTGE64V+Mw9HE
	 iLqIxikA2JDiDmk5GKZj9WYkMagGqmy5fWCvrnRqx/COL5TKAxRKWoijbf9CuXlnXbAB8
	 5QvQkZo5ylNuDHyWUbUc1UZDZLqiLX7H7FLui8uRrSN9lckL7To0aihi/MvpUtBiP0CEK
	 37Z070PwtoiR8BR5y5WobRkoApfEixwPf7z/jIfwTRTzKSlK6gVbG1flyvDLhHUYEhhYs
	 XBKnW6OAovZFMaqBHRzu8CumQwBc17wGLbipDwJLtIshDCRyq9USMcjiHbRGb9ZeCqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8+XPyJ7;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C504606A33E
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 17:08:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C504606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O8+XPyJ7
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cde827b7b95so588487a12.0
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 09:08:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796404114; x=1797008914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
        b=O8+XPyJ7v6E4DysmpyOTCw6L1u4eYKmUYxWIRovmRoZKXRNN8VZ0ZT33zC4kkDfyqm
         ITEBWE2QiK6YbajwbSBQvOxnLgo+E0o8jnhSEbvaqPLx5Cw+rjsJzW3/gua4Zd7MC/m2
         1yCh+TUZ0soD0/bcbI0E6FTMl1NUX5dL/e2BMTPxz4Cumm5NDKIxtC5jueienFj7p1th
         Ga4qshdfJwV+kshRJM27/PRVhdCr4hkitbqQ14QQIUniJFZBNMsQzGbEHuX9dWi0oQB9
         6b6aubdm1KAQAYCH+aWj/sk7B96mb4Gkbh4Tap7K0sSO6Tf+X4uNfcPbSudBC5TnZWLX
         cC4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796404114; x=1797008914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SDcmleAuKjhYeTzSP2qzoasRBdJosqyCLsDDreDi9c8=;
        b=h1E6f/BLjnfB7/+J3rvsob4adM7zGyw8FRYaYyJMQZEkkttsm6loDIeTIGu2IpVBqv
         p+SxZsuyRfvBbD1Kk+MjXDs5opsmCD2j9m5c9TNLj+D6phm7skc4y5QjT5itFdXAK3N/
         vZ4ZwUzwb8ddPHUY3oE5ykDnGty4BmJV1qx6PTGnYamqgzCvsXHOBv2ULwL81/EYTsNK
         2likrPNIBDiXbjHAAv106vNjFZgKVoouBqubBNhmQPeZFvRW/ajtubANdfUxrsu5DwdZ
         F42xEJelPpzQJCO7qL2w50wGtcQV8iikCWwD3AJDxP0NkrouFOY4+JaO/YHW1qi6fDex
         P5nQ==
X-Gm-Message-State: AB4q+uFS9oRdsjDCpws0nqmtHQ6FBRVMtYNAxfz214Z7GyCMNjkoXywX
	sjDfEX213Zy0yuVUXOWRk5C68YGCF5AVK3o/tMnMxh8J+7yRvvLZx2NG
X-Gm-Gg: AZFdTZdHrWDkOVGOrHzl4sD5GsIXwLvEHdfFWvW+h5jCwPx68S6CaJq4PMPDYVQPs39
	wPEXuABi5r10yNCSEnCyt8wZ4gz1lao0r9u7P18/7FY8coIG3xS9QsCfHePgMX5fXHB1NX6jzXl
	lMuY4mXyMsKm91W0LhfWLxn/K805ZllshHt59n8VgV+SPJ4UkClltcTwPvNJfkJhSCCk94pZ0T4
	ywOrYWwb22B+hDmzDW5/VjaLINIR+HrZoGZt/6u3KtYVuZioXyOql+pd7ydnCOIJ/BSXRRTVuyc
	PBrl9SLFSiq9X3HqLXrmIiM5uYFcp6vIE0zfSZfxcK5wAOWD9U5uF4scsbZdd3m6imB4xvfh17Q
	RLboWs1NVHidNNamIUXJvc94mHTgijfx9dUe0kKxpyiNSGuO6IyvlQgzc5fXC8WPTzSFtmogcRn
	c/DY0JBZvpO4B8lZq4S7Ag0NyEjIs/6FsLFKxSVGZDGNNG/3PnRUC51ZfhB9GeMbT3Qbm3dr/Wm
	AVn2dGkK6ZpzjAZ5e64T5D2RhvGVubC5lQ1T55/c4ZmtHgHo/07TjJaePID4W6YgzxXEcR9bhbz
	sQ9jKY6xQX2xtvhI+MK7WgUb3Vj/9+PYVMNV
X-Received: by 2002:a17:90b:560e:b0:3b0:a757:e372 with SMTP id 98e67ed59e1d1-3b5e068db22mr2292346a91.47.1796404114271;
        Fri, 04 Dec 2026 09:08:34 -0800 (PST)
Received: from dell ([58.246.183.50])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm10144560a91.14.2026.12.04.09.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:08:33 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Michal Simek <michal.simek@amd.com>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] media: xilinx-vipp: fix double fwnode_handle_put() in xvip_graph_parse_one()
Date: Sat,  5 Dec 2026 01:07:16 +0800
Message-ID: <20261204170716.1294557-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fwnode_graph_get_next_endpoint() already drops the reference on its
previous endpoint `ep`, and the `err_notifier_cleanup:` path also calls
fwnode_handle_put(ep). Calling fwnode_handle_put(ep) inside the loop
body therefore drops `ep`'s reference a second time both on the next
iteration and on the v4l2_async_nf_add_fwnode() error path.

On OF graphs this underflows the endpoint node's refcount on overlay
teardown or repeated probes (deadlocking on devtree_lock when
of_node_release() formats %pOF from inside of_get_next_child()):

  refcount_t: underflow; use-after-free.
  Call Trace:
   kobject_put
   of_changeset_destroy
   free_overlay_changeset
   of_overlay_remove

  Call Trace:
   of_get_parent
   ...
   of_node_release
   of_get_next_child
   of_graph_get_next_endpoint
   xvip_graph_parse_one
   xvip_composite_probe

Drop the redundant fwnode_handle_put(ep) inside the loop.

Fixes: d079f94c9046 ("media: platform: Switch to v4l2_async_notifier_add_subdev")
Cc: stable@vger.kernel.org
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
Compiled with W=1 on x86_64 (0 warnings) and verified on v7.4-rc5 with a
DT overlay probing xilinx-video: before the fix, a single probe + overlay
removal hit refcount_t underflow and repeated rebinds hit the devtree_lock
stall inside xvip_composite_probe(); after the fix, 10 overlay cycles x 5
probes passed with 0 errors or warnings.

 drivers/media/platform/xilinx/xilinx-vipp.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/media/platform/xilinx/xilinx-vipp.c b/drivers/media/platform/xilinx/xilinx-vipp.c
index 786e4f2e6..d997fed57 100644
--- a/drivers/media/platform/xilinx/xilinx-vipp.c
+++ b/drivers/media/platform/xilinx/xilinx-vipp.c
@@ -353,8 +353,6 @@ static int xvip_graph_parse_one(struct xvip_composite_device *xdev,
 			goto err_notifier_cleanup;
 		}
 
-		fwnode_handle_put(ep);
-
 		/* Skip entities that we have already processed. */
 		if (remote == of_fwnode_handle(xdev->dev->of_node) ||
 		    xvip_graph_find_entity(xdev, remote)) {
-- 
2.53.0
