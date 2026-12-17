Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530719;
	b=A6eZcQPmkdIZiIKXTu2LHAAzvRu/jMZxRvqMB65+wFms9qIiRxM2IACwav46XX9lUSL6
	 v+30ab8YmefFIIKlCR5NhGC+MQbWq3sExtqzMpeI3mQXufxC06TJZVgYqpumN0gSwDNSD
	 FTAJ62ipGF4jgI1Pvn5XnpfAgBmDXptvE76m+V7Q4myu50ymXXS1d+YyxcBRw74wXa/9n
	 gPM3Jn+fo8UVBO1yMokuaZxgrjnFLGeNqsJGbWXrx6+p/BJsyHkIlWsGovARhlq++Aawk
	 /r0Kn3gcAnn28IqPxvYtruSyV96iFtZzaO+/k85Cqp/AQideO0r4VfdFKzD5lF3wXPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Xk0COAo4geCjmoXDGUqZgzNTH1RzXOW1SVh+TzGDfPQ=;
	b=n7e8S+yS49oGyIC3ZeOUxaV3pHQ3QAhHTGLsYL+AIgSczCBjUczdy62bEtABhsk3xbHV
	 FGOpfBJOX0QHkg130YBExFAB8cN5UjE6kaZTMhDR9ViqtDZKGLcfLff6hh3ywSLWVYxXz
	 puclizSt1qbdISjyswmuKDCuzuYrhoRq6if/e9QHmubOttEScrqhiJsz3Ng5EiMiisOgA
	 4VtpO0yS1odX7R/uwpvbBshdHMe3H7CM8J914eUwnhwOt+yIRoy79hJSu6cflWUE5dcom
	 2SgM8cCz4h1Anr42wN0wtLnzheA/rq9EyzTDT/YTwEyIHW9vpw8iqdgJ5uZ1IQ6TOEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpB7arIj;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 815A4606A31D;
	Thu, 17 Dec 2026 18:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 815A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KpB7arIj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797530719; x=1829066719;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Xk0COAo4geCjmoXDGUqZgzNTH1RzXOW1SVh+TzGDfPQ=;
  b=KpB7arIjDlMjE9J+jelNvo3jrkqjcer7GwrAu1c8uy+iBP77UdqfGmZS
   3jb2zGsQblEmMI972TrVpGS+QLC9ZrvqiFy87watcNgMjudc69IcdzUoY
   MqKp17d8treTZDu0DevSn4/6Q2avphiMQOSHsSYIZ04c97XHS3IdlgqAA
   d/+UwNEwmoeZ5XSQnKFbcUUEXxIQfJfKqdmnDW0/oGuAoOngZpwDIMyyY
   V19i7+ZPvw5XIwacc35VH0kt57L/iHJdJWIsT+5T08u+DoCW03puvF0N3
   CFSTY7bhoG6EfdVX/1IQVV5n54zgAhVbjN4QvP3f6hqG4gvqMDS3TNWhw
   w==;
X-CSE-ConnectionGUID: BSaafU6oR3Cd74fnU6/9kQ==
X-CSE-MsgGUID: kki9FTpiQEWcNG5Z1xjK/g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6689111"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6689111"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:05:18 -0800
X-CSE-ConnectionGUID: cUFjHNOdSjqkcA04aX8vNQ==
X-CSE-MsgGUID: rBESipmdRDCiFOvPRuyBSw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17739956"
Received: from unknown (HELO pepper.iind.intel.com) ([10.223.20.54])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 10:05:15 -0800
From: Manik Bajpai <manik.bajpai@intel.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Antti Laakso <antti.laakso@linux.intel.com>,
	Bingbu Cao <bingbu.cao@intel.com>,
	Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Sapre,
	Sarang <sarang.sapre@intel.com>,
	Divyamani Tripathi <divyamani.tripathi@intel.com>,
	Manik Bajpai <manik.bajpai@intel.com>
Subject: [PATCH] media: ipu6: Fix the teardown order in ipu6_dma_free()
Date: Thu, 17 Dec 2026 23:34:59 +0530
Message-ID: <20261217180505.3871428-1-manik.bajpai@intel.com>
X-Mailer: git-send-email 2.53.0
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

ipu6_dma_free() unmaps the VT-d mapping of each page before clearing the
IPU MMU entries, and invalidates the IPU MMU TLB only after freeing the
pages. The ISP can still reach the buffer through stale entries, so it
may write through a recycled VT-d address or into freed pages. The
out_unmap error path of ipu6_dma_alloc() has the same order.

Clear the IPU MMU entries and invalidate the TLB first, then drop the
VT-d mappings and free the pages, as ipu6_dma_unmap_sg() does. Record
the VT-d addresses in struct vm_info when mapping and unmap from that
copy instead of reading them back from the page table. Take the size
from vm_info instead of the caller.

Fixes: 9163d83573e4 ("media: intel/ipu6: add IPU6 DMA mapping API and MMU table")
Signed-off-by: Manik Bajpai <manik.bajpai@intel.com>
---
Applies on top of 870d766e7558 ("media: intel/ipu6: serialize vma_list accesses in
the DMA ops"), which this patch builds on (it takes the data it needs from
struct vm_info under vma_lock). Built with VIDEO_INTEL_IPU6=m, W=1; not run
on hardware.

 drivers/media/pci/intel/ipu6/ipu6-dma.c | 53 +++++++++++++++----------
 1 file changed, 31 insertions(+), 22 deletions(-)

diff --git a/drivers/media/pci/intel/ipu6/ipu6-dma.c b/drivers/media/pci/intel/ipu6/ipu6-dma.c
index e45fd5e10f18..001449548963 100644
--- a/drivers/media/pci/intel/ipu6/ipu6-dma.c
+++ b/drivers/media/pci/intel/ipu6/ipu6-dma.c
@@ -22,6 +22,7 @@
 struct vm_info {
 	struct list_head list;
 	struct page **pages;
+	dma_addr_t *pci_addrs;
 	dma_addr_t ipu6_iova;
 	void *vaddr;
 	unsigned long size;
@@ -159,7 +160,7 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 {
 	struct device *dev = &sys->auxdev.dev;
 	struct pci_dev *pdev = sys->isp->pdev;
-	dma_addr_t pci_dma_addr, ipu6_iova;
+	dma_addr_t pci_dma_addr, *pci_addrs;
 	struct ipu6_mmu *mmu = sys->mmu;
 	struct vm_info *info;
 	unsigned long count;
@@ -184,6 +185,10 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 	if (!pages)
 		goto out_free_iova;
 
+	pci_addrs = kvmalloc_array(count, sizeof(*pci_addrs), GFP_KERNEL);
+	if (!pci_addrs)
+		goto out_free_pages;
+
 	dev_dbg(dev, "dma_alloc: size %zu iova low pfn %lu, high pfn %lu\n",
 		size, iova->pfn_lo, iova->pfn_hi);
 	for (i = 0; iova->pfn_lo + i <= iova->pfn_hi; i++) {
@@ -196,6 +201,7 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 			dev_err(dev, "pci_dma_mapping for page[%d] failed", i);
 			goto out_unmap;
 		}
+		pci_addrs[i] = pci_dma_addr;
 
 		ret = ipu6_mmu_map(mmu->dmap->mmu_info,
 				   PFN_PHYS(iova->pfn_lo + i), pci_dma_addr,
@@ -217,6 +223,7 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 	*dma_handle = PFN_PHYS(iova->pfn_lo);
 
 	info->pages = pages;
+	info->pci_addrs = pci_addrs;
 	info->ipu6_iova = *dma_handle;
 	info->size = size;
 	scoped_guard(mutex, &mmu->vma_lock)
@@ -225,16 +232,18 @@ void *ipu6_dma_alloc(struct ipu6_bus_device *sys, size_t size,
 	return info->vaddr;
 
 out_unmap:
-	while (i--) {
-		ipu6_iova = PFN_PHYS(iova->pfn_lo + i);
-		pci_dma_addr = ipu6_mmu_iova_to_phys(mmu->dmap->mmu_info,
-						     ipu6_iova);
-		dma_unmap_page_attrs(&pdev->dev, pci_dma_addr, PAGE_SIZE,
-				     DMA_BIDIRECTIONAL, attrs);
-
-		ipu6_mmu_unmap(mmu->dmap->mmu_info, ipu6_iova, PAGE_SIZE);
+	if (i) {
+		ipu6_mmu_unmap(mmu->dmap->mmu_info, PFN_PHYS(iova->pfn_lo),
+			       PFN_PHYS(i));
+		mmu->ops->tlb_invalidate(mmu);
+		while (i--)
+			dma_unmap_page_attrs(&pdev->dev, pci_addrs[i], PAGE_SIZE,
+					     DMA_BIDIRECTIONAL, attrs);
 	}
 
+	kvfree(pci_addrs);
+
+out_free_pages:
 	__free_buffer(pages, size, attrs);
 
 out_free_iova:
@@ -252,7 +261,7 @@ void ipu6_dma_free(struct ipu6_bus_device *sys, size_t size, void *vaddr,
 	struct ipu6_mmu *mmu = sys->mmu;
 	struct pci_dev *pdev = sys->isp->pdev;
 	struct iova *iova = find_iova(&mmu->dmap->iovad, PHYS_PFN(dma_handle));
-	dma_addr_t pci_dma_addr, ipu6_iova;
+	dma_addr_t *pci_addrs;
 	struct vm_info *info;
 	struct page **pages;
 	unsigned int i;
@@ -271,28 +280,28 @@ void ipu6_dma_free(struct ipu6_bus_device *sys, size_t size, void *vaddr,
 		if (WARN_ON(!info->pages))
 			return;
 
+		if (WARN_ON(!info->pci_addrs))
+			return;
+
 		list_del(&info->list);
 		pages = info->pages;
+		pci_addrs = info->pci_addrs;
+		size = info->size;
 	}
 
-	size = PAGE_ALIGN(size);
-
 	vunmap(vaddr);
 
-	for (i = 0; i < PHYS_PFN(size); i++) {
-		ipu6_iova = PFN_PHYS(iova->pfn_lo + i);
-		pci_dma_addr = ipu6_mmu_iova_to_phys(mmu->dmap->mmu_info,
-						     ipu6_iova);
-		dma_unmap_page_attrs(&pdev->dev, pci_dma_addr, PAGE_SIZE,
-				     DMA_BIDIRECTIONAL, attrs);
-	}
-
+	/* The ISP must not reach the buffer once its host mappings and pages go. */
 	ipu6_mmu_unmap(mmu->dmap->mmu_info, PFN_PHYS(iova->pfn_lo),
 		       PFN_PHYS(iova_size(iova)));
+	mmu->ops->tlb_invalidate(mmu);
 
-	__free_buffer(pages, size, attrs);
+	for (i = 0; i < PHYS_PFN(size); i++)
+		dma_unmap_page_attrs(&pdev->dev, pci_addrs[i], PAGE_SIZE,
+				     DMA_BIDIRECTIONAL, attrs);
 
-	mmu->ops->tlb_invalidate(mmu);
+	kvfree(pci_addrs);
+	__free_buffer(pages, size, attrs);
 
 	__free_iova(&mmu->dmap->iovad, iova);
 
-- 
2.53.0

