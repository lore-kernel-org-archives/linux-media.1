Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358169;
	b=SF6f9MUfjZH0pTsAW0WeLviJaIexigRDqIVCNC12fOyRgon0IQAyWoNsY25sJkGEohG3
	 6sY/TVuPBw8QdxcEf18CmQmpbxNP8N4Ya30DbXpGnFxfpT9gvXGv0bbvel9poy5hIYPVz
	 D1qRVm7VzLFEk08rQM9aBMrFyGfV+yesjkbMKQtYyOUC4BAWIiS5sG7Skei1MNkW4LDm8
	 446CjQFwr2bc8Ja0u5fWnTs+uAyBW57fA4G1fam8RI3bXv5D8N6yVhaQiQP6sUjwIigp4
	 j8HvlCzucuPppZMIqOmpCn/xC3h4pW47V7oXzyI+R6PyWrXiWx7c5XEhylKb1d6upUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358169;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
	b=rUfAKCKh2h+rMMOWhnqKQtcF1YTQMeauqUWODv2JmQ+h3voXkc36+K9BODai88r+ddDV
	 w3ODpQK4TYIUxArDuGKUZXyFeZIKuM9S5s3G9mg+ZCX9Tm7LEWheSCFntycXFqpN2fFw3
	 Z2Gqdb9Wt1mR4mXg5ZlFiDLDTuz87Fwqc0UnpQd22dhXFLSTOBzWViNMGN81HBq8V8nLJ
	 B2HCkb401pojoyP+TbJzL4ZsY67EwYCQWcVKVodH4IWZ5u7TkkFC3mzSHWxOGl23IjOXK
	 RE/9rIg+O1PKboBHdy6taXHM5o6ju3xBBHJ0O04HFVu8ybgodZSypp+mQMrLbP06KiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOduDgWa;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB3A606A338
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 18:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB3A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SOduDgWa
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b502b9b702so11021027b3.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:09:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358168; x=1797962968; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
        b=SOduDgWa/GhHy2vAabpyXPHWxLxdr8ZXkbxtd1KWHVEy0P1KVsdUUfToVSR5jFDeMi
         roMFlU1kYvmakNks8J3i5V1sqMzRMq8cuLBogDb2e3bvhkJzi0z8n099x/wfkMXiMR7g
         aEbVIhvSzvqnC8VjNNYQjsvhHvnUxDFdfhdATtI9SfJPcBXATxKoEPEFHjKRUx9fjWe9
         lc2Uh3Dvm2DLb1tiku8TyVgoNLUKqjAbXgyRX0ivHNkmumx7BgEFXiNe/8eN5INQP+wh
         64j/He7RrXN+i7mEPxfIPToFeFD1hzuMwHnmszbkyP1agcMqL2CWanRxPsy1Z2IdyFdy
         F4CA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358168; x=1797962968;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Op08AFaz2dZexn/qWP6pXt79QXTZBCTlCgpKcaf519Q=;
        b=Q1x6RRob04anuzIybtlXzit5AklXG//GvsIkelZ0l9wmB9dguIlfG/wbirNCSpwyhK
         3N4erZC9GeqA1FVFo65UOM0ZwAjOdU3NUNeQjJPlqkdvLw8vNMqgUCz5u+VEmk1NhOaX
         jPEBiiTN0hkgfgvWnKNVOEw+K+bzmqj7m6mM7rBFLGEfPauzmsbKjlh2Ief+z1uRq0ZQ
         dxy2120Y2vSY2WC31AhespiyfIg7Oc1+MYSuJoARuMWSkwPIa0Q3+UhfHBF7wKDtunqC
         vMuQ2sG+Fzc4XhgGzXPtYqQlUvxRQnML6Hpn5mfR9zPTm24rVl/ySq/A6mOzyjyMNT43
         2C4A==
X-Forwarded-Encrypted: i=1; AL+hErGepcMgx8FB356PRIHyyKzxFE72caWiXYd4wLIR3789SB61ZzJFWI9YQ9jf+yS250AVk6+vXRg3p++A6w==@vger.kernel.org
X-Gm-Message-State: AB4q+uHKQtn3WUzSmh0cD71Xx+XElNlfF8fDeSc4POWuzUht0dhV+MEa
	Br3o5rvDEZk1gZsO4+ZBZEyaOR+BOLzhLWUe4HUMa1PB9+KsfM+lxl29
X-Gm-Gg: AZFdTZdgjPKR5d2KR8oj6DMKaTF1gGr9x78qJ4UmMzI1P3bes2TkuTCxiB8D6P+XqBH
	CWSw3KILEJvj0a3rSSqH9iP/2zDW0vfQ0Axwupb/kyfkwd25Q+dNs+/6nUIp85Pxevr+s4y//oC
	9tYxhXd8V24LC3n4EIJyqaKWQd9pTbyzYyjeHb91WCRrl31SgethAGSrtD5BWWskejpS7Ru+N5v
	Cizs6TCa9VjzoGYqe3dKAY6iLZg7/jIO10aK0FVVmgZpgNZ7IXtacGbqxOQSLdWJJN7Q7idj/lY
	fQeyUTqixZd2vMtfDFHbaqb/wYpYr+ztOIJk5ZmJVD3i8YndvCyUWG4kvRbimh4vfB6G4O3RTor
	20gYaCOJcpu9KbSOwoSN3IVOCOZ/568KCJXwvS4OJmV8AUEFD3w9gDkMDe5lYe7LN2RHBqrzvfK
	LiOkPYoFVVFefrLol5XjTD4g++dNyJ1nPrLwfO8B3hQfFpdvLBUEvcKqo77BkyX2E8ADQPCnEXR
	yKiGjPqUq5tlsanMiS22vrAnyEvXV8dy6AXGI2GG2UfdX0d/ArcNUuH3P1nTGDtqjM1S7TmMcmS
	sd0w/fXhftwZ+sTSPOUFv1Sn8Zh1FZLpjBne796xelUeEy7APjWofUe656Wp5HOUHKplA4TgQAv
	XrPJM61kBQuwglY20nCdiTPRgXp8KQ2gUPTD7fEORZFoR5s+FSJGCQwpjcZxGXRw=
X-Received: by 2002:a05:690c:c14b:b0:8b1:55ea:c6cf with SMTP id 00721157ae682-8b7a5530139mr9622907b3.52.1797358166052;
        Tue, 15 Dec 2026 10:09:26 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8431065sm12292037b3.8.2026.12.15.10.09.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:25 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:22 -0500
Subject: [PATCH v6 3/5] drm/amdgpu: don't wait for reservations in the
 devcoredump worker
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-3-c26b64697cb3@gmail.com>
References: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
In-Reply-To: <20261215-amdgpu-devcoredump-fixes-v6-0-c26b64697cb3@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Matt Turner <mattst88@gmail.com>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=7775; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=OElcA56LH7zBXUg5DaT+iOgQk5uACLaH9mD9azRDwyQ=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLIVmwLcf7XtsrIq2lL9f5X5k+2BrYLrxayeWG55u1/1Z
 V943NO0jo8sDGJcDDPFFFni1iuyzGrbsdTntPQvmDmsTCBDpEUaGICAhYEvNzGv1EjHSM9U21DP
 EMjQMYqHyOkxaGQWF5emFummFRQ55OWXJJZk5ucV6+UXpOYVpBfopWWmlWRk5BcVpwKN0MtLLTF
 1dXQzMjQwsXS0MHOycDQ1cXZ2MnRyc3R0dnUysjQ3MXC2dDRxtTRn4OIUgLlGp4/hf/D176+ePt
 szVWd2b76Qc6eo56of6w6YGWycf/hYtVS7tTAjw8x8N46IuEnnksx21aZcKw5/1Cl87PCdu2GfH
 v4Iv7kjjgcA
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The coredump worker reserves the VM root PD and the BOs of the IBs of the
hung job with drm_exec, which waits for the reservations to be released.
amdgpu_pci_remove() runs with the device lock held, and flushes the
worker in amdgpu_coredump_fini(). If the holder of one of those
reservations waits for a reset, and the reset takes the device lock, as
a PCI reset does in pci_reset_function(), none of them can make
progress. amdgpu_userq_vm_validate_and_restore_queue() for one holds the
root PD while it takes the reset domain lock for read in
amdgpu_userq_map_helper().

Only trylock the reservations, and leave out the contents of an IB whose
BO is busy. Trylock the root PD for the whole dump, which keeps the
mappings and the BOs behind them alive, through a new
amdgpu_vm_trylock_by_pasid(), and then the BO of each IB while it is
read, unless it shares the root PD's reservation. Locking the IB BOs
one at a time also avoids taking the same reservation twice for IBs in
the same BO.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Reported-by: Christian König <christian.koenig@amd.com>
Closes: https://lore.kernel.org/r/a38323a3-dfcd-4e12-b482-a777bc325cd2@amd.com
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 56 +++++++++++-------------
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c           | 36 +++++++++++++++
 drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h           |  2 +
 3 files changed, 64 insertions(+), 30 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index d768513f9bc9..619c76048e18 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -26,7 +26,6 @@
 #include <linux/pm_runtime.h>
 #include <linux/utsname.h>
 #include <drm/drm_drv.h>
-#include <drm/drm_exec.h>
 #include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
@@ -261,8 +260,8 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 {
 	struct amdgpu_device *adev = coredump->adev;
 	struct amdgpu_bo_va_mapping *mapping;
+	struct dma_resv *root_resv;
 	struct amdgpu_bo *abo;
-	struct drm_exec exec;
 	struct amdgpu_vm *vm;
 	u32 *ib_content;
 	u64 va_start, offset;
@@ -288,35 +287,20 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	/*
-	 * Lock the VM root PD and every IB BO together in a single drm_exec
-	 * ticket. Reserving the IB BOs one by one while the root PD is held
-	 * would be a recursive reservation_ww_class_mutex acquire without a
-	 * ww_acquire_ctx, which trips lockdep and self-deadlocks for IB BOs
-	 * that share their dma_resv with the root PD (always-valid BOs).
+	 * Only trylock the reservations. amdgpu_pci_remove() flushes this
+	 * worker with the device lock held, so waiting here for a reservation
+	 * whose holder waits for a reset, which can need the device lock,
+	 * deadlocks. Holding the root PD keeps the mappings, and the BOs
+	 * behind them, from going away.
 	 */
-	drm_exec_init(&exec, DRM_EXEC_IGNORE_DUPLICATES, 1 + coredump->num_ibs);
-	drm_exec_until_all_locked(&exec) {
-		vm = amdgpu_vm_lock_by_pasid(adev, coredump->pasid, &exec);
-		if (!vm)
-			goto unlock;
-
-		for (int i = 0; i < coredump->num_ibs; i++) {
-			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
-
-			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			abo = amdgpu_devcoredump_mapping_bo(mapping);
-			if (!abo)
-				continue;
-
-			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
-			drm_exec_retry_on_contention(&exec);
-			if (r)
-				goto unlock;
-		}
-	}
+	vm = amdgpu_vm_trylock_by_pasid(adev, coredump->pasid);
+	if (IS_ERR(vm))
+		return;
+	root_resv = vm->root.bo->tbo.base.resv;
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
 		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
+		struct dma_resv *resv = NULL;
 		bool emit_content = false;
 
 		/* amdgpu_device_mm_access() can fail without telling us. */
@@ -328,7 +312,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
 		abo = amdgpu_devcoredump_mapping_bo(mapping);
-		if (!abo || !abo->tbo.resource)
+		if (!abo)
 			goto output_ib_content;
 
 		if (va_start + size >
@@ -345,6 +329,16 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		if (!IS_ALIGNED(offset, 4))
 			goto output_ib_content;
 
+		/* Always valid BOs share the root PD's reservation. */
+		if (abo->tbo.base.resv != root_resv) {
+			if (!dma_resv_trylock(abo->tbo.base.resv))
+				goto output_ib_content;
+			resv = abo->tbo.base.resv;
+		}
+
+		if (!abo->tbo.resource)
+			goto unlock_bo;
+
 		switch (abo->tbo.resource->mem_type) {
 		case TTM_PL_VRAM: {
 			/*
@@ -433,6 +427,9 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			break;
 		}
 
+unlock_bo:
+		if (resv)
+			dma_resv_unlock(resv);
 output_ib_content:
 		drm_printf(p, "\nIB #%d 0x%llx %d dw\n", i,
 			   coredump->ibs[i].gpu_addr, coredump->ibs[i].ib_size_dw);
@@ -443,8 +440,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		kvfree(ib_content);
 	}
 
-unlock:
-	drm_exec_fini(&exec);
+	dma_resv_unlock(root_resv);
 }
 
 static ssize_t
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
index a627a3092990..41cdbaeb1943 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.c
@@ -3106,6 +3106,42 @@ struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct amdgpu_device *adev,
 	return vm;
 }
 
+/**
+ * amdgpu_vm_trylock_by_pasid - look up a VM by PASID and trylock its root PD
+ * @adev: amdgpu device pointer
+ * @pasid: PASID of the VM
+ *
+ * Like amdgpu_vm_lock_by_pasid(), but never sleeps, for callers that must not
+ * wait for a reservation, such as the devcoredump worker, which is flushed
+ * with the device lock held at teardown. The root PD is trylocked under the
+ * PASID lock, and holding its reservation keeps the VM alive without a
+ * reference: amdgpu_driver_postclose_kms() clears the PASID's owner before
+ * amdgpu_vm_fini() reserves the root PD to free it. On success the caller
+ * must unlock vm->root.bo with dma_resv_unlock().
+ *
+ * Return: the VM on success, ERR_PTR(-ESRCH) if the PASID has no VM, or
+ * ERR_PTR(-EBUSY) if the root PD is contended.
+ */
+struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
+					     u32 pasid)
+{
+	struct amdgpu_vm *vm = ERR_PTR(-ESRCH);
+	struct amdgpu_fpriv *fpriv;
+	unsigned long irqflags;
+
+	amdgpu_pasid_lock(&irqflags);
+	fpriv = amdgpu_pasid_get_fpriv_locked(pasid);
+	if (fpriv && fpriv->vm.root.bo) {
+		if (dma_resv_trylock(fpriv->vm.root.bo->tbo.base.resv))
+			vm = &fpriv->vm;
+		else
+			vm = ERR_PTR(-EBUSY);
+	}
+	amdgpu_pasid_unlock(irqflags);
+
+	return vm;
+}
+
 /**
  * amdgpu_vm_handle_fault - graceful handling of VM faults.
  * @adev: amdgpu device pointer
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
index f6285a9d9e98..10fd477f7765 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_vm.h
@@ -529,6 +529,8 @@ bool amdgpu_vm_handle_fault(struct amdgpu_device *adev, u32 pasid,
 
 struct amdgpu_vm *amdgpu_vm_lock_by_pasid(struct amdgpu_device *adev,
 					  u32 pasid, struct drm_exec *exec);
+struct amdgpu_vm *amdgpu_vm_trylock_by_pasid(struct amdgpu_device *adev,
+					     u32 pasid);
 
 void amdgpu_vm_set_task_info(struct amdgpu_vm *vm);
 

-- 
2.56.1

