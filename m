Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330597;
	b=lc2JZaeP5p/KEj5K7gqi3EDUyzsKpF6WJyofZ5f9JjVJtDcv9OJO2CtFjNAfu4DoNg13
	 kx6c4DTZdd+p8ZDc3NX41KVSEsqcPXXeOAFU5TABmXAmVsdKbPrDbFQay6RCZS0bBxj+a
	 ctcLQjOd5OsXUmnI9VDpeMk7wM7t4YufF90G5tHE0yu46uS0CDEhoG1O8v6yYh0Dzilzd
	 L2QAg+VIW1qOWXbZlyAaUk1buIQkz8qxYZ2A8P/0l/QD/fEhOQ6pLt92u5+wVPGZhWQ/G
	 WNuH00+wpVbJdzvtT0CBclPEAeOGjOz7V/u6xZugbGpGK4MMq8PA3G9M/QiPzEG6kxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330597;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=x2M5so6ARk+cLejZdceMfIS6WiElUHKwKKBO+5EFZaQ=;
	b=ErWIzWsasT1o4SiGaJvOsbzhYjDC8BH0KY+LWGEmRIv7lZ/jc40uGoH0Qc8412pJleig
	 G7+Tva7CKmcBFJYiw16U+jdDnUpCmTzs0ONLFoP/17Z/43WtQb+7V6d+K7R7r32z1RpOq
	 uSOlR/i8yko47EkatWyiFDOveSwiSlfZS/gNnSzeZKR7P3ULrGj0OtR6xMDWKcunn+gy4
	 a/A8S8fxo/WZvm0lkOnShdFncsK9j2CRMjk+a1GW9yjgFsIDeTZh8/aIpc53uMzKrrEY3
	 CBCU55GcrtKLC3V5NaOQ42IlNcBYgIcoDCvu301nz1o8b632UP1qxiJEcWxZCob2n3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cPwIJn7H;
	arc=none smtp.remote-ip=95.215.58.150
Received: from mta1.migadu.com (out-150.mta1.migadu.com [95.215.58.150])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00FE4606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00FE4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=cPwIJn7H
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330594; v=1; x=1797935394;
 b=cPwIJn7HUSXEHui4gMAcZvZAbzJhDeEw3jqO4kxwezIztxlQIicqtJ8kLxiu/UKInivL/xua
 Ixj99CQ0AQKKUWgZF+cXfShPc0SWEmrPiUTZGn3mavTOmXB4EQU1ZQu0+xTxGB8NBslrtb0m4/W
 v/VI++5c/1S5ZLWCutSVWJn4=
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 699eea163bfa01d6;
	Tue, 15 Dec 2026 10:29:53 +0000
X-Mizu-Trace-ID: 699eea163bfa01d6
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Subject: [PATCH 0/3] iommufd: charge memfd folios to the mapping owner's
 cgroups
Date: Tue, 15 Dec 2026 18:29:36 +0800
Message-Id: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqEMAxA4atI1gZs5wf1KuLC1NTJgFZSHQTx7
 nZ0+S3e2yGyCkeosx2UfxIlTAkmz8B9umlglD4ZbGHfxhYV0hN9UBx59D26QcM6Y0nEj1dJnSE
 HqZyVvWzXtWlvx5W+7Jb/Co7jBDUaOSJ3AAAA
X-Change-ID: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc
To: Gerd Hoffmann <kraxel@redhat.com>, 
 Vivek Kasireddy <vivek.kasireddy@intel.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>, 
 Kevin Tian <kevin.tian@intel.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
 Muchun Song <muchun.song@linux.dev>, Oscar Salvador <osalvador@suse.de>, 
 David Hildenbrand <david@kernel.org>, Hugh Dickins <hughd@google.com>, 
 Baolin Wang <baolin.wang@linux.alibaba.com>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pratyush Yadav <pratyush@kernel.org>, 
 "Gregory Price (Meta)" <gourry@gourry.net>, 
 Dave Airlie <airlied@redhat.com>
Cc: hongfu.li@linux.dev, dri-devel@lists.freedesktop.org, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 iommu@lists.linux.dev, linux-mm@kvack.org, kexec@lists.infradead.org, 
 linux-kernel@vger.kernel.org, Hongfu Li <lihongfu@kylinos.cn>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=2415;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=svldUaFL1/ZAuZXbgz99vfdemgOYBfKBFGFjOpDBJpc=;
 b=LvP7K/OubV3Apvxxob84afotU1yIScO4PaDW5FzHV4krCZDHNDdu43HlGy/2xKHqWOo15/7Sa
 nSCWh6nkZA7DDfuLvAMkjBBBPs3NBUvOeS0Bktfe8iVjjBvdzdhszGK
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

A memfd mapped with IOMMU_IOAS_MAP_FILE remains unpopulated when its
IOAS has no iommu_domain attached. An IOAS that only serves emulated-IOMMU
devices, such as an mdev, has no such domain, so the first access can come
from a kernel thread instead, for example vfio_dma_rw() in the i915 GVT-g
worker.

memfd_alloc_folio() then allocates the missing folios, and the hugetlb
reservation and folio charges resolve their target cgroups from
current->mm. For a kernel thread current->mm is NULL, so the memcg charge
lands in root_mem_cgroup and the hugetlb cgroup charge in the worker's own
hugetlb cgroup (usually root), instead of the mapping owner's cgroups. A
process confined to a hugetlb or memory cgroup can then bypass
hugetlb.<size>.rsvd.max, hugetlb.<size>.max and memory.max.

The series makes the folio charges use the mm that owns the mapping:

Patch 1: passes iopt_pages->source_mm down to the hugetlb reservation
and folio charges.

Patch 2: charges shmem-backed memfd folios to the memcg of the mapping
owner's mm, using a set_active_memcg() scope.

Patch 3: falls back to the root hugetlb cgroup when the mm has no owner,
like get_mem_cgroup_from_mm().

The problem was reproduced with a hugetlb memfd that is sized by
ftruncate() but left unpopulated, mapped with IOMMU_IOAS_MAP_FILE into an
IOAS with no iommu_domain. A small test module attached an iommufd access
and called iommufd_access_rw() from a kernel thread.

---
Hongfu Li (3):
      iommufd: charge memfd folios to the mapping owner's cgroups
      mm/memfd: charge shmem memfd folios to the mapping owner
      mm/hugetlb_cgroup: fall back to root when the mm has no owner

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  9 +++++----
 fs/hugetlbfs/inode.c          |  4 ++--
 include/linux/hugetlb.h       |  9 ++++++---
 include/linux/memfd.h         |  9 +++++++--
 include/linux/mm.h            |  4 ++--
 mm/gup.c                      |  7 ++++---
 mm/hugetlb.c                  |  9 +++++----
 mm/hugetlb_cgroup.c           |  7 +------
 mm/memfd.c                    | 22 +++++++++++++++++-----
 mm/memfd_luo.c                |  4 ++--
 11 files changed, 53 insertions(+), 34 deletions(-)
---
base-commit: fb7215802075673f30f2aefe28ccf4e0dfcf94d4
change-id: 20261209-b4-for-memfd-cgroup-8bbe358ba1bc

Best regards,
--  
Hongfu Li <lihongfu@kylinos.cn>

