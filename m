Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312016;
	b=hMWhWneD8w/ZOvll0hklmzKJfKa0yE/2HZGyBmtGbQmIqfNWaDmpfUcO+4WxgkW6svBq
	 dcYW8VbIE6iFBzbEzY8ysXsRA9tOQZYGgPpFSaedpDR/wJQe/HRD+dcB7KnhbUNq3M05S
	 Xb4sKtx0u9uUE5xtjyZlhf/o/rJYW/dOKLKrWvbkswkxL052JFziFY/r5scmvOx4T6oUt
	 JM4HNLzSOFriCw8ee0PVBwvlMiISRxPUbQ4hQTOcNkv1awTv6R2ipWdSOxzOP6RuE1qji
	 RutAVw9KQtL/HoBWUUZxiWblT36A7lwus7mKCcaKM3mWr2ZPjw3zrQCB4E1N6IG63lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
	b=sYvMfSarwUqaybLb4OdDRR+9SIDYLUc9dBxsTupMHNrwngwDX3abyThaZoRLhbW+pxo6
	 O5SEsAThaoArO7IfhxsnKzrnc9Yc3xeeAfZmPMzr62H5Gl6wselfR7uSqu4KprKchaYfq
	 o44dhIDLRFgbz3cq6cWR3qzUVM4oZX2JTortjPJInHCpJpw+u2s7dZ1CaDPibl0Qf42J8
	 dySvacS0+XeUII8PrKPtxu4Tpeir/zE9IVkG/KluiG3I6S0oHKziOB2mlsHN+9ytU0jdm
	 FUvq6j47DCtgkIDtqmbNo3XmIQZoYWsPAvQjKVOBwDMpOmx7yQN/LzBDUQ+pfpgkDuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txy9szSz;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C9AE606A321
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C9AE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=txy9szSz
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1d6231bbce7so1239268c88.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312015; x=1798916815; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
        b=txy9szSzHt4tVnopO1n3CIUE15z4cNGacPyWoTqZ+/QXACmA/JqZO3uLER2p4uDgEY
         WdBd1kfQm/3GiVXmDOg2rdqQHI1+AmrVpyLw/BFCdaC0QkFaQfWQtn2l/oRkgOau3Dry
         SCyxh08JToYAHjjxRvEwVXJ2Ts6VDja6TGKgYyCg+ZjglVUouVZcIfs75/jHVuKCC9nR
         9aeH6qQ32EXwFkIYdgIpa68KpXNRF4hAeAhzdXlhwBwvSdG5D+9v2FqR4THJq3blTHjO
         eKVg+TnIE154JQRdTwwUXXq8IJbiy0GG+QqNspuJlj6yl6JW9hajcGDMRpNAGtz0nsJm
         PEKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312015; x=1798916815;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wsCVcJ9HXjj9MvKapg9q34PCsEFMtzslELoV4qPSMpQ=;
        b=WN9N1oekPNLPc8N3ufztBjIaPOw0mA1ga8ePfmYbbwcsaZqmMJn3HtbUYXG+ovpUcL
         R41BHA4BEim1wUY3IS7U+kWQetjYTui++jvD1V/qUaxczxEgdX+p5xbmgvN/ieicxUsf
         gfRow4zK/gw1ptFWHPDztKy/rudNjlKIEEECVcpTMcm3xGC0IjTXlrJ8WRWcozioHVA8
         K+D0OxybkEzjmjVy3VZN6GfLcM226gLZW2Tp6b46JfC1J+VOLLeuUvJECh5bRGqNExsQ
         nXCtzWdPYZXfS6V0Og8L+CmHWdznv2m6EkeUuJEhq3vDPZKITnYL95fa05u79OmFXd9f
         hY3Q==
X-Forwarded-Encrypted: i=1; AL+hErEHGv87hfPEwiNVBhUYGXban+0vDk5vKIVaFhmKeckjwws/JDhjKOMIHs0tjcRqxPKTPh3qNDUGUF4CGw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBKxkJQ6l1iFO7ShZsN7FbFKn5VcJwPLYVmAO8h8dcHb/crOWn
	XvVXLeGmXwqBkBpicKejntEInBeVLHm77NS6Bh3CGPANMzgkCs3AAK23
X-Gm-Gg: AZFdTZf947oSWfTFBG9qKjjCqQ5sCF43HyKE2WAybS2/gDGJo+PQsRpgq+jr5vD1x5t
	3h6IwA1diFfgSrclyd/zy/nunvTnCFrR20IwItMJPXXtP4f6q52MxhnkGn90qzcl7smzceUtQWg
	X+rcytLQo8rxhdyeF9bPFK2IJWmgPuK4nEdVzVbKzCJiJJJpTJ1WgHgYOk7dXyJAdRvhjY7BOfD
	N75c1cxaGC5hFADT1NbsQ4dfFESnS/xD7zTHpLtAxW7vFhRCGWsWiw/E58ICjVbx5EHvBfGqakN
	+aqwZCAJcQFTG56qG7ymHk3UZx7UaZjvYfson4hB5SuyETLjn8i5iPfrx1KLOlldOONkSNsEeO8
	B7pK03KjxGzuh2G1kblimXjKnL4O3drD/QPJol9Ztb2XlVBpCJBDjMdTH9BNyPwhiN1Mcusdz8g
	C7wbR9Iy21+bpu174YETToxhbbZxTFew8WRnXL+dS5Z+l+qEVDlfxMapVQY5UEttwl2FMkQXgEc
	Yb4LYjfUpipw6qLgH2WeKdyqquycWCXlRvB8GvZI80/8eLS/oBVNtgFS1nsU3bRQHJ4a/VTlK1Z
	Bw7z3W48Su8Zq0alS2qGvCu7PjfCUBXSCz29FfF8Vp3VQ8k=
X-Received: by 2002:a05:7300:d709:b0:386:abe8:32b0 with SMTP id 5a478bee46e88-38b2785a2f5mr22542256eec.8.1798312015030;
        Sat, 26 Dec 2026 11:06:55 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:54 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:41 +0900
Subject: [PATCH v2 6/7] drm/imagination: Fix pvr_vm_unmap_all() hang on
 unmap failure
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
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-6-fb534da51a76@gmail.com>
References: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
In-Reply-To: <20261227-pvr-vm-bind-v3-prep-v2-0-fb534da51a76@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Ryan Brue <ryanbrue.dev@gmail.com>, 
 Sashiko <sashiko-bot@kernel.org>, Gyeyoung Baek <gye976@gmail.com>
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
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
This supersedes "drm/imagination: Don't retry a failed unmap in
pvr_vm_unmap_all()" [1]. Instead of dropping a failed unmap in
software, which left either a leak or a GPU use-after-free, the unmap
can no longer fail.

[1] https://lore.kernel.org/r/20261212-pvr-unmap-all-loop-v2-1-e1a86e3d491e@gmail.com/
---
 drivers/gpu/drm/imagination/pvr_vm.c | 39 ++++++++++++++++++------------------
 1 file changed, 20 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 9fe8d0f96ce4..58d8f1808a10 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -880,32 +880,33 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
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
+	/* On the stack: fini() must not free it. */
+	bind_op.mmu_op_ctx = NULL;
+	pvr_vm_bind_op_fini(&bind_op);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 

-- 
2.43.0

