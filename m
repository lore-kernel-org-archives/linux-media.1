Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665958;
	b=XHa19AMq9K5AvdvaLRN1K5MZc1xsAeAbJm2Ku4NJXd79TMe4s6BAYAj2idtixX3G079M
	 15ucPOpUAo5ymeb6qI35172yc6rg6fd/0OAFVaxpRzr1e4ProkbSS4K6PH7xwQ9Lei4cl
	 UyQdSxItBckBePjBWPGBVWi4KtadeauaNXRHRLRsodwLQJnXwyjr+0Nwo5zEOjRDRlKGd
	 90xnQYPNku7TCaHCo+tMKMvPs4uHFVme5IEA7qoPQ3pLLDmmu+t1NqvABrHtNlHHtxtIV
	 HYRfvTTXQhnK9S4QWvKycsWhu98ujLFQok2hNWcar/1hqnj/JE/ZoAiMevvh7Km8uyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=o+Fm1YNn6OvAUuiC9ypb1qCFCQ6XjuINnnGnnXh33QA=;
	b=dcSBiMPgBdlaZQvI2IEIAWNLxU+NtGXpT4q2T3ntcpouuxgoIr30Ch3LI7skGy7RrScv
	 wtTGVO0SwQgqVTUm1wYa3w7NMLIxsmop680lMS4n0KOHWRlZOeORowKK9qnZgeQLXk8rR
	 4n1aErxB5NFX6IAbZTwkMkHohHj40wkxw6wLHQCj26CRdGOxe3g+MTZ62DegAVprMwA+z
	 H20LG7IIFtdvANlRVONdkifFQ/XuoCD6XoWJqwPM/85HBQNR5ZxxG1D4uZQwPQM8miH5Z
	 5rSxH4Un6TsP0D0IAcF4l5EZP/a8PckGGWZYDXnIEz0qwSuq6+WiT+nkijM/3V8PmtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hr6J+84Z;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA177606A333
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA177606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hr6J+84Z
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f5298ef30cso23921115ad.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665957; x=1798270757; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o+Fm1YNn6OvAUuiC9ypb1qCFCQ6XjuINnnGnnXh33QA=;
        b=Hr6J+84ZOPGeYaylA4454AyiHXGOGhAe6PHFzPOIoXtWireeAYhbdVLPZ3Oh8vVFJJ
         gHct8gInZYHvJcFJ5kRiDDcY4BOqRvavgr/i2N+uvaWZm+8C8L3Y1RKDRvSww8ZUvJja
         BZlhQobgISUHuPPuVMTWyr9kylQv5ryXZMCk9b8QKqLCIAoyunRixkwSNoGCwVYpsOEy
         eLlSL+/7penD+mLmzcjf2ZQGbNMs7YRixrycjOhyuatzO9Ia0F9cuJOUCHe+3rS23Ms4
         +SW9rKzY44d8SVfY2+RYrmKjVdQHQQKZOEBlPpCJSXblLipLawHY3kUd56gTTzEQ1+OW
         jrmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665957; x=1798270757;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o+Fm1YNn6OvAUuiC9ypb1qCFCQ6XjuINnnGnnXh33QA=;
        b=2RE+agExMtxcfG256hw4xi1ExliwKm2atpYQvvp9lwAuc4JyV3PYH+pSfSzss59uX/
         4fRv8R5nFtmHlo/46GinGAfjzxaEmL8veR0yRv9d/EMgazM/FPyuXQvk7IrqgMhnevo1
         vb3GiHIeONmAtCqmu6kF715vN/hZGRUB8cB+1QCOAgCO5cpIY7tGs6JkUu8zUzZ49J3h
         k+jJYmfxlapih/RQ4Cnyr+59nQWEuSh3l/GcszXGRak90h7nLZzqOFmpgJ3GYHVUX6cy
         /nazZXuo2V5WZBUxbKaq27X95GxzQsTI6pmzrukj/mN2NQTGb1AAw1zG/Yx0iKGP6Al4
         8ZZg==
X-Forwarded-Encrypted: i=1; AL+hErH/pTpFBKXUcMwfXbhKF1grdwKXA/4eI9dHQ5IIKxGy9Y3xTqiw1QpbW4FkjRvuY7+TqOFBN2pawYVqFw==@vger.kernel.org
X-Gm-Message-State: AB4q+uENHs+p88gwWHPd/BEj7AQP8NUMGb9BI+83Fs22QJQ609XXqoOQ
	epPOVdEaiWCXKeNtz9TEDfP6qUm63f8kYuGQWkyw+g+3+IuFrliK0OZZ
X-Gm-Gg: AZFdTZcNNCTI049PhWESKbkOHlr3h+zsempp5NJ7/HZn868o0wxOzmSfJzQpRtYIxS5
	RJHXZrrj6tDcCACyJF7FgmYD3o3aRMT+ClaKGQf6tyGvJgDx+7/mIEaPWJpk02xQU8V5NdjgEm6
	JrsWkwkHKQfgHPt35T+hmCeJOtWdoo5PzSW4crVFyAYidwce/acb0QgiKllpDsm0EdxMvXhz1om
	/yhtU+6HmcpqH0gt2+mljX1nD6KtLUy4GyHjIk3v6wacg6NO23V4fOkqVSSY/d8R2SzvV5KLPRF
	RF0wXPAloWxOYLR0QCAJjTxu+Mp3+6yx6egPm5o0RuU1PYXfd6dTastEmuxgwUEz3+80/u3V3N4
	UBtjh0jJo2MwfruB+jTlZHzHbK9bzp0II1PEe9njzVHck4Enb4HcTkX6sN+J7RKOmPLvuKsZy52
	32VQ1JfacKghTH+V+yqcrCEFYL86MbFBmqrL0+khy+4SHMnow/urUbYqrCw+vOx+s+ugUgICpJP
	g6SkYdtSPNy0YiCDxGXYgsSuyvEaTZFJZZhtAAekxPceU2+YecO8mU2VHoEnTVXvgI7uoigj7Qe
	YbacGQS2Dtkr+C0UPPnBgPfzbW69n/uUnftGW05Gy/KAJWc=
X-Received: by 2002:a17:902:cf42:b0:2ed:3e3d:f0ea with SMTP id d9443c01a7336-2f58cfc7537mr8291585ad.20.1797665957032;
        Fri, 18 Dec 2026 23:39:17 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:16 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:06 +0900
Subject: [PATCH 1/7] drm/imagination: Sync and flush the MMU before
 releasing bind resources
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-1-fc2a400f9e83@gmail.com>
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

pvr_mmu_op_context_destroy() syncs the page tables, and flushes the MMU
for an unmap, before releasing its resources. As it is called at the
end of pvr_vm_bind_op_fini(), this causes two problems:

1. Sync outside the lock (page table UAF): the page tables are shared
   by all threads using the same VM, so the sync must be done under
   vm_ctx->lock. However, pvr_vm_map() drops the lock before fini().
2. Flush after release (UAF by the GPU): if the pages are released
   before the flush, the GPU can still reach them through its TLB.
   However, fini() drops the GEM reference before calling destroy().

Call the sync and the flush right after exec, under the lock.

Calling fini() under the lock and moving destroy() to its start would
be enough to fix both. However, the fence signalling path of the
upcoming asynchronous VM_BIND cannot release resources and must only
sync and flush, so split the two jobs of destroy().

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/r/sashiko-outbox-203589@kernel.org/
Closes: https://lore.kernel.org/r/sashiko-outbox-203590@kernel.org/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 17 ++++++-----------
 drivers/gpu/drm/imagination/pvr_mmu.h |  1 +
 drivers/gpu/drm/imagination/pvr_vm.c  | 11 +++++++++++
 3 files changed, 18 insertions(+), 11 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_mmu.c b/drivers/gpu/drm/imagination/pvr_mmu.c
index d1442515553b7..15d7ec27a9479 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.c
+++ b/drivers/gpu/drm/imagination/pvr_mmu.c
@@ -1998,7 +1998,7 @@ pvr_mmu_op_context_sync_partial(struct pvr_mmu_op_context *op_ctx,
  * that subsequent calls to this function will be no-ops unless @op_ctx is
  * otherwise updated.
  */
-static void
+void
 pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx)
 {
 	pvr_mmu_op_context_sync_manual(op_ctx, op_ctx->sync_level_required);
@@ -2266,17 +2266,13 @@ pvr_page_destroy(struct pvr_mmu_op_context *op_ctx)
 /**
  * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
  * @op_ctx: Target MMU op context.
+ *
+ * Only releases what the op context holds. It does not sync the page tables
+ * or flush the MMU.
  */
 void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
 {
-	const bool flush_caches =
-		op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE;
-
-	pvr_mmu_op_context_sync(op_ctx);
-
-	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
-	if (flush_caches && !op_ctx->map.sgt)
-		pvr_mmu_flush_exec(op_ctx->mmu_ctx->pvr_dev, true);
+	WARN_ON(op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE);
 
 	while (op_ctx->map.l0_prealloc_tables) {
 		struct pvr_page_table_l0 *tmp = op_ctx->map.l0_prealloc_tables;
@@ -2602,8 +2598,7 @@ int pvr_mmu_map(struct pvr_mmu_op_context *op_ctx, u64 size, u64 flags,
 			break;
 
 		/*
-		 * Flag the L0 page table as requiring a flush when the MMU op
-		 * context is destroyed.
+		 * Mark the L0 table for sync before releasing the context.
 		 */
 		pvr_mmu_op_context_require_sync(op_ctx, PVR_MMU_SYNC_LEVEL_0);
 
diff --git a/drivers/gpu/drm/imagination/pvr_mmu.h b/drivers/gpu/drm/imagination/pvr_mmu.h
index ddf175eb5f943..73475578515b8 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.h
+++ b/drivers/gpu/drm/imagination/pvr_mmu.h
@@ -97,6 +97,7 @@ void pvr_mmu_context_destroy(struct pvr_mmu_context *ctx);
 dma_addr_t pvr_mmu_get_root_table_dma_addr(struct pvr_mmu_context *ctx);
 
 void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
+void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
 struct pvr_mmu_op_context *
 pvr_mmu_op_context_create(struct pvr_mmu_context *ctx,
 			  struct sg_table *sgt, u64 device_addr, u64 sgt_offset, u64 size);
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7b9701466c1fd..7640867ed276a 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -212,6 +212,15 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op *bind_op)
 	return -EINVAL;
 }
 
+static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
+{
+	pvr_mmu_op_context_sync(op->mmu_op_ctx);
+
+	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
+	if (op->type == PVR_VM_BIND_TYPE_UNMAP)
+		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
+}
+
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
 	drm_gpuvm_bo_put(bind_op->gpuvm_bo);
@@ -733,6 +742,7 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 		goto err_cleanup;
 
 	err = pvr_vm_bind_op_exec(&bind_op);
+	pvr_vm_bind_op_sync(&bind_op);
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 
@@ -789,6 +799,7 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 		goto err_cleanup;
 
 	err = pvr_vm_bind_op_exec(&bind_op);
+	pvr_vm_bind_op_sync(&bind_op);
 
 	drm_gpuvm_exec_unlock(&vm_exec);
 

-- 
2.43.0

