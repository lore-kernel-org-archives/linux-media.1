Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796862136;
	b=bLoV6WYPfkC+B1JV0uEnJT/LLt61OaqlFvQaCjiijkUPXpp8Pefq4WSAyobyLfsvCrnE
	 p1eqtoWvCSMxygxZJhvfMSBnBqHEyfFpfx9bhe50ntCwe0oSq2SgvdaOKFWM57EWIsRpB
	 wLVM2C/N/L8sUvGB0LylSr2asKxyeGzDw56xNU6uZNKo9C+Md8ns3avghhTxFuvm5N9CB
	 +bjVLux2G2thwDXBq7SM39kTvNjolkX7xiIv95a3NUeOO2QH76c1x2JJTPybTkk3CVjeB
	 yeoS5rwG0FYnVHloGGuxZe3pRWUtMk+0JcWJIl8M9tUVtQ9bthfK7k3IFzdtQqanFkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796862136;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZI0GeRJVZwmV4a+dCNpW3YGtJftXuCvqsHhlUJzCYvY=;
	b=WvnvwDGAtb7bo6zn0ViLv6KK71x/oFUcoaWbX9cupxY0t3ouTivZUVkeJgzRhfgti5EB
	 ZqyWnavRa7Sz+t4peiKieOBeNAxjSGeyC6y3g/hz1fhsUAubyuS8bbLHJb7LAZUxk3I2t
	 gcUYfM10g57231fYJElx0BfQdbs/janiEMkaIEw9gxrITCW4rPQL1ztumqm8Fgv6sS+/S
	 49bHYygIBqFmz4mntoGlm7AcN4124/zZDcHZUiU0ojTnL81XQ0JbhzztC3ctUy7oOiM0k
	 qa4Q4EkBxNtkh/HZBQJLbywM+eQSqKZ6bdzHG0Or6VCTou7ZxgmLFJsqTftQ1+w+zsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QkzDQE;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54BCC606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 00:22:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54BCC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l7QkzDQE
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b4ab53a966so259058a91.0
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 16:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796862136; x=1797466936; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZI0GeRJVZwmV4a+dCNpW3YGtJftXuCvqsHhlUJzCYvY=;
        b=l7QkzDQEfta9/j1RyDB9mhraiT68Cop5Kuj3lLBinfWiBeVSP89VNcPzV/GkiIEHhI
         unGtimwvcndj+WzeBzbUEvAJZ5/2ZvO4HdnW80F46r6A5+C5a9gEHQo2YOB5yqwjVCRT
         w0q367ismwt9A4QZ2jKYE6bN+Me7FO2ENJbwSpIyBwXTapbz+alXaGUUDiRsqsR+8e3I
         YZv71+mgerQtFzGAaD+y6LGlXSMAIYiMvE2vq66NBk+yGsDyQ4JW3pQSRuGjxWeAjH/7
         nwLAkOxuIM/0ZaRT5bXMrZfXppSZY5ZOwDFgzZcSRbfWriLYm8CmX7zq9JtVziogSmNi
         a/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796862136; x=1797466936;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZI0GeRJVZwmV4a+dCNpW3YGtJftXuCvqsHhlUJzCYvY=;
        b=LkxDxq2HuLj6MM2ilPscploER4CBu8w47UcaCsq9t4gqqmRYASMBzJc/k3r5b3xZaB
         YGQnqnLO/PgW3FuSJhGvCy01h4WCq8G6YnEHzrIzWSPMFQ/lBZM2FSL769vBomp4S4lJ
         3RxKg7BcWsNUAVRXH1UNg36VUzpg9i1IMrFVhgen0VQtJeLjB1sSfcikcgVI7gqMO/CU
         BmMTqrEdixTNev5Ap58bTnBAOZI6TTGd6TanBjhrd+AQWv/OS45TjXI19glpm6XZWHFw
         jct1OSGqw8TQIX22IFmQSHGc0c70F5WA6korKhEXuOn24eaEVcCuZd1BOue0rg2hSR8e
         OJtw==
X-Forwarded-Encrypted: i=1; AL+hErHXU3saSMZfFMYSWoH6zJLdnS9t4UzP15XzANWHqO0OxmK1joqq+fNh+ZN3LFJGXSoNTkMw4AVvOhuR1Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGuVFkIbFixc41wOv6ezieJk3LiCCnBaVSVCYrhFI/vsLzqL4C
	/6LkFXPkNqE1aAbXpTmcpmTzygC4pehW9s1lim9z90Ql5886kpbRIict
X-Gm-Gg: AZFdTZdAPCMJN5cW6tm/vjSttoOcCtni+kRlJ2C6IsHJLKbq82A2MrjJ5WXrKobt2Aw
	Avb+1BlwN4fv9Kj5ttsVxtlTaa+kNW8z2QeNJbaMbIIVQUXr16plLJQsQWve957qfxp5ScaBh1E
	yRiu5Ld3Xs724lKyquvpFZfDCRCdMhqjiBVMve5218P6gK6Ln9cG4WMrASYSgJ6tbQKA3261udI
	HVKqxN3URcKgfnt0RgDLRptCeAaAvn2745oTqP7WjYBNxkx7Ot35npikxSzf1vXpC06YdmhpATb
	lx8HiIX7gnIXGGkmg2WmMfqNsVZo/rm/Cbz4gcafsbUDXfgJMZ5XoHd/YRU/oYmuVHxJ5NG0dBx
	4kgIwi0pAGgaxjaFR03YWwNr87rqZLywRTD17CDyYxyf03W4HzbK6GpmizBSFQwi4iLkQW4iphm
	CRHJsl0ZGJLxQe99mQnvfVJ+D2ler6Z8sX87QG/hV0RPQIwFA0KK+TTKmzMQa6CB+o/5nkZAvQ6
	vNOSh5VEAk2Ck/ol2X3DjDvT3HTRhNDVVTvlZOVYHhJjBl0lgu6etFGzZFre4rZTPCtVIarST8y
	OXpkOUYRTp3Jcn53LX2KYk+qcOop93sVu5I1WWPNBLSc5lFemVaRFAYJjOxRBTR9hYPf4ld5fnH
	3F/WtgZkSOjwyVDvE0j9afDzYjJ10BHGuR7c=
X-Received: by 2002:a17:90b:524f:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b880af852emr4891048a91.5.1796862135596;
        Wed, 09 Dec 2026 16:22:15 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89d399203sm1253972a91.7.2026.12.09.16.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 16:22:15 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: [PATCH v3] dma-buf/sync_file: don't truncate the size of the fence info array
Date: Thu, 10 Dec 2026 09:22:01 +0900
Message-ID: <20261210002201.1967-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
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

sync_file_ioctl_fence_info() counts the fences with
dma_fence_unwrap_for_each() and stores num_fences * sizeof(*fence_info)
in a __u32. The iterator returns the entries of a dma_fence_array again
for every dma_fence_chain link that contains it, so the count is not
limited by the number of fences that exist, and a user with access to a
render node can make it large enough for the multiplication to wrap.
kzalloc() then returns a buffer much smaller than num_fences entries,
and the second loop writes fence info past its end, an out-of-bounds
write on the kernel heap:

  BUG: KASAN: slab-out-of-bounds in sync_file_ioctl+0x9eb/0xaf0
  Write of size 4 at addr ffff888013a84c40 by task python3/115
  [...]
  The buggy address is located 0 bytes to the right of
   allocated 64-byte region [ffff888013a84c00, ffff888013a84c40)

Allocate the array with kcalloc() and keep the count in a size_t, so
the multiplication is checked. Increment the count with size_add(),
which saturates instead of wrapping around on 32-bit, where size_t is
no wider than the old counter. A count too large for kmalloc() already
failed with -ENOMEM, but only after a warning in the allocator, so
check it against KMALLOC_MAX_SIZE first and fail without the warning.

The copy to userspace also used the size from the first loop. Signaled
chain links can be garbage collected before the second loop, which
then fills fewer entries, so copy only the entries that were filled.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v3 (v1 and v2 were not posted to a list):
- Don't use __GFP_NOWARN. kcalloc() still warns on 64-bit for a size
  above KMALLOC_MAX_SIZE, so check the count against that first.
- Drop the u64 count and the U32_MAX check. Count in a size_t and
  leave the multiplication to kcalloc(). size_add() keeps the count
  from wrapping on 32-bit.

Tested in QEMU/KVM on x86_64 with mainline b83b037f934e and KASAN.
Without this change the reproducer gives the report above. With it the
same call fails with -ENOMEM, with no KASAN report and no warning. A
count just above the new limit fails with -ENOMEM without the warning
the unpatched kernel prints, and a count at the limit is still
allocated. Ordinary sync_files (a single fence, 500 merged fences, a
timeline export of them, the num_fences = 0 size query) report the
same counts and entries as before. With a sleep added between the two
loops for testing only, and chain links signaled during it, the ioctl
copies only the entries it filled. Not tested on 32-bit or on GPU
hardware. A reproducer is available.

 drivers/dma-buf/sync_file.c | 19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e..b84cc417fb 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	struct sync_fence_info *fence_info = NULL;
 	struct dma_fence_unwrap iter;
 	struct sync_file_info info;
-	unsigned int num_fences;
 	struct dma_fence *fence;
+	size_t num_fences;
 	int ret;
-	__u32 size;
 
 	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
 		return -EFAULT;
@@ -309,9 +308,14 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.flags || info.pad)
 		return -EINVAL;
 
+	/*
+	 * The entries of a fence array are returned again for every chain
+	 * link which uses it, so this count is not limited by the number of
+	 * fences which exist. Saturate instead of wrapping around.
+	 */
 	num_fences = 0;
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
-		++num_fences;
+		num_fences = size_add(num_fences, 1);
 
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
@@ -329,8 +333,10 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.num_fences < num_fences)
 		return -EINVAL;
 
-	size = num_fences * sizeof(*fence_info);
-	fence_info = kzalloc(size, GFP_KERNEL);
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
+
+	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
 	if (!fence_info)
 		return -ENOMEM;
 
@@ -342,8 +348,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		info.status = info.status <= 0 ? info.status : status;
 	}
 
+	/* Signaled chain links can be garbage collected between the loops. */
 	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
-			 size)) {
+			 num_fences * sizeof(*fence_info))) {
 		ret = -EFAULT;
 		goto out;
 	}
