Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797358165;
	b=BmzKFgCt5ZoKaUPq73squ09kOqvVmcD4M5ZIHsP7mu/x4/GeXwE3k3VXGhxlZyP9sjrX
	 uaGagh8eOJ4+QfwPtX+omu9a/fwejnNMjCcJBXCOAX1u1/9EKsVPeeOE7TrgjBxVcxq1O
	 FXRvSjuoYJasfp/KhmAzdkS/DprSLiXZ0xcdxseZhBBir/jw22tHGWRkynDp1uWnW84wa
	 c3P4cTnNFBAS17uKz4yjbEkUARdeGb3vmEPGEogliLELcTmvxGI6b+XMQ6HdVTtfV7yYy
	 kAdpyQjOq9PA5KRUsx8eB7A/DDIuIxihQzfcdh/oXAWT/+EX8VnKxwq+WQ284INhAjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797358165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=XjeOVRHp5mNtv/0FpOv489KSlzoke1tCzYs/DYeLIhI=;
	b=k3VHpUajSBByD2MGNgNYCx8pZBHY0jczy15h+YunhkXmyo0jzEMSOvTSmnwU+DtOpWWl
	 vLbcoY56iA2BOibuwOK59oiW4UYRQIvxAfGNpdp+CGru7OshO8KAboj5ooRYRKWqLUFJy
	 f75xlc6wbVCa3+mMWSzqov7iw3L6Wzc+NhCNZgtOffezQ6xFJ7h4MF/uYqVAn3TnCYYwq
	 LOqTVv70O8Q/IT7Rs6fJtie+858Sy+ucHjT3JNZKCPJVH5WfRGoh7oOyuPduVM+ZyyRfJ
	 vrkbz88XieuUtkr4w3V4tZDbl26KRdmNRbkqylI9gZSv/AHrNuEdqGjPNsO8zITmveQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Y9U/nOIQ";
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54696606A327
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 18:09:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54696606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y9U/nOIQ
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b503e2a87bso13199587b3.3
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:09:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797358163; x=1797962963; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XjeOVRHp5mNtv/0FpOv489KSlzoke1tCzYs/DYeLIhI=;
        b=Y9U/nOIQBT/g81cfZyIaUJgSns89o3DyqhDRqA25HU+sxivrCE+QgTClqSOfSN73Ce
         u6GcTSNMZtg3U3Cz6QUT10pn0lGKv3eW40eqMAVW/HER9ITMY4La/CwrXlegWt6uAQrL
         czVmNwOh/tb0DqKFPZgsOgGGG7mVm7ctOyulCTHrhWW2s09xKp4+OvkFaQe/alN1/z6d
         ZaHvL/Of3R3H41eYYjRBx7rhon51cum6fwTpkcy7z8UwD1ancYN1h4YZ83u/cYjo34Dr
         erCjbLPnHqHXG9WJ5wMdNFZsmAHnQF+GTjTtKf2nNFfOXBnqnKCdZ7sEjK+DegYmlBjH
         BJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797358163; x=1797962963;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XjeOVRHp5mNtv/0FpOv489KSlzoke1tCzYs/DYeLIhI=;
        b=RW8gVSJzD6ZSnmvS4IpGMUOpaS92xUG9rj97ayTOxWdia/4PAJjkVpjPf+Zy7pZJ6C
         Rx7Id2XmExXYAHRRoKLG+S7BCTYlbipoHuCmkvkU/IeXGLbmblENRaXXJ1lLiU9P2j36
         5MvXf44kXTwMtlyGOwzJjE+YOBuVrW0KLmM86Ycy9kYEG1k2q+OVWpi/u7sL4UdwGJhs
         I4xKVa3/rHs4DcKg4X9dP0f2vEB/d1d1x60dzUznjgbqifPIjhlESPd/miV+3rhGlCEv
         h1yDOjPXiMnWCYmiLD1WBNQX2kloBOGPthGx632HjqptsoPlK2CdTge2inkPKk2gqlp/
         yR8Q==
X-Forwarded-Encrypted: i=1; AL+hErFZqDURF2M2wVhGWTu6IhueiBXeY21Ji4jAPanAWwhB0thoNuI6wNq35HfG1VNtfe0fqlVejRDW/Zb7Lg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGORpNgXeS5vUp0l5B5smZNrDCmbOxSvCrUURWeMtZBH1s0LWEd
	Q5en4p6F9M5+lu8r86/bpYhuCGfiWRmDohmn3rTPj8ImUUBnenT+ezmd
X-Gm-Gg: AZFdTZfV0SmD+LIBHwHuqtuWl93HbGI/8RH0fyHTGCJ0ZBjGhYRWRwXHGb1tOGkd/YL
	ttp+6HAHtYTN1k/UdIBxEP2afJXjW2//qNvZWFs3RSTsAXLyP/8VBFUWh4KaPG6RDEt2XkcfF0d
	iVOr3k5quQvU9jB8+hHfyzz1w0p1IaYHcn33FR8Rj3rusUrefUsLu00Zewjk9JOBciYJuhmsmul
	I8ZktbvhoHCNMcvUfwNrBK5Sy64iRs61VIdBkTkENcUX7LR7ZwRIRZMH5ZLyjg0j5ihIqWd5Nvz
	wZxAuGB7Ns0frtICNh9ilQaBPyRH7yXq277ZQ/dLN94UT7/DH0L+UF1CHQBe7ByzOab3HMZ5ZWw
	5xdY99ngOSGhajyW5oFuazl9pp4M1taVMmHDylNnkNv9rxc5Pd/Vo9JZgGWsaiSj+jD7nmYCLiI
	kBPYBaZ64kobgAzqNPdVZfvDEsMTD0UjY0993Zf/aObWJYm5jojAo8wgU4bK1scA1mmJUP5lhyo
	n86uOzOVRoA8SB8mwyVm5SyoOvKq6CpMOdJvSooAmqWD0C1x1fz/CS5jYXxQbqxr6oHNF/Jv1Np
	XRKJUvh1SXxJCCwjsflmYL7FaP4hZfX/FHtNwGB8dXAc7j9pYmFblMaC9CPNJZ9cP8Yd0YA0E7R
	Fv210FK1TTml1IiDTVU8XINXjkH+hxFCraoENmfNJzihH0xOVE4+dTeD2QBpE8m0=
X-Received: by 2002:a05:690c:3344:b0:8b5:6595:7977 with SMTP id 00721157ae682-8b7a5c7956emr16576037b3.62.1797358163235;
        Tue, 15 Dec 2026 10:09:23 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355f7fsm12607187b3.3.2026.12.15.10.09.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:09:22 -0800 (PST)
From: Matt Turner <mattst88@gmail.com>
Date: Tue, 15 Dec 2026 13:09:20 -0500
Subject: [PATCH v6 1/5] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261215-amdgpu-devcoredump-fixes-v6-1-c26b64697cb3@gmail.com>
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
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 Gregoire Pean <gpean@netflix.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=10067; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=CThxGeSwFqt+V6mdNT3zvo3IyJpHcKLohOb2D7uiGMA=;
 b=kA0DAAoWrOspdAyaTpcByyZiAGshgk+hVXNp2DUnVV3rIwRTSb93Y5cEtCheDRzE8ugxrl3H9
 YjxBAAWCgCZFiEEXq8hBJqGuKVMyxv6rOspdAyaTpcFAmshgk8bFIAAAAAABAAObWFudTIsMi41
 KzEuMTIsMiwyXxSAAAAAAC4AKGlzc3Vlci1mcHJAbm90YXRpb25zLm9wZW5wZ3AuZmlmdGhob3J
 zZW1hbi5uZXQ1RUFGMjEwNDlBODZCOEE1NENDQjFCRkFBQ0VCMjk3NDBDOUE0RTk3AAoJEKzrKX
 QMmk6XvUcA/AmOfeIvmnVFadRqHQo166ste+o7VaSM+YNl8ldRi3T/APkBU4m1IDTzKLvEcwXZF
 YIHe7yw9lCfhkDXSWIexWHmDg==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_devcoredump_print_ibs() has several problems when reading the
contents of the IBs of the hung job:

- PRT mappings have a bo_va with no BO behind it, so an IB address that
  falls into a PRT range dereferences a NULL BO in both the lock loop
  and the copy loop.
- A BO without a resource (e.g. purged) is dereferenced via
  tbo.resource->mem_type.
- The offset into the BO ignores mapping->offset, so for a mapping that
  does not start at the beginning of its BO the wrong data is dumped.
- There is no check that the IB lies within the mapping, so a bogus IB
  address or size from a misbehaving process reads outside the mapping,
  possibly past the end of the BO.
- ttm_bo_kmap() maps the entire BO, which needlessly vmaps large BOs,
  and the mapping is stored in abo->kmap, clobbering any kernel mapping
  the driver already holds there.
- BOs with AMDGPU_GEM_CREATE_NO_CPU_ACCESS that have been moved to GTT
  are skipped, while BOs in CPU invisible VRAM without that flag fail
  in ttm_bo_kmap(), and doorbell and MMIO remap BOs without it are read
  as registers through ttm_bo_kmap().
- VRAM is read through the device of the hung job, but KFD maps BOs in
  the VRAM of other devices in the XGMI hive into the VM directly, so
  their contents are read from the wrong device.
- CPU invisible VRAM is read through amdgpu_device_mm_access() in a
  single call per contiguous block, which keeps interrupts disabled
  for as long as it takes to read up to megabytes of IB.
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.
- On a big endian host the CP and SDMA swap the dwords of an IB as they
  fetch it, so the IB is stored in host byte order, but MM_DATA returns
  each dword as the GPU sees it, which readl() swaps again. IBs read
  from CPU invisible VRAM are dumped byte swapped.
- Nothing holds a runtime PM reference while VRAM is read, so the
  device can be runtime suspended under the worker, which runs after
  the hung job's fence has signaled.

Skip mappings with no BO, BOs with no resource and IBs that are not
dword aligned, honor mapping->offset, and check that the IB lies within
its mapping, which amdgpu_vm_verify_parameters() already keeps within
the BO. Zero ib_content, since amdgpu_device_mm_access() doesn't
report failure.

Read VRAM through the device the BO belongs to, using the CPU visible
aperture where it can and MM_INDEX/MM_DATA for the rest, as
amdgpu_device_vram_access() does, and swap what MM_DATA returns back to
host byte order. Read it 4 KiB at a time, within drm_dev_enter(), since
the aperture path doesn't check for unplug, and only if the device is
runtime active, holding a reference meanwhile. For GTT, and for system
memory whose pages are already allocated, kmap only the pages covering
the IB into a local map object. Skip every other placement: GDS, GWS and
OA have no CPU view (and an unvalidated GDS BO in system memory would
have its pages allocated by ttm_bo_kmap()), and doorbell and MMIO remap
BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 151 +++++++++++++++++++----
 1 file changed, 124 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..3ebda0ccbe98 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -23,8 +23,11 @@
  */
 
 #include <linux/devcoredump.h>
+#include <linux/pm_runtime.h>
 #include <linux/utsname.h>
+#include <drm/drm_drv.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -209,6 +212,33 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	return mapping ? mapping->bo_va->base.bo : NULL;
+}
+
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
@@ -259,10 +289,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			u64 addr = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 
 			mapping = amdgpu_vm_bo_lookup_mapping(vm, addr);
-			if (!mapping)
+			abo = amdgpu_devcoredump_mapping_bo(mapping);
+			if (!abo)
 				continue;
 
-			abo = mapping->bo_va->base.bo;
 			r = drm_exec_lock_obj(&exec, &abo->tbo.base);
 			drm_exec_retry_on_contention(&exec);
 			if (r)
@@ -271,51 +301,118 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 	}
 
 	for (int i = 0; i < coredump->num_ibs; i++) {
+		u64 size = (u64)coredump->ibs[i].ib_size_dw * 4;
 		bool emit_content = false;
 
-		ib_content = kvmalloc_array(coredump->ibs[i].ib_size_dw, 4,
-					    GFP_KERNEL);
+		/* amdgpu_device_mm_access() can fail without telling us. */
+		ib_content = kvcalloc(coredump->ibs[i].ib_size_dw, 4,
+				      GFP_KERNEL);
 		if (!ib_content)
 			continue;
 
 		va_start = coredump->ibs[i].gpu_addr & AMDGPU_GMC_HOLE_MASK;
 		mapping = amdgpu_vm_bo_lookup_mapping(vm, va_start);
-		if (!mapping)
+		abo = amdgpu_devcoredump_mapping_bo(mapping);
+		if (!abo || !abo->tbo.resource)
 			goto output_ib_content;
 
-		abo = mapping->bo_va->base.bo;
-		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE;
+		if (va_start + size >
+		    (mapping->last + 1) * AMDGPU_GPU_PAGE_SIZE)
+			goto output_ib_content;
 
-		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
+		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
+			 mapping->offset;
+
+		/*
+		 * Userspace can submit an IB at an address that isn't dword
+		 * aligned, which the VRAM access helpers refuse to read.
+		 */
+		if (!IS_ALIGNED(offset, 4))
+			goto output_ib_content;
+
+		switch (abo->tbo.resource->mem_type) {
+		case TTM_PL_VRAM: {
+			/*
+			 * The BO can be in the VRAM of another device in the
+			 * XGMI hive, which KFD maps into this VM directly.
+			 */
+			struct amdgpu_device *bo_adev =
+				amdgpu_ttm_adev(abo->tbo.bdev);
 			struct amdgpu_res_cursor cursor;
+			int idx, pm;
+
+			/* The aperture path doesn't check for unplug itself. */
+			if (!drm_dev_enter(adev_to_drm(bo_adev), &idx))
+				break;
+
+			/*
+			 * Nothing keeps the device awake once the recovery is
+			 * done, and VRAM is evicted before runtime suspend.
+			 * The PM core disables runtime PM during system suspend,
+			 * when the device can be powered down as well.
+			 */
+			pm = pm_runtime_get_if_active(bo_adev->dev);
+			if (pm <= 0) {
+				drm_dev_exit(idx);
+				break;
+			}
 
 			off = 0;
-
-			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
-				goto output_ib_content;
-
-			amdgpu_res_first(abo->tbo.resource, offset,
-					 coredump->ibs[i].ib_size_dw * 4, &cursor);
+			amdgpu_res_first(abo->tbo.resource, offset, size,
+					 &cursor);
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
+			pm_runtime_put_autosuspend(bo_adev->dev);
+			drm_dev_exit(idx);
 			emit_content = true;
-		} else {
-			r = ttm_bo_kmap(&abo->tbo, 0, PFN_UP(abo->tbo.base.size),
-					&abo->kmap);
+			break;
+		}
+		case TTM_PL_SYSTEM:
+			/* Don't allocate the pages of a BO just to dump them. */
+			if (!abo->tbo.ttm || !ttm_tt_is_populated(abo->tbo.ttm))
+				break;
+			fallthrough;
+		case TTM_PL_TT:
+		case AMDGPU_PL_PREEMPT: {
+			struct ttm_bo_kmap_obj map;
+			unsigned long first = offset >> PAGE_SHIFT;
+			bool is_iomem;
+
+			/*
+			 * Map only the pages backing the IB, into a local map
+			 * object so a kernel mapping held in abo->kmap is left
+			 * untouched. None of these placements is iomem.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
-				goto output_ib_content;
+				break;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
+			kptr = ttm_kmap_obj_virtual(&map, &is_iomem);
+			memcpy(ib_content, kptr + offset_in_page(offset), size);
 
-			amdgpu_bo_kunmap(abo);
+			ttm_bo_kunmap(&map);
 			emit_content = true;
+			break;
+		}
+		default:
+			/*
+			 * GDS, GWS and OA have no CPU view, and doorbell and
+			 * MMIO remap BOs are registers.
+			 */
+			break;
 		}
 
 output_ib_content:

-- 
2.56.1

