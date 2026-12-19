Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665977;
	b=a+1mGKSR2SDtxas8oBcIVtWz9jEiPCXVD+GQMM1Bl0CXiUhmzduqLFfxn+xm/2d0h9sQ
	 pPLKmqaJuCb2GvvGEhD15Rga1xsgWKdjjZejxFW4fICTw2pTilaQZqhxIJUicBw/QL1PJ
	 ATMNdgXVICwh4kJM7a83W8YIL7XIfRfX9v/c7SuEwNToYqYPWdVCJHl2Pz+5HDDqugySF
	 uXYkYHGtzTbPwgZ/G/W2zHOnsmXRmAAIt+pXZ2tz9deV7sXEEfA5r+OXh+c1raCB0xkhg
	 TojV6kSam8e57A7Q1JPgZDv7lcbfTnsvO/5LqfMIQiBGAXesWmQGd6I+M3dGRU0WcXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dnHkXT7sFmnHrdaQKhJTqOYtcTvsPr3pkR+uz3IC9fo=;
	b=zPbSrAOT6pn05+asnEHrUoUX3hPD1V3sipqtVJEJ7ufN5bbRkhz5RCjUW9lzptSAueXD
	 aUJpInM4nRaAuTgpAIkdCSMa9iqwG98OH15oe/4vPlHIwKo59I8kE34B6PjuR7mGt8sfA
	 mzaGdYe9V0T9X4aWNXo0sluoB4KY9vYS6/nPXXJi9Hb7hb16LzXAhVqHTPeeKZ65XACF0
	 YRzGLhh9Vjp7U9IcEljmJk+ZlJFOnZDoIDD9DkYM9GSDkf0LqFIYWvV7irOX9efkqWXTJ
	 YfUvzjMMOVu6dF8Jae5EQRYVZ63ybvs1suUvrdQDSFn6gZkLHuafKWw1QQjaPPa/b1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcNaa6J5;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFFCA606A332
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFFCA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PcNaa6J5
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f47a86637fso15058095ad.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665976; x=1798270776; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnHkXT7sFmnHrdaQKhJTqOYtcTvsPr3pkR+uz3IC9fo=;
        b=PcNaa6J5rv/K1GdbhDNwCZVFRk83ZRemPXizJx2TCkeBs9rsQ4ZC+McgfmjyUptX+H
         fAAdahMKlYVaEz6CUmUHFUmZrWE3DeX4JKpjpUVYjZIlOjGRB5kDMEDpBcWUZUfgsiHr
         VGKX8rlQajP4P9+Z0Z6UOk46Ra2/RzHvnrUyQVKkEXlzKwtzATBvyd89DZxUMXvh6HL6
         LPUe9BTISmO9sQ1ykWb9HApqzneumW42n8UBNpsO6drpHBE/pD2VKDTGHN/35/ignvSG
         ezzr6+j+qO/zDPQfiF50CAzEI1zrdwA/J3CtteHaYTWxvexfh+7QvO5btRpqAdKPunvl
         9uKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665976; x=1798270776;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnHkXT7sFmnHrdaQKhJTqOYtcTvsPr3pkR+uz3IC9fo=;
        b=irkwnJ6lz4kHZgZB6F4Jf2PHWQrvhDQ7tu9RmagUHsTSSyTh9ogHZQV9hK3nZIkJUc
         pUA5Ak6/WmMHzuqibT+6Yj9dz4+kZWc40H72ANeheKWrj7R3/8QIFirCRnuKDr/2rlph
         LCzeaxdooneDG6hvsOLcfdCvIaXFhAt3roQhEvElqfjb+AT5aUNu5cwIAgrGp550fqii
         ZutNJQAJ7IapHhxLRy8KdNGJXaUbszuCcG1e7/Tgmnh5EqgUjHzVuLOZ6cLgJxjPTCta
         zSXgl9e/3mt5QCMRJ/c1X0TR6z2F20bUMScXDx8tCypvJz7rTz8j5fKrz+O+QZ0w42ov
         PcUg==
X-Forwarded-Encrypted: i=1; AL+hErE2ksUuQ6zuoL+YZKEocxgQsxR70fvVry61Pkffu0pim/XC0jkDUIMUPbgpBjpKHfrBDR1Js+vlNRGr2A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFApT3TwbKwxJhJ/J8OYkW7QD4/zRDy0NYC96j1+973tmFXbC/X
	+09J7Xm3FsFYUl/mcqiZCiXKGdKQ4APD0rtVplzVxWIzx97dQGq5cvrm
X-Gm-Gg: AZFdTZfkzwMIZ7ONr10r1TpveIu22Dy9A9I9LObJiaZz7GfIE60FR7Z6Z1QcmIqfp78
	kvrXSu8a1cVx5zISU3eXIrB4n0HhnW0g5cnxEi0lkraMm3/xJrvquKaQYq7d8oxTzm8Ms0mJXYP
	a0Jw5q8IWm18meHMR6Vd3k4innOPByGyVNRo2wE1gUUccX3xaw1CoNVQXNKQrgDMWRpR5ucuV6X
	9XuyGp6ChMz4UucTWH8P5kg/NZdwHHAn9L8JN4BeSVSAiGl1OFuhNS54T1QvYs3+qCCtCASSy8a
	V6a5Dv2v8zFWigfFa6QA0ppejiyLyYwXLG4WRma76pF/oEbPbfgN2SuDLUjUthIcthPlY/5yxhe
	aug3LAL2qan3DSgHpiqxAyuWr8gR29NANXNdk4JWqKQDAyOj5/wER1+8jV+A4xjue4Az6GYoOgu
	8q3RDj68YUjfJh0ZttIehghjUYTvCUmMqOv9D5rsPt/10g9rot/+ZytwI+1WrkWzFGZkeTh2dGM
	LArd4T8W+FsOsRIa/0APVrsjFTr4ehwsiRh+hgJ4pO/k/CXC4HWYA1ijBgcNAVh20vI4E0nROlX
	k8zPZXcK9uSaJOkgnQmgUfidQwLFjbbmW2eaTUWjRcka/4g=
X-Received: by 2002:a17:902:ea01:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f590f21d80mr7331365ad.45.1797665976305;
        Fri, 18 Dec 2026 23:39:36 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:36 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:11 +0900
Subject: [PATCH 6/7] drm/imagination: Fix pvr_vm_unmap_all() hang on unmap
 failure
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-6-fc2a400f9e83@gmail.com>
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
To: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Matt Coster <opensource@mtcoster.net>, 
 Sarah Walker <sarah.walker@imgtec.com>, 
 Donald Robson <donald.robson@imgtec.com>, Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Brendan King <Brendan.King@imgtec.com>
Cc: imagination@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Sashiko <sashiko-bot@kernel.org>, 
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

pvr_vm_unmap_all() repeatedly looks up the first VA and unmaps it. If
the unmap fails (e.g. on an allocation failure), the same VA is found
again, and if the failure persists, the loop never terminates and the
task hangs.

Unmap the whole range with a single op instead. No VA is split and no
new page table is needed then, so nothing is allocated and it cannot
fail.

Fixes: a5c4c3ba95a5 ("drm/imagination: Hold drm_gem_gpuva lock for unmap")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-167146@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
This supersedes "drm/imagination: Don't retry a failed unmap in
pvr_vm_unmap_all()" [1]. Instead of dropping a failed unmap in
software, which left either a leak or a GPU use-after-free, the unmap
can no longer fail.

[1] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com/
---
 drivers/gpu/drm/imagination/pvr_vm.c | 38 ++++++++++++++++++------------------
 1 file changed, 19 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 286934e294da4..43f0f5786a23f 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -881,32 +881,32 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
  * pvr_vm_unmap_all() - Unmap all mappings associated with a VM context.
  * @vm_ctx: Target VM context.
  *
- * This function ensures that no mappings are left dangling by unmapping them
- * all in order of ascending device-virtual address.
+ * Unmaps the whole device-virtual address space at once.
  */
 void
 pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 {
-	mutex_lock(&vm_ctx->lock);
-
-	for (;;) {
-		struct pvr_gem_object *pvr_obj;
-		struct drm_gpuva *va;
-
-		va = drm_gpuva_find_first(&vm_ctx->gpuvm_mgr,
-					  vm_ctx->gpuvm_mgr.mm_start,
-					  vm_ctx->gpuvm_mgr.mm_range);
-		if (!va)
-			break;
-
-		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-
-		WARN_ON(pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-						va->va.addr, va->va.range));
-	}
+	struct pvr_mmu_op_context mmu_op_ctx;
+	struct pvr_vm_bind_op bind_op = {
+		.type = PVR_VM_BIND_TYPE_UNMAP,
+		.vm_ctx = vm_ctx,
+		.mmu_op_ctx = &mmu_op_ctx,
+		.device_addr = vm_ctx->gpuvm_mgr.mm_start,
+		.size = vm_ctx->gpuvm_mgr.mm_range,
+		.unlink_vas = LIST_HEAD_INIT(bind_op.unlink_vas),
+	};
+
+	/* The full VM range cannot split a VA or require new page tables. */
+	pvr_mmu_op_context_init(&mmu_op_ctx, vm_ctx->mmu_ctx);
 
+	mutex_lock(&vm_ctx->lock);
+	WARN_ON(pvr_vm_bind_op_exec(&bind_op));
+	pvr_vm_bind_op_sync(&bind_op);
 	mutex_unlock(&vm_ctx->lock);
 
+	pvr_mmu_op_context_fini(&mmu_op_ctx);
+	bind_op.mmu_op_ctx = NULL;
+	pvr_vm_bind_op_fini(&bind_op);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 

-- 
2.43.0

