Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796932298;
	b=3Oc6AhDMFt8J+MH50odtzB/HvfvqO+xe5LMKLUkHHVnsZv1MbB3m5Ue79r1SPpl1lHHp
	 Mvi05aQvSs+kLiUvzlen6x2YH9H056UfpIfTjJGekoE/iOYxPzRgDXD6RiwWZjR8hxNz6
	 Un2Sr3Ny8JnpXOxE1wPrL7injEKnjP8/mfPGwCI3pCtlhqQRdGVqZCVcwPHY3ayS4PU7u
	 KHePgUKTrmTc+crUxts19LjKDlUTfwnks8C6g+JU9O1fPwAKFsWziibotYD6/I/5j1SeL
	 kxZBiyC7hnvYyLIMEo4AGQiti1cJZEJlRmz4yPp/Rp/hFdlRii5EjEZAEVVcnY6aQMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796932298;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JigPI0ZbwjmxBPCp0H1BhCJt9f5VNLjzY2BSsBKhQZI=;
	b=La14O8qpAo+AMqcovEpP63rLLXOVfAESnn9dT/vJbyoeT6ysBGK65ghunqxevdMmuQfr
	 3Aeo/Erx+knrdPi4xHLmSYVIWGvB+mT6np6SGdJUuU1lmQ2XaEFwIbpteJ62+WEvr/NdV
	 W42Cygn/0mLimbNJZgcjgzk/E1wnBSRg/y/cPVtZtDnY1Lg5qimBju0qUKvs1CsBcZx0T
	 tGTdOMrcQ2A0iqVpAf9Cu/XMnfbYxPejoAfXjVGAkuqMf1KaPKCO9hFqk+zevQbWVgMSh
	 xHJUHMtrkbjzMjnYpp1/feq0Jkunt8W9zVM1cIRkdFOULJ9plipUG+SLmEq+4nwv+/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDY670fz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7A2B606A31D;
	Thu, 10 Dec 2026 19:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XDY670fz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 667161F0092B;
	Thu, 10 Dec 2026 19:51:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796932298;
	bh=JigPI0ZbwjmxBPCp0H1BhCJt9f5VNLjzY2BSsBKhQZI=;
	h=Date:From:To:Cc:Subject;
	b=XDY670fzvoCrKmQbT3kEZw5t26+Qfg7JG3w76o8NHRnn0+M9WMFRX7pxnz8WjwwXb
	 FxpneAPQ5BKVr2rqgSwwGD76cUSKcAnNmCmU3QPWWq/1kzFFVzWMH0ASTdwKVeBvaY
	 BKUUt8qZjWz3NVVolTkiIDHS1FJojISTwmtEC5EtPUsCmzpLnqW64pVjmkkypD8f6h
	 8aU8SMcImaeWvI8aS6dvdlbWt3TgYT4Trcv1K6HCpPjJY8JKBv5LKVwM8JbFcvXPtJ
	 hJAwPFIw3l3rC8DJosVlmBNj4vPM1qlRQ0dSpJ62T3G/rZMcyOFMUegidYX3hZCwr9
	 JCNRlTQuHvwng==
Date: Thu, 10 Dec 2026 20:51:34 +0100
From: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton
 <akpm@linux-foundation.org>, Linux Media Mailing List
 <linux-media@vger.kernel.org>, Linux Kernel Mailing List
 <linux-kernel@vger.kernel.org>
Subject: [GIT PULL for v7.4-rc7] media fixes
Message-ID: <20261210205134.36203e79@foz.lan>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Linus,

Please pull from:

	git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.4-4

For two fixes affecting the Intel IPU6 camera driver:

- serialize vma_list accesses in the DMA ops;
- Fix CSI-2 port count for IPU7.5 and IPU8.

Regards,
Mauro

---

The following changes since commit 37760be5a04b538bbd25099000e37d3208c27efe:

  media: amd: isp4: return capture buffers with V4L2_FIELD_NONE (2026-11-16 09:25:30 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git tags/media/v7.4-4

for you to fetch changes up to 870d766e75582759e2cb3d214a4c39aad4b031ea:

  media: intel/ipu6: serialize vma_list accesses in the DMA ops (2026-12-09 10:29:02 +0100)

----------------------------------------------------------------
[GIT PULL for v7.4-rc7] media fixes

----------------------------------------------------------------
Manik Bajpai (1):
      media: intel/ipu6: serialize vma_list accesses in the DMA ops

Yew, Chang Ching (1):
      media: ipu6: Fix CSI-2 port count for IPU7.5 and IPU8

 drivers/media/pci/intel/ipu6/ipu6-dma.c | 44 +++++++++++++++++++--------------
 drivers/media/pci/intel/ipu6/ipu6-mmu.c |  2 ++
 drivers/media/pci/intel/ipu6/ipu6-mmu.h |  2 ++
 drivers/media/pci/intel/ipu6/ipu6.c     |  5 +++-
 4 files changed, 34 insertions(+), 19 deletions(-)
