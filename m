Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798213045;
	b=xptP+gVPkJGSU/84lg4rdG5hY1UcyGhnir/QerR23yClF9Tj2KGNS1xvCipKuV7lH6S1
	 88YolRTzS2S0L5kqS/JwUFb5s6tC4sm4IYC4Qw+/V3+SnJ80uY309l5N1Co6okKpGUtyI
	 Be39GJq9rS+O9WpkAke7z3AUZQFKO+YdmSz8LzEryWVZEz4k5YggujL7nQdjpgLrMa6si
	 Ex1cESa1aIy1g2rx9p0+0qPq18z6W+taQJ03V5CCz/OCBnhg5QlkO6HBM9fXzZIUZ7vmB
	 VIRXjOEr1xfYopvm+QTvZgZ/9QTgeMn/TNfxdRkOWFPzZhx8jB2Y798PuvD72/iTK/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798213045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
	b=ZXyzt164XwSXx3hz2nn6omCzSYfHnAPhIdECvkg9spM/Z24GTKdK8DWTSPL9naHreZ/F
	 mJtctdge9KzYJ4grWkBssPS4353FkOVn3ijGjXf7WUciwsGM3iwFeuxaeVURDh3UQ/z3y
	 LlZEYJ8C+YqiasJTfWFzURc3K6kE+7rgUpMRAQA8rnCT0/bvOF0c9zTOEZcp5xrb8zkkr
	 Gp1ZBkHPAacSyqPw/vBMAJATG1SAwPMlQ02BLL2v7r9u5RSt4BMtXH4W1aLFrYe1GsokN
	 1/4dReBGq4NxKdQRm+OiX0oTEM5SmZGwkX5LraENn2GaBsZtL7wQChTABq4tfYBgzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eagleshaw.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UqND+7I+;
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36B2A606A31F
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 15:37:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36B2A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eagleshaw.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=UqND+7I+
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9528b562a8eso322291285a.3
        for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:37:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798213043; x=1798817843; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
        b=UqND+7I+O140PecyOco7L9vP9mScLHNWPT3oqUPb+hG+R+/ZEfTJM/JeXWxXteQvy9
         dHfU77OCCNlZ3Y/vvBd/bY1C7CJrSB0DrSd1XQEb5U+Zk/f84TflTsB0aVLT2ggiStsX
         SlXUQ968NmPgtn1t4kqBqHDDhLC5vhLgHoTZKAyH9bUBAx5ngImfkZv+jLpfzb0yotbh
         sOE+/x0M2gLOtA/5BRARJ2Wc/kijnyVoVVnaQgtm9ZlCLFKfkSuQarlfinGixhO9M2Pm
         Sur+9uiZ6kcYnVRsTxBdkFQYX+Gcsjnma+j59l+XzIu8keXRsNvFkkUsWan0x4Y1+jFV
         M7PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798213043; x=1798817843;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fwdAkLejEqTT0fycxYECHVJlseqdIkRBh2tgo3tJEV0=;
        b=eLlMz5T0LUZA0Q1p1pdTjYPxJWJGoq6hfOPGfbYX9F2Pu2nbGhhQVpaFFTaIk8g6eX
         N6u5IkraY7CA8lyqr8T8gKb/3mMoOtqs1Kgx4c/LbztKvHkXvF//zhZjaZdEBEkyNQU6
         7tx0Gfi+ZzyC7CA0m6s9H9VEGhNaK/h8bvt3URaSNdnPDA7zg4xRVy1jfdDvOsJOpFdk
         3NrMPR2q+HRlAY5S3e9hQlv3LGFOk3nMYW5YCREiQp8o64Rl8lvC2nPem0MANJnzUJhy
         pMkxdheQLX0DAyyhvuvD/i7fOXpFE90zsNWjX9nkRLBJqHlL5ztIUa13GoaIdpjuh584
         yqMQ==
X-Forwarded-Encrypted: i=1; AL+hErEbrWvz0TTOpRWhWR1s+JKbQ5iFW4I/cFyFduMeDv9/yUe/6/2LUpcJ+a4KDnnHA+YwiSZ7AEQm+Ok0iw==@vger.kernel.org
X-Gm-Message-State: AB4q+uEh9+oI+O+bH/iLeyLIWxWB0YWCKkmVvegmtWo3cRN5Ksdg8iDy
	pGQ3qgiHSjhtRWxxk+CVJFGdyPFLMxqCIL4+5YeDzx8dq5NgMwfErPSpv+yJ6QCN/UMN390L0/P
	XDestgWLOfMaXoiGO9g==
X-Received: from qkkd28.prod.google.com ([2002:a05:620a:159c:b0:94c:9602:f48b])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:258f:b0:94c:9f1b:829e with SMTP id af79cd13be357-9562983dfbemr2072197685a.4.1798213042965;
 Fri, 25 Dec 2026 07:37:22 -0800 (PST)
Date: Fri, 25 Dec 2026 15:37:21 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261225153721.3142512-1-eagleshaw@google.com>
Subject: [PATCH v3] dma-buf: heaps: system: zero pages after set_memory_decrypted()
From: Ying Xiao <eagleshaw@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-mm@kvack.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	linux-kernel@vger.kernel.org, "T . J . Mercier" <tjmercier@google.com>, 
	John Stultz <jstultz@google.com>, Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Brian Starkey <Brian.Starkey@arm.com>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Jiri Pirko <jiri@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>, Jacob Moroni <jmoroni@google.com>, 
	Xuehao Hu <xuehaohu@google.com>, Ying Xiao <eagleshaw@google.com>
Content-Type: text/plain; charset="UTF-8"

system_heap_allocate() allocates pages via order_flags[] with __GFP_ZERO
while the direct map still has the memory encryption bit set. For the
system_cc_shared heap, set_memory_decrypted() subsequently clears the
encryption bit without re-zeroing, leaving ciphertext in DRAM on
confidential computing (CoCo) guests instead of plaintext zeros.

Keep __GFP_ZERO during alloc_pages() so private guest memory is zeroed
before becoming visible to the host on platforms whose
set_memory_decrypted() preserves page contents (e.g. arm64 pKVM and
s390), and zero the pages in system_heap_set_page_decrypted() after
set_memory_decrypted() succeeds. Call cond_resched() in the decryption
and zeroing loop to avoid soft lockups or RCU stalls on large
allocations.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v3:
- Call cond_resched() in the system_heap_allocate() decryption/zeroing loop
  to avoid soft lockups or RCU stalls on large allocations under cooperative
  preemption (reported by Sashiko AI review on v2).
- Link to v2: https://lore.kernel.org/all/20261223163412.2131173-1-eagleshaw@google.com/

Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..611d00ae5361 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -22,6 +22,7 @@
 #include <linux/module.h>
 #include <linux/pgtable.h>
 #include <linux/scatterlist.h>
+#include <linux/sched.h>
 #include <linux/slab.h>
 #include <linux/vmalloc.h>
 
@@ -72,11 +73,19 @@ static int system_heap_set_page_decrypted(struct page *page)
 	int ret;
 
 	ret = set_memory_decrypted(addr, nr_pages);
-	if (ret)
+	if (ret) {
 		pr_warn_ratelimited("dma-buf system heap: failed to decrypt page at %p\n",
 				    page_address(page));
+		return ret;
+	}
 
-	return ret;
+	/*
+	 * Clearing the encryption bit does not clear DRAM, leaving ciphertext
+	 * from when the page was encrypted. Zero it now that it is decrypted.
+	 */
+	memset((void *)addr, 0, (size_t)nr_pages << PAGE_SHIFT);
+
+	return 0;
 }
 
 static int system_heap_set_page_encrypted(struct page *page)
@@ -464,6 +473,7 @@ static struct dma_buf *system_heap_allocate(struct dma_heap *heap,
 			ret = system_heap_set_page_decrypted(sg_page(sg));
 			if (ret)
 				goto free_pages;
+			cond_resched();
 		}
 	}
 

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog

