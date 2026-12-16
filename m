Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452237;
	b=BElui2nOgszrXaQSy5FDpDmO48rJs4dExShT/OUS3nopHQ4iTfOYxfoC2m9E75tfibWf
	 yita4dOzaGoPFq5gYIeqlDdBaWGENJvB+41U3AQLRnGDP7ZaZfH9FbyDKUsYfTLKsjmYg
	 DY7MOj8xH8FDasiqQlJRHKV8she5nclwGQ6lRqik0pGTbIwRp5IMZqkvnVbxHRvrynQxF
	 aE6uCsdy/nkZb0mWVbSAqnkPDLg3svDE/T5Xl2l6kLkcJHhYUI/KgCKej+jqPm+LkK7Jb
	 SSwiVh1z1+G+i8fYFFVVZKM+FscNfV5kgIuEsF+raFqXIGYq9mTIzArKJ3pVpmItcgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=296qvNTYbWYExlVzW7tIemC/i8KI6riv0vgyyz/4Uu8=;
	b=3ph5EO6jJlsPEI/KQr9+b4CsKMhWLoaOQZfVHwBS+/ceYWR8LCurWIXROGyXb0PTwpx3
	 69/wyyRH3hEWJ4BC4nOFhGoZtGevcHsMv+CqTgUPFPpljMzUcCzee5Y03/wajtdmqmjwr
	 bQu30yKwxdEGB0YqdIKnqRVUy5JfT06czDRcBRQ2pVzmxryqRwNMBLHDpWgwDMivl02xj
	 s5h6lK3R5i0bXlCsGkiw+Y5IJPzOGFa0WAoz2XIy+QqbelzYWYFl7SFX87gfgat7HaH/n
	 6aD2ZFPGIU86L08csulbb+GZaovb2XRrntkJTYaXn3h5oGBmGx+0hGp9th2FqmJdXbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2MH0LUp;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7244606A6B0
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 20:17:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7244606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c2MH0LUp
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b7bf894fecso5564167b3.0
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 12:17:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452234; x=1798057034; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=296qvNTYbWYExlVzW7tIemC/i8KI6riv0vgyyz/4Uu8=;
        b=c2MH0LUprqLcDnpqkjwFQBpWvsfZroX9UnCxM3hVtFAxG5fgq7FigYPWaPHqKhJVDw
         1oUDy8mI7o+G7lGDUw4Bbe8LR5j0XYrBlCjVS8xHzD1KfrBFUHRbnaEl+VsVCTS8RBFa
         2wGRp/r7VHUgU/v6e3yoIFRGPHVztVcRJUjHKAecJ5FhQLZJjMijwrc0URb7txz5o/La
         6Qnx/IecgWqOkqGW4/DoGOy2WgwP8l/mXmLfUuQr8/9Sfre+gBBNJFch+PM4nQprlP56
         HyvJT8kBqBy/mHMew3GLMLdzEDbabXYBAMxh5+aS7stNcmbxiQX3DziKIEZCN0s+C30A
         hDag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452234; x=1798057034;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=296qvNTYbWYExlVzW7tIemC/i8KI6riv0vgyyz/4Uu8=;
        b=zas16kkzAi8HY4wo2NLKygmSHq/BLS5jNIosuuw+jN5oBW6X5vyzDLQikrJVSW+/7F
         zV50GNAlIM03mVQFjo5oCDQGn1d1DDDxz5l/Vp1BKOHBGTugi5LWUtS4EqNyfLPxz9zI
         oE8jRbeNRaXjpoDapyBTSQNTu8sYbvWQllEJ8qXv1CSwJtlWLnvezUnH/W4+LOi+WKoA
         CYG57FH9MsWMx8miOY6TO4bZw75PhwLHl8gLah+ASaLF5YyBxslKPOhM/1VXMiQ7pyN5
         3TJGnCmMRKkaqfHcMRyNY+hwl1NICxdeZVVpUoQHRX1dH5GCcmKKPxew56CVjcmmWVnD
         PRzg==
X-Forwarded-Encrypted: i=1; AL+hErH6jOjaI+0sMVMnGSbpiGCE0Q3Awyr+wfDLXaGxGAFRHwAaCzi523e88XCNI9BkuzDFy6XD28nwuxlLHQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoxHnuHiCftBoCsUISbCYWozGA1jJA7wask+nG89hbeByNwuYo
	v5ltDW4SatXydzvhvz46AeD/vGQ5cUvwe70OAJlCSn4o8IIkMZmPJlj+
X-Gm-Gg: AZFdTZc4TZYWdceSf4vC5Jdu2J/8rVmrzeX7znCez86hVcY/Q/hM4P264Fe6FJXeuyK
	p/F1qtsXO4mz527xeFqRzkVv/FOEfeztjM+LlnJiUG/6asJHa7x8Ps902A5ycIQTac50lB122XV
	jPGHim5Q229RpNVpydkZj3Ihqj5nLpvP/XXCKEy1bVxWICLcWpcI1B+9NgTD86BGRpfTifRlSxX
	py2qMOKkwmHomq2WbpkGva+ixI/+hxkMN7FaKrZa3eRVkMN7aIjXs+NE72tirrrAsCdHuyV6+2/
	HtMQQd6IuTEy+fpnIR9X+Id+iYkuXuuw0i4Ld6pkcG+5JGSdE9V75UeXUVOG6cZgrtxSNT4avTt
	JAWcF3zZyXyBykDE5faLys6drtumTxzxx5opMAhmWYXtWT8k1iNtmQRicdM+lYOD37py+T2cHSX
	7LQC0JqcBJmPbDLUa3t9aWB4dhtwDsNJteQHEgA2q8M5JknYxeg7GCC2vo/7/AY6IrhvXfex3Jf
	FRJ0I6tIRDucDfK4jeGtdxGqmQGNcQIRB7WIF/l7J8AwkATrO2EYiTS6vqAvAhDttaAAX4y8lF0
	6po3xiAOG2QJeT/TO2viVzhuLMBNTz6fL6XjE9HW7S3lPqRMtSaq/FkP7szf4SyyuQ/GzNHUwC2
	nhaUAhHTsnD4EF8FMHFctqX4nNOg67XpeKpD/XPzRWhT/czIsGIa/0gnoGsykRG0=
X-Received: by 2002:a05:690c:e0c:b0:8b3:4b5d:b29e with SMTP id 00721157ae682-8b7ce8aa072mr4342947b3.25.1797452233410;
        Wed, 16 Dec 2026 12:17:13 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8355766sm29712777b3.6.2026.12.16.12.17.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:12 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:11 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:08 -0500
Subject: [PATCH v7 1/8] drm/amdgpu: fix IB content read in the devcoredump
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-1-e74b556769ce@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4609; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=857PWL43W9GAvgtguS4yDOJxTxh2dqZr4VoppRXNjHo=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh7ZM3FDoL7wtM3LJN/zePKeDVWcf3Hf39xDrxT6t
 Ax+Gla0dkxkYRDjYrAUU2SJW6/IMqttx1Kf09K/YOawMoEMkRZpYAACFga+3MS8UiMdIz1TbUM9
 QyBDx4iBi1MAprpJkuGfmcuzvKjUsK5D3AfWGfnd2/Cwd80yv5t3TvV1OKu398X6MPyVq+EOe7l
 fz2qH2DzNKK1nFku57z6bXFG/9E/2xJdC5tbsAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

amdgpu_devcoredump_print_ibs() doesn't check what it reads when it
copies the IBs of the hung job:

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
- The CS ioctl accepts an IB address that is not dword aligned, for which
  amdgpu_device_mm_access() returns without reading anything, so the
  uninitialized ib_content buffer is dumped.

Check for each of these; amdgpu_vm_verify_parameters() already keeps
the mapping within its BO. Zero ib_content, since
amdgpu_device_mm_access() doesn't report failure.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 41 ++++++++++++++++++------
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 30a8b4c5591d..5edf743d9dd8 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -209,6 +209,13 @@ static void amdgpu_devcoredump_fw_info(struct amdgpu_device *adev,
 	}
 }
 
+static struct amdgpu_bo *
+amdgpu_devcoredump_mapping_bo(struct amdgpu_bo_va_mapping *mapping)
+{
+	/* PRT mappings have a bo_va with no BO behind it. */
+	return mapping ? mapping->bo_va->base.bo : NULL;
+}
+
 static void
 amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			     struct amdgpu_coredump_info *coredump,
@@ -259,10 +266,10 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
@@ -271,20 +278,34 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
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
+
+		offset = va_start - mapping->start * AMDGPU_GPU_PAGE_SIZE +
+			 mapping->offset;
+
+		/*
+		 * Userspace can submit an IB at an address that isn't dword
+		 * aligned, which the VRAM access helpers refuse to read.
+		 */
+		if (!IS_ALIGNED(offset, 4))
+			goto output_ib_content;
 
 		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
 			struct amdgpu_res_cursor cursor;
@@ -294,8 +315,8 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
 				goto output_ib_content;
 
-			amdgpu_res_first(abo->tbo.resource, offset,
-					 coredump->ibs[i].ib_size_dw * 4, &cursor);
+			amdgpu_res_first(abo->tbo.resource, offset, size,
+					 &cursor);
 			while (cursor.remaining) {
 				amdgpu_device_mm_access(adev, cursor.start,
 							&ib_content[off], cursor.size,
@@ -312,7 +333,7 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 
 			kptr = amdgpu_bo_kptr(abo);
 			kptr += offset;
-			memcpy(ib_content, kptr, coredump->ibs[i].ib_size_dw * 4);
+			memcpy(ib_content, kptr, size);
 
 			amdgpu_bo_kunmap(abo);
 			emit_content = true;

-- 
2.56.1

