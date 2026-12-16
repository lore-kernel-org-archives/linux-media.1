Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452248;
	b=KBtVMj3MHyI2vAplbGvvuG4O6ZTbmO64pmtJ7YG0vk5L7TXBc61vn6+oK7IBpj6vCGyu
	 zOrtZnmmJlCDMu2NuWglhitZPsmW2FhnXG2O0TrHikCENB8BMnn0V96JfPuCnEycnbI25
	 3TXGpcz1nXKGxxVtRthzj9a7mXmThVgJHHErnGwfDAQuKDXl7dPjKWr04QGESZJnC8XIO
	 KaIKdKWcmQnwm+QTDf4sCqytZN5bVe6oBk4uffRr8eDrH3HWJmHCCrs4NL1ZKkG85Rbgg
	 tmYgdypQL2Uf8ZFj1Lp2CXQryynWV3ZVgwCwDgSLK+eERkjcoTrDnJ8d62As7Q6St+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452248;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bvvr6yVUL6GsShGYuityCFxZeM+/l6ljs/8QbpA9W40=;
	b=bNBWLvYMvmg+qyLu9ZtCi2w7cq0GBGdG+zZXkoI8eSO5COU0f2Pf7rWXmZwqLrp+UIef
	 xZ9C3HPth2uRVqdOhkJ06yApbBPENVQNkWU1lrrYGZplcR0K7kSgpI3A1TkoEJ3Y//+ih
	 vpdzpnLhvIPUJm47fDTAOOJSG1xwAR+lusaPRXka4/nOQS5lBgFZUwF4RvhRSIRIaf4Ly
	 QRffT1pDnwdVzmN+QXQpq5D8vDho+G2laoIj43BD2MxeyDtBZh2iEiL827p591Se+jW1J
	 +zE9uD6gbq9rD9J53xfFy+MZTG0Vy7JhNUiU7x3lie0aHzxGpv2uRI33pd+rlpPFd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRhZ1ddm;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A219460A2626
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 20:17:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A219460A2626
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JRhZ1ddm
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b7a47e4595so5708867b3.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 12:17:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452237; x=1798057037; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvvr6yVUL6GsShGYuityCFxZeM+/l6ljs/8QbpA9W40=;
        b=JRhZ1ddmm/5HMESwYT7PrzmLrNZKhX/frrRrWsnDtU+uKTCCquOzNqAkV1J12QtS+A
         FcF7r9tFye3RNnsEwr1znZYwo/a6SbUdWp+S9nsqaUnrYmDKJoStXG3DLHbxlLkQV5tT
         SDJi1AsXiI538Fk0unum4ycro7GltD33C4I+NYmtwTSDzDvpRXcaOFjhjCj/L6z2JHNv
         HWa62pIQIpEISjZ9NNoxdvNHAm0CtlxgYGuGZJzQ4Q2yXbCEUaKi73MYtvpz29KV0hPT
         eAie6laouQstRkiEq30Aw+YBqUXi/QGZ8+4nndfdmI1/p6JetxueJ4ov3DQBL7k6t2cy
         16UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452237; x=1798057037;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bvvr6yVUL6GsShGYuityCFxZeM+/l6ljs/8QbpA9W40=;
        b=sS8NYpV9RfHmN29ejPxqQen+0ye7c0XfHBBiFOz8endHdBCC6+trdbNjtmyWYkZRVb
         D6jKfBrKmNL5mFrNLksKe6p1XlEjmfotkQkL8xPdh9G+eKedhu+CJyHK3fGkV780zQdf
         nyXpdXR8Ya3HFc9MB6Vz1k4TAyYJ5yIcrbyc/DwA0QYTbirz8YS4UHVcvTBiU9YcHf04
         A8R+Rruq/0vUJk6AHxGpuMevVQPpsjCYYtHZhjEeXxtUTi61DqolvJHuUlIUcqzk4uYr
         2RmB25geYBU9VsDReyFhM67htk1aUzYJCiJs7qKVdbYAwpuHOUDStLvs4l4qfy9Vjpd7
         j7HA==
X-Forwarded-Encrypted: i=1; AL+hErHYl5ZMgLbdRb7XlYpZuunpAjX8fARv95QrRWXbQFDuSsE9ahw3HxJSyZ6Xny5Js7tsOqbJgIQ0frO/pg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHgxAozhj2uzIXsbCsDTuS3C5MMF2R9rN/GKJ8vkgUnhJ5sGJHc
	8+ZN57glWaJdwm6MvVlNuNVODGCYB3HwYpoTnqZAh2iPDr1GifeeC17AsDUXYGrnMlSHNQ==
X-Gm-Gg: AZFdTZfojQJV92Sr0lJ36WnDLP8gvt15cDL+1zy6EOCmjnTbJ0Py9zWQvkQ6xsxyAqi
	NO7J/GsMmQbAzo2f+jg+lPhrn/IaRKZt747aOCTQ+WGk9IlG3erBZ+MaCiZfORUQG3fyBc5G/H6
	XmnK5Tv1sPStb5TG/yW+zV8qEVK/IyCz/DiAFE6dYrprqezX3LuG/+R8fuhxMLpem5EsZopyJoy
	7432FcuFWjJy6Jdqob72KCY+Wefyo2ZZHmlw5PEF79aQq5mACzmLdzX2BLbqhPPoNMPB38R1NbY
	0jl3AD/VwbN7azjdiLjrUCi7N+fycD/Ko7HaOW2MoJXPkKYX1VKPlMTOt3uvqqIrN+NwseP0XzZ
	zxmjfNRHITNVZkm+vj5BTY7dfTLjFYZMEOjniXupsVyeev5QY5BFlbUZuEk5HU1MSldgV1IcwlY
	q99GRMNYw58VP0J0E1ly6Gr1XCVaPynvWuYXyu3QQLCDbdJWorr0kyaZbkPQzhfZjGXUJ4WIolf
	67KB66bsuwZIGK5ZZO588d/AHNGbDE5B+H+NIaCML3hducx27e74WAeOU/TLwuyaelrQOf4Zfbf
	+ENW2lkGCwADdtHHpNa2Ifk4GSj93Q9IwlVaR7qOiHsdyZiVhrG2CM3yGK1l5CGV6GINgiVox3V
	wqvnjOayxUP7Q6FVwsEz6Ci/awHFCxn4vbhOTQhPIqnBIBxzrNhhyx3wK6LgiPoTwiBOclHwBB9
	LNzX/XReUO
X-Received: by 2002:a05:690c:480b:b0:8b3:50a5:b787 with SMTP id 00721157ae682-8b7ceae1637mr4891937b3.33.1797452236618;
        Wed, 16 Dec 2026 12:17:16 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8481742sm29523217b3.34.2026.12.16.12.17.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:15 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:15 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:10 -0500
Subject: [PATCH v7 3/8] drm/amdgpu: fix reading devcoredump IBs from VRAM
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-3-e74b556769ce@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4089; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=cJ3O4nQ9iaecTIloOxpO4lfQZoYhOJQ3YDPFn60zgwY=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh6ZteftBTPtbelnhMy8e+1v3TqpPT1349OajXHz5
 zze6XV9csdEFgYxLgZLMUWWuPWKLLPadiz1OS39C2YOKxPIEGmRBgYgYGHgy03MKzXSMdIz1TbU
 MwQydIwYuDgFYKrfJDD8My5SjHYJu+PHeOBL1IowDpYpmxa9F/JMWGT876GxW9LsS4wMq7NE1zS
 HzXuo97v17kndH3X+UjdWp805evLJTMVkpylnuQE=
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

Reading the IBs in VRAM for the devcoredump has three problems:

- VRAM is read through the device of the hung job, but KFD maps BOs in
  the VRAM of other devices in the XGMI hive into the VM directly, so
  their contents are read from the wrong device.
- amdgpu_device_mm_access() is called once per contiguous block, and
  keeps interrupts disabled for as long as it takes to read up to
  megabytes of IB.
- On a big endian host the CP and SDMA swap the dwords of an IB as they
  fetch it, so the IB is stored in host byte order, but MM_DATA returns
  each dword as the GPU sees it, which readl() swaps again. The dumped
  IB is byte swapped.

Read VRAM through the device the BO belongs to, using the CPU visible
aperture where it can and MM_INDEX/MM_DATA for the rest, as
amdgpu_device_vram_access() does, and swap what MM_DATA returns back to
host byte order. Read it 4 KiB at a time, within drm_dev_enter(), since
the aperture path doesn't check for unplug.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 51 +++++++++++++++++++++---
 1 file changed, 46 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 0576e280bace..539607a51ad6 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -24,6 +24,7 @@
 
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
 #include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
@@ -217,6 +218,26 @@ amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
 	return mapping ? mapping->bo_va->base.bo : NULL;
 }
 
+/*
+ * Read VRAM into dwords in host byte order. On big endian hosts the CP and
+ * SDMA swap the dwords of an IB as they fetch it, so an IB is stored in host
+ * byte order, which the CPU visible aperture gives as is. MM_DATA reads a
+ * dword as the GPU sees it, and readl() swaps that again, so swap it back.
+ */
+static void amdgpu_devcoredump_read_vram(struct amdgpu_device *adev,
+					 loff_t pos, u32 *buf, size_t size)
+{
+	size_t count = amdgpu_device_aper_access(adev, pos, buf, size, false);
+
+	if (count == size)
+		return;
+
+	amdgpu_device_mm_access(adev, pos + count, buf + count / 4,
+				size - count, false);
+	for (size_t i = count / 4; i < size / 4; i++)
+		le32_to_cpus(&buf[i]);
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -310,18 +331,38 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 
 		switch (abo->tbo.resource->mem_type) {
 		case TTM_PL_VRAM: {
+			/*
+			 * The BO can be in the VRAM of another device in the
+			 * XGMI hive, which KFD maps into this VM directly.
+			 */
+			struct amdgpu_device *bo_adev =
+				amdgpu_ttm_adev(abo->tbo.bdev);
 			struct amdgpu_res_cursor cursor;
+			int idx;
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+				break;
 
 			off = 0;
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
 			while (cursor.remaining) {
-				amdgpu_device_mm_access(adev, cursor.start,
-							&ib_content[off], cursor.size,
-							false);
-				off += cursor.size / 4;
-				amdgpu_res_next(&cursor, cursor.size);
+				/*
+				 * The MM_INDEX/MM_DATA fallback for CPU invisible
+				 * VRAM keeps interrupts disabled for the whole
+				 * call, so read 4 KiB at a time.
+				 */
+				u64 len = min_t(u64, cursor.size, SZ_4K);
+
+				amdgpu_devcoredump_read_vram(bo_adev, cursor.start,
+							     &ib_content[off], len);
+				off += len / 4;
+				amdgpu_res_next(&cursor, len);
+				cond_resched();
 			}
+
+			drm_dev_exit(idx);
 			emit_content = true;
 			break;
 		}

-- 
2.56.1

