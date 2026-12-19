Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665969;
	b=zOr3Od8BhOim6PCc640Mc8sn8CVkKowz8csoMbkegsYwVTuUazvry6PK9XP8BhDyfyvN
	 EVrnCOznVWlAmxte6ykWX6eOPQli8jLtBdzQNMEginvWY6p0gbYTM0zuTirCu7KcWEU2G
	 LVrNG3lIn/Fa3WvBaKMPs37H0MKfrKyQl+/yQS15OP/RbOPCZ4PjcMIgtukLqVJn/IuBx
	 awApFiP89IUoUZdda/BhEKF7gH1CBIjjmGgOFshc4iLDjG+J7ii0UajSimLHJhWhWWzt7
	 SV4IxsrnoK5LrzjNmtDfqwr9nJ5gW3WHd/l7/c9hcysPYdacMovOYH4qYp9Zyrl38TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cey9COYgW9ZEN1hQfntmOzCAAZkjnO0Qwu+IE1uM7G0=;
	b=P/RD+nCpFaRKaAuLvXSuO64QVq8S3kQaZUthMFK80iUABNU939hWisruTxrgQbitdmnf
	 dGx0RDVHvaPTxaol0puTy/sV83uOe5mJGNcE3aI0Onh/55nD4NHxnd+fZ10CQybEdFtUx
	 Sq9owEs3saNEF5gUhy/up3vYJNquDBVeWsdbGNWrjdXG5nyXcfxa0RyfPkU5AsgzzCbVb
	 Ij5Sjmxzge48vdKXJZ1jPLdueuzUSxE7De+grx0oyKuMF2v4LpDdFbr3xrfZ/7Wwo2tYR
	 3um2PUaDYjUP0qR5iUrW8uRcb4ARItUvivUUVvcr95ydyItaghG/1ZKizpaDPdyohhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQ2E9n4d;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A85606A333
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A85606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WQ2E9n4d
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f56acfa9beso10592535ad.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665969; x=1798270769; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cey9COYgW9ZEN1hQfntmOzCAAZkjnO0Qwu+IE1uM7G0=;
        b=WQ2E9n4dsF03PJqwKtcjDTX0oAELPRMtXYxg0ioUlFZzqcY5Rq9uGbRSdaTpF0r7UK
         qShEDVbT435vbeA9tMKBfElIQ0DnWE3SBz03ggkW/TXpIyM2utol+tdSbqJMGSW9KyO7
         K4YVB9l+K7c9bOpT+2JCO7CO4nGysz7UWNTShme2Aj1cqoqdPTtkuIF5ipaoJBiqVYav
         vASfmMaGQK8MmIHImWK0rNkFhYIvu5h2iEqUkDKXaTwoz8WgWbpgocCwd0YTS/CWSLW1
         1b0jkyFwxZD6TeMtl0bWZVR17A3KWLl4h8sSHXZXe7mmzkJ2AuxHjmEh9vxw526Ab7Sz
         UIrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665969; x=1798270769;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cey9COYgW9ZEN1hQfntmOzCAAZkjnO0Qwu+IE1uM7G0=;
        b=X/aPC9HKzeFc4cO3Z0HCOmx/S5z4/c2HtKMRRPGHCefdCiFHtXWX/xvTjB86EAexf0
         ifOTqbu9aov1dv6pOZ8QSZaXrXLm6M9C59n61h6NhPaDE11fMIVqEapN7zPOeGm0+5jV
         iZ+ZaIzngWd1R/wAmJg55L+xzQ8LAIJts46LaNKEzSjav/UHbwiHRau7C2ezp7+8ev/F
         C88FG+4fpQRL+tpXtZFpPVxyiQPjHnAZYWvCHQMWlDpXn5q/b4a/2WLuEOtDBLDQGpff
         jesdxaxr3ra2gEGyJY3tHassa6zcIsV7UcRfxqzqLzo8E5nbjnR+P8sWIXMkVKxUF2Vr
         gy9A==
X-Forwarded-Encrypted: i=1; AL+hErG5ioyZU6tiH/9xS1MgiYYkPka4RE0ZW6l4lXjZBC4RcGhwizcW0CFD1sZDum+6Y5CTv2lMxPX9zmd8jA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFDYplVuP5iFAZn1LvIubCptp6cQAGZDzcQU5JqHyA4/QysLAS1
	DEQ26Fmee7fsquXic2xAi1haUgfqAt/4EI1SwPIEsQpeXqGBRg8BPMj/
X-Gm-Gg: AZFdTZez9/+2BYaWKEp+jkd3X0l3B2smIao+pzR9IYjpDEnXwtQRSATXm+4+n0Ek2mm
	RiVdv6ODtXxtn1t+BzyszwQkohJAy0wKhCFf6WnM79ok75uvfUP2dkb6vNfrL4IxrYcN2e2Q1a5
	jqzI9zX31SbIBxu2r9B7PRJVSNROL7Is1PFkzPv1sepN9xRIGSuMk7isAW3FVFXLWPopLGUqC8U
	M4VZS2oZyuRyY0tTmS8lWrY5LmPF1VnPlmYaC2hoT7zh4kfI/DiiBYB/87DZPNlMbxYoHQG/cdq
	cWGIxCCV5JA/uGBTfu318t2tA4w68DHg5GHIJLIbez9SECxUCBlKyUCHdKN0l1Xp9242IReZX1A
	tAPljzQWvT5oHjQmxS4nOrC8CJvoCNwndLOYeCXsTkb+y28uohNhlGnpOEx4wKWsFKJ455fNJ/H
	5jzr1HqUhq0Cu0UcX+o8Z7RTe2BqfeNrcTMp2sraIiYr3U8YY8oZOu2y1SZjecCGDa+sn9ovzal
	VrqHf8X+cXPcKH7a3RWWmHZetr+42J0J/ZILFv/m72iR2/cSyGZ722MVyBf3M57R4vlN4Ji1YEF
	eS/6L9Y6wU5j99vwyLhcIoS6s4jrxLEgs8Xn3qmlbIDZmI0=
X-Received: by 2002:a17:903:35c6:b0:2f5:3b72:cab0 with SMTP id d9443c01a7336-2f58cff0990mr7790665ad.27.1797665968863;
        Fri, 18 Dec 2026 23:39:28 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:28 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:09 +0900
Subject: [PATCH 4/7] drm/imagination: Fix UAF of removed VAs before the MMU
 flush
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-4-fc2a400f9e83@gmail.com>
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
 Jiwoo Kim <arpe1618@gmail.com>, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

The unmap and remap callbacks unlink the removed VA right away. The
problem is when that VA holds the last reference to its vm_bo: the vm_bo
and the GEM pages can be freed as soon as it is unlinked. But the
callbacks run before the MMU flush, so the GPU TLB still holds
translations to those pages. The GPU can therefore reach the freed pages
(use-after-free). Defer the unlink to fini(), the release stage after
the flush: collect the VAs on a per-op list in the callbacks and unlink
them all in fini().

Also fix a missing flush for maps that overwrite existing mappings. A
map can also need an immediate flush: when it overlaps existing
mappings, the overlapped parts are removed. However, the flush
condition only checked for unmaps, so the flush of such a map was
deferred until the next job submission. In the meantime, the GPU could
hit a use-after-free. Flush such maps immediately as well.

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/r/sashiko-outbox-203591@kernel.org/
Reported-by: Jiwoo Kim <arpe1618@gmail.com>
Link: https://lore.kernel.org/r/20261114062448.1513-1-arpe1618@gmail.com/
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 +++++++++++++++++++++++++++++++-----
 1 file changed, 40 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 887de2ce274b8..286934e294da4 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -113,6 +113,9 @@ struct dma_resv *pvr_vm_get_dma_resv(struct pvr_vm_context *vm_ctx)
 struct pvr_vm_gpuva {
 	/** @base: The wrapped drm_gpuva object. */
 	struct drm_gpuva base;
+
+	/** @unlink_entry: Entry in &pvr_vm_bind_op.unlink_vas. */
+	struct list_head unlink_entry;
 };
 
 #define to_pvr_vm_gpuva(va) container_of_const(va, struct pvr_vm_gpuva, base)
@@ -163,6 +166,12 @@ struct pvr_vm_bind_op {
 	 */
 	struct pvr_vm_gpuva *next_va;
 
+	/**
+	 * @unlink_vas: Mappings removed by this op, unlinked by
+	 * pvr_vm_bind_op_unlink_vas() after the MMU flush.
+	 */
+	struct list_head unlink_vas;
+
 	/** @offset: Offset into @pvr_obj to begin mapping from. */
 	u64 offset;
 
@@ -215,13 +224,35 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
 {
 	pvr_mmu_op_context_sync(op->mmu_op_ctx);
 
-	/* Unmaps should be flushed immediately. Map flushes can be deferred. */
-	if (op->type == PVR_VM_BIND_TYPE_UNMAP)
+	/*
+	 * Removing a mapping, by an unmap or by an overlapping map, must be
+	 * flushed immediately. Flushes for pure maps can be deferred.
+	 */
+	if (op->type == PVR_VM_BIND_TYPE_UNMAP || !list_empty(&op->unlink_vas))
 		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
 }
 
+/**
+ * pvr_vm_bind_op_unlink_vas() - Unlink the mappings removed by a bind op.
+ * @bind_op: Bind op context.
+ *
+ * Must only be called after the MMU flush.
+ */
+static void pvr_vm_bind_op_unlink_vas(struct pvr_vm_bind_op *bind_op)
+{
+	struct pvr_vm_gpuva *va, *tmp;
+
+	list_for_each_entry_safe(va, tmp, &bind_op->unlink_vas, unlink_entry) {
+		list_del(&va->unlink_entry);
+		drm_gpuva_unlink_defer(&va->base);
+		kfree(va);
+	}
+}
+
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
+	pvr_vm_bind_op_unlink_vas(bind_op);
+
 	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
 	kfree(bind_op->new_va);
@@ -248,6 +279,8 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 	u64 offset_plus_size;
 	int err;
 
+	INIT_LIST_HEAD(&bind_op->unlink_vas);
+
 	if (check_add_overflow(offset, size, &offset_plus_size))
 		return -EINVAL;
 
@@ -315,6 +348,8 @@ pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 {
 	int err;
 
+	INIT_LIST_HEAD(&bind_op->unlink_vas);
+
 	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size))
 		return -EINVAL;
 
@@ -410,8 +445,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_unmap(&op->unmap);
-	drm_gpuva_unlink_defer(op->unmap.va);
-	kfree(to_pvr_vm_gpuva(op->unmap.va));
+	list_add_tail(&to_pvr_vm_gpuva(op->unmap.va)->unlink_entry, &ctx->unlink_vas);
 
 	return 0;
 }
@@ -463,8 +497,8 @@ pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 		ctx->next_va = NULL;
 	}
 
-	drm_gpuva_unlink_defer(op->remap.unmap->va);
-	kfree(to_pvr_vm_gpuva(op->remap.unmap->va));
+	list_add_tail(&to_pvr_vm_gpuva(op->remap.unmap->va)->unlink_entry,
+		      &ctx->unlink_vas);
 
 	return 0;
 }

-- 
2.43.0

