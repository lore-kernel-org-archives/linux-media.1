Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876088;
	b=Q7cnJg2M479Nn7TtDZPc9zqTll3tLAzghwhbbk8ikVWHot1HssgWbyfh76gNJWzEpwIF
	 HK7bu2FguElWJh9h0FE7WnJrmAjhCXKRGvzPa9aBw1Hkc0fMCU+4Qh0DfIK37Yftk248U
	 64SO8pwM22h3GHbQZiF7eQghZBA4oFNJIy7aQLcPg7L2RB+xvj/g+8txAzQc9Z2OknIhy
	 cWi2R5QcFvT7oCG6jXfUCbIZhtq6KoRvVHy976X/HbKKZgdmoXhiVpqFJbPynqXH1t+Ml
	 h5varNkMQVcQrBYrr8kVqKuCtq+Rlhhrc1YEmfPgJij82EMrdyrVGqVAJ5KA8meMBqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMYPSsLw9C56gtPGCDCmi+X3eAoCkZ6JeSkh3Q9+m0E=;
	b=Ga6MuNugX9iqq4ieyPqtx5TsKGTaK05/pKeFJcVcIM9/qB6PMicECZQtwb7rIgi8jAwE
	 5VyWZlHG9hBd3Au+rSREyEhoAxJpA09lkae2Lo0CHoHTqB5vBQJyYvJoeyG8C3tOEn/Af
	 pSBlzz4Ny2Q7D5VKSrSOMYoWALz7SJktRzIt5FbGVUJTTsGVVHAYMY1avfm/vB5dpGTtZ
	 baj7ebLeiLsI9mJcKXkd4EWk0IqDDRFCkVm68mi6pyaQ4gOCclAHQxPZDBWR/MemRUHTd
	 /pvsx63qgbE4RiAoS/KTaJtQ+xGR+mB4eGlLpmXeXnCR+OatW8a3HwZp6dQXDPGgHcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYjDzG2m;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8F3D606A31A
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 04:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8F3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uYjDzG2m
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f45de3b78eso771015ad.2
        for <linux-media@vger.kernel.org>; Wed, 09 Dec 2026 20:14:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876087; x=1797480887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hMYPSsLw9C56gtPGCDCmi+X3eAoCkZ6JeSkh3Q9+m0E=;
        b=uYjDzG2meqG/jQSsGjoGp3zsqfk/BYr+Z00du7Hny7rJqKCQNtP3YuGVIYrrgMUYV6
         XVo7xmh2jZKz/yw8ohp24+cXbGqT5r2BHCjJE7R3um9wjHU5tMAPavI6U1Y5obEHubaS
         SWHCYPL5WhkbidrtSI0IG2EemB9rgnMkdinHBCaYG0T1xawpN3cQLtFOBdEGToQ6NZOl
         0X9TJ9cHK+D5aU9Dzy/98gC0JeCfOS5Ut0+9rIVc3ZOlp+J/enCQC8kH2NfRUI0xBUdb
         h1j/LdAkIDvaqfaQd7nsoBuLlQkCBhCvQL9VScNrvKjfV5HxZTHDvUfo1BDiA1ITzs93
         RcXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876087; x=1797480887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hMYPSsLw9C56gtPGCDCmi+X3eAoCkZ6JeSkh3Q9+m0E=;
        b=FfizKdncoMNTAbLZS2zGxeqJ3wAb+9574Er1aK9qkyRvT+ZbrwaJm8ZhpJd7F9lfjH
         hAoCNh8SZCYUHnciL/gGZSaBMtpn/0mf9kg+tyLS76aHzzPMbPBsAvY+Kp6fnJjTdmRu
         fL2zP8hdzmOpMCGHGzNjx/4BQCM1EfdMwdcRgpraAoxDzdLZCk2xqaA03wcbcF3hlXFX
         jwqSFgpATeXI8K7+oqlL2HfxfFGZ+Rj3RzWnvcRZTTczUNVuoHImNAXiAnJlpRf+QA+P
         YIhWppbvHpUIEWYqF8PRddjVJi3Q/EKrf865ZkbFDgk8j1XC4zv4+D1z9OhfafjJhTD+
         d43Q==
X-Forwarded-Encrypted: i=1; AL+hErGyCk6PBmv1rHBoqy7ZtWlgu3uVMqnRsSAGN8/U/ZqneZQD7aEC5nuFejjF5xvT8d3Bk9/uPLpwUSEARg==@vger.kernel.org
X-Gm-Message-State: APuU4Z/2sN6KwM+0nnjsz/833IUyPtuWdcSdX3UgiGx1aTZYVnIIvF3m
	y0ws28hQEd/U4ml3Q6LRX54ZH5Ha9cxn/4oiw+lAkGol/skTqK+dL7LLVHcttaDUiyM=
X-Gm-Gg: AZFdTZc0nfbDQnSTvTR9ihk/jNBXrBYE/bogfbgRxupymDmsY/bY4w3qvwmXQpwogI3
	RKWs2iVFTg64tTSzQq2waXsQSXdriEGHypUdv4Dw4JffwDdkDWN13a9ff3TSGSsFQ/hlj7upgoH
	efGCuLJL0IXJhV2g3QyCHWbxwJr9pEwB2U0knrdhwwY/zmONM7GFZZ81Juvzxj2NZ4D3nmfZYOD
	2cq4Q2GC7Pe/sGIG6y8SMRAmGg8uKXrZga0iqfs507WBVG8nMwPv54zpkGNS/XPxffMUEHDcwg9
	gFPNCVpG80yJpoNR4p5WIqw2vdNtaVaFGYkSEHDlCgRDjWmp/hdweAWcpuSxoQJaH1V0RhhwUn9
	SpDjnqQVaRofmC9gAWPVDCt3M1rByIfOSA64oxwyPdqXXAbu2T5TwMNg/y3HRj+gUvYbid1Mz3y
	xLKVXaKjjIZY1ET/85+SETPalM1wKNnQ2FkBMMdQVYLLY7qSzccMH4fQuZlM7Z/uYTciYj08Qou
	5gBYrVRe5OR1f6nmauI9I+8/VtSfvxe5YpTWlgP2JR1D41OZGdNduu6lZdRlJ9anms/v9qSjEmN
	bpK611q17HN9bcAHBbmsHWsEHE/q2t7h996NNoSwdXZMWv4Hb6NBIpcVrKGsrg3ytG0MfsvT5gl
	a/94zFbJjNmofKjh3rdkeZZQOVsG+rtxRRmM=
X-Received: by 2002:a05:6a21:a109:b0:3ef:2f72:c7e5 with SMTP id adf61e73a8af0-41cd6e944f4mr5533156637.2.1796876086947;
        Wed, 09 Dec 2026 20:14:46 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17473fde5sm2596436a12.21.2026.12.09.20.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:14:46 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: [PATCH v4] dma-buf/sync_file: don't truncate the size of the fence info array
Date: Thu, 10 Dec 2026 13:14:32 +0900
Message-ID: <20261210041432.5286-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210002201.1967-1-z2ad0nam@gmail.com>
References: <20261210002201.1967-1-z2ad0nam@gmail.com>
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
Do this before the num_fences = 0 size query as well, which would
otherwise report a count that cannot be retrieved, truncated to the
__u32 in struct sync_file_info on 64-bit.

The copy to userspace also used the size from the first loop. Signaled
chain links can be garbage collected before the second loop, which
then fills fewer entries, so copy only the entries that were filled.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v4:
- Check the count against KMALLOC_MAX_SIZE before the num_fences = 0
  size query, so the query no longer returns a truncated count (pointed
  out by the Sashiko review of v3).

Changes in v3 (v1 and v2 were not posted to a list):
- Don't use __GFP_NOWARN. kcalloc() still warns on 64-bit for a size
  above KMALLOC_MAX_SIZE, so check the count against that first.
- Drop the u64 count and the U32_MAX check. Count in a size_t and
  leave the multiplication to kcalloc(). size_add() keeps the count
  from wrapping on 32-bit.

v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/

Tested in QEMU/KVM on x86_64 with mainline 07aa4b02beee and KASAN.
The reproducer's call fails with -ENOMEM, with no KASAN report and no
warning. The size query now fails with -ENOMEM for a count one above
the limit and for the reproducer's count, and still reports a count at
the limit. Ordinary sync_files (a single fence, 500 merged fences, a
timeline export of them, the size query) report the same counts and
entries as before. The v3 results for the garbage collection case
were not rerun, that part is unchanged. Not tested on 32-bit, on GPU
hardware, or with a count above U32_MAX. A reproducer is available.

 drivers/dma-buf/sync_file.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e..b4f1c85964 100644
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
@@ -309,9 +308,18 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.flags || info.pad)
 		return -EINVAL;
 
+	/*
+	 * The entries of a fence array are returned again for every chain
+	 * link which uses it, so this count is not limited by the number of
+	 * fences which exist. Saturate instead of wrapping around, and refuse
+	 * more entries than can be allocated below, also for the size query.
+	 */
 	num_fences = 0;
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
-		++num_fences;
+		num_fences = size_add(num_fences, 1);
+
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
 
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
@@ -329,8 +337,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.num_fences < num_fences)
 		return -EINVAL;
 
-	size = num_fences * sizeof(*fence_info);
-	fence_info = kzalloc(size, GFP_KERNEL);
+	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
 	if (!fence_info)
 		return -ENOMEM;
 
@@ -342,8 +349,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		info.status = info.status <= 0 ? info.status : status;
 	}
 
+	/* Signaled chain links can be garbage collected between the loops. */
 	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
-			 size)) {
+			 num_fences * sizeof(*fence_info))) {
 		ret = -EFAULT;
 		goto out;
 	}
