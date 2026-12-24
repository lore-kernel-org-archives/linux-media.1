Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.247.232.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078489;
	b=Rl8+d2TUQGTLkBm9zV3gLTC7AiJCY9+/Q9MZFLsRruub8wjhJMIZ2lkMNoBsxYQACGDm
	 zpXAuOirntCtdc6ht7XwXdcuVURyRmQ4pVXxfoNJsqVUEpKrHs13ytobCO3po8OKThfSy
	 dNGJs7F2A49xeo+gdrjQDIgV3Re/LrcwU5hF7JK5ptMeceylrBFKeCbdtAbwfT/orMs72
	 W+6O7gNL6svXTOXzyjC+N7DtjE/COqIPA1V9QvjaT8Pf2+TlPekKscNAL0AZ7Ejecestj
	 7+FPnZEhQxTUvGkd1kxGKxdGGKp8XPTlIdE9P0D9tYWvvX0CoIiWYSxvRoiUX5F/ANQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078489;
	h=DMARC-Filter:Received:Received:Received:MIME-Version:Date:From:To:Cc:
	 Subject:Message-ID:X-Sender:Content-Type:Content-Transfer-Encoding;
	bh=c0nF9OK+xZTAcfB0qC6aajgpjmNMmVBiJvClV8MeQ0I=;
	b=zY002BXqIS4+DQUio8oRaFneNomD698a39ifxNaNtRFutLSDoP2vLme6/Sl9Q42gelyS
	 nPetRUgaITLjTxPFN7LD7aG3YRgqTnS46BMq/mqkUCerV8Zcdizs/BPOAPe6wCj5F/8T2
	 l7rXusrgqBlZQwkndPhiQJpIJ15sStwONDtndteuQeSJSrvGKYnmsfrixCoS0euzMccV8
	 gTAMA/IX6yl29Jw1ODh/Rp6/ERabAKCcH7qpFj67PoPnRlLAIC1ccoV4UdybGj4ZYn/Dx
	 FrJw59crxbLKPo9dbzw2jHWUcVREE2f+8wAOqOa760CvT3nzC+YCQps8j2HD2Ug/dZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linx-info.com;
	spf=pass smtp.mailfrom=linx-info.com;
	arc=none smtp.remote-ip=114.247.232.78
Received: from mail.linx-info.com (mail.linx-info.com [114.247.232.78])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 216ED606A31A
	for <linux-media@vger.kernel.org>; Thu, 24 Dec 2026 02:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 216ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linx-info.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linx-info.com
Received: from localhost (localhost [127.0.0.1])
	by mail.linx-info.com (Postfix) with ESMTP id D93E43211E9;
	Thu, 24 Dec 2026 10:14:40 +0800 (CST)
Received: from mail.linx-info.com ([127.0.0.1])
	by localhost (mail.linx-info.com [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 23Pyz28d-SmG; Thu, 24 Dec 2026 10:14:40 +0800 (CST)
Received: from mail.linx-info.com (mail.linx-info.com [172.31.255.7])
	by mail.linx-info.com (Postfix) with ESMTPSA id BB117320E2E;
	Thu, 24 Dec 2026 10:14:40 +0800 (CST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 24 Dec 2026 10:14:40 +0800
From: zhangting <dev03303@linx-info.com>
To: Sumit Semwal <sumits@kernel.org>, =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>
Cc: Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey
 <Brian.Starkey@arm.com>, John Stultz <jstultz@google.com>, "T.J. Mercier"
 <tjmercier@google.com>, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linaro-mm-sig@lists.linaro.org
Subject: [PATCH] dma-buf: dma-heap: validate full ioctl command
Message-ID: <2168f42a0cb844b9f71d09741cf3a964@linx-info.com>
X-Sender: dev03303@linx-info.com
Content-Type: text/plain; charset=US-ASCII;
 format=flowed
Content-Transfer-Encoding: 7bit

dma_heap_ioctl() dispatches commands using only _IOC_NR(ucmd) and does
not check the remaining command bits. A _IOW command with the same
number and size as DMA_HEAP_IOCTL_ALLOC is therefore accepted, but
out_size is derived from ucmd and becomes zero. copy_to_user() then
succeeds without copying the allocated fd number back to userspace,
while the fd is still installed in the caller's fd table. Each call
leaks one fd and one dma-buf reference.

Reject commands that do not exactly match the kernel command with
-ENOTTY before performing any allocation.

Fixes: c02a81fba74f ("dma-buf: Add dma-buf heaps framework")
Signed-off-by: zhangting <dev03303@linx-info.com>
---
The issue was reproduced on Arch Linux (kernel 7.3.9-arch1-1) and
openEuler. This patch applies on current mainline, which already
includes commit 30d0aff2c65a ("dma-buf: dma-heap: don't publish fd
before copy_to_user() succeeds"). Kernels without that commit should
backport it together with this change.

Reproducer summary:
- open("/dev/dma_heap/system", O_RDWR)
- call ioctl(heap_fd, _IOW('H', 0, struct dma_heap_allocation_data), &a)
   with a.len = 4096 and the other fields zero
- each call returns 0 with a.fd still zero, while /proc/self/fd shows 
one
   additional fd whose link points to /dmabuf
- repeating the ioctl leaks one fd and one dma-buf reference per call

A minimal reproducer is:

         struct dma_heap_allocation_data a = { .len = 4096 };
         #define DMA_HEAP_IOCTL_ALLOC_IOW \
                 _IOW('H', 0, struct dma_heap_allocation_data)

         ret = ioctl(heap_fd, DMA_HEAP_IOCTL_ALLOC_IOW, &a);

  drivers/dma-buf/dma-heap.c | 3 +++
  1 file changed, 3 insertions(+)

diff --git a/drivers/dma-buf/dma-heap.c b/drivers/dma-buf/dma-heap.c
index 8a6c2b6e0cc60..90ac19bcf19a5 100644
--- a/drivers/dma-buf/dma-heap.c
+++ b/drivers/dma-buf/dma-heap.c
@@ -134,6 +134,9 @@ static long dma_heap_ioctl(struct file *file, 
unsigned int ucmd,
         /* Get the kernel ioctl cmd that matches */
         kcmd = dma_heap_ioctl_cmds[nr];

+       if (ucmd != kcmd)
+               return -ENOTTY;
+
         /* Figure out the delta between user cmd size and kernel cmd 
size */
         drv_size = _IOC_SIZE(kcmd);
         out_size = _IOC_SIZE(ucmd);
