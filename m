Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665973;
	b=C2nU6eI+Htsx7S6JULp5ZpEdJJn+ywX3olc5mUmjG5LWerGJUsk9qDrRw7Qf7YyIu2rI
	 bGPelnhOUGg9j0qjfVIIyKLDT7AZHedeveY7UKQQZobxxgdmtBWHW6voCafIY7hfkiG04
	 l8KZXQQkXLWga5v3FXp4P2VPvFTon+AiggQdNQIpeoySQCQSTU7gOwr236CQ7kqMrLbyV
	 eR4EoKsKzCmurDVP3J2ScdonibuAgsXtb6vBlrTM8nJf7q0p+CbNZj6/wGc+93QUW+2lq
	 XEw2puyyLgXKEkxgkJgplYTUXXT7R288Uj7z4hhnADX0KIP4XqzoJq9rAVvit7uxYAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wJu4JYX5WX6hkeJWKiIVIGq2zAMGK6WF2Jyeg0Gl5Wo=;
	b=D+FJ4NgQeicDhDVy5vhXI/JDfcF+mT4IRJUChupvjxPVHKxFezrKeWjdQxNyb6t05zWx
	 3Lf5zJPPQCwG2fdBDLeWolsy7gcL03mJ2n/vANCpuuut+URPWmuPWlzrohBlAPKITaYB5
	 5p3rsO7DTI7Hc/PstYt6Bsp97bXDrrprYwx1NnlckXY8s+WHazlg0JYVZKfKLQkSrPyym
	 ODeMSBVKsIgU38KrE7VjfhaES3O7PtdX+D5s75T/jAhqvOD1ONg/K25TO5txMGXaPWEcC
	 25+sv/LYJGHNYz9Df0pCsgwbnJPG77F+tLAXkAoHEjzDH5De1rJPZ7iDbu0GQ7ROg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqAiJNaV;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EF2606A333
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 07:39:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31EF2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xqAiJNaV
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f4f5bf835dso20169035ad.1
        for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 23:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797665972; x=1798270772; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wJu4JYX5WX6hkeJWKiIVIGq2zAMGK6WF2Jyeg0Gl5Wo=;
        b=xqAiJNaVBRz8gSAJnKafFQnHrD0JWQZxgft0sHvk/4MA8xyfFO4lJsP7edkwno4StN
         gOKuKZixNBuuM1Qa1jq+alxozwRpABy8aETO3Oq3NvFM/cQkXpryfl2fT/Ah36hYt/LA
         wy7anPgaGWPq8KRRA/hqzJEyofzA2xWsDXpd9kOpYCSifp2w5ELRwCI6iFMt+UU1KLss
         HKTGEcffum9BuQm/7r8X3Tg1hy9/noKTPyAFdUVIjjwKg9of5Kk9O4p8trfLxU6I/iMB
         fdqK9kM5lZH1jpzjcx9+Wsnz+aW79cV7e3BWd02SLdWCRQNP63RKQzkg0wBQmNTh9bLD
         uUhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797665973; x=1798270773;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJu4JYX5WX6hkeJWKiIVIGq2zAMGK6WF2Jyeg0Gl5Wo=;
        b=ogB0N3Bclq5X04wl3X9z2/Z69tBdxKn48fcs6GdJ+UtFB+DCafud7yM8YmbQ9m4l15
         pa9d1HebZKg8nxBt8ltVZUpmU4gyxtxzKwRbg9v7MOdae8gjjI0lvxV/wy+cwyFPti17
         kiwgzuVQYYt42lPdtNBV6l92A0PbO38EOeYBlhgO2bW20jlh9YZVUciLsjR9qItvzHpb
         PEx67KJyFDpK2fCP0tNJje2T+/hpNt0q6FATcwnL/DbB+eUpF6cvELhhW0D8/jpWU8Io
         3qdPd71WMpGhmILgf2GtALTnxz5iKVCg46Sd/o7eTQzBXzEIbicLogOlyvumxd7Zf8S/
         00jg==
X-Forwarded-Encrypted: i=1; AL+hErGPBnZN92AkxD7Zuo8AcGeqxaBXOjtV/CoLyxzwdu2OUzw6tXnRkXF8OoIs+ucXesIqteYjwrN1ZFI9IQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFgwMDWLHZxzOJ5Re92SDr6ydTZnMuw/T2e7BlpaScrgDOobl0z
	N712yJc4Ln1e76HwRLAjv5ZirL7sVxcCDDvAG3TahM5ykijm/MwfjGsz
X-Gm-Gg: AZFdTZdIN9cZkucfobvT31Jtat7R4zjHQgmlCvTSVyRLXv6bH4SZp4XE4n2YYz9Bfc3
	17J/kcFSLkQaIPle4PwYa06mC+i3sz3OtLkxJ+rxFbpgOlHbTEpcD3larhdKknAF8uVzX0oT9Jk
	FPecPVOwDcflxCpTtU+LjzKb9Y0P6YnkGH0HTSt4HjAPzI9c2JtgqzAz496dthI5F1GuT19Ee5U
	MtzePzC11JZmkk8uUiWLKse2/y5CkwoZFBvZU7L3W6kF4HoUhTtyzrUrA6GbYXSgAK14MxUBf2+
	NurI3S7xuf+mekjPhms73qGrGCIVAIVVaPqK5pc/giFWLG5pSAGHBcKDgJaB4D7TAawtaK3RYdD
	V2SND2W96wldKTvmg/2XV03aScDlTvhgvSR7TU/crh2jxXd8IGaYoOPJXBxRXCGAxRt3mTuevPB
	+YezKwlBgt5JuhkvbTQ1naqQbZoR+l3CQZxqfblsJsw959IQKQpkQHh/VV0rDjriK0By0+fQN/B
	rKqzs3QfMUcR4nowKjFuGyyXETdT9XfIX8TuRhFp3AwmvDHybGn0kPGRoNH26o9WtXvBBb4spe/
	v5fIfCuQwSpv1j0MIVyZg44sU/Q+yKvCuha1VHabo1YShg4sfyDQMHgNTq1vsa/33VRI
X-Received: by 2002:a17:903:2284:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f58ccc54dbmr8207405ad.32.1797665972527;
        Fri, 18 Dec 2026 23:39:32 -0800 (PST)
Received: from [127.0.1.1] ([121.125.115.175])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f594cb6e6fsm4256515ad.30.2026.12.18.23.39.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 23:39:32 -0800 (PST)
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sat, 19 Dec 2026 16:36:10 +0900
Subject: [PATCH 5/7] drm/imagination: Split MMU op context init and fini
 from allocation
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
Message-Id: <20261219-pvr-vm-bind-v3-prep-v1-5-fc2a400f9e83@gmail.com>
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

An MMU op context can only be made with pvr_mmu_op_context_create(), so
it is always allocated on the heap.

The problem is the upcoming change to pvr_vm_unmap_all(). It is a void
function on the VM release path and cannot fail, so it must not
allocate.

Allow an op context to also live on the stack:
- Move the definitions of struct pvr_mmu_op_context and the types it
  embeds to pvr_mmu.h.
- Split initializing and releasing into pvr_mmu_op_context_init() and
  pvr_mmu_op_context_fini(). pvr_mmu_op_context_create() and
  pvr_mmu_op_context_destroy() add the allocation and freeing on top.

No functional change.

Signed-off-by: Gyeyoung Baek <gye976@gmail.com>
---
 drivers/gpu/drm/imagination/pvr_mmu.c | 148 +++++++---------------------------
 drivers/gpu/drm/imagination/pvr_mmu.h | 124 +++++++++++++++++++++++++++-
 2 files changed, 152 insertions(+), 120 deletions(-)

diff --git a/drivers/gpu/drm/imagination/pvr_mmu.c b/drivers/gpu/drm/imagination/pvr_mmu.c
index 15d7ec27a9479..1f80336af34c2 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.c
+++ b/drivers/gpu/drm/imagination/pvr_mmu.c
@@ -57,13 +57,6 @@
 	(ROGUE_MMUCTRL_ENTRIES_PT_VALUE >> \
 	 (PVR_DEVICE_PAGE_SHIFT - __builtin_ctzll(SZ_4K)))
 
-enum pvr_mmu_sync_level {
-	PVR_MMU_SYNC_LEVEL_NONE = -1,
-	PVR_MMU_SYNC_LEVEL_0 = 0,
-	PVR_MMU_SYNC_LEVEL_1 = 1,
-	PVR_MMU_SYNC_LEVEL_2 = 2,
-};
-
 #define PVR_MMU_SYNC_LEVEL_0_FLAGS (ROGUE_FWIF_MMUCACHEDATA_FLAGS_PT | \
 				    ROGUE_FWIF_MMUCACHEDATA_FLAGS_INTERRUPT | \
 				    ROGUE_FWIF_MMUCACHEDATA_FLAGS_TLB)
@@ -1341,111 +1334,6 @@ struct pvr_mmu_context {
 	struct pvr_page_table_l2 page_table_l2;
 };
 
-/**
- * struct pvr_page_table_ptr - A reference to a single physical page as indexed
- * by the page table structure.
- *
- * Intended for embedding in a &struct pvr_mmu_op_context.
- */
-struct pvr_page_table_ptr {
-	/**
-	 * @l1_table: A cached handle to the level 1 page table the
-	 * context is currently traversing.
-	 */
-	struct pvr_page_table_l1 *l1_table;
-
-	/**
-	 * @l0_table: A cached handle to the level 0 page table the
-	 * context is currently traversing.
-	 */
-	struct pvr_page_table_l0 *l0_table;
-
-	/**
-	 * @l2_idx: Index into the level 2 page table the context is
-	 * currently referencing.
-	 */
-	u16 l2_idx;
-
-	/**
-	 * @l1_idx: Index into the level 1 page table the context is
-	 * currently referencing.
-	 */
-	u16 l1_idx;
-
-	/**
-	 * @l0_idx: Index into the level 0 page table the context is
-	 * currently referencing.
-	 */
-	u16 l0_idx;
-};
-
-/**
- * struct pvr_mmu_op_context - context holding data for individual
- * device-virtual mapping operations. Intended for use with a VM bind operation.
- */
-struct pvr_mmu_op_context {
-	/** @mmu_ctx: The MMU context associated with the owning VM context. */
-	struct pvr_mmu_context *mmu_ctx;
-
-	/** @map: Data specifically for map operations. */
-	struct {
-		/**
-		 * @sgt: Scatter gather table containing pages pinned for use by
-		 * this context - these are currently pinned when initialising
-		 * the VM bind operation.
-		 */
-		struct sg_table *sgt;
-
-		/** @sgt_offset: Offset into @sgt of the start of the mapping. */
-		u64 sgt_offset;
-
-		/**
-		 * @l1_prealloc_tables: Preallocated l1 page table objects
-		 * use by this context when creating a page mapping. Linked list
-		 * fully created during initialisation.
-		 */
-		struct pvr_page_table_l1 *l1_prealloc_tables;
-
-		/**
-		 * @l0_prealloc_tables: Preallocated l0 page table objects
-		 * use by this context when creating a page mapping. Linked list
-		 * fully created during initialisation.
-		 */
-		struct pvr_page_table_l0 *l0_prealloc_tables;
-	} map;
-
-	/** @unmap: Data specifically for unmap operations. */
-	struct {
-		/**
-		 * @l1_free_tables: Collects page table objects freed by unmap
-		 * ops. Linked list empty at creation.
-		 */
-		struct pvr_page_table_l1 *l1_free_tables;
-
-		/**
-		 * @l0_free_tables: Collects page table objects freed by unmap
-		 * ops. Linked list empty at creation.
-		 */
-		struct pvr_page_table_l0 *l0_free_tables;
-	} unmap;
-
-	/**
-	 * @curr_page: A reference to a single physical page as indexed by the
-	 * page table structure.
-	 */
-	struct pvr_page_table_ptr curr_page;
-
-	/**
-	 * @sync_level_required: The maximum level of the page table tree
-	 * structure which has (possibly) been modified since it was last
-	 * flushed to the device.
-	 *
-	 * This field should only be set with pvr_mmu_op_context_require_sync()
-	 * or indirectly by pvr_mmu_op_context_sync_partial().
-	 */
-	enum pvr_mmu_sync_level sync_level_required;
-};
-
 /**
  * pvr_page_table_l2_insert() - Insert an entry referring to a level 1 page
  * table into a level 2 page table.
@@ -2264,13 +2152,13 @@ pvr_page_destroy(struct pvr_mmu_op_context *op_ctx)
 }
 
 /**
- * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
+ * pvr_mmu_op_context_fini() - Release the resources held by an MMU op context.
  * @op_ctx: Target MMU op context.
  *
  * Only releases what the op context holds. It does not sync the page tables
  * or flush the MMU.
  */
-void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
+void pvr_mmu_op_context_fini(struct pvr_mmu_op_context *op_ctx)
 {
 	WARN_ON(op_ctx->sync_level_required != PVR_MMU_SYNC_LEVEL_NONE);
 
@@ -2305,10 +2193,37 @@ void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
 			op_ctx->unmap.l1_free_tables->next_free;
 		pvr_page_table_l1_free(tmp);
 	}
+}
 
+/**
+ * pvr_mmu_op_context_destroy() - Destroy an MMU op context.
+ * @op_ctx: Target MMU op context, created by pvr_mmu_op_context_create().
+ *
+ * Calls pvr_mmu_op_context_fini(), then frees the op context itself.
+ */
+void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx)
+{
+	pvr_mmu_op_context_fini(op_ctx);
 	kfree(op_ctx);
 }
 
+/**
+ * pvr_mmu_op_context_init() - Initialize an MMU op context in caller storage.
+ * @op_ctx: Target MMU op context.
+ * @ctx: MMU context of the owning VM context.
+ *
+ * No page tables are preallocated, so it can only be used to unmap. Release
+ * it with pvr_mmu_op_context_fini().
+ */
+void pvr_mmu_op_context_init(struct pvr_mmu_op_context *op_ctx,
+			     struct pvr_mmu_context *ctx)
+{
+	*op_ctx = (struct pvr_mmu_op_context) {
+		.mmu_ctx = ctx,
+		.sync_level_required = PVR_MMU_SYNC_LEVEL_NONE,
+	};
+}
+
 /**
  * pvr_mmu_op_context_create() - Create an MMU op context.
  * @ctx: MMU context associated with owning VM context.
@@ -2329,15 +2244,14 @@ pvr_mmu_op_context_create(struct pvr_mmu_context *ctx, struct sg_table *sgt,
 {
 	int err;
 
-	struct pvr_mmu_op_context *op_ctx = kzalloc_obj(*op_ctx);
+	struct pvr_mmu_op_context *op_ctx = kmalloc_obj(*op_ctx);
 
 	if (!op_ctx)
 		return ERR_PTR(-ENOMEM);
 
-	op_ctx->mmu_ctx = ctx;
+	pvr_mmu_op_context_init(op_ctx, ctx);
 	op_ctx->map.sgt = sgt;
 	op_ctx->map.sgt_offset = sgt_offset;
-	op_ctx->sync_level_required = PVR_MMU_SYNC_LEVEL_NONE;
 
 	if (size) {
 		/*
diff --git a/drivers/gpu/drm/imagination/pvr_mmu.h b/drivers/gpu/drm/imagination/pvr_mmu.h
index 73475578515b8..978917952dfda 100644
--- a/drivers/gpu/drm/imagination/pvr_mmu.h
+++ b/drivers/gpu/drm/imagination/pvr_mmu.h
@@ -12,7 +12,8 @@ struct pvr_device;
 
 /* Forward declaration from "pvr_mmu.c" */
 struct pvr_mmu_context;
-struct pvr_mmu_op_context;
+struct pvr_page_table_l0;
+struct pvr_page_table_l1;
 
 /* Forward declaration from "pvr_vm.c" */
 struct pvr_vm_context;
@@ -96,11 +97,128 @@ void pvr_mmu_context_destroy(struct pvr_mmu_context *ctx);
 
 dma_addr_t pvr_mmu_get_root_table_dma_addr(struct pvr_mmu_context *ctx);
 
-void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
-void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
+enum pvr_mmu_sync_level {
+	PVR_MMU_SYNC_LEVEL_NONE = -1,
+	PVR_MMU_SYNC_LEVEL_0 = 0,
+	PVR_MMU_SYNC_LEVEL_1 = 1,
+	PVR_MMU_SYNC_LEVEL_2 = 2,
+};
+
+/**
+ * struct pvr_page_table_ptr - A reference to a single physical page as indexed
+ * by the page table structure.
+ *
+ * Intended for embedding in a &struct pvr_mmu_op_context.
+ */
+struct pvr_page_table_ptr {
+	/**
+	 * @l1_table: A cached handle to the level 1 page table the
+	 * context is currently traversing.
+	 */
+	struct pvr_page_table_l1 *l1_table;
+
+	/**
+	 * @l0_table: A cached handle to the level 0 page table the
+	 * context is currently traversing.
+	 */
+	struct pvr_page_table_l0 *l0_table;
+
+	/**
+	 * @l2_idx: Index into the level 2 page table the context is
+	 * currently referencing.
+	 */
+	u16 l2_idx;
+
+	/**
+	 * @l1_idx: Index into the level 1 page table the context is
+	 * currently referencing.
+	 */
+	u16 l1_idx;
+
+	/**
+	 * @l0_idx: Index into the level 0 page table the context is
+	 * currently referencing.
+	 */
+	u16 l0_idx;
+};
+
+/**
+ * struct pvr_mmu_op_context - context holding data for individual
+ * device-virtual mapping operations. Intended for use with a VM bind operation.
+ */
+struct pvr_mmu_op_context {
+	/** @mmu_ctx: The MMU context associated with the owning VM context. */
+	struct pvr_mmu_context *mmu_ctx;
+
+	/** @map: Data specifically for map operations. */
+	struct {
+		/**
+		 * @sgt: Scatter gather table containing pages pinned for use by
+		 * this context - these are currently pinned when initialising
+		 * the VM bind operation.
+		 */
+		struct sg_table *sgt;
+
+		/** @sgt_offset: Offset into @sgt of the start of the mapping. */
+		u64 sgt_offset;
+
+		/**
+		 * @l1_prealloc_tables: Preallocated l1 page table objects
+		 * use by this context when creating a page mapping. Linked list
+		 * fully created during initialisation.
+		 */
+		struct pvr_page_table_l1 *l1_prealloc_tables;
+
+		/**
+		 * @l0_prealloc_tables: Preallocated l0 page table objects
+		 * use by this context when creating a page mapping. Linked list
+		 * fully created during initialisation.
+		 */
+		struct pvr_page_table_l0 *l0_prealloc_tables;
+	} map;
+
+	/** @unmap: Data specifically for unmap operations. */
+	struct {
+		/**
+		 * @l1_free_tables: Collects page table objects freed by unmap
+		 * ops. Linked list empty at creation.
+		 */
+		struct pvr_page_table_l1 *l1_free_tables;
+
+		/**
+		 * @l0_free_tables: Collects page table objects freed by unmap
+		 * ops. Linked list empty at creation.
+		 */
+		struct pvr_page_table_l0 *l0_free_tables;
+	} unmap;
+
+	/**
+	 * @curr_page: A reference to a single physical page as indexed by the
+	 * page table structure.
+	 */
+	struct pvr_page_table_ptr curr_page;
+
+	/**
+	 * @sync_level_required: The maximum level of the page table tree
+	 * structure which has (possibly) been modified since it was last
+	 * flushed to the device.
+	 *
+	 * This field should only be set with pvr_mmu_op_context_require_sync()
+	 * or indirectly by pvr_mmu_op_context_sync_partial().
+	 */
+	enum pvr_mmu_sync_level sync_level_required;
+};
+
+void pvr_mmu_op_context_init(struct pvr_mmu_op_context *op_ctx,
+			     struct pvr_mmu_context *ctx);
+void pvr_mmu_op_context_fini(struct pvr_mmu_op_context *op_ctx);
+
 struct pvr_mmu_op_context *
 pvr_mmu_op_context_create(struct pvr_mmu_context *ctx,
 			  struct sg_table *sgt, u64 device_addr, u64 sgt_offset, u64 size);
+void pvr_mmu_op_context_destroy(struct pvr_mmu_op_context *op_ctx);
+
+void pvr_mmu_op_context_sync(struct pvr_mmu_op_context *op_ctx);
 
 int pvr_mmu_map(struct pvr_mmu_op_context *op_ctx, u64 size, u64 flags,
 		u64 device_addr);

-- 
2.43.0

