Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941175;
	b=yZCNKfPXYOdVzoESCtHeVvUiGn8bX+P/SAU4Aej3dQip2LOEiKJC1bhVe++tbIN/oJc1
	 c4GpmIqm4Wha/MtvbeUaz75FYgJoxuniHEIVSk+AkG041mppwkVx18B1l7x7+n+f7FowN
	 5RESXvRhBlDpOkY+xAdyRwIFC/3VJ2PXn30P1NaDglHxef4IvyMfnNFwruw3Md4XpqSQt
	 ZyZTz3hpJVtpM3J01jDH41y9RQhJEtxdYZFO3GeZwbIZxWxSctfrGDJS7puMs7SgVg++H
	 qy+qpLNPlBMt5WHhKCyX8HIbtDlz1Hh36n732HSvQQ2yKMlOB8MslctR8T/rNh5o2/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yYAzbyxUm3uji0WsdZooVdyj7Yz6FzLLDJ/8fUCfotU=;
	b=a4KJ2OJEOPeTNxDxczHKEwk4zlp7/CQVJ//tcTPdVqhiqb4UEzag+O4i1eZtdP/TzA3/
	 Gnrg+jT3TyXhyCa16nsmHwl0EXNe+EMToYlwsH1GjvU0tDwdsQ9lXtSAQs+dexcn7Q084
	 izI6xBIj2OR+H6MS8lhUsmOdLP+VLhE4yjSMesHvgJZyT6xg/tMyCeWFuXreSoOwH5XD2
	 qxvctssvPPdyuLSMk9qWhOy3oBVbIwo8n3yQ8z58Fl+tyKBM+G3LXlD5tJUKoNkBFI/Ae
	 /Cc5GAxVxOcFJkxx9F1SgKHPJ1U04kPO+ezqMAIy7E6ph6HnRYlGPHtYeLcCzST1pCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfkvFU4c;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF55F606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 22:19:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF55F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OfkvFU4c
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3875618ad88so16907eec.3
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:19:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796941174; x=1797545974; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yYAzbyxUm3uji0WsdZooVdyj7Yz6FzLLDJ/8fUCfotU=;
        b=OfkvFU4cKVOWge8kfq08eJ9gHeT9TVCVhtjY7HzSu6YMmNlmgcC6wHQD58Wg0oKD5R
         zpiEdZtSJsG43rZe6XCj7purCvjyB4GVcCHU2540anND43QC9o3H21cVJ7HW0ZnXvDYx
         7alOJx7+AUvBNgj5YFImovlnTcKAHa+8UQDgAzstoRNICUrWFdJN7YTxg8S0W0cHmlCl
         fZMsRVWaDbQ5NDm+ATnykbW540yAK7PD1Op3ToaEmc1Olb/fImSXiTxxNd/Fbw5gb5vG
         1j9alTxpvAo+uTPUaaaC8u1TlwGn5VWW9wE+we2ACab4WWcf5nTutezJAQs+r2aCwAwv
         4zlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796941174; x=1797545974;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yYAzbyxUm3uji0WsdZooVdyj7Yz6FzLLDJ/8fUCfotU=;
        b=IyLh2tIoSb+T+vs4VOWxurDDXCKFSltrQ0jLbrU93AKSnQ+PP8LWOAPXM/M/jsYwmb
         FtFsb+iWpzp/Z+3+KQ988cid6qnZje+m40aHunHuVm9fBK904NUhjr6nPGjU/IQrAkiR
         IIHpKgE/UCxAha0ZiOWl5CkDzmqBBUFyCdSVKhWy/3eEM6NH0ODYF+/wE4o+PxPCwU3t
         EH/IONS4kYwQozDhi6wYUdivjmNOBoKcjF2pwP6dEeaXy8suSXPOg3Rm8ILb4m/pC6TP
         cuhgwKoAxW21ihI3uCjU9RMp1hGDxw+26qNWNtXB/DfspIFDn7lQT2x4pgBO2Au/wcNy
         plpA==
X-Forwarded-Encrypted: i=1; AL+hErGzNXNrDsmCbqBY0vKY0Z80l9jG4SU7sOZZvohpZVdI+QS/+n/n7cw+H3FRLO8FE7U1ZybaJ+tC+ihe5Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGV58PRxkHkeP37ZDGh2D5nG2CaH2X3Zv+AbpGvxHAfvsjg2JQY
	O9FJii4CQhOF2IZkBPvmTWcuITImvekyXnMFJ2QEri83u0YofkWzTx0f
X-Gm-Gg: AZFdTZdj4o0+wyz9OvIgtNrnjtgIwFUUOotfVGMYogm72pp0qjadWmjkpO3fZ5a8rcu
	c+G8VLG2cfteOn+ZtvGZ9kOgWZOUEVGQY/FwyUPHBhiZwBGjcNuJ36EdaF6R7fQ1TDCYPA6OXel
	eqY2xdhERo56FeHeKDidbJ7KYODV++JozfHdqVo+wDwYzqiqRqEVSrog16wH8375pXdxMBNcaJA
	SsfvvBGav6SpBAOvjBsoroDe5chRXZN0XylVBiqHGTGNPSkZADibXs3qOJS9GNe6jBfybf7GUID
	7WWhS+v+abGOyV5ZIyqMtLNxEx+GA2uPSjtAaQF4PVuTMu2bAhASkfPR7iOLtaTJbytO3Zl2nBF
	7mUudv1og+CRTuR/26KHpHEwOtebX9lBD7Q9/xL8zblcjBtaIxHFcUaMlGgulOZZgF+4BZbuhKQ
	fSAST4iVJ5sJO79yKnSzkLTs+AgXRNzE+n6U8LVmpeM6TCzb9jgL0ZyaQW2aHiADCh1q/y58HbN
	a+oiAhDEkq7rXZks2MmJGUXBWrZ7YVRq6zDEt26I4pKotkT/Jp0qzUXKS0A+emJjJ9j9bbx8KL9
	T87KxcP+lx+C3tpvZjHn6ctNbCToJJ6Vl7nTeGesZGZaR37M9yCO3gRZe09xWI05l793E9mBuVk
	zfQfY/594SL5O/HnLqDknAMMz+wq9WjdQf0I=
X-Received: by 2002:a05:7301:6195:20b0:386:a8e0:ac22 with SMTP id 5a478bee46e88-389e33650a5mr742891eec.0.1796941173652;
        Thu, 10 Dec 2026 14:19:33 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e463ec3fsm828077eec.6.2026.12.10.14.19.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:19:33 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: [PATCH v6] dma-buf/sync_file: don't truncate the size of the fence info array
Date: Fri, 11 Dec 2026 06:55:18 +0900
Message-ID: <20261210221918.58930-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210140551.48711-1-z2ad0nam@gmail.com>
References: <20261210140551.48711-1-z2ad0nam@gmail.com>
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

Keep the count in a u64, which does not wrap around in practice, also
on 32-bit. A count too large for kmalloc() whose size did not wrap
already failed with -ENOMEM, but only after a warning in the allocator,
and the num_fences = 0 size query reported such a count although it
could not be retrieved, wrapped to 32 bits once it passed U32_MAX.
Check the count against KMALLOC_MAX_SIZE right after counting, so both
fail with -ENOMEM without the warning, and allocate the array with
kcalloc() instead of computing its size by hand.

The copy to userspace also used the size from the first loop. Signaled
chain links can be garbage collected before the second loop, which
then fills fewer entries, so copy only the entries that were filled.

The problem was found, and this change and its tests were prepared,
with the help of an AI coding assistant (Claude).

Fixes: 519f490db07e ("dma-buf/sync-file: fix warning about fence containers")
Cc: stable@vger.kernel.org
Signed-off-by: Sanghyun Park <z2ad0nam@gmail.com>
---
Changes in v6:
- Drop the comment above the counting loop, as requested by Christian
  König in his review of v5.

Changes in v5:
- Count in a u64 again, incremented with ++, instead of a size_t with
  size_add(), as suggested by Christian König in his review of v3.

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

v5: https://lore.kernel.org/dri-devel/20261210140551.48711-1-z2ad0nam@gmail.com/
v4: https://lore.kernel.org/dri-devel/20261210041432.5286-1-z2ad0nam@gmail.com/
v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/

Runtime tested on v4 with QEMU/KVM, x86_64 and KASAN. v5 and v6 only
change the counter type and drop a comment, and were compile tested on
x86_64 and i386 with W=1, with no new warnings.

 drivers/dma-buf/sync_file.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7..5c451782e 100644
--- a/drivers/dma-buf/sync_file.c
+++ b/drivers/dma-buf/sync_file.c
@@ -298,10 +298,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	struct sync_fence_info *fence_info = NULL;
 	struct dma_fence_unwrap iter;
 	struct sync_file_info info;
-	unsigned int num_fences;
 	struct dma_fence *fence;
+	u64 num_fences;
 	int ret;
-	__u32 size;
 
 	if (copy_from_user(&info, (void __user *)arg, sizeof(info)))
 		return -EFAULT;
@@ -313,6 +312,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
 		++num_fences;
 
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
+
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
 	 * retrieve any sync_fence_info. If num_fences = 0 we skip filling
@@ -329,8 +331,7 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.num_fences < num_fences)
 		return -EINVAL;
 
-	size = num_fences * sizeof(*fence_info);
-	fence_info = kzalloc(size, GFP_KERNEL);
+	fence_info = kcalloc(num_fences, sizeof(*fence_info), GFP_KERNEL);
 	if (!fence_info)
 		return -ENOMEM;
 
@@ -342,8 +343,9 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 		info.status = info.status <= 0 ? info.status : status;
 	}
 
+	/* Signaled chain links can be garbage collected between the loops. */
 	if (copy_to_user(u64_to_user_ptr(info.sync_fence_info), fence_info,
-			 size)) {
+			 num_fences * sizeof(*fence_info))) {
 		ret = -EFAULT;
 		goto out;
 	}
