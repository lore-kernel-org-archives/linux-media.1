Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911569;
	b=P24JAj1uxpvog1A1Jyypbxo/aTtQoIgahc+PiHsFkxr5xiCLqzYv3hzxRECue4wLHKEA
	 TuqUp3igrxLdQHnyk2jjI7TuNzMnYpH4PUIs+ADL+vy30DwKK5+qFjlp6ZHhZTkGRx0o6
	 RJl8IASXN37K3jeL3sLW7mYqGE8xUajf2zLYfoWB7JM0TJvZ7a3yZgEjdydT5DVrOLr90
	 fCS3j3rvYM6AixYwm2JFcwE+4oMnyOjzFWNvuBNQi7igJCL04ZUPacB9fQIrllkMYtS6G
	 SEjtn745fQbUth84CblIDkxn+pQbwUVBuJoAULQS0xxVoxJI2jxJT9WN0/P5O4BprWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=h0rQ/pRmoomF1EmMRrVV7dL++O2/Y2xAwH3ZPzVGvAU=;
	b=KV16bCE4SmH823P18KmlJ98RP5HR5lNCSdblrwjXMhUBj2FWsmAfj8GJTlnB52w5Vvrv
	 0eROcMMqfUtWoLYjN/odWaT/esBEGkUX8UXXhbFNSF8HTdGemBeWWVfURmLhgn+xrdIue
	 58MdBJoEOk2GWEP2UqK08S10F0JgnaPcdA1cT1Awxmf89YTQaDXuhfFrG+oSD3mkigdKl
	 zVDMFOHXDXKBFNjvzhwXoYXzWZ+wtMWr3WlcntdKhyN0G9xSREFfrbxR8bEKHwanWdrs3
	 GUVkzwh0GO19kjks/KTjLX8hIzrSUwp2gUXWwS9sQgRtJBuyfyAbilwnwcxWXaOtmjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="tgwS/Gqe";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88E7F606A329
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 14:06:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88E7F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tgwS/Gqe
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5f4672dso23875c88.1
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 06:06:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796911568; x=1797516368; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h0rQ/pRmoomF1EmMRrVV7dL++O2/Y2xAwH3ZPzVGvAU=;
        b=tgwS/GqeSU/wCG7nUteCKDOp2GCLN97MFVsxPMTj1EatUR5vAcag9yMlqq8IGZCsMX
         ov/ibzZefmTdpzaQlY323ZlSfl5uYevrO7vC6mLpLgPtbBCfOIMsuGaAx9Vksq3utEgj
         tsSW8Xr9nkAyOXvqUx7GoORw0am7qT69O0gwPHw1WvqaHmxMmNt7WvhnZtQClvLOS5A7
         kfqvH2gXl2A6O3B+3fmGPCRxf/lH0UAjOHMNQnq5cA730EmlmJQZLbbVhzy00ZbJOVaN
         2okGTAvdJ/M0KrSSiam6VOlQOegBFDmIDRE9kYPy6fsX0r3Jw8prRQthzXolKQOrPd5O
         g93Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911568; x=1797516368;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h0rQ/pRmoomF1EmMRrVV7dL++O2/Y2xAwH3ZPzVGvAU=;
        b=kR8/EFwD3OSHtdYcx0kbqUbqUqnvzo5WGV6DrFjfWUVXTaz772gH+8XU1/MhMi21Z+
         0PZgPbcE60/U6k2qr1qwhTzPE8DvmHS7Klk0yyJg/7o1dfrzf/IF+KMwuScf50CG7LmP
         av1wV8k+6FL8H6Q4kM/Fg4PkgcMQrNqPodA0srMYGZitdIt8day6XZlml0Y5Jpo8TWdW
         xhF/BMrHF8NFnmZFESjisKltwTYx2kZ7tR5BE/TeoorChT3+uu2oNopMAMt9d2nbhwh5
         AqOVS1+GY+nrTGjsnpzptTjiUhpjrmAdr8lnSrOFp+rG6aLO4MRehON4D4ME79WFwT0I
         1nIQ==
X-Forwarded-Encrypted: i=1; AL+hErGZP/qEvScTNMmyMWFI+aRF+Na8atFvehVVltQdFU97U2zRJc0aFoJjcal+ghGsytuk/DTc/tCx/rlaVQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9MrEH+wiAtQ980bN9jFBRogfyirnKEw3s6Fshuw3meFoMSlIVA
	UeFQbIPr3UDMChgmwNzsTg+7Q0DIYOzoUUgqaCWTC2l4smpqVU6GoGzW
X-Gm-Gg: AZFdTZcnU7rg9XfqcXJtVC3EJbRmFWlK7+zYHDZLd9uTyP0QJf7NoGwJxXADApepteB
	gP/8Ds8AS0vchHPGJGQaA19SBIyueIKmCGNUsLf2Bs44hMhyxx32Yu88eFVl6p13vxY4OvYBlhA
	No6Bs51GP+EHThO8DJBai3FFqGv1jXckekqz40IMhN7EC2BfyXOKSFEtuNcuh1AesYUuJqQcKN6
	PRo7c5lcTZ9tjUz9kAaa4hFJcOa42qRJW/b/rsN6lenaMJb+qnA1GSET5XtxXwQG11iV32VpMkv
	hy0QDOnHoDlsDD+WWOWOutDmwhQ4Ydg97DSGLXitoJciFm1Ga7cC78oLTKHoHAn+KjImyCeE5Uq
	v4dHOwPHITKz+BeMwkvMTLCqWF2XkdnZMUfwKIQk1TKkv7DgR9GB7OZyputsR+dzfpZNDtnavb/
	HLh//878ZnUjqOL9ZXjbpPtz5jRlySZRsnPDh1LVw1t0d8tM+ugywGS+d7hEHCFgIXyOXsIQ/nX
	vMTUavUU+hOaNtVIijW92CRfoXSBxIq7ajU2D9+I+oBsi/tu6s4lW+spB4PUqdXxNPUfg6rZzUz
	gg60p1T4D6CdDTbAgvTdBHfPQLy/XgdOXXgHOZzxXHnd6HrJm0AzQ/l/zWNVOHnGzxDUmTUdwvM
	u3fnEUs99HgUPCCH+aDU7ea8QJwRv5NsEWGDabd0b4qpWI3jIxhAmPMTM
X-Received: by 2002:a05:701a:ccd8:20b0:144:fd17:3b21 with SMTP id a92af1059eb24-1b601ae746dmr6642133c88.0.1796911567413;
        Thu, 10 Dec 2026 06:06:07 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm20295615c88.2.2026.12.10.06.06.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:06:06 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org
Subject: [PATCH v5] dma-buf/sync_file: don't truncate the size of the fence info array
Date: Thu, 10 Dec 2026 23:05:27 +0900
Message-ID: <20261210140551.48711-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210041432.5286-1-z2ad0nam@gmail.com>
References: <20261210041432.5286-1-z2ad0nam@gmail.com>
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

v4: https://lore.kernel.org/dri-devel/20261210041432.5286-1-z2ad0nam@gmail.com/
v3: https://lore.kernel.org/dri-devel/20261210002201.1967-1-z2ad0nam@gmail.com/

Runtime tested on v4 with QEMU/KVM, x86_64, KASAN and mainline
07aa4b02beee: the reproducer's call and the size query for its count
fail with -ENOMEM with no KASAN report or warning, a count at the limit
is still reported, and ordinary sync_files report the same counts and
entries as before. v5 only changes how the counter is kept and was
compile tested on x86_64 and i386 with W=1 and sparse, with no new
warnings. Not tested at runtime on 32-bit or on GPU hardware. A
reproducer is available.

 drivers/dma-buf/sync_file.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/dma-buf/sync_file.c b/drivers/dma-buf/sync_file.c
index 2166bbdf7e..b098d6434a 100644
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
@@ -309,10 +308,19 @@ static long sync_file_ioctl_fence_info(struct sync_file *sync_file,
 	if (info.flags || info.pad)
 		return -EINVAL;
 
+	/*
+	 * The entries of a fence array are returned again for every chain
+	 * link which uses it, so this count is not limited by the number of
+	 * fences which exist. Refuse more entries than can be allocated
+	 * below, also for the size query.
+	 */
 	num_fences = 0;
 	dma_fence_unwrap_for_each(fence, &iter, sync_file->fence)
 		++num_fences;
 
+	if (num_fences > KMALLOC_MAX_SIZE / sizeof(*fence_info))
+		return -ENOMEM;
+
 	/*
 	 * Passing num_fences = 0 means that userspace doesn't want to
 	 * retrieve any sync_fence_info. If num_fences = 0 we skip filling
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
