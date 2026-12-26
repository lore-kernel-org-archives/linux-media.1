Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798311999;
	b=gApD1Cq0de/I/ztDO4U9b4DlLTr5727sJ2LoejOEgPUs036nXxyDhreSJRCoImK290Zs
	 TPBgXii8Va1cp4Jz2dfLpn+yj6Us0AuRsuGElHqH2bb9+bctYb0hff3ZppWWLFhjn0MXc
	 75mRi2rkhtbjiWR5aSqOCiud8Ofq4tMu2K1YLKN33vyC3n+gYhkv2uiVZnIIaA/dAkND4
	 ZG3YgkR5MMLb+IOA9g3fW7czsA++R8m8rqjdEqiGPQ7D5Wn/aAJi8Uju86M2/ERE1oQLu
	 thh62Es5B70R6mpmVjvwLjJ1k+VFaZkDr/Ho0DvNBOAULoLeT5WI7oh6JJNzriERbsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798311999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zqjxsapbtwPx55CEpNq+uqN3Sup/wrYwOgJAwHOXg+g=;
	b=3YOFOiSvfY7wbZtsxWbC8PDJIOKNFW/HGfJGRB5I4FfoRGMJHFRGWqjZCkj4rJV0DOr5
	 qnuAUboWUEWxgsmh0TQM+uoLkNb0eKuZ/2UKj5rTJ38wcJoRdTPMvdcr5RZsnu1RTy8HP
	 rbHzvJafBD544CW7l3GAbHlxAaKCEBAytbfcUPFNZSrW8WfyZ0lgozGaGetJul+bnGyF3
	 /8Q829dM78zLHe1c625+AEEP2KCMpZy+yywDr2zTbmkm+TC/AFIHfD4k7pfGu1iYEqZTO
	 9VeBU+Nhuk7+jgXWA3uIPr+I4AJgsdG2+WGDDRy9yXJpgrpmpTFkwCiI9Icqr7xfLIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6L4L5tB;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B349F606A31A
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:06:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B349F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d6L4L5tB
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a2a394335so5579165eec.1
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:06:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311998; x=1798916798; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zqjxsapbtwPx55CEpNq+uqN3Sup/wrYwOgJAwHOXg+g=;
        b=d6L4L5tBAusZRSOLjIOUqRjXpmECtxJ9Etgv6BOEXkxbz5VjFVK04vHQKwyhz6b5xA
         dzefBPO16ih3M1P4VDzT6POZqrUQqLNwNnUtayqEV/sAKIAgh9MZVA1Wcr36RxC7cMyh
         fAJwDO02HHqCoBvkKkB9tkd3i+N4mjo4ZdazT5pFBAwq9ssBslJyVo3pqJ1KWfn9Lx6W
         7Q/Li5m4iAlAgG22CYpxta0m/mlRkp7jK1bwzXNapOwt3aHPdnevTy3Sj4BpBli5gonB
         BaojxaSSmzdCzzr4VkfHg8rBpqinpro8nTefq+MzKFUsb13LnSsZ9beHQFW2mGqAIMUd
         3qNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311998; x=1798916798;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zqjxsapbtwPx55CEpNq+uqN3Sup/wrYwOgJAwHOXg+g=;
        b=xrUfo6HQW1PwDG2EEX6Pnv4C7QC+SNyyMpML4DQp0ACxb13ahuENPu64B/vfNQFYBx
         FB0OVOLNw3L70/Hkq5leOWtQmTpoLRunSiIHYDCkwJchfXedwUfIFYpID9LtJ/pDNQ6e
         ahCZkAR6ugJb4R+FMMCzuHfi9vUYxnhPH7egX1meiEBzvZwDL9sGTD9GDmbm5T2z9yXc
         502vXVRBPwUziYvoDdGGSb7+BhiWQ3WP8GSZNS0J06CgGcRwL+FNzAO6jftYU+DgSN9d
         HOXl+hIzvw0ekOp1kDEtXgECCpc9l1RxVxmlTSjZgVdaiRh0BvgiBi6vMfN8OieLChse
         qTvQ==
X-Forwarded-Encrypted: i=1; AL+hErGGis8YYY0WarVJHMRCZVGdRcpQIQRj+jsM7aodm2KXpDyEAbeOC6ob1QyS9QdYKLcDtEbreNEPa6GbIg==@vger.kernel.org
X-Gm-Message-State: AB4q+uET92ufFxb9S6nhuCv7w/OhaiKry8NzWXJCtJaA5bYOusxoXor5
	zKSMOtxtOeowNeZTdA5VZCaTWx80qlPnoYbniXcI9sKETEVE679HakwT
X-Gm-Gg: AZFdTZcL9WVRPHt4b0ijUJ7zwnH71t/5NIR1sIkN94thZx6siCMAeVJ9LGIbzIF5Qot
	0xLpd05PoyMRQA+Ss/5zpYM184/jlHuDYdje4wyjfEviarzLfI208CD097s52sl1lRHNEwMxn/i
	EJp31upegnwyrI8/6GIYQ8jEmdcdKSR+YNQXuMaS7HHMT9qzPZdFd3XR/SdoZSege4rFzoiJzvm
	u9NmIoG9CTYvnzPfKNSdEtzpfEqvZmqOdBWfNlCPJutlZe7+mXv2afHOF0zygHB5aLbnjj/chfY
	9/XfHgFD80N0BeGlQRuGIJmIgB+jaDVPtvOEtuYMum7kK7+K4bfTUytdTJgifruE2zJVaAoMPZZ
	u3MCX5XsRzr27v37StNblY63qtDI6nPugWKGzktPCyaFdXMFulyfUojcfUfNip1cg+2dVdEQIkR
	wNyRpRey4HUMH4vGFA3EK+Tn9aCJyVKMY6EZ0ztB5x9gB83qvo0fysJFUyll3MPYxyNl1TarHDC
	qJ/I0iGYlAD+RasqQkZgaN+P2Jc5XP3ACJ+sn0hFDvg2fxRaPP0BhcBCyvtW8VIHYAtqeDFo9V5
	UrSaf3FK5Pb47TnIPg/izPONUlWxW3bXYpNR4STXUR78pWLxrWKhs8rCVg2u0C8Kth4+
X-Received: by 2002:a05:693c:2281:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38b18231599mr20663819eec.10.1798311997443;
        Sat, 26 Dec 2026 11:06:37 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:37 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:37 +0900
Subject: [PATCH v2 2/7] drm/imagination: Switch the GPUVM to immediate mode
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
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-2-fb534da51a76@gmail.com>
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
 Gyeyoung Baek <gye976@gmail.com>
X-Mailer: b4 0.15.1

Use DRM_GPUVM_IMMEDIATE_MODE so that each GEM's GPUVA list is protected
by its gpuva.lock instead of its dma_resv. This prepares for
asynchronous VM_BIND, whose run_job() will update the GPUVA lists
before signalling its fence. That section imposes three rules:

1. No dma_resv: another thread may hold it while waiting for the job's
   fence, directly or through a dependency.
   -> Protect the lists with gpuva.lock, and take it around
      drm_gpuva_link().

2. No allocation under a lock run_job() takes: reclaim may wait for a
   fence that depends on the job.
   -> Allocate the vm_bo before taking gpuva.lock:
      drm_gpuvm_bo_obtain_locked() becomes drm_gpuvm_bo_create() +
      drm_gpuvm_bo_obtain_prealloc().

3. No freeing of GEM objects: that takes their dma_resv, and under
   gpuva.lock would free the held lock too.
   -> Defer it: drm_gpuva_unlink() and drm_gpuvm_bo_put() become
      drm_gpuva_unlink_defer() and drm_gpuvm_bo_put_deferred(), and
      drm_gpuvm_bo_deferred_cleanup() frees once the locks are dropped.

This also fixes an unlocked GPUVA list update: when a map fails,
pvr_vm_bind_op_fini() drops the last vm_bo reference without holding
the object's dma_resv.

Failing VM_MAP allocations with fail-nth shows it on a lockdep kernel
(real allocation failures under memory pressure take the same path):

  WARNING: drivers/gpu/drm/drm_gpuvm.c:1661 at drm_gpuvm_bo_put+0x2ec/0x660 [drm_gpuvm]
  Call trace:
   drm_gpuvm_bo_put
   pvr_vm_bind_op_fini
   pvr_vm_map
   pvr_ioctl_vm_map

Fixes: ff5f643de0bf ("drm/imagination: Add GEM and VM related code")
Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_vm.c | 38 +++++++++++++++++++++++++++---------
 1 file changed, 29 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 7b5d24c0208bb..276f39e2681a1 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -223,7 +223,7 @@ static void pvr_vm_bind_op_sync(struct pvr_vm_bind_op *op)
 
 static void pvr_vm_bind_op_fini(struct pvr_vm_bind_op *bind_op)
 {
-	drm_gpuvm_bo_put(bind_op->gpuvm_bo);
+	drm_gpuvm_bo_put_deferred(bind_op->gpuvm_bo);
 
 	kfree(bind_op->new_va);
 	kfree(bind_op->prev_va);
@@ -264,11 +264,11 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 
 	bind_op->type = PVR_VM_BIND_TYPE_MAP;
 
-	dma_resv_lock(obj->resv, NULL);
-	bind_op->gpuvm_bo = drm_gpuvm_bo_obtain_locked(&vm_ctx->gpuvm_mgr, obj);
-	dma_resv_unlock(obj->resv);
-	if (IS_ERR(bind_op->gpuvm_bo))
-		return PTR_ERR(bind_op->gpuvm_bo);
+	bind_op->gpuvm_bo = drm_gpuvm_bo_create(&vm_ctx->gpuvm_mgr, obj);
+	if (!bind_op->gpuvm_bo)
+		return -ENOMEM;
+
+	bind_op->gpuvm_bo = drm_gpuvm_bo_obtain_prealloc(bind_op->gpuvm_bo);
 
 	bind_op->new_va = kzalloc_obj(*bind_op->new_va);
 	bind_op->prev_va = kzalloc_obj(*bind_op->prev_va);
@@ -302,6 +302,8 @@ pvr_vm_bind_op_map_init(struct pvr_vm_bind_op *bind_op,
 
 err_bind_op_fini:
 	pvr_vm_bind_op_fini(bind_op);
+	/* Drain what fini() deferred. */
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 
 	return err;
 }
@@ -375,7 +377,11 @@ pvr_vm_gpuva_map(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_map(&ctx->vm_ctx->gpuvm_mgr, &ctx->new_va->base, &op->map);
+
+	mutex_lock(&op->map.gem.obj->gpuva.lock);
 	drm_gpuva_link(&ctx->new_va->base, ctx->gpuvm_bo);
+	mutex_unlock(&op->map.gem.obj->gpuva.lock);
+
 	ctx->new_va = NULL;
 
 	return 0;
@@ -405,7 +411,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 		return err;
 
 	drm_gpuva_unmap(&op->unmap);
-	drm_gpuva_unlink(op->unmap.va);
+	drm_gpuva_unlink_defer(op->unmap.va);
 	kfree(to_pvr_vm_gpuva(op->unmap.va));
 
 	return 0;
@@ -427,6 +433,7 @@ pvr_vm_gpuva_unmap(struct drm_gpuva_op *op, void *op_ctx)
 static int
 pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 {
+	struct drm_gem_object *obj = op->remap.unmap->va->gem.obj;
 	/* The split parts belong to the object of the mapping being split. */
 	struct drm_gpuvm_bo *vm_bo = op->remap.unmap->va->vm_bo;
 	struct pvr_vm_bind_op *ctx = op_ctx;
@@ -444,16 +451,20 @@ pvr_vm_gpuva_remap(struct drm_gpuva_op *op, void *op_ctx)
 	drm_gpuva_remap(&ctx->prev_va->base, &ctx->next_va->base, &op->remap);
 
 	if (op->remap.prev) {
+		mutex_lock(&obj->gpuva.lock);
 		drm_gpuva_link(&ctx->prev_va->base, vm_bo);
+		mutex_unlock(&obj->gpuva.lock);
 		ctx->prev_va = NULL;
 	}
 
 	if (op->remap.next) {
+		mutex_lock(&obj->gpuva.lock);
 		drm_gpuva_link(&ctx->next_va->base, vm_bo);
+		mutex_unlock(&obj->gpuva.lock);
 		ctx->next_va = NULL;
 	}
 
-	drm_gpuva_unlink(op->remap.unmap->va);
+	drm_gpuva_unlink_defer(op->remap.unmap->va);
 	kfree(to_pvr_vm_gpuva(op->remap.unmap->va));
 
 	return 0;
@@ -577,7 +588,8 @@ pvr_vm_create_context(struct pvr_device *pvr_dev, bool is_userspace_context)
 	drm_gem_private_object_init(&pvr_dev->base, &vm_ctx->dummy_gem, 0);
 	drm_gpuvm_init(&vm_ctx->gpuvm_mgr,
 		       is_userspace_context ? "PowerVR-user-VM" : "PowerVR-FW-VM",
-		       0, &pvr_dev->base, &vm_ctx->dummy_gem,
+		       DRM_GPUVM_IMMEDIATE_MODE, &pvr_dev->base,
+		       &vm_ctx->dummy_gem,
 		       0, PVR_PAGE_TABLE_ADDR_SPACE_SIZE, 0, 0, &pvr_vm_gpuva_ops);
 
 	mutex_init(&vm_ctx->lock);
@@ -751,6 +763,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+
 	return err;
 }
 
@@ -833,6 +847,8 @@ pvr_vm_unmap_obj(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	err = pvr_vm_unmap_obj_locked(vm_ctx, pvr_obj, device_addr, size);
 	mutex_unlock(&vm_ctx->lock);
 
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+
 	return err;
 }
 
@@ -867,6 +883,8 @@ pvr_vm_unmap(struct pvr_vm_context *vm_ctx, u64 device_addr, u64 size)
 
 	mutex_unlock(&vm_ctx->lock);
 
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
+
 	return err;
 }
 
@@ -899,6 +917,8 @@ pvr_vm_unmap_all(struct pvr_vm_context *vm_ctx)
 	}
 
 	mutex_unlock(&vm_ctx->lock);
+
+	drm_gpuvm_bo_deferred_cleanup(&vm_ctx->gpuvm_mgr);
 }
 
 /* Static data areas are determined by firmware. */

-- 
2.43.0

