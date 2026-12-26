Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798312002;
	b=Ulyt8bY8LT4MMilNinEQxgJB44LL84+HiySd1C/JIBjk6WycMeHIKlx0Sm32aHnxh8/L
	 476mSMXT574k8uOrqmaXg48BxistnFviGUKHRyCutGnUS5B8IV61kca2fSrbgautydieK
	 ZVaaNy1uOyeHPDe9nvRUO9tvDwBNIu3BigweU7zVTDcU5GdAofbo1dWLtGYqic8fTFBZA
	 zufLZIm0mbAmfU04bxSuq9McdlKEyuiS6SeJlTidX99pWUzO/25m1NvmJafPLlxIF0LNT
	 GeuZx/jXem0oihfpB0mBW0ngEnhj7FNGaklzNaDvbT4xAhRKz2Ebcrt9iXoW/5QHslQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798312002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
	b=jQtZLv+TNt4Z9vLPl/Yd64tb3iBsZ7iCb/7iaokVQ+sIr/G/YdhbU9cL2dqBvpFfIuLe
	 4ZSpbK4AvbJj236kT0gqV+umKYQil60JTFH5tC9ZjB+58y97vbdyuFDmZ2po2CIDcVQ0t
	 iFZ3tLiCqc8ee6ZZ4WS81+wS1RcMPT5FMi5IDXy2ZqA878duTr+U7IXdOa1r0r3zkdQDM
	 XlmfABcJDhL04pVlpsBSjXHmWs1L9P7F7hzPDs6ly/gw1tiY7P9Uonpoz4USunqLs7MrT
	 W5Mykp7hN0f54FZ+opNJpyjUYiAfOhIqvbxo4dsE9+yFoPgw3nM2hdNSdi7AtD8T8IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP1ItAFC;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A8E606A321
	for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 19:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A8E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FP1ItAFC
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38d03109f4cso3277944eec.0
        for <linux-media@vger.kernel.org>; Sat, 26 Dec 2026 11:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312002; x=1798916802; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
        b=FP1ItAFCuGLIKbeLmScIsW6X0F8gcuzAI4rtE0O+U8mkZ1OTVASlZ+xVu5QS3cAGK6
         46qWzmfaTlQWjqzBlRNjvchbxJvFv16wVic2UtvT4t8CxAZbXJLtuw/FPDi3P3/e9jEi
         bZuZPJz/+KyEJ8ROVDp8fADFYBU2ktON/j/aod++vv7WaBBbwxRctIk6yvE3qqRMKpYk
         17pSVBRbvJUf8noxzQ0+shXrq/fASLBoQVkNMzbIKCC4gJVfmUMMlRE/fiwfVBbzaJYA
         lYpikNDj28QlZIvsYrvjKXAaVX02tQG0EOxIXjCkUDwBVaKPKyeo8dcJEVluUdCfePSx
         XH+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312002; x=1798916802;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DkcX9gua2bhLQQccW0hgpPBykmlyy5me1laR0z3kPYg=;
        b=YqD+2gLy+tY19e1Zr66XkbNvdPB+vIQkzdjmeblAl0d0JaAVlz0aY/dVfZcm/RPj3g
         q8FMC+fr4C5zKZfZaR9zqVKbjzQH6uVqyZIvcj1MZ7HPCnkkUMRJd0ir7jcUmlxknW8L
         qnzXAJLUd2sIOicX1YbJQ6E7rCVq8/8hL/QBg+1iZzmnHejCRHvTSj5PK4ZqhsXBelWV
         Y1GDvU7S/tQ6v7z1aTG36DqigBbR6Xc+jcavb4Rezygj0YefwycT+PAFB9/+4Js+3JuH
         MDPBnyin0a0DWT9AHk0SHiYRGANw9+FazQ2KcuB0tlmJXNtljJwcjHKoc55+oiYAQCEY
         kkUQ==
X-Forwarded-Encrypted: i=1; AL+hErER0109ykS1QhCOd2UPD/FabavVdC2jzKnMuxB5eHZAveea4q1GApWGOxeixt4HxblQhyaBQw9TtS60sQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGuXslIIo3DLgcBhNEuXhN38lSLEUc2zJbgj1xiJxDCbtoQd6+l
	JNMFVlVc5X+G/woIVZmmrRdSUKNK70XYHW0Z8V+wYc0vJv+jy6C+OMbV
X-Gm-Gg: AZFdTZdqUtX3S3GRMn1+XuhpR2hw0SqNFDztnZK2lTeh9/FBrqkA1Ca9mWPpjNOaBLe
	xyFTlewSA6VsvHXwgQFuoUXBCsfNlkHqakN7vbrEWMMpueGo+z4oKms23bJPsIuT4oFDtBx3nBO
	6C/RRJMtSe8AI6AS88uk6qqKUBcNTe6YBumIEVIo4MmUOy6Db1HCEzSzWRI4n5+knms2h4Lf6ay
	Hzvj7JfQlWj3DFi8QLoDoRFACzZ/i0giYnyHItm8Ntp2qwrr+IxfRsAXyxpBBF1yuPoAlr16WVV
	EmHQ57SLkL2P6DKWOutdf/hxqJZUNHncsnuuf2rLcCMbC91xzZ+3PzW/FkZWSMxcOxV6AUqkga/
	uP/3lWiiLxtqw+rTXeTjKn219K2OAB6OB2phLtFzrv8dPYYB4Mz+c5SS3qjnwruBVQhtuWvWbxG
	pDHHOh2g7du4DKOMyjsV39NGKsoO6ZqJn85crjW8CvhsXGatUeW3+ISbrKjduEWhVOAZAO68RZu
	aQv6lpWIayB2DVaBMCUa8VHSY8ULy7aBXTzAHXcqRF1VK+gBw+ZJypXkh3azl49uV3+R53Ninus
	iMoqa0DzEttjILwZ40B6lMfX1Md3LlIsi9nwRe0NXXnOYtXAdxfWSKAT/hOWi5PpfFQp
X-Received: by 2002:a05:7300:dc05:b0:38a:37a4:c403 with SMTP id 5a478bee46e88-38b18206227mr22585165eec.8.1798312001615;
        Sat, 26 Dec 2026 11:06:41 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm19967224eec.9.2026.12.26.11.06.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:06:41 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 04:05:38 +0900
Subject: [PATCH v2 3/7] drm/imagination: Stop locking reservations around
 map and unmap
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
Message-Id: <20261227-pvr-vm-bind-v3-prep-v2-3-fb534da51a76@gmail.com>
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

The GPUVA lists are now protected by gpuva.lock instead of the
reservations, so map and unmap no longer need to lock the reservations.
Nothing else on that path relies on them.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
Reviewed-by: Luigi Santivetti <luigi.santivetti@imgtec.com>
Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez
---
 drivers/gpu/drm/imagination/pvr_vm.c | 46 ------------------------------------
 1 file changed, 46 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_vm.c b/drivers/gpu/drm/imagination/pvr_vm.c
index 276f39e2681a..9cac9a99a895 100644
--- a/drivers/gpu/drm/imagination/pvr_vm.c
+++ b/drivers/gpu/drm/imagination/pvr_vm.c
@@ -10,7 +10,6 @@
 #include "pvr_mmu.h"
 #include "pvr_rogue_fwif.h"
 
-#include <drm/drm_exec.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_gpuvm.h>
 #include <drm/drm_print.h>
@@ -692,16 +691,6 @@ void pvr_destroy_vm_contexts_for_file(struct pvr_file *pvr_file)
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
@@ -729,15 +718,6 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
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
@@ -749,17 +729,8 @@ pvr_vm_map(struct pvr_vm_context *vm_ctx, struct pvr_gem_object *pvr_obj,
 	pvr_gem_object_get(pvr_obj);
 
 	mutex_lock(&vm_ctx->lock);
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
 	pvr_vm_bind_op_sync(&bind_op);
-
-err_cleanup:
 	mutex_unlock(&vm_ctx->lock);
 	pvr_vm_bind_op_fini(&bind_op);
 
@@ -792,15 +763,6 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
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
@@ -809,17 +771,9 @@ pvr_vm_unmap_obj_locked(struct pvr_vm_context *vm_ctx,
 
 	pvr_gem_object_get(pvr_obj);
 
-	err = drm_gpuvm_exec_lock(&vm_exec);
-	if (err)
-		goto err_cleanup;
-
 	err = pvr_vm_bind_op_exec(&bind_op);
-
-	drm_gpuvm_exec_unlock(&vm_exec);
-
 	pvr_vm_bind_op_sync(&bind_op);
 
-err_cleanup:
 	pvr_vm_bind_op_fini(&bind_op);
 
 	return err;

-- 
2.43.0

