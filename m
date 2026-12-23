Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798040379;
	b=3nXD2wgyORdghWsjMU2dx1MB0q1lttCcv9NOBgtolcE+S62xpi/iXvZ02BDBoN+6pF/U
	 eGtOywEZULDqKbjPX4BB7vTk7CrV726PhhPBkqehV6z8ha3QlW6kLQ3XsTXL7sI6bxJS1
	 mO1H9ZUCZtmaJwKKNHV4fz3QfUOC8afjzzapsn5ymiJLipbfOwSeYrc89IYWKyQcuegWx
	 z61z7ZTjNVhjCWRWOS9wET0hI+eGfs+bokdIE8IR5QKb/ol1gMDuuJAUaXc5wAIGZYMFC
	 oInUMdE8fV07gjZW3zB1wdw5mmrXWOeGlDox2ZpDmZnwF+0JGjOOB712/8MXI4P/6ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798040379;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yDA/4nj56gBfDhCFN9uCrVNX3rL9ZOu3WK2lrsPXRyw=;
	b=12TvMwMWtOo5pOujtyKJhLzfp9v6HBO7W5+Sjej+4TkLQg5VM5IkXGnN5WlRW8t08DSu
	 hvm8BiztW/UsuLVHrrcGMCj9lmhY54WCDE/FWjb40IacG2UJSFAZPzMARkFYRPT9+DXRR
	 P+J6Q3dN44Y4GtP8ZcsxTEMz+BcfJraPPNuFT2aVscCSwmRyF9CCHZYdFgJDf2i9+uv+/
	 KZ9pHT/R0+kt8JYFeQMv69egDUBPYCzuBfmj3q+HSQsII8Mx1fl8nAlpZjdb1FKLqv7tK
	 hYqfjn44G9gPaFV868yC7JOAbd2B6uOzrMNKtIBzm5dazP7Db+6i1N467mZIkyXfzxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2ByzxPw;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81266606A31A
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 15:39:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81266606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E2ByzxPw
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3bb815fec7bso921684a91.2
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 07:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798040378; x=1798645178; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yDA/4nj56gBfDhCFN9uCrVNX3rL9ZOu3WK2lrsPXRyw=;
        b=E2ByzxPwxkpCgSsmfmAlU61cTXdRVEB9mcSeVbtc8whTX9Fn4WTE+gtKyHAFcnSFyb
         tjXtxcs585Ulxh9x6LnuxISwk63F8Cl2WneZvLdXDfsKW9c3cDMwYDLvFLFann46TCft
         eiTzvV/9YU1iQw1k4enKBGqrDPw9q4gjt3m+pp9VhG9ETf58tijWu5m6WtO/NLVgJkLi
         9o5oCc/5TnAJ5dMC1ScF928PfTx1nUUg/z/hEXJvBbF2HwFuzBVGsUzPoU/UdT//XG+9
         00M5dyHfiRjwfl7O89qhX40/96q6mDYHluEfSgh+TWnVZoSw899D+PeSxpCNpLETxlnU
         aAag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798040378; x=1798645178;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yDA/4nj56gBfDhCFN9uCrVNX3rL9ZOu3WK2lrsPXRyw=;
        b=JoxjpRUi0RZ1TBmpQtrI/+t03PbayovIs5bXPCy2DagWS4Nr3pOoHCreLfRfQmhAF9
         FtZvZLxTaG884pmo6XRynDOf1PFio3J3KeniYBiifKqxyXg2X08rbGXAMyUGgii+6gZK
         7Z8R+C4hap/ETd6e7Kamq0yZ5H+A/qNTjsAiPFcMyyvli8R/uA9hoTF6KiET2/pfLvuR
         JqitoWiIgMMj3AMzsZfJnxC1Wv2goLKDSsJWMAxsb8BK/w1ytDkomt9KstXB0RdRBB8v
         Y/38JWS3QChx4H90iGQ66L8/FCWC61ai0RmRKjZAHfBF01aIt7MyXhfGJxvGLx5QagB4
         /cIw==
X-Forwarded-Encrypted: i=1; AL+hErEHMVKCik8tu7or+n9Cuztr2RzskbZC5F8cp5CRybySbwJxPtDm/tdyFJlRvpmNt47a9ul0NHXF1ZVRIQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGzwarF0cQUtRbWkpFerrRK8EN8wPkEbhEnhk6dNlxmYoLNKlvB
	jIDp+dSyGxVCyUaznQB2I0DWaxj6l+Lo8OW3vRBD/x1w0RcWRocnOPgp
X-Gm-Gg: AZFdTZecuqKDXGIjf0fvBPwV+KkPq67gLDGrWjp1IbeiPAZiUZhJeQPRPfSMn0qEtzp
	HEdMyho45YgL3YG0BlbuUA9ZBnBaoxGvfrdKNmg1UgKlUGm23nA8dvod7akhhYnO0ugAkhY4vcz
	jg4cWVGpmkasLf98TuYxdoetFGS+AhLphgUx185Kpyb0jSObK4jclMennFzgrSFwaFkJgSAb8DK
	wvKO0dimxcKo0gedseGS0YU4eEi1QfMhQ7XJmowMFNIZv+yhVVp/UMpU+fCi0Ifj65+pH4NGIlj
	wTt9I2De0M3h8xHbRWqL+3dVtNfa9AqfS7tFldFXEdIZ48WPh/YCw8aHTxxvUmu0coJbQ7OY9rZ
	OjYZNonbZXg9VTq7jq/XSJTXOReguCoGk2Oi8HvNxeVxHus1j1zPMkih3VE+yKICtlBd7dgrwGY
	3F3bN8AxlRDvNOybh9tnckN3NHZQcjw5e6ejkecRoYNmsY2P7V/ug4jgsGEqeguhm/XYsk6jB2l
	X7JoVX0Japo+ocjmC8svNCNVCwmmQ7w3J/QhilmyXzsf/tPSGp8i7Yyzoafz42/+kXETz9S6Fqf
	OfcBerIcNYGNX7D8E7l267xU35tYjo0N4hALrQY2Yan4OfSEy5U=
X-Received: by 2002:a17:90b:5806:b0:3ac:9e5e:d195 with SMTP id 98e67ed59e1d1-3bbbb7dc441mr4568073a91.61.1798040377596;
        Wed, 23 Dec 2026 07:39:37 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18c8::278:49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm22978650a91.1.2026.12.23.07.39.25
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 07:39:37 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v4] mm/gup: check write access in memfd_pin_folios()
Date: Wed, 23 Dec 2026 23:39:14 +0800
Message-ID: <20261223153916.31285-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
checking that its caller may write to them. udmabuf and a writable
IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
checks that the file is open for writing, and iommufd ignores the write
seals.

Pin for writing unless the caller passes MEMFD_PIN_READONLY, and apply
the checks of a new shared mapping: EACCES if the file is not open for
reading, and for a writable pin also EACCES if it is not open for
writing or is append-only, and EPERM if it is sealed against writing.
For a writable pin, i_mmap_writable stays raised for the duration of
the call, so F_SEAL_WRITE cannot be added before the folios are pinned.
After that, memfd_add_seals() sees the pins.

A caller that leaves the flag out gets the write checks, so forgetting
it cannot skip them. udmabuf exports a dma-buf that its importers may
write, and passes no flag. iommufd passes MEMFD_PIN_READONLY for a
mapping without IOMMU_IOAS_MAP_WRITEABLE, so QEMU can still map a
read-only memory backend, which it does with IOMMU_IOAS_MAP_FILE for
every shared, fd-backed RAM block.

memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
its own references to hand the contents to the next kernel and never
writes through them.

Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
there, where Jason Gunthorpe asked for the check to live in
memfd_pin_folios(). David Hildenbrand and Christian König asked for
every pin to count as a write.

The udmabuf case was found with the AI coding assistant Claude, which
was also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Suggested-by: Christian König <christian.koenig@amd.com>
Acked-by: Christian König <christian.koenig@amd.com>
Cc: stable@vger.kernel.org # 6.11.x
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
Resent with the lists on Cc; the first copy reached only the To:
recipients.

v4:
- MEMFD_PIN_READONLY, a __bitwise flag. iommufd passes it for a mapping
  without IOMMU_IOAS_MAP_WRITEABLE, so a read-only mapping of a file
  that is not open for writing, is append-only or is write-sealed works
  again (Jason, Sashiko). Every other pin is still checked as a write,
  so a caller that leaves the flag out gets the checks
- a file not open for reading is refused for both kinds of pin
- Christian's Acked-by kept: udmabuf behaves as in v3
- rebased on next-20261221
- v3: https://lore.kernel.org/all/20261216181137.9736-1-dingf3ng@gmail.com/
- v2: https://lore.kernel.org/all/20261215142008.23424-1-dingf3ng@gmail.com/
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Based on next-20261221 and tested in QEMU. The udmabuf and iommufd
selftests give the same results with and without the patch: udmabuf
passes tests 1 to 5 and stops in the hugetlb test, and iommufd passes
236 tests, every file mapping test among them, and fails 5
(area_auto_iova in four variants and reserved_overflow).

I have more tests, which I can send privately. udmabuf refuses a file
not open for reading, a file not open for writing and an append-only
memfd with EACCES. For a writable mapping, iommufd refuses a read-only
file with EACCES and a file sealed with F_SEAL_FUTURE_WRITE or
F_SEAL_WRITE with EPERM, and it maps both files readable. F_SEAL_WRITE
fails with EBUSY while a writable mapping pins the file. All pass with
the patch. Without it, the udmabuf cases and the iommufd file tests
fail.

QEMU 11.1.4, in a guest with an emulated Intel IOMMU, starts with

  -object memory-backend-file,id=dimm,mem-path=/dev/shm/dimm,size=64M,share=on,readonly=on
  -device pc-dimm,memdev=dimm
  -object iommufd,id=fd0 -device vfio-pci,host=...,iommufd=fd0

with and without the patch. With v3 on v7.4-rc7 it fails to start,
because IOMMU_IOAS_MAP_FILE returns EACCES.

The check runs at pin time, so on an IOAS without a domain
IOMMU_IOAS_MAP_FILE still succeeds for a file a writable mapping
refuses, and the error comes when a domain is attached. An error from
the ioctl itself would need a separate check in iommufd.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different fix there.

 drivers/dma-buf/udmabuf.c     |  2 +-
 drivers/iommu/iommufd/pages.c |  6 +++++-
 include/linux/mm.h            |  8 ++++++-
 mm/gup.c                      | 40 ++++++++++++++++++++++++++++++++++-
 4 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 500e7c7..30f4a6c 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -321,7 +321,7 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
 
 	pgcnt = size >> PAGE_SHIFT;
 	end = start + (pgcnt << PAGE_SHIFT) - 1;
-	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
+	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff, 0);
 	if (nr_folios <= 0)
 		return nr_folios ? nr_folios : -EINVAL;
 
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index 7187a3f..fa23fa9 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	memfd_pin_flags_t pin_flags = 0;
+
+	if (!(user->gup_flags & FOLL_WRITE))
+		pin_flags |= MEMFD_PIN_READONLY;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, pin_flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..4a26907 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,15 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+typedef unsigned int __bitwise memfd_pin_flags_t;
+
+/* The pinned folios are only read. */
+#define MEMFD_PIN_READONLY	((__force memfd_pin_flags_t)(1 << 0))
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, memfd_pin_flags_t pin_flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..2ec3536 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,6 +3598,28 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
+/*
+ * Applies the access and seal checks of a new shared mapping of @memfd. For a
+ * writable one, i_mmap_writable is raised, so F_SEAL_WRITE cannot be added
+ * until the caller lowers it with mapping_unmap_writable(). After that,
+ * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
+ */
+static int memfd_pin_access(struct file *memfd, bool writable)
+{
+	int seals;
+
+	if (!(memfd->f_mode & FMODE_READ))
+		return -EACCES;
+	if (!writable)
+		return 0;
+	if (!(memfd->f_mode & FMODE_WRITE) || IS_APPEND(file_inode(memfd)))
+		return -EACCES;
+	seals = memfd_get_seals(memfd);
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
 /**
  * memfd_pin_folios() - pin folios associated with a memfd
  * @memfd:      the memfd whose folios are to be pinned
@@ -3606,6 +3628,7 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * @folios:     array that receives pointers to the folios pinned
  * @max_folios: maximum number of entries in @folios
  * @offset:     the offset into the first folio
+ * @pin_flags:  MEMFD_PIN_READONLY if the folios are only read, or 0
  *
  * Attempt to pin folios associated with a memfd in the contiguous range
  * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
@@ -3620,14 +3643,21 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * The rules of a new shared mapping apply, and the folios are pinned for
+ * writing unless @pin_flags has MEMFD_PIN_READONLY. The call fails with
+ * -EACCES if @memfd is not open for reading or, for writing, is not open for
+ * writing or is append-only, and with -EPERM if it is to be written and is
+ * sealed against writing.
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
  */
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+		      pgoff_t *offset, memfd_pin_flags_t pin_flags)
 {
+	bool writable = !(pin_flags & MEMFD_PIN_READONLY);
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
 	pgoff_t start_idx, end_idx, retry_idx;
@@ -3648,6 +3678,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	ret = memfd_pin_access(memfd, writable);
+	if (ret)
+		return ret;
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3746,10 +3780,14 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	} while (ret == -EAGAIN);
 
 	memalloc_pin_restore(flags);
+	if (writable)
+		mapping_unmap_writable(memfd->f_mapping);
 	return ret ? ret : nr_folios;
 err:
 	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+	if (writable)
+		mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1

