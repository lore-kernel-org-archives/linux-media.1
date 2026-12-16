Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444727;
	b=dMhFY81BCz2+EQV8nt+0pB57yu8z+gIrOTG31RcjFsCZqa4Gm91HdoNek7c37qgm9r7R
	 3heIFy+rLEQF5VLEK92rZIwyycjTM2394jF+70skYvT/oBfWe2kEtvqoSOKWcJH1l0wU5
	 YuhVy15YpnyXuEUMYLECWuIVL9pGm0jzcdC3KSfQGGpF2RkB+VnKxleW0U7snOyMnbY6a
	 ZVHzKNieDWdirhUiYFd1YLkcEHnRfS5S32OFUyM2t6uCF+Fh+JGPKDMm0z6eznyeJN6Jk
	 mFeXQjYJlqJLzFeFNLL5A/2aIT1qRviE/TO16UEzZ31Ck8y2pDlYsTLqIxoH/n8qMtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444727;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
	b=aHpMo6+BMyzaSDvAej7VszIJlXpJ6g9DfQmW61RKw3OZcL7qP3/VsSNR2IrSfZ5MBpnc
	 TacnQtMRKDoVW0XEQQLi8KcKsNumq7RykQRPL9X912xZFOpDM7PYZM8q/6jCoYUz91p2a
	 Y0w2sL4kWuB/l0W68l7piWhaQjYP/fZ7FT/kygfOXPi5GtV7pbXh0UfEWijgBTeg1jvw7
	 pDf+VQ6qpIQU4epX8QEQrjWFFA0wT/3/vYdkLO8bblUiesdFB/bSfRZel1XXdNoz3yTaO
	 mjtwXfsE5V/naW8m7i3yM9tHpPTtFNhoyGqXb4ifLs1XC2CbUYObErGQmwDXoUiHT1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3+eAfkN;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F6B3606A6A9
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 18:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F6B3606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k3+eAfkN
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so251298a12.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 10:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444717; x=1798049517; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
        b=k3+eAfkNXB/gXgcxEQKYc6XfZd7R6kqd2SNcbc3W1sWb4YQOs77bDPiuysCvkwRata
         aYcsp+nU2guLo46aObqQhR4mEiVbCi9ytn6gAv7Cz6Xv2YcHhKMHJtqYM4mW8tHxDy4j
         GEXja+SwXjsw5j7Urv2yf4yNYpxT8M3nENMhB2F97h+wydFcyAmrYvfsobUt2NujgULe
         jRPjw12u2BLZKchlpDIydVtJRsbcOggXLa0AnJsPupEZjtjSUixdNjsTjTIjpNMeh4rg
         leNUAqjKZAb3u2YOYVVzHiyXAKCYC/ba5/7h/9bUrjUqxksQmJ3bo6tqpu35bH+Brzub
         Fh+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444717; x=1798049517;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
        b=J2ZCYHxCL4DmuvZi9JppBwOCdZrYlDBhXSJqv97F4W3nZ349xwYzMYKwKXzQT+4kjy
         Reb5orBfRhhAZezxz0elpW8oPXp7J+u5PsAujmIUqXZBIf6v/xskBNfUuPFZUtrPm47e
         VcZP5SnF+i8MgiWa3v40NCPh82ggPYl4cc7VzpU1va2wYa9S6y7yjJ3r7pQ/JHhn+dhO
         LDlIrLTpW+e807h2a9lJONgAO6xkfZhESRgeXTf5KXchYlhrbwXj4Gqbd35wEq3m0bAC
         pAsSiiZyAMejcPjCgowRX1dtGBYd2vlYu/frHqgCEvIXadI+gKLwlUYl55C5m2mk5A/R
         zo9A==
X-Forwarded-Encrypted: i=1; AL+hErHglECgIv4G/FXA2MAWW5XZOE9ENQ1HgCpiPpIY3zhsImndIcDeLYjC85kvDnAMFdsvV2jpFvPx5A7PJQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHWHrslMb19wsZfaaX0/BEL94hDPZCE21stPXW9DwF1oN6Gpndg
	ZNO/F0TJfA8Wvoukj42Z/cGYHhGqNpzFKSGw1q2qlo3yWv7q8xQPRC5Emm9lBK/P1bU=
X-Gm-Gg: AZFdTZcAgn+4/phbovZRCXRUzYW65bz+Z3ytO+4XIX9HgLdhV7WLGB+AAPVQls+HCoP
	updHnTjbq2KKcmJq1doaivXEq+Tn7srHB+XiDn/em8maNBH8MaQvIRc7Z5Nl4D7zavcdBhxYbFM
	2zluKgyDwNSETpzLSDAOoMzwSKZdbRIBcHjrdzU6V+l2hCjw1zMBNLZMj3B9TJgX1/ChTcOZw3o
	eLw4fWixVFtCNyIN9prP++gYzoFh16J+kxw6ytYmQQrTo7gMFmWq029rTHuD3aT7GWlf5HKa0xL
	h6DJO7s/7s8SoTfNZS4XBLQ1KZ7NnkkFndr8ZiH5pxYAe/Mal8Eg40eDeePA7GWr0Hs1meh/f1S
	VrrLrG0ahZ/mrN/NpJ5UKb3K3hsYSFfpt6RfsUwBTCBdyQuj8B7s06MM/n2o7LRw4jnhauPzdr5
	paMa8DsQyaoqizMOJq31cAcRazqBOQf+VgAIkj2HvkWgD8OSVdYkBZaiaSI+YRCT85rsm0VaSLQ
	WjJqV8PdD3uQCW4Bx6xTQWl4d+1RqPVVeidOSd4zrnan8Jpj9pwrUSLmPb5FxesYFazFRCZd8OF
	+QJdVkT+o7kyQzEZDQbnGtdQBFRfWJ4qGWaQJYZbVM+klJpc
X-Received: by 2002:a17:90b:1c07:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b94c96d77bmr2798874a91.21.1797444716492;
        Wed, 16 Dec 2026 10:11:56 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25cd::3c4:16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm11611360a91.13.2026.12.16.10.11.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 10:11:56 -0800 (PST)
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
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Date: Thu, 17 Dec 2026 02:11:36 +0800
Message-ID: <20261216181137.9736-1-dingf3ng@gmail.com>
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

Treat every pin as a write and apply the checks of a new shared writable
mapping: EACCES if the file is not open for reading and writing or is
append-only, EPERM if it is sealed against writing. i_mmap_writable
stays raised for the duration of the call, so F_SEAL_WRITE cannot be
added before the folios are pinned. After that, memfd_add_seals() sees
the pins.

udmabuf exports a dma-buf that its importers may write, and already
refuses write-sealed memfds. For iommufd, a read-only
IOMMU_IOAS_MAP_FILE of a file that is not open for writing, is
append-only or is write-sealed now fails too.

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
Cc: stable@vger.kernel.org # 6.11.x
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v3:
- no flag: every pin is checked as a write, so udmabuf, iommufd and
  include/linux/mm.h are unchanged (Christian, David)
- EACCES for an append-only file (Sashiko) and, as in do_mmap(), for a
  file not open for reading
- argument checks run first (Sashiko)
- v2: https://lore.kernel.org/all/20261215142008.23424-1-dingf3ng@gmail.com/
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Jason, this means a read-only IOMMU_IOAS_MAP_FILE fails for a file that
is not open for writing, is append-only or is write-sealed. QEMU's
iommufd backend maps every shared, fd-backed RAM block with
IOMMU_IOAS_MAP_FILE, readable only for read-only sections, so a guest
with memory-backend-file,share=on,readonly=on on tmpfs or hugetlbfs
would fail to map its devices. If that has to keep working, I'll bring
back v2's flag.

Based on next-20261211 and tested in QEMU. The udmabuf and iommufd
selftests give the same results with and without the patch: udmabuf
passes tests 1 to 5 and stops in the hugetlb test, and iommufd passes
236 tests, every file mapping test among them, and fails 5
(area_auto_iova in four variants and reserved_overflow).

I have more tests, which I can send privately. udmabuf refuses a file
not open for reading, a file not open for writing and an append-only
memfd with EACCES. iommufd refuses a read-only file with EACCES and a
file sealed with F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM, and
F_SEAL_WRITE fails with EBUSY while a mapping pins the file. All pass
with the patch. Without it, the udmabuf cases and the read-only iommufd
case fail.

The check runs at pin time, so on an IOAS without a domain
IOMMU_IOAS_MAP_FILE still succeeds for a read-only file, and the error
comes when a domain is attached. An error from the ioctl itself would
need a separate check in iommufd.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different fix there.

 mm/gup.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..6b920da 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
+/*
+ * Applies the access and seal checks of a new shared writable mapping of
+ * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot be
+ * added until the caller lowers it with mapping_unmap_writable(). After that,
+ * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
+	    IS_APPEND(file_inode(memfd)))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
 /**
  * memfd_pin_folios() - pin folios associated with a memfd
  * @memfd:      the memfd whose folios are to be pinned
@@ -3620,6 +3638,11 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * The folios are pinned for writing, so the rules of a new shared writable
+ * mapping apply: the call fails with -EACCES if @memfd is not open for reading
+ * and writing or is append-only, and with -EPERM if it is sealed against
+ * writing.
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
@@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3746,10 +3773,12 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	} while (ret == -EAGAIN);
 
 	memalloc_pin_restore(flags);
+	mapping_unmap_writable(memfd->f_mapping);
 	return ret ? ret : nr_folios;
 err:
 	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+	mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1

