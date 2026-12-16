Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452237;
	b=cWla1qT1pQ+cBeG5+Wgu79OBAgG8Gfc7ZMIWwgsbzDWbvLadR8464sZhg8Twesh7ShBz
	 N54/JrwJRtEdN6+LEgzV8Pc6Hl6IWy5U5HIoYs61ExGLSJHuCVf9/cxk/3uIQHQLoZjmv
	 G+j2J0ZLuLRr4os92mBYWvnoLbnuvKZmsNBva7ysrHA4nDOKWuX9tbW9kDamQL0H0UvcS
	 dnnyEdwn3w0j4eE+sfd5h5aDhtzFa3qg69huwNkABP+2kyGX+kLJnZVfNiRlFgihOtLUH
	 Qj1bhNcWLCWX5jGuvv6uhUd4rBiVTIjdxOe3b8p84xg1/x2XLOx3OzMn3GzrJPmuo9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452237;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
	b=cKfRwXALKUzBhkOPOw6lMAkv/O+F79LQvQG7lXwXDX55UmhnxczvSL/rrirGtxgw2P+J
	 60mMGSvdijd6l/tJnuxrH6Ooifej6V5jyhHbC2Z/oapj3belrW56refkSkVNqNhGKaZHx
	 XmCxFG+nd/mK+1qmiK52QAA2imeWLXHTZv4T7K5agLkgfbqUAVd71w4YoBwmM5z9B62SC
	 3TB82bu+4xmrHacWx3KQBi2mu2qUnsRtZ3hiEG9EATdjVOBfNNlT0Hjtf62ht7CrnYalZ
	 SZV59uINUidAOxU8I9NugHUR1K8+ajJIMkeNoMVGtDmtDmyOca3s9mfRED2pHZzI7NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXGTp7F1;
	arc=none smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9AD60A2603
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 20:17:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D9AD60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NXGTp7F1
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67da564d9f2so2442181d50.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 12:17:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452235; x=1798057035; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
        b=NXGTp7F1iyEuKQGJpRN1kCrhBEOUutq8QCHZSoQxXeFhMQxGJekELc0xDp5sUksswH
         lrNNnG432dSYe/XgAGeeSl09UlcoQFRIeDgQ8e5BcTU4+/VDFZqaXXkj12eAS5Nhn4j4
         z1VIHyN2hjlXrDlFxi3sXCy9P/ktZmECvRYljn+TCJAJjsoSnB8W04xywTk7R9FKDdH8
         TYF659dh/hFXrHChNPZGIzDRNrqZXL8jyvzG5PaQhClMRHacLgz7IvQpng56B893hvP7
         IjjxvGMaZPVKxs8bz5S4WkH4PvpqxEFkI5fe2vzhEKk5zlYN/XYKTmpCyYH+69bEEiV9
         X4eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452235; x=1798057035;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2axJ83zUdESlzMFMJWY3iK/zHOisBYiXMd8Nftz8INs=;
        b=QCpWs79Zml2iP7V1K97Er3cEu6J9YokZhorKHzhQ13nfJJ+2BIybEM3RX9QrG6UdaD
         QInhBHWZLhk1un5tclMiNrW5cnIUcID1v72q5g3wQp8HlQ6QCUoOHYqu+Eg9L74oqvjg
         OhtIbZXpyLkjlLzovMKlGWd6qTuhXZjul70qXi3ENskaGxE6v2rU2R5ZNgkNZLNzh0F3
         ieXadb7VS0yyPyDYmXxv40HRhfHQB/OpUMWvwPX8iM7TiC/nimn2V+6NW91UQSqXja/0
         5nJQe2CZXdRCgFjKRLlIfIAEYqlE94gtgy8dJkXbG2c5tz4MEDAjH3WuN0a3/z7CtYe8
         qITA==
X-Forwarded-Encrypted: i=1; AL+hErHPMqyd9RNYAgwG1lYJRAwOJgspCt477iOkXDI8I7FL9lfNddXjXEv0TIwvJQxIdHgeZKu0NlDPvWxs1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uEqQqhzM1PJWVt86PdSVaaACBPAnONCHVX9KhdmC11nKJQfhfoP
	qc/eucRuE8ZpN6Crv19rzB1bENEG5klRlWHrP7fdpsILuE6juyxaTPuw
X-Gm-Gg: AZFdTZc1n7erfCiG5Sbhw1gQtKQgFjoyY6kQkP94RyDcvnZpJ3Bru34isU86gi/eQaT
	+FX3JcfQLTEN28dFt4gN3QIZnvR+Qj6jup8qZjaPlXA5DFOqoNU1jlZQugsUqebEyOYysMQuqk4
	s0T0An3zS+dF7WJXUWj7tqGzF/ix0Qo4SedhQU6Zv/NuDSUznHG2GYha0vkVXJVKrJOxIruiIuF
	hWGY7zvYx+t0DlVi3ZyAxVCm7A5cYCiQk4PVY3jyuH6SWSDoAJrKSiOhkiRwd208IOXr9jC/Mgy
	WrWBAqDT6k/5BNZDt5fQpBeNP9AEk3lRseiwfsq9nN4eG39oRJKjANbifobxrmM/sNsbu7zKkb4
	uTrYQhAyKgPgoY5QZhm07oxDzGt31bnIt/YEkt8yDLHD7QoXecsRC3jw+9dabyJeE1y+wxAs0Dv
	CfnpBGoMXNbZZk5e8lYavWly6dRNfkrQz3GE3xuYvkb4VFWp4j9tt5aUPga4u6KfVSJUFDBGP34
	xwOkfZvMww1x6Xm4pJZQWEpj+EI+5bOap6szyTd5dwYMc7L6U8o/bwkM/+z16ZBTnbYV17lqPdp
	LP3F50S9jtzg6Gi37/7lilpLM/+s8NNfW3zT/WSiXhzZEknySTdubYabLpyGqTE4DhAJeIB87N8
	xu5ccDfAhyNq9VdFU4I2WzrmBcHgz/8M1IXlD/jo4yOxuOmT4UTSbMNeWVZTEh5g=
X-Received: by 2002:a05:690e:419a:b0:67e:9212:9b8a with SMTP id 956f58d0204a3-680a5c07581mr1292851d50.94.1797452235063;
        Wed, 16 Dec 2026 12:17:15 -0800 (PST)
Received: from localhost ([2600:1702:7a90:6f9f:66f3:d5d6:2d12:d460])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68095362403sm2346977d50.8.2026.12.16.12.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:17:14 -0800 (PST)
Received: from [10.0.0.45] (wg-ocga2026 [203.0.113.45])
	by framework [203.0.113.13] (msmtpd) with ESMTP;
	Wed, 16 Dec 2026 15:17:13 -0500
From: Matt Turner <mattst88@gmail.com>
Date: Wed, 16 Dec 2026 15:17:09 -0500
Subject: [PATCH v7 2/8] drm/amdgpu: read devcoredump IBs according to their
 placement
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
Message-Id: <20261216-amdgpu-devcoredump-fixes-v7-2-e74b556769ce@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3601; i=mattst88@gmail.com;
 h=from:subject:message-id; bh=auwzNVjOpxF7sPRhK9F9uctFw95j7TvD19tQi/YfonE=;
 b=owGbwMvMwCW25rVmCc8sv+mMp9WSGLKVPh65eL5a5sXP1QfLFzt/mB9zdd6VoFSnRrOo90+rP
 idMKPuh2zGRhUGMi8FSTJElbr0iy6y2HUt9Tkv/gpnDygQyRFqkgQEIWBj4chPzSo10jPRMtQ31
 DIEMHSMGLk4BmGqzF4wMbedavdp6VSMnq7mLxlTWZMVxa7J3fHVvEUncsO1IcnEVI0PrDK+L6eE
 Z/MqPJwdFLHx98a/ZvqZzUjPcTGdVrV8cEcMNAA==
X-Developer-Key: i=mattst88@gmail.com; a=openpgp;
 fpr=3BB639E56F861FA2E86505690FDD682D974CA72A

The devcoredump worker reads an IB through MM_INDEX/MM_DATA if its BO
has AMDGPU_GEM_CREATE_NO_CPU_ACCESS, and kmaps the BO otherwise. That
flag doesn't say where the BO is: BOs with it that have been moved to
GTT are skipped, BOs in CPU invisible VRAM without it fail in
ttm_bo_kmap(), and doorbell and MMIO remap BOs without it are read as
registers through ttm_bo_kmap(). ttm_bo_kmap() also maps the entire BO,
which needlessly vmaps large BOs, and the mapping is stored in
abo->kmap, clobbering any kernel mapping the driver already holds there.

Go by the placement instead. Read VRAM through MM_INDEX/MM_DATA. For
GTT, and for system memory whose pages are already allocated, kmap only
the pages covering the IB into a local map object. Skip every other
placement: GDS, GWS and OA have no CPU view (and an unvalidated GDS BO
in system memory would have its pages allocated by ttm_bo_kmap()), and
doorbell and MMIO remap BOs are registers.

Fixes: 7b15fc2d1f1a ("drm/amdgpu: dump job ibs in the devcoredump")
Suggested-by: Gregoire Pean <gpean@netflix.com>
Signed-off-by: Matt Turner <mattst88@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c | 47 +++++++++++++++++-------
 1 file changed, 34 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
index 5edf743d9dd8..0576e280bace 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dev_coredump.c
@@ -25,6 +25,7 @@
 #include <linux/devcoredump.h>
 #include <linux/utsname.h>
 #include <drm/drm_exec.h>
+#include <drm/ttm/ttm_tt.h>
 #include "amdgpu_dev_coredump.h"
 #include "atom.h"
 
@@ -307,14 +308,11 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 		if (!IS_ALIGNED(offset, 4))
 			goto output_ib_content;
 
-		if (abo->flags & AMDGPU_GEM_CREATE_NO_CPU_ACCESS) {
+		switch (abo->tbo.resource->mem_type) {
+		case TTM_PL_VRAM: {
 			struct amdgpu_res_cursor cursor;
 
 			off = 0;
-
-			if (abo->tbo.resource->mem_type != TTM_PL_VRAM)
-				goto output_ib_content;
-
 			amdgpu_res_first(abo->tbo.resource, offset, size,
 					 &cursor);
 			while (cursor.remaining) {
@@ -325,18 +323,41 @@ amdgpu_devcoredump_print_ibs(struct drm_printer *p,
 				amdgpu_res_next(&cursor, cursor.size);
 			}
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
+			 * A local map leaves a kernel mapping in abo->kmap
+			 * alone. None of these placements is iomem.
+			 */
+			r = ttm_bo_kmap(&abo->tbo, first,
+					PFN_UP(offset + size) - first, &map);
 			if (r)
-				goto output_ib_content;
+				break;
 
-			kptr = amdgpu_bo_kptr(abo);
-			kptr += offset;
-			memcpy(ib_content, kptr, size);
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

