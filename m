Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452249;
	b=wVrmdQtTWi9HNCfItgYRMH2I+8XClLsytt+Nj09HVDDcrePCtxMVQ8XwRNgH1Whf+xQT
	 a5KLrg02ea6uigCFO6ffsGYL4DnSAVOpOuGg53mlXQQ5EIaYynZ+/ti1lbEvBSzzTNERb
	 Y+XHB720BFxdUiftS4Z4WCMi1W3oObLgjWPqiFSLYpytjb/mrvQecSBjIC3iAzD0/H/pf
	 /rRpl/aJ0eqoVHcJX+apYGPWDtjgEu7cPTvkicgdSnPOle/P3TyxKrwJs7rVd0st0Coti
	 /0rGZOjhjn9xImnuVeNF4OZpvnXC647IXj3PhdGWlyHwid+UQxSRAIgNBMx2vo3LL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=sghDm/3GwmYbwnsmrI0VCxTGfvofbCvjdzicoLSw6Cg=;
	b=DhwFRT87EGCapSuVYtiC++ubPGC7h9L/kyFszqyDbSFd1aQJhUm7E65Ky7dNMlPfVOLC
	 Ho/v6EKp9Jx0GA1Ng3f7kedR4kI3rmV3dHdrl4aml4+i/8pO0CHoczV0cF6/cJrs3F2ek
	 DPAAS2b/Lf00tzEpv/jdt1XGl9YfHJUC+Yqokv8VE0HCFvOXXqla4TNWwWKzv9aH8nL65
	 kanj7RKT5sUKrnTOIZUjgew5aIVg91tCHTc6w0XRambnPhBMdFJTxvQFOv8/yU/AHlM02
	 wjcOueBOvx1N8Iln1LuLrhM/MC5tdXNLeGvHuSFizxac9xCcgklQIrMZON196umw05g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ+m7pZ4;
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A36060A260B
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 20:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A36060A260B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xZ+m7pZ4
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4c2da74c0so23643577b3.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 12:17:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452239; x=1798057039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sghDm/3GwmYbwnsmrI0VCxTGfvofbCvjdzicoLSw6Cg=;
        b=xZ+m7pZ4VAcgpjzb70gYkq2GoCZLanrHg58DLGzQPOMfTAZviEn1AsoDxvaDwRnamz
         enqoIYW8fEl5kuPw22NzKQWBtzFs6Bg2ChahM3ViPiI1X8e8GpHB2hKiGTrXmWqWh6b/
         UZbq3B/tfVwlezMFS+ea8FOYiUbamTx7pjoZW3vTT3zJUa3KYnLRGIIFEqS1yUwRjEqS
         28g9+Kz0hvnov5SDiZ0xCi4JPQwcm9Z7T395yztBHUel2ZyelHCTdIrJJu4nM+fzgpkN
         PDOaNlxc8ztuwxPfoaHa6WwgMUImgYiJ8HE1mobbFP3ler/BmAt0M4BTXmbV4F2hrFpF
         8wuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452239; x=1798057039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sghDm/3GwmYbwnsmrI0VCxTGfvofbCvjdzicoLSw6Cg=;
        b=bVFfcquTGDD9UjXf0OwU/sU7ifflEGSLHitBxDwcCYVezXLyolJTRqBoyM2t8d+gY1
         wIa2MToSP3aUTu6LVeC213jDLaPcSofca9EpV5pPGymI4dzDm/nmvsZQrTut8auIUPc3
         nYzJVIMHYQbtS/Av4DKc+didW2Z1CpZs9itWNJjEFM8M6k09xzlNUQWNFaUEON8bIzyM
         GTGAFoCiPSwMVj11qdXidxijIu6DbPyViVw4ozFFUHNn4UN2/sWQFx3woZi0rhA4I3d7
         hX2qS9xS3Rwl7dMuDDa2Fll9x5pTW05bCmMcnVL0HRSk6Kz5JnI7Q1XPzz2EVbw+4ME0
         HN8w==
X-Forwarded-Encrypted: i=1; AL+hErFSBmwr4xpndsO7fJ5X52O3aeUxzmBLPja/MWSJXvY9i1vvkKC6CwQMC7ZUQ0bOEjq2jvZC2KOuFpBruA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVuI7CN+GWbOg642YCDydXAggn8bQzkkh1HXaZIpo5JtTCjeHZ
	zxNp/hZ2APhpUjYHpbHh99w5Ebk21Fhy8nYvSrDlmvxVA2Gdu9sU6FDq
X-Gm-Gg: AZFdTZdmZieaQyvvxWRVDxzSnCGu5my2QybBVsRcNfItlPQvYWEnMP0sS27EEqrVVeD
	MLrPSEtP8ZKriEckM2+y+g28KLppRbsS/1npw9gbHFdoI6GjXSdPnV86io589orZgcoBbEcfH5T
	4psuJSPGpSEpWD5yt9wWKf5dlz90tWohK8R5Ik3JwAZJM5vEBFBsW0pmJs/j/FkvaNqZWVaEVzR
	baq9xj0XhEz+sqUHsGtHzgxEefiNzbp7MVENUwhhxBtg6+TKDZdsDUNSg0fjX06Mh0X+Ywtmutd
	6prmma15h5rXXDFKJ4Mdii9BGrvUL6S8JlAqOj8k515Qn18s1/LtfHJvVTiOvExH8rowmgP5aYu
	ZsbryRrVyEp6odUEVXoc2+QJleUuCfDSbIFazFXuPdCOc+OGEVvbuv7kzMusi/iwXAxMhtFS1yV
	41XGXLwjRzkTBzeVl6vbsKutldQrL6kMqeTYqB17CUusWNIxVz/OhW9lD8mgYsrJJ2N/zI8YaNO
	AtXdb7x/SjX+lKNPsgs88TED6ctUg8FnLg9a4QMmhGD3EUINswrsueyFyP/OjjrnWB9rXBOYvAG
	FWTuFIfOgg2g8REBdW4h8q6j3y+P+/UFOPgfl5hAUdi97lOAJ/7UqksloVy3fH7qPsSdzsctfD4
	e6FnpuqqpZLr2qiW1nFtaHHtL8o2wjdXE8bgJ/9RHvT5+Lm6OFoHghPxoZVLhvGxw8vcKLq2rzT
	jqm1QT/ZHt
X-Received: by 2002:a05:690c:6812:b0:8b7:b238:8e9d with SMTP id 00721157ae682-8b7bf28cb81mr12101367b3.34.1797452238946;
        Wed, 16 Dec 2026 12:17:18 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8482551sm29329387b3.38.2026.12.16.12.17.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:18 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:16 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:11 -0500
Subject: [PATCH v7 4/8] drm/amdgpu: don't read VRAM of a powered down
 device for the devcoredump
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-4-e74b556769ce@gmail.com>
References: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
In-Reply-To: <20261216-amdgpu-devcoredump-fixes-v7-0-e74b556769ce@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>, 
 Le Ma <le.ma@amd.com>, Lijo Lazar <lijo.lazar@amd.com>, 
 Jesse Zhang <Jesse.Zhang@amd.com>, Jack Xiao <Jack.Xiao@amd.com>, 
 Hawking Zhang <Hawking.Zhang@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>
Cc: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org, Matt Turner <mattst88@gmail.com>, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6806; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=0rx83bHsZx2INtkennM2hE4YEN+iYrrpeZ/L3m4S4TU=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh5ZeteMOV+++uuFRK39ATdKnM5M6fup++JQ30vdP
 xvLD2QZdUxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MApvqLH8Nfic3F27fymSS9/GIq4Vsi4n698VTgtpy3zCvWRIcaqIvZMjLc++fSuUN
 Dq+f49ZKaDyxPl+Q++SBqV70k59jGB3uTf03mBAA=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Nothing holds a runtime PM reference while the devcoredump worker reads
VRAM, so the device can be runtime suspended under the worker, which
runs after the hung job's fence has signaled. Nothing keeps system
suspend from powering it down under the worker either. A failed resume
also leaves no_hw_access set without unplugging the device; the MM_DATA
path checks it, the aperture path doesn't.

Don't read VRAM once no_hw_access is set. Read only if the device is
runtime active, holding a reference meanwhile; pm_runtime_get_if_active()
always fails without CONFIG_PM, where nothing can suspend the device.

System suspend disables runtime PM only after amdgpu_device_suspend()
has suspended the IPs, so the reference doesn't cover it. The worker
holds a new lock while it reads the VRAM of a device and checks
in_suspend under it, and amdgpu_device_suspend() takes and drops that
lock after setting in_suspend, so no read is in flight once the IPs are
suspended, and none starts until the device has resumed.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu.h              |  2 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 60 +++++++++++++++++++++++-
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h |  1 +
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c       |  1 +
 4 files changed, 62 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu.h b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
index 9d7fa1aa63a0..7ec1addffede 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu.h
@@ -939,6 +939,8 @@ struct amdgpu_device {
 #ifdef CONFIG_DEV_COREDUMP
 	struct amdgpu_coredump_info	*coredump;
 	struct work_struct		coredump_work;
+	/* Held by the coredump worker while it reads this device's VRAM. */
+	struct mutex			coredump_vram_lock;
 #endif
 
 	struct mutex			benchmark_mutex;
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 539607a51ad6..5dbc20985a00 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -23,6 +23,7 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/pm_runtime.h>
 #include <linux/utsname.h>
 #include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
@@ -41,6 +42,9 @@ void amdgpu_coredump_init(struct amdgpu_device *adev)
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
 {
 }
+void amdgpu_coredump_suspend(struct amdgpu_device *adev)
+{
+}
 #else
 
 #define AMDGPU_CORE_DUMP_SIZE_MAX (256 * 1024 * 1024)
@@ -338,12 +342,40 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			struct amdgpu_device *bo_adev =
 				amdgpu_ttm_adev(abo->tbo.bdev);
 			struct amdgpu_res_cursor cursor;
-			int idx;
+			bool aborted = false;
+			int idx, pm;
 
 			/* The aperture path doesn't check for unplug itself. */
 			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
 				break;
 
+			/*
+			 * A failed resume sets no_hw_access without
+			 * unplugging the device.
+			 */
+			if (bo_adev->no_hw_access) {
+				drm_dev_exit(idx);
+				break;
+			}
+
+			/*
+			 * Without CONFIG_PM this always returns -EINVAL. With
+			 * it, -EINVAL means system suspend has disabled runtime
+			 * PM.
+			 */
+			pm = pm_runtime_get_if_active(bo_adev->dev);
+			if (!pm || (pm < 0 && IS_ENABLED(CONFIG_PM))) {
+				drm_dev_exit(idx);
+				break;
+			}
+
+			/*
+			 * The PM reference doesn't cover system suspend, which
+			 * disables runtime PM only after the IPs are suspended.
+			 * amdgpu_coredump_suspend() waits for the reads
+			 * instead.
+			 */
+			mutex_lock(&bo_adev->coredump_vram_lock);
 			off = 0;
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
@@ -355,15 +387,23 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				 */
 				u64 len = min_t(u64, cursor.size, SZ_4K);
 
+				if (READ_ONCE(bo_adev->in_suspend)) {
+					aborted = true;
+					break;
+				}
+
 				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
 							     &ib_content[off], len);
 				off += len / 4;
 				amdgpu_res_next(&cursor, len);
 				cond_resched();
 			}
+			mutex_unlock(&bo_adev->coredump_vram_lock);
 
+			if (pm > 0)
+				pm_runtime_put_autosuspend(bo_adev->dev);
 			drm_dev_exit(idx);
-			emit_content = true;
+			emit_content = !aborted;
 			break;
 		}
 		case TTM_PL_SYSTEM:
@@ -729,6 +769,7 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 void amdgpu_coredump_init(struct amdgpu_device *adev)
 {
 	INIT_WORK(&adev->coredump_work, amdgpu_devcoredump_deferred_work);
+	mutex_init(&adev->coredump_vram_lock);
 }
 
 void amdgpu_coredump_fini(struct amdgpu_device *adev)
@@ -736,4 +777,19 @@ void amdgpu_coredump_fini(struct amdgpu_device *adev)
 	/* Finish deferred coredump formatting before HW/IP teardown. */
 	flush_work(&adev->coredump_work);
 }
+
+/**
+ * amdgpu_coredump_suspend - wait for the coredump worker to stop reading VRAM
+ * @adev: amdgpu device pointer
+ *
+ * Called by amdgpu_device_suspend() once adev->in_suspend is set. The worker
+ * checks that flag with adev->coredump_vram_lock held before each read of the
+ * VRAM of @adev, so once the lock has been taken here, it doesn't read the
+ * VRAM again until the device has resumed.
+ */
+void amdgpu_coredump_suspend(struct amdgpu_device *adev)
+{
+	mutex_lock(&adev->coredump_vram_lock);
+	mutex_unlock(&adev->coredump_vram_lock);
+}
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
index cb874d8c3394..7e941423a456 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.h
@@ -72,4 +72,5 @@ void amdgpu_coredump(struct amdgpu_device *adev, bool skip_vram_check,
 		     bool vram_lost, struct amdgpu_job *job);
 void amdgpu_coredump_init(struct amdgpu_device *adev);
 void amdgpu_coredump_fini(struct amdgpu_device *adev);
+void amdgpu_coredump_suspend(struct amdgpu_device *adev);
 #endif
diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index ba41776184dd..1a004d50cede 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -4671,6 +4671,7 @@ int amdgpu_device_suspend(struct drm_device *dev, bool notify_clients)
 	amdgpu_vm_flush_entities(adev);
 
 	adev->in_suspend = true;
+	amdgpu_coredump_suspend(adev);
 
 	if (amdgpu_sriov_vf(adev)) {
 		if (!adev->in_runpm)

-- 
2.56.1

