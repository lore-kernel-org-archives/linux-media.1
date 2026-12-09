Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808092;
	b=jk3PWCsrw0ze4nm+NkRbOHwWRzANOQx09MT2TR9KOmHify+d8tHfl/Arz+U2ue5pG7l9
	 NV2oh7YzS4V+4DxIdphzhE8JvVANOcwmqKbVo3ppxjhPhf+YXhqlI1o3PxVsuiz3/MtOM
	 FE+WTPzxy4swjimD9t+56mAgrB+Wp+0F1LRcqa5Jj7rvM2iFTcJcCY7tJkBySQLImZbOy
	 +976U5ChLycSH5thxf7XGjrlWGGPAP72baBvuf8t2+rvpJVavvvqRi2kut0bAsaGjIx03
	 XqYpdl43CQpP82uwzVHqyX/6+dlLZdosXLgYwPDVFA987JCjHwjBwIABKgVFMAiLKzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808092;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Organization:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FGwlqE5rQk/WYY/zYHPHb4jqggNtwrBYjA0dSSJPYRk=;
	b=l//7p0Xv55CNdQwuK6tzbW7Ut6+HRlc43smjnrUmr1pj0l6sgfKx2Z0z6aH5jWSfs8yG
	 V7xB+dEDMvlit3hgKoLsBQxRJmqlRvd+9szofEigAbji+St697t5aOhlBuhRlUChc2RmU
	 sMjnwOlAHMoRqFtSHHvA/5hedsGLkPZu/RXQazbZ7cdGUCib0a32jIhTljNSC6Gn2ZlGZ
	 i51Br9Rm2H4/AkiL1v+GSrQy+TT6+1ECAB8Uqr3oMhcgVFNrZjZdaz0Km0K4Tb9zkmwLh
	 J2EYYifetigLTGG6S7fZKDXNi/6kbumK6GZqQzzo71ofsUddAgTawEw6RbArsDymrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SvDqa6WX;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35B05606A31D;
	Wed,  9 Dec 2026 09:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35B05606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SvDqa6WX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796808092; x=1828344092;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=NLpOIgo0BWmPo8ubhPva76rcweEyZ13euirkv9sTsDU=;
  b=SvDqa6WXq8G4KgJFdOXQR6fj5FS2L4u8aKwg8sORrw4vjYg9saq6emGw
   RYqPx7G5D9NCTjJocEkomeJwWsJ190GJ0WXtWDch+eJf6KWrTSdnvEdpJ
   sFsjG8epULbu5xORsN9zCqNPHSAj2ICTpjm4ckudAqiQm271tAg0GjIME
   QTAV7Ruo9PRkPWuoXKTYd869W2903hRqYQtgFQLx+wcdFf+bO9/G2zqT9
   W4Cs4G9Z6/rH0aNW/j2YDF7RuwNwubENchw/ZxWD6RyeoMu0TGRbyyjQr
   rlic0Fjy3KgDLzcDb/Gys/QhqpRxI2oLzGCmlVaiDxuTdwRCjnovw6z+X
   Q==;
X-CSE-ConnectionGUID: wOUT1EiFQXuMUL3vu93OgQ==
X-CSE-MsgGUID: IRHBZxxDT5K3LrY8M8sTAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="77128"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="77128"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:21:31 -0800
X-CSE-ConnectionGUID: 9p9a1z2dSS2Okzr98e3r+A==
X-CSE-MsgGUID: 3OyCwRE4SQa603ZkWQa4Sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15255676"
Received: from ettammin-mobl2.ger.corp.intel.com (HELO kekkonen.fi.intel.com) ([10.245.245.33])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 01:21:28 -0800
Received: from punajuuri.localdomain (unknown [192.168.240.130])
	by kekkonen.fi.intel.com (Postfix) with ESMTP id 7667A11F718;
	Wed, 09 Dec 2026 11:21:25 +0200 (EET)
Received: from sailus by punajuuri.localdomain with local (Exim 4.98.2)
	(envelope-from <sakari.ailus@linux.intel.com>)
	id 1xbDjv-000000011NK-3yZr;
	Wed, 09 Dec 2026 11:13:31 +0200
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6 krs, Bertel Jungin Aukio 5, 02600 Espoo
From: Sakari Ailus <sakari.ailus@linux.intel.com>
To: linux-media@vger.kernel.org
Cc: Manik Bajpai <manik.bajpai@intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>,
	Sarang Sapre <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Bingbu Cao <bingbu.cao@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-kernel@vger.kernel.org,
	ribalda@google.com
Subject: [PATCH v4 1/1] media: intel/ipu6: serialize vma_list accesses in the DMA ops
Date: Wed,  9 Dec 2026 11:13:31 +0200
Message-ID: <20261209091331.243607-1-sakari.ailus@linux.intel.com>
X-Mailer: git-send-email 2.47.3
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Manik Bajpai <manik.bajpai@intel.com>

The ipu6 driver's vma_list data structure may be accessed from several
processes simultaneously but there was no attempt made to serialise access
to it. Do that now to avoid possible corruption.

Fixes: 9163d83573e4 ("media: intel/ipu6: add IPU6 DMA mapping API and MMU table")
Cc: stable@vger.kernel.org
Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>
Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
---
 drivers/media/pci/intel/ipu6/ipu6-dma.c | 44 +++++++++++++++----------
 drivers/media/pci/intel/ipu6/ipu6-mmu.c |  2 ++
 drivers/media/pci/intel/ipu6/ipu6-mmu.h |  2 ++
 3 files changed, 30 insertions(+), 18 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-dma.c b/drivers/media/pci/intel/ipu6/ipu6-dma.c
index 90f530a93779..a10bced6a7e8 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-dma.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-dma.c
@@ -4,6 +4,7 @@
  */
 
 #include <linux/cacheflush.h>
+#include <linux/cleanup.h>
 #include <linux/dma-mapping.h>
 #include <linux/iova.h>
 #include <linux/list.h>
@@ -119,15 +120,18 @@ void ipu6_dma_sync_single(struct ipu6_bus_device *sys, dma_addr_t dma_handle,
 	struct vm_info *info;
 	struct ipu6_mmu *mmu = sys->mmu;
 
-	info = get_vm_info(mmu, dma_handle);
-	if (WARN_ON(!info))
-		return;
+	scoped_guard(mutex, &mmu->vma_lock) {
+		info = get_vm_info(mmu, dma_handle);
+		if (WARN_ON(!info))
+			return;
 
-	offset = dma_handle - info->ipu6_iova;
-	if (WARN_ON(size > (info->size - offset)))
-		return;
+		offset = dma_handle - info->ipu6_iova;
+		if (WARN_ON(size > (info->size - offset)))
+			return;
+
+		vaddr = info->vaddr + offset;
+	}
 
-	vaddr = info->vaddr + offset;
 	clflush_cache_range(vaddr, size);
 }
 EXPORT_SYMBOL_NS_GPL(ipu6_dma_sync_single, "INTEL_IPU6");
@@ -215,7 +219,8 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 	info->pages = pages;
 	info->ipu6_iova = *dma_handle;
 	info->size = size;
-	list_add(&info->list, &mmu->vma_list);
+	scoped_guard(mutex, &mmu->vma_lock)
+		list_add(&info->list, &mmu->vma_list);
 
 	return info->vaddr;
 
@@ -255,22 +260,23 @@ void ipu6_dma_free(struct ipu6_bus_device *sys, size_t size, void *vaddr,
 	if (WARN_ON(!iova))
 		return;
 
-	info = get_vm_info(mmu, dma_handle);
-	if (WARN_ON(!info))
-		return;
+	scoped_guard(mutex, &mmu->vma_lock) {
+		info = get_vm_info(mmu, dma_handle);
+		if (WARN_ON(!info))
+			return;
 
-	if (WARN_ON(!info->vaddr))
-		return;
+		if (WARN_ON(!info->vaddr))
+			return;
 
-	if (WARN_ON(!info->pages))
-		return;
+		if (WARN_ON(!info->pages))
+			return;
 
-	list_del(&info->list);
+		list_del(&info->list);
+		pages = info->pages;
+	}
 
 	size = PAGE_ALIGN(size);
 
-	pages = info->pages;
-
 	vunmap(vaddr);
 
 	for (i = 0; i < PHYS_PFN(size); i++) {
@@ -304,6 +310,8 @@ int ipu6_dma_mmap(struct ipu6_bus_device *sys, struct vm_area_struct *vma,
 	size_t i;
 	int ret;
 
+	guard(mutex)(&mmu->vma_lock);
+
 	info = get_vm_info(mmu, iova);
 	if (!info)
 		return -EFAULT;
diff --git a/drivers/media/pci/intel/ipu6/ipu6-mmu.c b/drivers/media/pci/intel/ipu6/ipu6-mmu.c
index 1a564ceb7478..245e1dd99ba0 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.c
@@ -688,6 +688,7 @@ struct ipu6_mmu *ipu6_mmu_init(struct device *dev,
 	mmu->mmid = mmid;
 	mmu->ready = false;
 	INIT_LIST_HEAD(&mmu->vma_list);
+	mutex_init(&mmu->vma_lock);
 	spin_lock_init(&mmu->ready_lock);
 
 	ret = mmu->ops->init_hw_data(mmu, dev, base);
@@ -712,4 +713,5 @@ void ipu6_mmu_cleanup(struct ipu6_mmu *mmu)
 	iova_cache_put();
 	put_iova_domain(&dmap->iovad);
 	kfree(dmap);
+	mutex_destroy(&mmu->vma_lock);
 }
diff --git a/drivers/media/pci/intel/ipu6/ipu6-mmu.h b/drivers/media/pci/intel/ipu6/ipu6-mmu.h
index ff113384c126..1db67f131fba 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.h
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.h
@@ -5,6 +5,7 @@
 #define IPU6_MMU_H
 
 #include <linux/list.h>
+#include <linux/mutex.h>
 #include <linux/spinlock_types.h>
 #include <linux/types.h>
 
@@ -186,6 +187,7 @@ struct ipu6_mmu {
 
 	struct ipu6_dma_mapping *dmap;
 	struct list_head vma_list;
+	struct mutex vma_lock; /* Serialize vma_list add/del/lookup */
 
 	struct page *trash_page;
 	dma_addr_t pci_trash_page; /* IOVA from PCI DMA services (parent) */
-- 
2.47.3

