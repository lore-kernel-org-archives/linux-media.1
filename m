Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391718;
	b=ZlNZgwoJdvP4k/U06pCVgEisknjduFqyRNsAblcC0VompIvCdlO87lfpZEuTNlzU3Qih
	 AysU4bxzT2FGPbO/fEVe9ibaZmV/OtinljEwBNrgpAZLX8gMPHLefKs8EOyxsmMbAcnS6
	 5Ahqjs+EyM1rKyKoYnDyQuAWvsaDDJNqdEmHuD0yweWKhEoqehOJLrqzhx8yVF17cLuV0
	 MtZX+rfeXnJuTA7avJgAQZnsXTgoqNzHo4iuHbigFzMjkhGqziMFUeNTN4n61Hq1pKZRO
	 T6oZr83Kjwjyl86AtrbRlJOkKaUyoD64KaqtIWdgd/RFfh53VQWx1AZtIiqTAjRF9Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391718;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=P2ktpExSs0kWts8A/UvnKhoEnJUSzVJgf3xZbQJZJsI=;
	b=mrGBO9Za1I+GKbvANi5M05rVyf0t84J4rTkFwWX8MTm0epujvTNGI66Tx/nzI0Ng9Ddj
	 GscVOZSinmkcT5JAHbEvREP2lRZGOsxE/OSk8rQ2eSTWXswEMVmsWW69slbWyvNoQCWEs
	 IlHL5B1VQ2ZCs9Ueuh9+9ipVlAeVpXPzoeU+VN6jnL2LuMgMhP3kWJg7mh0IMYI8Gtlg+
	 oZ7TQ4W0alaq9AeASilzOw8vTIOV53QjS91/B+axI/QWmfwgzdsYOdAdrSEyFtd8RqLdu
	 eW2+Vb4enjynWIQPIN0HVHnJ2s/FB1B5rpMofOg4niUeNa3l7YneMSC1D3X43jWz9rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L7FIqQ1+;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37AFC606A322;
	Fri,  4 Dec 2026 13:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37AFC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L7FIqQ1+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796391718; x=1827927718;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=P2ktpExSs0kWts8A/UvnKhoEnJUSzVJgf3xZbQJZJsI=;
  b=L7FIqQ1+fUwzxLPCDaAoxPtiEkRj5PE87u171EORmz4d7yFrtqsFP52l
   vPHo2Eq7CPXX7/C8FYaimdUhDBfeOLft8UXWUZhKBFVhcDKTQexxcVv6F
   yK6GhlWZNB5IdlkRVaSABHJtXuq+FJuYJcPa+yLergircA56nodTCm7UD
   YexXeou0Uxo37m3ZMhal+6soLfJkUdO0TjYoq0N+wgMKPwnBlXb7o3qQm
   rpZ90W8N0dwflUOnWXKA6Hg3wzjtEwaCHOgnnohRz/g210pAGMdxvLPnI
   irVCwC0JKMPBLYAj3y3WmP9Sm+ImHrzPMPe3Q6HYsmCuXkqzcprrpgNQP
   A==;
X-CSE-ConnectionGUID: rOVsrmd1Q3WXCLTehlTKJA==
X-CSE-MsgGUID: OyTUevzuQiOLJTnavNaaEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5237563"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5237563"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:41:57 -0800
X-CSE-ConnectionGUID: Ft3Lel5VRvqJ/TwnW8GizA==
X-CSE-MsgGUID: ZJnKpvpdSvGs5499l5ydmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13888370"
Received: from unknown (HELO pepper.iind.intel.com) ([10.223.20.54])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:41:54 -0800
From: Manik Bajpai <manik.bajpai@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Antti Laakso <antti.laakso@linux.intel.com>
Cc: Sarang Sapre <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Bingbu Cao <bingbu.cao@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	ribalda@google.com
Subject: [PATCH v3] media: intel/ipu6: serialize vma_list accesses in the DMA ops
Date: Fri,  4 Dec 2026 19:11:35 +0530
Message-ID: <20261204134135.1883533-1-manik.bajpai@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axK2yA6jQeV3dZeo@kekkonen.localdomain>
References: <axK2yA6jQeV3dZeo@kekkonen.localdomain>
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

Serialise access to vma_list in struct ipu6_mmu.

Fixes: 9163d83573e4 ("media: intel/ipu6: add IPU6 DMA mapping API and MMU table")
Cc: stable@vger.kernel.org
Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>
---
Changes since v2:
- Call mutex_destroy() on vma_lock in ipu6_mmu_cleanup().
- stable@vger.kernel.org is no longer on the mail Cc; the Cc: stable tag stays in the commit message.

Changes since v1:
- Simplify the commit message.
- Drop the Assisted-by: tag and add Cc: stable.
- Unlock vma_lock before the cache flush in ipu6_dma_sync_single().
- Use guard() and scoped_guard() instead of explicit mutex_lock()/mutex_unlock().

 drivers/media/pci/intel/ipu6/ipu6-dma.c | 44 +++++++++++++++----------
 drivers/media/pci/intel/ipu6/ipu6-mmu.c |  2 ++
 drivers/media/pci/intel/ipu6/ipu6-mmu.h |  2 ++
 3 files changed, 30 insertions(+), 18 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-dma.c b/drivers/media/pci/intel/ipu6/ipu6-dma.c
index 91c3c978387c..e45fd5e10f18 100644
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
index f21f3a1e5356..6dec9e3874c5 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-mmu.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-mmu.c
@@ -689,6 +689,7 @@ struct ipu6_mmu *ipu6_mmu_init(struct device *dev,
 	mmu->mmid = mmid;
 	mmu->ready = false;
 	INIT_LIST_HEAD(&mmu->vma_list);
+	mutex_init(&mmu->vma_lock);
 	spin_lock_init(&mmu->ready_lock);
 
 	ret = mmu->ops->init_hw_data(mmu, dev, base);
@@ -713,4 +714,5 @@ void ipu6_mmu_cleanup(struct ipu6_mmu *mmu)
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

base-commit: 04b69b3a8acc04460cebf03820e2ee1ec77b549b
-- 
2.53.0

