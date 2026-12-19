Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665966;
	b=sKWCsH6g9lWV/j5kTqAHtqf3eEMRo1sTI89VEAlKAhqC/yPCoKXzK1FJ7HvuKEqEnHN3
	 HgYf8YoQnVC9hDxYDyrERFvS2FYUK/YoC+3zlRQ6uiHX51URWcWxegcfu2CTIuZVQ22+g
	 f7zEJZfovutzHIniRonDx7IZDfk9OUXn6HoOQnXdwhRVITqW9ccX9m47aC6r/ckq7MylM
	 M2XnlMNyBmEdFCaIhpQDA2TxVD6miPoLnW5u7EwXoWgl3RkjoxWL47gBd8lK3Ax2IKtOK
	 8U5kjmRXpDjDQYgE2JRjX4q2TQB9cip60t4XjPbMKTACpW0dVFWD8FF/DVKwLlHJ1wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665966;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
	b=fTfq6sNVvTEx/NBV1TG3yv8+2q3+50eCLX4Z2Y7chi+Sg093DVOrf7WF4v2TXOpkBVR/
	 22Wj1xTFEpKQ9eA4IQ8NuAdr+/paXUdZRqlNlen8Gi6e0B6wMqjnqMkxbXNBAS7tp0Au+
	 Zh1A8mHWXchGJN7gu5AFxq3Ov3DRQZwIo9wvgjo8Kg/dXkYhpEV/a1VlYiGVbbzmp7h8+
	 j3ypyRmSIiWtFxNyZ73A04PLSBlPvFIWD8Z3sPEHcpkhUzDgFJivSV88gUeFeBTl1Dxmc
	 6ngHeOwutVtAHXzAiqUZXt090/HTmciYwjgUvrTxIVeN5CS3WXH1Zdf4ij4dVWfSasQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+wRGZSW;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE4C606A333
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE4C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+wRGZSW
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f59b45ce9cso314725ad.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665965; x=1798270765; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
        b=v+wRGZSWFV/2AiHZ84BNeTcv3Mupc3GirdkSr73sLFMtmQdbmwg7IY3/avVymN93rL
         ex9qV1YeVIACr6PalTw3tb7h7bgnnAOlz/sxM0CO6fsWrVeRhX1eTVdWBnbmUDSWXOfH
         kk5dGTaXYbNzJA0qWyIxmUDtRkteYZdLAOByRw7ugKeGXZ23qfmL9rQel7aoXK1Bh6YB
         llydNnwsPU/4/cOyGf49p9Ed7lUlozcWUda6eIAUKYQyRa2VuMNRCn5eu5j2leplxvd4
         tnqZ6EeNjkmOfjzBSt254+fnjC62QR0jhRrUVAot0b7Oufmvn89t/aNJrNF9yIcMDU2O
         QSkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665965; x=1798270765;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jjNvZm8X1cWx+MqnnD1w+ywFf6bTBx6aNO7pmE5CXpI=;
        b=mhC5tvUtlGPxfLZ3eS+o1Jki7TeA5PsfNOpb+3bPYIcs+KAeJunygXyEVquymZk5Sa
         swpHpSKFk9Yipuex08C2CM24HJa8HIy4i/bTJbzcHtCjVMLSHbKFwzh+Cn43XIEeNflp
         Rhsc9k8I8aIe9xDvCHk+BdJgVst57cFkJ+WqPgzdhFw827OSB6hUU1zkpZJfKQ0GBNLZ
         njHzZbJ8bynwsw4SJLjRmAgaZCpFEjJ4tqj6rBnAHA1JqCgJeVqlGLACxVk7YJu/6p9z
         j+k/VcZ4XfW5/dtscKbMC+qVH6jtNP9Hlc1W9h+dHm+WGUyIRd3/5r6FZGAyneDvqUsC
         Wgpw==
X-Forwarded-Encrypted: i=1; AL+hErHHMNVMLkJGO/OmgdPu4phIN/tfU+rbagPpdX5gEs8xJpJHsc76+TeBrt22giUzsyK7ibi1d24NDfWh5A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFz70eRB50qIEvDC9VPXNDVSpfbVBYk1U6UifcpcmOBRdfL04s3
	xT0ysmMXh0EeZ1PXD4F6uHzTWnKrHJeiSH22rGVmmvbiEwB9D6AfWmI6
X-Gm-Gg: AZFdTZdOequ8NI/exdQn5WEK0GBBE9QAJLoIPPkNV3fd7ZKPeyL7hwgr54UguhpVnmF
	hqgsO97fixefqf21s5yKE0wAx1BjOOmijo1tjn11qP+evg8VAn2kV6vX9ZPMj0pb3XP8S4ufsQz
	TR+/hPe2cMo0CawmBpqbJDhbPTmn/otedDaaQkEUSnLivtSVTh4V94BFtviqmgvh0tP7ZFminHs
	ot1FLhShtOKQ1VuCwSoyL7JEpKxrdBC4/cLVa+hJbtnwwrbZubNlaIHxlNPIRZ37wMTPPGtFRC2
	yyUpmzHERWvUfdgs4ePBLH85s2opHTu6fr/rs9Mc9Xv6wN7i76y33BaXtf14CAxqlU6CNDHB0+o
	uzp4GBAE1OWI72vOV9qId8GQXMhwEo3u+fjFnWyem3LP/YHoVA4UbGyqWebOnW/TnJLgRMoMafc
	r99NoXi+3ISlcTNVzzXhTgf+LAXv8Ikg+mS5RuMUY5oEe9vgkVuaAC78zA+LbC8/mkxOwDZS4Ap
	SKExaB3hO2wFmbEEJr0vP/SebVMzE0Eo83f4mX6Tv3AqIljTNsfywgC5jJAls1iI1wtObyQOiT5
	LtEnyrXoiSedKOICoA2424tNVYbYF6SL/3ntotfZvbp485Y=
X-Received: by 2002:a17:902:f787:b0:2f4:308c:65d3 with SMTP id d9443c01a7336-2f58cccd573mr7726125ad.44.1797665964347;
        Fri, 18 Dec 2026 23:39:24 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:24 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:08 +0900
Subject: [PATCH 3/7] drm/imagination: Stop locking reservations around map
 and unmap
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-3-fc2a400f9e83@gmail.com>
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

The GPUVA lists are now protected by gpuva.lock instead of the
reservations, so map and unmap no longer need to lock the reservations.
Nothing else on that path relies on them.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
---
 drivers/gpu/drm/imagination/pvr_vm.c | 44 ------------------------------------
 1 file changed, 44 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index cc7789a580661..887de2ce274b8 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -10,7 +10,6 @@
 #include "pvr_mmu.h"
 #include "pvr_rogue_fwif.h"
 
-#include <drm/drm_exec.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gpuvm.h>
 #include <drm/drm_print.h>
@@ -693,16 +692,6 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
 	}
 }
 
-static int
-pvr_vm_lock_extra(struct drm_gpuvm_exec *vm_exec)
-{
-	struct pvr_vm_bind_op *bind_op = vm_exec->extra.priv;
-	struct pvr_gem_object *pvr_obj = bind_op->pvr_obj;
-
-	/* Acquire lock on the GEM object being mapped/unmapped. */
-	return drm_exec_lock_obj(&vm_exec->exec, gem_from_pvr_gem(pvr_obj));
-}
-
 /**
  * pvr_vm_map() - Map a section of physical memory into a section of
  * device-virtual memory.
@@ -730,15 +719,6 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	   u64 pvr_obj_offset, u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_map_init(&bind_op, vm_ctx, pvr_obj,
 					  pvr_obj_offset, device_addr,
@@ -750,16 +730,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	pvr_gem_object_get(pvr_obj);
 
 	mutex_lock(&vm_ctx->lock);
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
 	pvr_vm_bind_op_sync(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
-err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
@@ -792,15 +764,6 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 			u64 device_addr, u64 size)
 {
 	struct pvr_vm_bind_op bind_op = {0};
-	struct drm_gpuvm_exec vm_exec = {
-		.vm = &vm_ctx->gpuvm_mgr,
-		.flags = DRM_EXEC_INTERRUPTIBLE_WAIT |
-			 DRM_EXEC_IGNORE_DUPLICATES,
-		.extra = {
-			.fn = pvr_vm_lock_extra,
-			.priv = &bind_op,
-		},
-	};
 
 	int err = pvr_vm_bind_op_unmap_init(&bind_op, vm_ctx, pvr_obj,
 					    device_addr, size);
@@ -809,16 +772,9 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	pvr_gem_object_get(pvr_obj);
 
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
 	pvr_vm_bind_op_sync(&bind_op);
 
-	drm_gpuvm_exec_unlock(&vm_exec);
-
-err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 
 	return err;

-- 
2.43.0

