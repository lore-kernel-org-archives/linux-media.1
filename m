Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798043656;
	b=cHiFA1hA2EjAHNIqSfLIkobDVhHalXvgdHwamb4GnvEI/nf3Z2BaODuZeESeodZcpdum
	 B7muPeu5tFM/aIR99peuIewiiqG3J7oNNoW/6Stxxvy+j9oeHJ1kNIBOiBEll9xgjZYto
	 6TCOxQeRWunxcoN7JwFKmiqeMMYv+6vzgHHrAXD/sZRjYVDOKp1E5H6WgoLbrVVYO1zKD
	 5YAeplSTpFfKHpB5QFG2ysNxJxwp9bToRvsCSVIhUeswV0vZM8iQp0HFRIuA2jYN9q+We
	 NHRzSJly+bPN5H9ygRAVT1NnuIGx62vb35aapGGrfPMmVp6+QllBkSrARd/8WNMSpTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798043656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
	b=xYwMyKGjCYAuApFN1E+b5JZLUR50TQscYxNds3Lbcegb9gEc4VG7vqkQMHMzHiSpWABj
	 74YkwtRgC1U4JxLHLASsUm0Q8BsO6PLYE8e3m/7ukQv9ucmGayt/S9DDhzeREDluhKedm
	 BB8czvMQSk2KtuEwvfFEuvbwVwBiDLS1iiZh0cg91kQImftrgxDYdlLUmo53XMWnm8oMW
	 qCbbM+ppRrwxVzi/7qCJwTYNLGvsT8zoD5NjSJB0RGe0sWhlHJPVBrsbCJcUZWU/e8I0K
	 13xgRpOjr3fvGVklHBwv2PEz4G54uv4MlWGCoZBgw7lFE/UckaaOXzsvEjasoVn9glA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--eagleshaw.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlF1jT6q;
	arc=none smtp.remote-ip=209.85.160.198
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4481606A31F
	for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 16:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4481606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--eagleshaw.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XlF1jT6q
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5602169ed7bso31322061cf.0
        for <linux-media@vger.kernel.org>; Wed, 23 Dec 2026 08:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798043654; x=1798648454; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
        b=XlF1jT6q9t9HVMQccPSScfyFb8ncQimXdp7pTpUejYIUKLlqME6655CLekSYP4qVVj
         UGZ7cl99J1WuOLLzmeC2GUEolkqYrOFXnOdW8kUO14b9iOJ7NvYsIVjiUyKd6z33B0Ij
         DqEoeczC85fJBdCElCKzFv+gEwlPVfWMgFKW+OpM7bdP5N2QB0EvO+1J0nGcjBVZPddK
         cPd/hfXogu91iibYRe5f0dXk6x0AC5lXFhXK83Lahed4jh2RB90QC5+hzPxjkrRMZe3f
         sdCoi1CYHrHVObwMys1cSA3/+20GoK4svFoQXZP5OVTbUYayE8GfSXdFfKRGIG3OnL/b
         yCbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798043654; x=1798648454;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GiyUwvmu41T+VnxY9Y4fkDPUFNXHFYi1YqvjEIkuqtM=;
        b=fLRnRDa6VCbeY7kE//ADTtGV7CN9/ec0owDnudCEfXWFNwZTYEnkWH3Hfb6ikP4cSF
         TS74Pmr053QXZK1FyQPRIWsTUNfzLvk7Ix+xWYZhdC/xrk+T5u7lluOy3w8L52hrIe6O
         Rb0B10faOvW0UQEzhvKCLR1TcoqaRr22hwFGPZq1nAFY6j5vt791Ql9vRGkOilsfBQKT
         BuC8zJ/1YQ0XZn/NX9+sPRTCBepe5yQqWEtm14e/yEqbQeQ9qngdEl/t2MJyfRYSzkT9
         dfCVRwonZFQuM2X60hzVHTrfO8orYvPZr1IoHdgaafMqV1f0v49vPYOhhvu4ZQsZayux
         O54A==
X-Forwarded-Encrypted: i=1; AL+hErH2KF9wiKDqW2M+96ns9oihC/uVwGZS/59iUF1SxnMQ2F4CDxs1wMosCtUsw/xtAVRHaGhpv6Gk8kCbGg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHo3lYfpm1FMEFTc4AXvWOqqgldL7rW9uD5YLxTg1ooNlQSqepl
	OcUY3rSv7FeK4DcSGg+ljYmk7ilAf7P7mjGybdcDBgHq3b9TN92zazdBDZoUS+UtMz4XNKUyVfW
	/7h7kDZXldhI/nIX/3g==
X-Received: from qvre2.prod.google.com ([2002:ad4:42a2:0:b0:924:8347:35f3])
 (user=eagleshaw job=prod-delivery.src-stubby-dispatcher) by
 2002:ac8:6545:0:b0:560:8bda:5b8 with SMTP id d75a77b69052e-5608f48d6e8mr106786011cf.54.1798043654311;
 Wed, 23 Dec 2026 08:34:14 -0800 (PST)
Date: Wed, 23 Dec 2026 16:34:12 +0000
In-Reply-To: <20261117155431.1654298-1-eagleshaw@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261117155431.1654298-1-eagleshaw@google.com>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223163412.2131173-1-eagleshaw@google.com>
Subject: [PATCH v2] dma-buf: heaps: system: zero pages after set_memory_decrypted()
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
set_memory_decrypted() succeeds.

Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Ying Xiao <eagleshaw@google.com>
---
Changes in v2:
- Drop the `flags &= ~__GFP_ZERO` optimization in alloc_largest_available()
  that skipped encrypted-side zeroing for cc_shared pages; on platforms
  whose set_memory_decrypted() preserves page contents without pre-zeroing
  (arm64 pKVM and s390), skipping __GFP_ZERO exposes unzeroed private guest
  pages to the host between set_memory_decrypted() and memset().
- Drop v1 Reviewed-by/Acked-by tags due to the allocation change.
- Link to v1: https://lore.kernel.org/all/20261117155431.1654298-1-eagleshaw@google.com/

 drivers/dma-buf/heaps/system_heap.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..08881bf76e74 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -72,11 +72,19 @@ static int system_heap_set_page_decrypted(struct page *page)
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

base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
-- 
2.98.0.rc2.307.g244b56dba8-goog

