Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881922;
	b=YAutS1PK4B/RTjSWk2TFQUEKgR2OdIMCGhvMUsajeBi2jydBOwxidk1LU2FUtzowwRU3
	 kmK+WQV3AScOx0oEGQK/ebAMsh0nSnH/owlntoTLEN3px6/rlNYv3l57SA4+BPtPRxqtv
	 YJzYDb5tww2j0c2KczGm3tycCaM2UnqS0h3zWaOrqq8gnRgVm92MB2sLqKC0+js3/Nfvs
	 FNyYmMPIoUUy4TA0w08c12GuL2L+BRlgUMScCRvD/3UZJkBJPrX9OVT6QppPpxgsYilTo
	 ujdgIL9J2eLXTyCyEDFZlIO+0wOMGUxkb8FGi5othtkT6GneXQ4pYCWL7xWT1yN/Qpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881922;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Wiyv8pofbwEAHjMb7RaENnNt6rBeCHVf4fpiC3muPaE=;
	b=uTD5A2CORUfCgsIN+qAswzUvi5VhgsjG2xouFyY+euC8jiVylICubj2qjbjHOHcyUDTV
	 XuZ1NN3wioRuD/w1MzhYKwC0Eq32dFoogNPoIOL8I+vCIbZG3RVOKEzpjmetrxH7ievtV
	 Z2p+cLcSLSt0fTRVFzuL29Hzruxmtr6rysEziiMnzFdtfpYvQIf3iZ/odPuHq6syz54nX
	 nXzsIA+WsJB77ZolwrUJsPUoKdZXszMtohRifADeu4Uv0B0YdcfuOUmeZQE3GDraNWOJM
	 OIy6+uUbS6qTIzUtR6ZVt42E136nObbEI4Asy8NYPfgtctTaDaL/qBY5y3yQxV3j/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTBxQpvN;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA5B606A334
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 19:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEA5B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FTBxQpvN
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59a1620ef2so24146466b.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 11:38:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797881920; x=1798486720; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Wiyv8pofbwEAHjMb7RaENnNt6rBeCHVf4fpiC3muPaE=;
        b=FTBxQpvNF5sGoL7GG8Ctzzfw14Uu+aOX2Ef8oLQRj4s6hQKPvPHIWx3jCOJvo8vv7m
         IYJ95ENO4PvWpOzq3BQgLHdZvWKS3twp084DHDLLi2/+U0hAwIqcSA+0BRhppWw78m5o
         jC6imFXxI3Mt1fhsyVgUT4IIXvaN6tFJXzcn7SerjEiZ530iemAd/3fZ66ZIqyvxuxp3
         Qxj/Gz+KrAX9Uwe0I9PD5DAmBhEXdsqQcYOn/NY90w1oxuqE1+GyK/fWIMSYukWk8HeK
         8lPcXw2Hsy6zyeUJqsqI99VJnwss7lc2TuON37ivydwMvE21+wlWo369a0JFoyNmDye7
         6Iug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797881920; x=1798486720;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Wiyv8pofbwEAHjMb7RaENnNt6rBeCHVf4fpiC3muPaE=;
        b=Zq+Sq8keEzb8jx2+1/HDytTEG2W+3JaB3TKvRveEDYcYU6dgBv6kKQGFnDurYpEUxh
         Le+38zmrt5oo63CPSgJgMVdAGFDmo/XjYn+uLJGDRdaTTvOP+hLLb3qKXKMjaE5R59h1
         ijJOjXNGkcCPNdPR07fTBFutuRTrqXReN1r/b8tjoLjlJjt9arcWgnaDew/FZbzzs0CE
         4EkKJYE38BYcoEVNANvTpt49GFwq9JLUhv5Rrspjna08OulDTHIH/jQMrCIaO/5XeWjf
         PxK66SRlmQuH18+q/ULbW0ZxfuWJy8yUkce3QysR4sNNP6zkOvcin1kZezC6+IbQoFgy
         BB7A==
X-Forwarded-Encrypted: i=1; AL+hErGvJjv8iiZOUDPm6wUwahrUshvxOw2GjmTTs2rqN4wxnNcUU7k2sFBORs7FKMoPknf/vgTWmjzxT4nTXg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFrxN7Cynwn/Ki29NjQGMefSY/geMxUqwPpTeChYmGCJW1fE3Q+
	/xKdlGiI5plKKDkwkUgbb4QlOVHF0DMINxl/tg4TA4hr+HdE/lIAzHMUMMNeCBX178c0Q4zP
X-Gm-Gg: AZFdTZc4LOkXAk3Wy6COLthjD5Nys2dk4kV5M4Jf3nBvRcPt2wx2R/yNJj/vyuyx/5P
	HnTVgAEru/stwJN0ExHrdFXAR18L1Rrs9zk0zJWvymkoHzNb1qAg7J60h7JUf8X08wND8wfg9wR
	Ne/GN866O1IpOqZ4r3NW9u0L2vseGaIvhcOD8cHPb+APumXF3NX7S+LM8JFy6ZQrt0HNIYapuXS
	9r27TnuifaV1sPJSNwc+5tJlX7IxKUaiYAhIVUIEwVRMeDJJECXC/KlD8vnEmbjOrqGX333FpGi
	rQ+xoNb+2yRojJQVg9tWdWjhXWGOYwwJfbnaodCVSiKU7zTtqYGcr7fta6ZfejMpeCNnLO8nOEm
	uHx6SQQZljSZXhmoKXnxj0NfkJcCclWysM1PFAFACyHwe6SbE4GYWBUxkVa/IMCB2fZRZrEMzS2
	DGPk7R50PhbHHHIGyxuDc2nknkt2GyogKKOIs9mxFcE1ojg8Wf+OQ3pv7gpg2GSeaQkvklcMw7u
	fVXIR5Wz6VPs6UWkavOjRd8n7eN44LYvwkJ1+aVNSt/XiRTRFGMfA96pbKq5HZ/ekvWHIFTFzH5
	bVpDQAAlQUgGTdoqe2SUR302Sxqb+nwWloSAwD6rgsIYjwuea4CxNebfgE2Ypre+b4+m4bCn029
	WgdHfrxAeCs0JXdm/5dkSP/lmmpY1Dn5EBFPnmbxli9VeZ0s=
X-Received: by 2002:a17:907:72c3:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c599c2007aamr439210466b.1.1797881919960;
        Mon, 21 Dec 2026 11:38:39 -0800 (PST)
Received: from localhost ([178.214.243.78])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca76bsm186874266b.19.2026.12.21.11.38.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:38:39 -0800 (PST)
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
To: christian.koenig@amd.com
Cc: alexander.deucher@amd.com,
	phasta@kernel.org,
	sumit.semwal@linaro.org,
	Chong.Li@amd.com,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org
Subject: [RFC PATCH 2/2] drm/amdgpu: Prune signaled TLB fences from a per-VM worker
Date: Tue, 22 Dec 2026 00:38:33 +0500
Message-ID: <20261221193833.208416-3-mikhail.v.gavrilov@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
References: <20261221193833.208416-1-mikhail.v.gavrilov@gmail.com>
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

When each page table update encounters a busy predecessor, the walk
in amdgpu_vm_tlb_flush() leaves completed predecessors linked in
vm->last_seq_flush. The first update after a pause can then spend
milliseconds releasing fences accumulated during the burst.

Checking the latest head from a worker can run into the same busy
predecessor over and over. Instead, take a reference to the head and
revisit it about 8 ms later. This lets the worker start behind newer
updates even while the VM is busy.

Check whether to queue the worker every 128th update, and only if
the synchronous walk found a predecessor. Limit each pass to 256
unlink attempts. On budget exhaustion, requeue the work with the
same starting node. Otherwise, sample the head again and stop if
it hasn't moved. Disable the work synchronously before dropping the
worker's reference and releasing the VM's chain.

Keep the synchronous walk and amdgpu_vm_tlb_seq() unchanged. A busy
predecessor can still defer cleanup to the next update or VM teardown.

On an RX 7900 XTX, four clients repeatedly mapped and unmapped a
4 KiB GTT buffer for 1.7 seconds per burst. After pauses of 20 to
150 ms, 59 of 84 first UNMAPs took at least 1 ms. With background
pruning none did. The maximum fell from 19.111 ms to 0.942 ms.

Signed-off-by: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c | 58 +++++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h |  5 +++
 2 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index 6aebb5524a94..1e93381ea162 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -30,6 +30,7 @@
 #include <linux/dma-fence-chain.h>
 #include <linux/interval_tree_generic.h>
 #include <linux/idr.h>
+#include <linux/jiffies.h>
 #include <linux/dma-buf.h>
 
 #include <drm/amdgpu_drm.h>
@@ -1010,6 +1011,53 @@ uint64_t amdgpu_vm_tlb_seq(struct amdgpu_vm *vm)
 	return tlb_seq;
 }
 
+/* Sample busy chains occasionally and give the older updates time to finish. */
+#define AMDGPU_VM_TLB_GC_INTERVAL	128
+#define AMDGPU_VM_TLB_GC_BATCH		256
+#define AMDGPU_VM_TLB_GC_DELAY		msecs_to_jiffies(8)
+
+static void amdgpu_vm_tlb_gc(struct work_struct *work)
+{
+	struct amdgpu_vm *vm = container_of(to_delayed_work(work),
+					    struct amdgpu_vm, tlb_gc_work);
+	struct dma_fence *anchor = vm->tlb_gc_anchor;
+	struct dma_fence_chain *chain;
+	struct dma_fence *head;
+
+	/* Resume at the same node until we reach a busy link or the end. */
+	if (anchor && dma_fence_chain_prune(anchor, AMDGPU_VM_TLB_GC_BATCH)) {
+		queue_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work, 0);
+		return;
+	}
+
+	/*
+	 * The latest predecessor may still be busy on every update. Keep a
+	 * reference to this head so the next pass can start behind new work.
+	 * Stop sampling if the head has not moved.
+	 */
+	rcu_read_lock();
+	head = dma_fence_get_rcu_safe(&vm->last_seq_flush);
+	rcu_read_unlock();
+
+	chain = to_dma_fence_chain(head);
+	if (head != anchor && chain && rcu_access_pointer(chain->prev)) {
+		vm->tlb_gc_anchor = head;
+		/* Defer any concurrent kick from the submission path, too. */
+		mod_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work,
+				 AMDGPU_VM_TLB_GC_DELAY);
+	} else {
+		vm->tlb_gc_anchor = NULL;
+		dma_fence_put(head);
+	}
+	dma_fence_put(anchor);
+}
+
+static void amdgpu_vm_tlb_gc_fini(struct amdgpu_vm *vm)
+{
+	disable_delayed_work_sync(&vm->tlb_gc_work);
+	dma_fence_put(vm->tlb_gc_anchor);
+}
+
 /**
  * amdgpu_vm_tlb_flush - prepare TLB flush
  *
@@ -1034,7 +1082,11 @@ amdgpu_vm_tlb_flush(struct amdgpu_vm_update_params *params,
 	rcu_assign_pointer(vm->last_seq_flush, dma_fence_get(&chain->base));
 
 	/* Unlink chain nodes which have already signaled and drop initial ref */
-	dma_fence_put(dma_fence_chain_walk(&chain->base));
+	prev = dma_fence_chain_walk(&chain->base);
+	if (prev && !(vm->tlb_seq % AMDGPU_VM_TLB_GC_INTERVAL) &&
+	    !delayed_work_pending(&vm->tlb_gc_work))
+		queue_delayed_work(system_dfl_long_wq, &vm->tlb_gc_work, 0);
+	dma_fence_put(prev);
 
 	/* Prepare a TLB flush fence to be attached to PTs */
 	/* The check for need_tlb_fence should be dropped once we
@@ -2680,6 +2732,8 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	vm->last_update = dma_fence_get_stub();
 	vm->last_unlocked = dma_fence_get_stub();
 	vm->last_seq_flush = dma_fence_get_stub();
+	vm->tlb_gc_anchor = NULL;
+	INIT_DELAYED_WORK(&vm->tlb_gc_work, amdgpu_vm_tlb_gc);
 	vm->last_tlb_inv = dma_fence_get_stub();
 	vm->generation = amdgpu_vm_generation(adev, NULL);
 
@@ -2723,6 +2777,7 @@ int amdgpu_vm_init(struct amdgpu_device *adev, struct amdgpu_vm *vm,
 	amdgpu_bo_unref(&root_bo);
 
 error_free_delayed:
+	amdgpu_vm_tlb_gc_fini(vm);
 	dma_fence_put(vm->last_update);
 	dma_fence_put(vm->last_seq_flush);
 	dma_fence_put(vm->last_tlb_inv);
@@ -2878,6 +2933,7 @@ void amdgpu_vm_fini(struct amdgpu_device *adev, struct amdgpu_vm *vm)
 	bool prt_fini_needed = !!adev->gmc.gmc_funcs->set_prt;
 	struct amdgpu_bo *root;
 	int i;
 
 	amdgpu_amdkfd_gpuvm_destroy_cb(adev, vm);
+	amdgpu_vm_tlb_gc_fini(vm);
 
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index f0ffa3206c92..839263a480b1 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -31,6 +31,7 @@
 #include <drm/drm_file.h>
 #include <drm/ttm/ttm_bo.h>
 #include <linux/sched/mm.h>
+#include <linux/workqueue.h>
 
 #include "amdgpu_sync.h"
 #include "amdgpu_ring.h"
@@ -335,6 +336,10 @@ struct amdgpu_vm {
 	uint64_t		tlb_fence_context;
 	struct dma_fence	*last_tlb_inv;
 
+	/* Only the worker accesses the saved head until VM teardown. */
+	struct delayed_work	tlb_gc_work;
+	struct dma_fence	*tlb_gc_anchor;
+
 	/* How many times we had to re-generate the page tables */
 	uint64_t		generation;
 
-- 
2.56.1

