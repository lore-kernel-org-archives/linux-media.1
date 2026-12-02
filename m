Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.243.164.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205284;
	b=QFNlS9fCDBYR3EF+vXcXFYh2IvwW7guP76dubS7yHe1KeIYDcEUNtiRoIarQhylRS+fj
	 digOqt+SVXn+xPzYYXTY4L8gP6RTZy8yn3G3K/qmwCWIiZ7WWNmTe3inhitzDB4LQsEGw
	 +QFNFEcaIHJTZoqOpa7LArUgq2lF1Ix6M1i3Bwod45V/NUlSZhC32CXZYFOlsBOtnqhvK
	 DrGuu2fPlasYriNKbt9fEXqP9LuaDG5ShmHqyPXsg2iRqfdpm7R4TSi4brH2sWvtfmsI9
	 fG0BA8QzluxrBzRLkZBVcX/0he4h+6aRPsfZ8gyoJs9MflcD4XxY7LW/AwjDBxHGOGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205284;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=m4RECwAggg/TyT8pV5JP/DdvBHIlROOXcCKplBR0MDI=;
	b=Geyxt5wc1jc1nvJ+GxbTsbUxRO8K4U1g2E0SR7H3Qn5zH/wdDovL1ieZT7tWk2iim1ml
	 LhJafU6KAD8/PYJ2oMizjwk7KZ5jbU41xkiV6ali3GuPVNYQU2krme49LJ/hyBOuUpq+h
	 I14bYVrqxYiixwRq1DrhazOgiAw97mE0Zp/JsVxicFzZtpDfhX1Efvu1OVHuI166l7NgZ
	 6YvbnSaYmET6J9NdH61GYn5ogDBdryz3OOS/3K91HKqvc6oRCBifXffSqjCG8kWmJeYZk
	 6+/7P7lalLayzBGYh3d0oFPjJLjahn4DLTo+hHv4ycdk03smZjNWAYY5LmYpJ3/bLuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.zgclab.edu.cn;
	spf=pass smtp.mailfrom=mail.zgclab.edu.cn;
	dkim=pass header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b="O25/gG8C";
	arc=none smtp.remote-ip=162.243.164.118
Received: from zg8tmtyylji0my4xnjqumte4.icoremail.net (zg8tmtyylji0my4xnjqumte4.icoremail.net [162.243.164.118])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id EA268606A322;
	Wed,  2 Dec 2026 09:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA268606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.zgclab.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=O25/gG8C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=m4RECwAggg/TyT8pV5JP/DdvBHIlROOXcCKplBR0MDI=; b=O25/gG8CME0lh
	uYdiIhOBnOcjwBbZFY/M+6KulgKnW4kGwTnb+p3elm4Zkv6RAJJb8urI2r7RrKOk
	q9CIJhjApCuTtOFwlnpwSvmBAtVbX0PYHqFzqShuWecJ7ukds4HxYh4678tuZ574
	Nw20TIxBRqKZK69e2yZVeNQwo+vKlw=
Received: from qaic_v2_final.eml (unknown [58.206.202.11])
	by web4 (Coremail) with SMTP id ywQGZQBXEwHR6g9r9QN0Ag--.23707S2;
	Wed, 02 Dec 2026 17:54:25 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, Christian König <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported buffers
Date: Wed, 02 Dec 2026 17:53:54 +0800
Message-ID: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:ywQGZQBXEwHR6g9r9QN0Ag--.23707S2
X-Coremail-Antispam: 1UD129KBjvJXoW7ZF15Gry8CrW7tw43tF1fWFg_yoW8uF4UpF
	WFgr9rCrZ0qrWUZFWUZ3yUGr1Y9w4Yk345uF4DJa4fZFn8WrnIqr18KFnxAFn8Wr9rAF90
	vr17uwn3ur9rAF7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwV
	C2z280aVCY1x0267AKxVW8Jr0_Cr1UM2kKe7AKxVWUXVWUAwAac4AC62xK8xCEY4vEwIxC
	4wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7
	IYx2IY67AKxVWUXVWUAwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4U
	M4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS14v26r1q6r43Mx
	kIecxEwVAFwVW8uwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s02
	6c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw
	0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvE
	c7CjxVAFwI0_Gr0_Cr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14
	v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x
	07bF18QUUUUU=
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQQJD2sP2tohsQAAs3

qaic_prepare_import_bo() maps an imported dma-buf with
dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
locking convention requires importers to hold the buffer's reservation
lock when calling them, and both assert it via dma_resv_assert_held(),
i.e. lockdep_assert_held() on attach->dmabuf->resv.

qaic calls both without holding the reservation lock, so on a
lockdep-enabled kernel every slice attach/detach against an imported
buffer trips the lockdep assertion (a WARNING with a backtrace).

Use the dedicated dma_buf_map_attachment_unlocked() and
dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
lock around the map and unmap calls.

Fixes: ff13be830333 ("accel/qaic: Add datapath")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---

Changes in v2:
- Use dma_buf_map_attachment_unlocked() and
  dma_buf_unmap_attachment_unlocked() instead of open-coding
  dma_resv_lock()/dma_resv_unlock() (suggested by Jeff).

 drivers/accel/qaic/qaic_data.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/accel/qaic/qaic_data.c b/drivers/accel/qaic/qaic_data.c
index ee35e13091b3..1fd24418f6f4 100644
--- a/drivers/accel/qaic/qaic_data.c
+++ b/drivers/accel/qaic/qaic_data.c
@@ -895,7 +895,7 @@ static int qaic_prepare_import_bo(struct qaic_bo *bo, struct qaic_attach_slice_h
 	struct sg_table *sgt;
 	int ret;
 
-	sgt = dma_buf_map_attachment(obj->import_attach, hdr->dir);
+	sgt = dma_buf_map_attachment_unlocked(obj->import_attach, hdr->dir);
 	if (IS_ERR(sgt)) {
 		ret = PTR_ERR(sgt);
 		return ret;
@@ -936,7 +936,7 @@ static int qaic_prepare_bo(struct qaic_device *qdev, struct qaic_bo *bo,
 
 static void qaic_unprepare_import_bo(struct qaic_bo *bo)
 {
-	dma_buf_unmap_attachment(bo->base.import_attach, bo->sgt, bo->dir);
+	dma_buf_unmap_attachment_unlocked(bo->base.import_attach, bo->sgt, bo->dir);
 	bo->sgt = NULL;
 }
 

