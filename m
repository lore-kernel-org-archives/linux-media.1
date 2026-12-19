Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665981;
	b=VmutK3qH1NCHCX725HGcShuhqkcvSkK6qpbi1bBTnkIBGPjclpkI1DE2kHid/F8Lckn3
	 Da50/Vuk2a5Tbef6qKWmcqYX+U9Ur0XUnPSLLgDO44NWOSfYM7OPf0wZgwT1ZGKo/0YjW
	 vNgjCsdvhuynYR+9Zi+L+V0IzTs6GaXKmxETKhPAvZLjkQIhttBUzo2Mj3fejjwlXpEab
	 qhMTJD9/d5H/CkApK7Ifalb295rGjQkBtmiFqavLMf2GY5mN3JTPQYXlTPLEL35ehPUzW
	 4u2+K+QbxV0bQh/Y9EVkr91ogvnoidJdXsUg7PPhBvs3n4o2Iuq9WsMdeSni9nCbMPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=4Est9RWdKbVSKYnOEOLhNhRWXEbUDNXqwof/41eca0A=;
	b=LgB25fKIwdGMJvxAS/fzrfJBmt/g8wPC7BK7CdHi9DDZSu4w9CmBjTcPerMEHJhq0XNs
	 cOqF0aY527qWrDUQhI18EtjHbvlC1t20vzf8m3kK21PFsV94Y/VkETdEfaLoEpDAPXnzL
	 bPqtp1NnXC69O+CqTuuCe4F3lFXP/KWASvL9tpWetz9u8bl8rastnwbRzhdW/UsJ4pcXD
	 W8z6ebwOA8BqNFnyiLL/Cx9Ec7E+PF7eZUVYkpI6uaeDpl8KTlUhwfncEp9bjfVwS3efl
	 /nz2u7NIlCMoAovZuztvXlLkmshxsepZdAcbwhd3DmbK62PRDU2/s5m04uf3exTfEJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZY9JNBq;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E47606A337
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E47606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0ZY9JNBq
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f020d0169eso15115345ad.0
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665980; x=1798270780; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Est9RWdKbVSKYnOEOLhNhRWXEbUDNXqwof/41eca0A=;
        b=0ZY9JNBqlxHIHaNnnnI0h2bGXyjI22BX3lGNtrzO93SFZhwCkDJplzEZcU3mVCqPDY
         BulXVG7r66yJc5+Em8F1RQrDN4bd+gKsr0q5YcvrKySO4e+N4DsPDqOPqYYqPcjkvA6f
         wMTIT2X1oEha+wtwEclwarRwgZfo5GbKQIxwpELGnQSFwNJW1YF430nanCtvmShp/9YX
         PZ4ZYVAayBxo7p2goH0A/hzWRP2Xq3rMABu1AHu6JTmkkq84PqT0rNQysMrVxB63jyIs
         KnRZBv3xe984HORVf1tg1karAbJwZHNEGAKgD94W0heqX0dOsUt3W0XmEEuJKxE8wxWO
         vQLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665980; x=1798270780;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Est9RWdKbVSKYnOEOLhNhRWXEbUDNXqwof/41eca0A=;
        b=A0HM27cR9VESJxdclEflIhqRHl/ixPS39M7L5GueOMGHeTOWZ6ru5ZPk3unGS41sYB
         60circ/C30n9TS8c4gM/6bs/MieCvJ92cBtWHZqwD2Y026O8rVNMlrx01db38YOLcI1a
         NiH3J7qz5rulanm96qHDPyOXyxXEQs3LD48VKpUcOVS9JA36KH4VL7u+K+K7iIahCKGr
         UusDyB5hkGLZKZVPy1UTphDL0vONRyI1ASLcKOONWx6X8lZ6Lh0qBebjL71SasHgYAS9
         9nwTrqOhoEKB02uUYqhqfCY6kt64FbL4jqjAkig3WXf5JIMFHwc6d+lknpatG7REXELh
         Eb0A==
X-Forwarded-Encrypted: i=1; AL+hErGa332Sv43vhmlnFX4C7WnRR8wtsvvXpiLuLyEcG4KeJpwCP21V/wTlE2hwuwNnE66ub4B8gLdcn0E1OA==@vger.kernel.org
X-Gm-Message-State: AB4q+uErbkmfR9qu/sx1dR3qlfXS6F5mfdhqoXpqrhCI2N5bTmqZwL7k
	d9TOMo+tkcFtHI8Yd5NFVvIlDYnEMLZxJfEEoVX591uX7ROLIFAjwb5M
X-Gm-Gg: AZFdTZdlCAs3LXuaypyKe75D8YIjDkjLX/GtsUJMW1BlfzwtJ992DM4l9JJ/CKYqB/+
	Q6MMgfz80+TdwKYiBllFw6iuZyiqHPUXYjYlCkuqEVCmVWCk4o3VBXYUcEjUdj+XYesUl8p6mhR
	8gqXtzg8uzsJiPEA0kv+i0t1lVrMtzVfeHAIQRr3tTp7YFrEDDU9RtQiR0vxVz8rNDd9K8aYZZU
	/KZ5HTvFEf0bpXhk6OzrGJlayQcKcwskzaiwHJyv2D7w/nXr3Rkg8qCGP454iQ9u8CDP/7RayIq
	FO5y1CkAHGhZeugcnFhaVl2PhFquA0Z7h8k+yP8qEQFM257Qyc2jTE5jjW0bgMy47GcrCO8fLwl
	8yvf9aH0o3s7ZlSImXPZqfQpAe0tkxn/urklVlOE73zBmlkaLUXPXGsjCLOrBdF5A0mLZrL2p4U
	wQkSc11ReMN+FCHC09xo8nWCHUSU0l3CflKxjWO7VHL0yTvBSySgKbvrdGQTQYoOpJ8zfWCLKAd
	MP8HCE6CxICdlmtzid0o84BXDONrwGEHgMn5uY/lXZI7r4z6BnWnyurCkfQNltO3bserLymPNfs
	mS/rdLmTsMSbKIAysCzXkNEfDIAmgu0PDMIvwR9huSZlcAI=
X-Received: by 2002:a17:903:32cf:b0:2ef:f555:6312 with SMTP id d9443c01a7336-2f58cce0e1dmr7851505ad.58.1797665980024;
        Fri, 18 Dec 2026 23:39:40 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:39 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:12 +0900
Subject: [PATCH 7/7] drm/imagination: Route map and unmap through
 pvr_vm_bind()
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-7-fc2a400f9e83@gmail.com>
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
 linaro-mm-sig@lists.linaro.org, Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

FW mappings, the VM_MAP/VM_UNMAP ioctls and unmap_all each have their
own copy of the prepare, lock, execute and clean up sequence. Depending
on the path, allocation and release happen inside or outside the lock.

Fold them into a single pvr_vm_bind(), so that the order is defined in
one place. The bugs fixed by the previous commits came from the paths
ordering things differently. The VM_BIND ioctl that follows uses the
same entry point.

Before:

  pvr_meta_vm_map() ----+
  pvr_riscv_vm_map() ---+--> pvr_vm_map()
  pvr_ioctl_vm_map() ---+    init -> lock -> exec -> sync -> unlock -> fini

  pvr_meta_vm_unmap() --+
  pvr_riscv_vm_unmap() -+--> pvr_vm_unmap_obj()
                             lock -> init -> exec -> sync -> fini -> unlock

  pvr_ioctl_vm_unmap() ----> pvr_vm_unmap()
                             lock -> find -> init -> exec -> sync -> fini
                             -> unlock

  pvr_vm_unmap_all() ------> init(stack) -> lock -> exec -> sync
                             -> unlock -> fini

After:

  pvr_meta_vm_map() ----+
  pvr_riscv_vm_map() ---+--> pvr_vm_map() ---+
  pvr_ioctl_vm_map() ---+                    |
                                             +--> pvr_vm_bind()
  pvr_meta_vm_unmap() --+                    |    create -> lock -> apply
  pvr_riscv_vm_unmap() -+--> pvr_vm_unmap() -+    -> unlock -> fini
  pvr_ioctl_vm_unmap() -+

  pvr_vm_unmap_all() ---------------------------> lock -> apply
                                                  -> unlock -> fini
                                                  (op on the stack)

A bind has three stages:
- create (outside the lock): does all the allocation.
- apply (under the lock): executes, syncs and flushes. It does not
  allocate, release or take a dma_resv.
- fini (outside the lock): only releases.

The run_job() of the upcoming asynchronous VM_BIND is in the fence
signalling path, where it cannot allocate, release or take a dma_resv.
Allocation therefore goes to create and release to fini, and apply
keeps only what is allowed there.

Other changes:
- pvr_vm_unmap() sets the exact flag, since VM_UNMAP only removes a
  mapping that exactly matches the range. Other unmaps through
  pvr_vm_bind() remove everything in the range.
- A batch is not atomic: it stops at the first error, and a failed op
  is still synced.
- The only userspace-visible change: VM_UNMAP returns -EINVAL instead
  of -ENOENT for an invalid address or size.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_fw_meta.c  |   6 +-
 drivers/gpu/drm/imagination/pvr_fw_riscv.c |   6 +-
 drivers/gpu/drm/imagination/pvr_vm.c       | 315 ++++++++++++++++-------------
 drivers/gpu/drm/imagination/pvr_vm.h       |  46 ++++-
 4 files changed, 220 insertions(+), 153 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_fw_meta.c b/drivers/gpu/drm/imagination/pvr_fw_meta.c
index 41f5e9ddc7f0e..321cf499e9aa8 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_meta.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_meta.c
@@ -541,10 +541,8 @@ pvr_meta_vm_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 static void
 pvr_meta_vm_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 {
-	struct pvr_gem_object *pvr_obj = fw_obj->gem;
-
-	pvr_vm_unmap_obj(pvr_dev->kernel_vm_ctx, pvr_obj,
-			 fw_obj->fw_mm_node.start, fw_obj->fw_mm_node.size);
+	pvr_vm_unmap(pvr_dev->kernel_vm_ctx, fw_obj->fw_mm_node.start,
+		     fw_obj->fw_mm_node.size);
 }
 
 static bool
diff --git a/drivers/gpu/drm/imagination/pvr_fw_riscv.c b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
index ef28012762520..ca981fc22831b 100644
--- a/drivers/gpu/drm/imagination/pvr_fw_riscv.c
+++ b/drivers/gpu/drm/imagination/pvr_fw_riscv.c
@@ -151,10 +151,8 @@ pvr_riscv_vm_map(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 static void
 pvr_riscv_vm_unmap(struct pvr_device *pvr_dev, struct pvr_fw_object *fw_obj)
 {
-	struct pvr_gem_object *pvr_obj = fw_obj->gem;
-
-	pvr_vm_unmap_obj(pvr_dev->kernel_vm_ctx, pvr_obj,
-			 fw_obj->fw_mm_node.start, fw_obj->fw_mm_node.size);
+	pvr_vm_unmap(pvr_dev->kernel_vm_ctx, fw_obj->fw_mm_node.start,
+		     fw_obj->fw_mm_node.size);
 }
 
 static bool
diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 43f0f5786a23f..14e7075b7b484 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -21,6 +21,8 @@
 #include <linux/gfp_types.h>
 #include <linux/kref.h>
 #include <linux/mutex.h>
+#include <linux/sched.h>
+#include <linux/slab.h>
 #include <linux/stddef.h>
 
 /**
@@ -120,11 +122,6 @@ struct pvr_vm_gpuva {
 
 #define to_pvr_vm_gpuva(va) container_of_const(va, struct pvr_vm_gpuva, base)
 
-enum pvr_vm_bind_type {
-	PVR_VM_BIND_TYPE_MAP,
-	PVR_VM_BIND_TYPE_UNMAP,
-};
-
 /**
  * struct pvr_vm_bind_op - Context of a map/unmap operation.
  */
@@ -135,6 +132,9 @@ struct pvr_vm_bind_op {
 	/** @pvr_obj: Object associated with mapping (map only). */
 	struct pvr_gem_object *pvr_obj;
 
+	/** @exact: See &pvr_vm_bind_desc.exact. */
+	bool exact;
+
 	/**
 	 * @vm_ctx: VM context where the mapping will be created or destroyed.
 	 */
@@ -188,6 +188,7 @@ struct pvr_vm_bind_op {
  *
  * Returns:
  *  * 0 on success,
+ *  * -ENOENT if @bind_op is an exact unmap and no mapping matches its range,
  *  * Any error code returned by drm_gpuva_sm_map(), drm_gpuva_sm_unmap(), or
  *    a callback function.
  */
@@ -207,6 +208,11 @@ static int pvr_vm_bind_op_exec(struct pvr_vm_bind_op *bind_op)
 	}
 
 	case PVR_VM_BIND_TYPE_UNMAP:
+		if (bind_op->exact &&
+		    !drm_gpuva_find(&bind_op->vm_ctx->gpuvm_mgr,
+				    bind_op->device_addr, bind_op->size))
+			return -ENOENT;
+
 		return drm_gpuvm_sm_unmap(&bind_op->vm_ctx->gpuvm_mgr,
 					  bind_op, bind_op->device_addr,
 					  bind_op->size);
@@ -232,6 +238,23 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
 		pvr_mmu_flush_exec(op->vm_ctx->pvr_dev, true);
 }
 
+static int pvr_vm_bind_ops_apply(struct pvr_vm_context *vm_ctx,
+				 struct pvr_vm_bind_op *ops, u32 count)
+{
+	lockdep_assert_held(&vm_ctx->lock);
+
+	for (u32 i = 0; i < count; i++) {
+		int err = pvr_vm_bind_op_exec(&ops[i]);
+
+		/* A failed op may already have changed page tables. */
+		pvr_vm_bind_op_sync(&ops[i]);
+		if (err)
+			return err;
+	}
+
+	return 0;
+}
+
 /**
  * pvr_vm_bind_op_unlink_vas() - Unlink the mappings removed by a bind op.
  * @bind_op: Bind op context.
@@ -249,29 +272,42 @@ static void pvr_vm_bind_op_unlink_vas(struct pvr_vm_bind_op *bind_op)
 	}
 }
 
-static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
+/**
+ * pvr_vm_bind_ops_fini() - Release what an array of bind ops holds.
+ * @bind_ops: Array of bind ops, prepared or not.
+ * @count: Number of entries in @bind_ops.
+ *
+ * Release prepared and executed ops alike. The apply stage must finish
+ * syncing all modified tables under the VM lock before dropping it.
+ * Does not free @bind_ops itself, which can be a single op on the stack.
+ */
+static void pvr_vm_bind_ops_fini(struct pvr_vm_bind_op *bind_ops, u32 count)
 {
-	pvr_vm_bind_op_unlink_vas(bind_op);
+	for (u32 i = 0; i < count; i++) {
+		struct pvr_vm_bind_op *bind_op = &bind_ops[i];
+
+		pvr_vm_bind_op_unlink_vas(bind_op);
 
-	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
+		drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
-	kfree(bind_op->new_va);
-	kfree(bind_op->prev_va);
-	kfree(bind_op->next_va);
+		kfree(bind_op->new_va);
+		kfree(bind_op->prev_va);
+		kfree(bind_op->next_va);
 
-	if (bind_op->pvr_obj)
-		pvr_gem_object_put(bind_op->pvr_obj);
+		if (bind_op->pvr_obj)
+			pvr_gem_object_put(bind_op->pvr_obj);
 
-	if (bind_op->mmu_op_ctx)
-		pvr_mmu_op_context_destroy(bind_op->mmu_op_ctx);
+		if (bind_op->mmu_op_ctx)
+			pvr_mmu_op_context_destroy(bind_op->mmu_op_ctx);
+	}
 }
 
 static int
 pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 			struct pvr_vm_context *vm_ctx,
-			struct pvr_gem_object *pvr_obj, u64 offset,
-			u64 device_addr, u64 size)
+			const struct pvr_vm_bind_desc *desc)
 {
+	struct pvr_gem_object *pvr_obj = desc->obj;
 	struct drm_gem_object *obj = gem_from_pvr_gem(pvr_obj);
 	const bool is_user = vm_ctx != vm_ctx->pvr_dev->kernel_vm_ctx;
 	const u64 pvr_obj_size = pvr_gem_object_size(pvr_obj);
@@ -281,17 +317,19 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 
 	INIT_LIST_HEAD(&bind_op->unlink_vas);
 
-	if (check_add_overflow(offset, size, &offset_plus_size))
+	if (check_add_overflow(desc->offset, desc->size, &offset_plus_size))
 		return -EINVAL;
 
 	if (is_user &&
-	    !pvr_find_heap_containing(vm_ctx->pvr_dev, device_addr, size)) {
+	    !pvr_find_heap_containing(vm_ctx->pvr_dev, desc->device_addr,
+				      desc->size)) {
 		return -EINVAL;
 	}
 
-	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size) ||
-	    offset & ~PAGE_MASK || size & ~PAGE_MASK ||
-	    offset >= pvr_obj_size || offset_plus_size > pvr_obj_size)
+	if (!pvr_device_addr_and_size_are_valid(vm_ctx, desc->device_addr,
+						desc->size) ||
+	    desc->offset & ~PAGE_MASK || desc->size & ~PAGE_MASK ||
+	    desc->offset >= pvr_obj_size || offset_plus_size > pvr_obj_size)
 		return -EINVAL;
 
 	bind_op->type = PVR_VM_BIND_TYPE_MAP;
@@ -317,7 +355,9 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 		goto err_bind_op_fini;
 
 	bind_op->mmu_op_ctx =
-		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, sgt, device_addr, offset, size);
+		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, sgt,
+					  desc->device_addr, desc->offset,
+					  desc->size);
 	err = PTR_ERR_OR_ZERO(bind_op->mmu_op_ctx);
 	if (err) {
 		bind_op->mmu_op_ctx = NULL;
@@ -325,17 +365,16 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 	}
 
 	bind_op->pvr_obj = pvr_obj;
+	pvr_gem_object_get(pvr_obj);
 	bind_op->vm_ctx = vm_ctx;
-	bind_op->device_addr = device_addr;
-	bind_op->size = size;
-	bind_op->offset = offset;
+	bind_op->device_addr = desc->device_addr;
+	bind_op->size = desc->size;
+	bind_op->offset = desc->offset;
 
 	return 0;
 
 err_bind_op_fini:
-	pvr_vm_bind_op_fini(bind_op);
-	/* Drain what fini() deferred. */
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+	pvr_vm_bind_ops_fini(bind_op, 1);
 
 	return err;
 }
@@ -343,14 +382,14 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 static int
 pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 			  struct pvr_vm_context *vm_ctx,
-			  struct pvr_gem_object *pvr_obj,
-			  u64 device_addr, u64 size)
+			  const struct pvr_vm_bind_desc *desc)
 {
 	int err;
 
 	INIT_LIST_HEAD(&bind_op->unlink_vas);
 
-	if (!pvr_device_addr_and_size_are_valid(vm_ctx, device_addr, size))
+	if (!pvr_device_addr_and_size_are_valid(vm_ctx, desc->device_addr,
+						desc->size))
 		return -EINVAL;
 
 	bind_op->type = PVR_VM_BIND_TYPE_UNMAP;
@@ -363,22 +402,23 @@ pvr_vm_bind_op_unmap_init(struct pvr_vm_bind_op *bind_op,
 	}
 
 	bind_op->mmu_op_ctx =
-		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, NULL, device_addr, 0, 0);
+		pvr_mmu_op_context_create(vm_ctx->mmu_ctx, NULL,
+					  desc->device_addr, 0, 0);
 	err = PTR_ERR_OR_ZERO(bind_op->mmu_op_ctx);
 	if (err) {
 		bind_op->mmu_op_ctx = NULL;
 		goto err_bind_op_fini;
 	}
 
-	bind_op->pvr_obj = pvr_obj;
 	bind_op->vm_ctx = vm_ctx;
-	bind_op->device_addr = device_addr;
-	bind_op->size = size;
+	bind_op->exact = desc->exact;
+	bind_op->device_addr = desc->device_addr;
+	bind_op->size = desc->size;
 
 	return 0;
 
 err_bind_op_fini:
-	pvr_vm_bind_op_fini(bind_op);
+	pvr_vm_bind_ops_fini(bind_op, 1);
 
 	return err;
 }
@@ -727,154 +767,146 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
 }
 
 /**
- * pvr_vm_map() - Map a section of physical memory into a section of
- * device-virtual memory.
+ * pvr_vm_bind_ops_create() - Prepare an array of bind operations.
  * @vm_ctx: Target VM context.
- * @pvr_obj: Target PowerVR memory object.
- * @pvr_obj_offset: Offset into @pvr_obj to map from.
- * @device_addr: Virtual device address at the start of the requested mapping.
- * @size: Size of the requested mapping.
+ * @descs: Descriptions of the operations.
+ * @desc_count: Number of entries in @descs.
  *
- * No handle is returned to represent the mapping. Instead, callers should
- * remember @device_addr and use that as a handle.
+ * Performs every allocation the operations need, so that applying them cannot
+ * fail for want of memory.
  *
- * Return:
- *  * 0 on success,
- *  * -%EINVAL if @device_addr is not a valid page-aligned device-virtual
- *    address; the region specified by @pvr_obj_offset and @size does not fall
- *    entirely within @pvr_obj, or any part of the specified region of @pvr_obj
- *    is not device-virtual page-aligned,
- *  * Any error encountered while performing internal operations required to
- *    destroy the mapping (returned from pvr_vm_gpuva_map or
- *    pvr_vm_gpuva_remap).
+ * Return: The new array, or an ERR_PTR on failure.
  */
-int
-pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
-	   u64 pvr_obj_offset, u64 device_addr, u64 size)
+static struct pvr_vm_bind_op *
+pvr_vm_bind_ops_create(struct pvr_vm_context *vm_ctx,
+		       const struct pvr_vm_bind_desc *descs, u32 desc_count)
 {
-	struct pvr_vm_bind_op bind_op = {0};
-
-	int err = pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
-					  pvr_obj_offset, device_addr,
-					  size);
-
-	if (err)
-		return err;
+	struct pvr_vm_bind_op *bind_ops;
+	int err;
 
-	pvr_gem_object_get(pvr_obj);
+	bind_ops = kvzalloc_objs(*bind_ops, desc_count, GFP_KERNEL_ACCOUNT);
+	if (!bind_ops)
+		return ERR_PTR(-ENOMEM);
 
-	mutex_lock(&vm_ctx->lock);
-	err = pvr_vm_bind_op_exec(&bind_op);
-	pvr_vm_bind_op_sync(&bind_op);
-	mutex_unlock(&vm_ctx->lock);
-	pvr_vm_bind_op_fini(&bind_op);
+	for (u32 prepared = 0; prepared < desc_count; prepared++) {
+		const struct pvr_vm_bind_desc *desc = &descs[prepared];
+		struct pvr_vm_bind_op *bind_op = &bind_ops[prepared];
+
+		switch (desc->type) {
+		case PVR_VM_BIND_TYPE_MAP:
+			if (WARN_ON(!desc->obj || desc->exact))
+				err = -EINVAL;
+			else
+				err = pvr_vm_bind_op_map_init(bind_op, vm_ctx, desc);
+			break;
+
+		case PVR_VM_BIND_TYPE_UNMAP:
+			if (WARN_ON(desc->obj))
+				err = -EINVAL;
+			else
+				err = pvr_vm_bind_op_unmap_init(bind_op, vm_ctx, desc);
+			break;
+
+		default:
+			err = -EINVAL;
+		}
 
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+		if (err) {
+			pvr_vm_bind_ops_fini(bind_ops, prepared);
+			kvfree(bind_ops);
+			/* Release the vm_bos that fini() deferred. */
+			drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+			return ERR_PTR(err);
+		}
+	}
 
-	return err;
+	return bind_ops;
 }
 
 /**
- * pvr_vm_unmap_obj_locked() - Unmap an already mapped section of device-virtual
- * memory.
+ * pvr_vm_bind() - Apply a batch of bind operations to a VM context.
  * @vm_ctx: Target VM context.
- * @pvr_obj: Target PowerVR memory object.
- * @device_addr: Virtual device address at the start of the target mapping.
- * @size: Size of the target mapping.
+ * @descs: Operations to apply, in array order.
+ * @desc_count: Number of entries in @descs.
  *
- * Return:
- *  * 0 on success,
- *  * -%EINVAL if @device_addr is not a valid page-aligned device-virtual
- *    address,
- *  * Any error encountered while performing internal operations required to
- *    destroy the mapping (returned from pvr_vm_gpuva_unmap or
- *    pvr_vm_gpuva_remap).
+ * Not atomic: if an operation fails, the earlier ones stay applied.
  *
- * The vm_ctx->lock must be held when calling this function.
+ * Return:
+ *  * 0 on success, or
+ *  * A negative error code on failure.
  */
-static int
-pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
-			struct pvr_gem_object *pvr_obj,
-			u64 device_addr, u64 size)
+int pvr_vm_bind(struct pvr_vm_context *vm_ctx,
+		const struct pvr_vm_bind_desc *descs, u32 desc_count)
 {
-	struct pvr_vm_bind_op bind_op = {0};
-
-	int err = pvr_vm_bind_op_unmap_init(&bind_op, vm_ctx, pvr_obj,
-					    device_addr, size);
-	if (err)
-		return err;
+	struct pvr_vm_bind_op *bind_ops;
+	int err;
 
-	pvr_gem_object_get(pvr_obj);
+	bind_ops = pvr_vm_bind_ops_create(vm_ctx, descs, desc_count);
+	if (IS_ERR(bind_ops))
+		return PTR_ERR(bind_ops);
 
-	err = pvr_vm_bind_op_exec(&bind_op);
-	pvr_vm_bind_op_sync(&bind_op);
+	mutex_lock(&vm_ctx->lock);
+	err = pvr_vm_bind_ops_apply(vm_ctx, bind_ops, desc_count);
+	mutex_unlock(&vm_ctx->lock);
 
-	pvr_vm_bind_op_fini(&bind_op);
+	pvr_vm_bind_ops_fini(bind_ops, desc_count);
+	kvfree(bind_ops);
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 
 	return err;
 }
 
 /**
- * pvr_vm_unmap_obj() - Unmap an already mapped section of device-virtual
- * memory.
+ * pvr_vm_map() - Map part of an object into a VM context.
  * @vm_ctx: Target VM context.
  * @pvr_obj: Target PowerVR memory object.
- * @device_addr: Virtual device address at the start of the target mapping.
- * @size: Size of the target mapping.
+ * @pvr_obj_offset: Offset into @pvr_obj to map from.
+ * @device_addr: Virtual device address at the start of the requested mapping.
+ * @size: Size of the requested mapping.
  *
- * Return:
- *  * 0 on success,
- *  * Any error encountered by pvr_vm_unmap_obj_locked.
+ * A wrapper around pvr_vm_bind() with a single map operation.
+ *
+ * Return: 0 on success, or a negative error code.
  */
 int
-pvr_vm_unmap_obj(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
-		 u64 device_addr, u64 size)
+pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
+	   u64 pvr_obj_offset, u64 device_addr, u64 size)
 {
-	int err;
-
-	mutex_lock(&vm_ctx->lock);
-	err = pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, device_addr, size);
-	mutex_unlock(&vm_ctx->lock);
-
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+	const struct pvr_vm_bind_desc desc = {
+		.type = PVR_VM_BIND_TYPE_MAP,
+		.obj = pvr_obj,
+		.offset = pvr_obj_offset,
+		.device_addr = device_addr,
+		.size = size,
+	};
 
-	return err;
+	return pvr_vm_bind(vm_ctx, &desc, 1);
 }
 
 /**
- * pvr_vm_unmap() - Unmap an already mapped section of device-virtual memory.
+ * pvr_vm_unmap() - Remove a mapping from a VM context.
  * @vm_ctx: Target VM context.
  * @device_addr: Virtual device address at the start of the target mapping.
  * @size: Size of the target mapping.
  *
+ * A wrapper around pvr_vm_bind() with a single exact unmap operation.
+ *
  * Return:
  *  * 0 on success,
- *  * Any error encountered by drm_gpuva_find,
- *  * Any error encountered by pvr_vm_unmap_obj_locked.
+ *  * -%ENOENT if no mapping starts at @device_addr and spans exactly @size, or
+ *  * Any other error returned by pvr_vm_bind().
  */
 int
 pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 {
-	struct pvr_gem_object *pvr_obj;
-	struct drm_gpuva *va;
-	int err;
-
-	mutex_lock(&vm_ctx->lock);
-
-	va = drm_gpuva_find(&vm_ctx->gpuvm_mgr, device_addr, size);
-	if (va) {
-		pvr_obj = gem_to_pvr_gem(va->gem.obj);
-		err = pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj,
-					      va->va.addr, va->va.range);
-	} else {
-		err = -ENOENT;
-	}
-
-	mutex_unlock(&vm_ctx->lock);
-
-	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+	const struct pvr_vm_bind_desc desc = {
+		.type = PVR_VM_BIND_TYPE_UNMAP,
+		.exact = true,
+		.device_addr = device_addr,
+		.size = size,
+	};
 
-	return err;
+	return pvr_vm_bind(vm_ctx, &desc, 1);
 }
 
 /**
@@ -900,13 +932,12 @@ pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 	pvr_mmu_op_context_init(&mmu_op_ctx, vm_ctx->mmu_ctx);
 
 	mutex_lock(&vm_ctx->lock);
-	WARN_ON(pvr_vm_bind_op_exec(&bind_op));
-	pvr_vm_bind_op_sync(&bind_op);
+	WARN_ON(pvr_vm_bind_ops_apply(vm_ctx, &bind_op, 1));
 	mutex_unlock(&vm_ctx->lock);
 
 	pvr_mmu_op_context_fini(&mmu_op_ctx);
 	bind_op.mmu_op_ctx = NULL;
-	pvr_vm_bind_op_fini(&bind_op);
+	pvr_vm_bind_ops_fini(&bind_op, 1);
 	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 
diff --git a/drivers/gpu/drm/imagination/pvr_vm.h b/drivers/gpu/drm/imagination/pvr_vm.h
index 266d39f5c4442..cfe57f86f45f1 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.h
+++ b/drivers/gpu/drm/imagination/pvr_vm.h
@@ -36,10 +36,50 @@ struct pvr_vm_context *pvr_vm_create_context(struct pvr_device *pvr_dev,
 int pvr_vm_map(struct pvr_vm_context *vm_ctx,
 	       struct pvr_gem_object *pvr_obj, u64 pvr_obj_offset,
 	       u64 device_addr, u64 size);
-int pvr_vm_unmap_obj(struct pvr_vm_context *vm_ctx,
-		     struct pvr_gem_object *pvr_obj,
-		     u64 device_addr, u64 size);
 int pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size);
+
+/**
+ * enum pvr_vm_bind_type - Type of a &struct pvr_vm_bind_desc.
+ * @PVR_VM_BIND_TYPE_MAP: Map @pvr_vm_bind_desc.obj into a device-virtual range.
+ * @PVR_VM_BIND_TYPE_UNMAP: Unmap a device-virtual range.
+ */
+enum pvr_vm_bind_type {
+	PVR_VM_BIND_TYPE_MAP,
+	PVR_VM_BIND_TYPE_UNMAP,
+};
+
+/**
+ * struct pvr_vm_bind_desc - A bind operation, as passed to pvr_vm_bind().
+ */
+struct pvr_vm_bind_desc {
+	/** @type: Map or unmap. */
+	enum pvr_vm_bind_type type;
+
+	/**
+	 * @obj: Object to map. Map only; must be %NULL for an unmap.
+	 * pvr_vm_bind() does not consume the caller's reference.
+	 */
+	struct pvr_gem_object *obj;
+
+	/** @offset: Offset into @obj to begin mapping from. Map only. */
+	u64 offset;
+
+	/**
+	 * @exact: Fail with -%ENOENT unless a single mapping spans exactly
+	 * the range. Unmap only.
+	 */
+	bool exact;
+
+	/** @device_addr: Device-virtual address at the start of the range. */
+	u64 device_addr;
+
+	/** @size: Size of the range. */
+	u64 size;
+};
+
+int pvr_vm_bind(struct pvr_vm_context *vm_ctx,
+		const struct pvr_vm_bind_desc *descs, u32 desc_count);
+
 void pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx);
 
 dma_addr_t pvr_vm_get_page_table_root_addr(struct pvr_vm_context *vm_ctx);

-- 
2.43.0

