Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330667;
	b=u4A1qk2Vd0KehKqSLDcomSVBOND9mJmu5DpVmalO0poLtIE3ioUyAH3TvpVIVULb9E2T
	 /w6ZS/f+yMH+U/Msm1l0cNN2kjIzrpFjHzZ2Qx5hCgR63ppAqZyfKMQWmnKHVPMsxOB6j
	 Srj2+IWcjbQVX48RJ38OOoCPnIuK8AErSCvKX3UTT12+wV9T6o0wQCdzdgchYI89jndaT
	 hKM9IoyYq7NfkcQmkFSkDjjeXdY8nRJDP++XhcsSTkQJHyB2vDqRmC/FWzjtg6MC1RE0W
	 B5rIBxB3GcKO0yTKkpXZEsOiIwd8rRLWNaG20iXg/EUloUQEEz623V6JLpj41wsWqdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330667;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=bbBUWyzBME80CqICLHE+NSUtqOb//rkseijNf0ho5VI=;
	b=f12SMQrRZ966NjOqMSOezcQt/Vzxrqu5Xj/vYKYE9Ioz4oMdfEom3GmhEsbpN/29oiHb
	 ZW4XmuC4OqvauRhPIIXqLSX2lCxeW1DQjPqH18L58UFs+lYvco3Obl3YDS+6tjSBvMWO6
	 Ja++mKWhu5OfKFRDnFgNmp7o5zUMgvwXTgdZlUxyIDFHTNNOWH7M280hyQp77aCgzQIAk
	 zlEWB2DKUOf5v3JRftoHV2CqVYXxnfcEBfD4bQGHk/cZgzxRDWCM2DLMe/d9BZErrzIJv
	 +0O72luVYPWYa7rj/DLum2HAX9NFFCocJyi8/XXuJkVLX8A0xikOJtePlLU7fBfqTjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a1b7NTTH;
	arc=none smtp.remote-ip=91.218.175.24
Received: from mta0.migadu.com (out-24.mta0.migadu.com [91.218.175.24])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41D7C606A324
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 10:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41D7C606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=a1b7NTTH
X-Envelope-To: linux-media@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=/IDlpU36lyJT95bX+RgLqcebJW+dRX0oMu+R6gpXmhQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797330665; v=1; x=1797935465;
 b=a1b7NTTHkXvMdgUB8eqtTZAVgKO7Ly6D0zExsZ+p9yzV24XZFOL4DBRnxBsWEKH7oZQT5cKl
 DDSlBjmTUxNNIyleHQgv7nJZHvzZt/0jn6+z++QXId2zmPdI6OaozbDwBuZqmNRX234k8f42pwZ
 LVs/mhAAOO22xMDPyAmp2oB4=
X-Envelope-To: linux-media@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 45e68bae0576a9c0;
	Tue, 15 Dec 2026 10:30:38 +0000
X-Mizu-Trace-ID: 45e68bae0576a9c0
X-Migadu-Flow: FLOW_OUT
From: Hongfu Li <hongfu.li@linux.dev>
Date: Tue, 15 Dec 2026 18:29:39 +0800
Subject: [PATCH 3/3] mm/hugetlb_cgroup: fall back to root when the mm has
 no owner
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
Message-Id: <20261215-b4-for-memfd-cgroup-v1-3-124d43ed4e63@kylinos.cn>
References: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
In-Reply-To: <20261215-b4-for-memfd-cgroup-v1-0-124d43ed4e63@kylinos.cn>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797330584; l=1977;
 i=lihongfu@kylinos.cn; s=20260915; h=from:subject:message-id;
 bh=gPRe4z7KAudLuvh51LycXjlNsi7gOuuJ/gWFo2tEZ54=;
 b=IBYo14jhzIH+LjuWmRoqRDEKoPZTDIEMvUygNKn/f/zNtYs6hJFtFOg0xaSdABEt4M747/Cmg
 qbROWmtC0lxDdEkFDKS+Kz4Md21/PlxPKpnqYdeTUjuAorve7YiFTdh
X-Developer-Key: i=lihongfu@kylinos.cn; a=ed25519;
 pk=rUpDSpB3neoNZRlGG6dHlFb3RepiJakcev+ucyqaZzw=

From: Hongfu Li <lihongfu@kylinos.cn>

When the mm has no owner, hugetlb_cgroup_from_mm() returns NULL and
__hugetlb_cgroup_charge_cgroup() fails with -ENOMEM.
mm_update_next_owner() clears mm->owner when the owner exits or execs
and no other task can take over the mm. The mm_struct can still outlive
its owner because other references keep it alive: iommufd records the mm
that set up an IOMMU_IOAS_MAP_FILE mapping in iopt_pages->source_mm,
held with mmgrab(), and passes it to the allocation when a kernel thread
populates the mapping. The mapping can outlive the process that created
it, for example when that process exits after the iommufd and mdev fds
were inherited or passed to another process, or when it execs with those
fds still open, leaving source_mm without an owner.

For such a mapping, the charge would fail with -ENOMEM even though the
mapping can still be used. Fall back to root_h_cgroup for the hugetlb
cgroup charge, and drop the now unreachable NULL check in
__hugetlb_cgroup_charge_cgroup().

Signed-off-by: Hongfu Li <lihongfu@kylinos.cn>
---
 mm/hugetlb_cgroup.c | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/mm/hugetlb_cgroup.c b/mm/hugetlb_cgroup.c
index 67446ad41757..51a62f4c4f09 100644
--- a/mm/hugetlb_cgroup.c
+++ b/mm/hugetlb_cgroup.c
@@ -292,7 +292,7 @@ static struct hugetlb_cgroup *hugetlb_cgroup_from_mm(struct mm_struct *mm)
 	if (mm)
 		task = rcu_dereference(mm->owner);
 #endif
-	return task ? hugetlb_cgroup_from_task(task) : NULL;
+	return task ? hugetlb_cgroup_from_task(task) : root_h_cgroup;
 }
 
 static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
@@ -307,11 +307,6 @@ static int __hugetlb_cgroup_charge_cgroup(int idx, unsigned long nr_pages,
 again:
 	rcu_read_lock();
 	h_cg = hugetlb_cgroup_from_mm(mm);
-	if (!h_cg) {
-		rcu_read_unlock();
-		ret = -ENOMEM;
-		goto done;
-	}
 	if (!css_tryget(&h_cg->css)) {
 		rcu_read_unlock();
 		goto again;

-- 
2.54.0

