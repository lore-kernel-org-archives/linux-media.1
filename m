Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551143;
	b=gbbRKa7tOdPC3OQ7Tib/f53DhfOlYotx6CDZLFs0VTrvbOjuMFOOTm+dHqDlNX3OIvn6
	 DSzOlB2uzMSI+COyCvmyvJnlYzXTB5VQEN8D4Z0l4HCaJ7/gSCa5/UZgpGnweNzvfPn3f
	 PGzg1ULTxvGpTrwiBCpCch3iVTFNrJ+TDC18NrIKjKwLNTcLdjYOZkTMaX65NbLmLTsH8
	 C8cyzyCyjDNCfX1iQUEJu5ldxdm5b/Q2UehKAo+igFgIB3xCaFtOVpodk6dUPh7URQzWo
	 I1WM/cI3MthnnVj/VA84I9UbdKSdW1id9/mwV8qbSF8FugKkx3VnRT0W/uqlxMXELdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
	b=JSfPUtAW00x34c5fDe7Y7GDI5XRSn2jVSGHSC3KfQ3v+o3nDYYRcPUUbmRwM8kOPwSNY
	 2V0qbnHGfsh5IqS9qMArf5tsN57E+8Dv9AvhGJCr3Z2SCTskb+lMWzKJ9wcx+ENuQ57XB
	 w9axXMhtJAg9+CAr9yMuLAb+h22rEMSNCFDk0cs37Z5y7MPukM3nyRP91b1rHBttCLN2K
	 j53ItZDL4KHry5o9hkKTnbRFG0IMCrSiBi0qa9gSOlOIZQrE693OuvsF5bvXSarU9zdiJ
	 umdGYZyUL4VYmvhQY+L+QX8A5zlZlBZY8m3clXa0FOvvhwLsb2N9njVwx0UgzWG67bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cmllamas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ov86CEAu;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D7F8606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 23:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D7F8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cmllamas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ov86CEAu
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a0f79047so1575177eec.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 15:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797551142; x=1798155942; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
        b=Ov86CEAuCSxqR4EI1PrDX6y6Ee5uyH/PoXnrP78/VfF22qVz0UoPU3ZAopHhRqRHma
         Iqrm2RQYUUGL/sJSGSMYQSmErk+hmOGZtGSUR0/5FqY/OzhS7UY3vnsu/4UlbtGQdlLh
         FdIXx508/11lyuZ3+cv7fNuJ5hhltGkzSy1ZmkqnCX3nztAthtwVuk3XfVDtn9ovqxRI
         GfWDaTKlvSH4aQFY8gw/sN8pg79kV9OZx8/Xj4w/BCxUaNOQT+2LDezvuwmfFjzwUViY
         Vc2jdSMlGGrxJJnc8RijHOX8Rzw0gFkPrRavC+i+9SR21Z+aBp38mwHWh3dN/ivjw8qH
         NgjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551142; x=1798155942;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
        b=Q2UR2bR/vPK2l2z9tPge2CaRSHvM0F3X6zeXcxtA8nL5T9w/ixGnWPUREWHX+FeGaB
         6lHTD9xvMEbC+uCfSKteeoSPf+9PHT2zUmuEoukcuJ/JnnGkWoSm6FQ3yIVM/fAGlUGu
         Ok7D2hzzKprJsVeYB96Ev0wTf3nouoKBd4Bb0zxM3bzJNem/kTti8MJXik4mYu3h9fw/
         exHT6T5TyR4v+CCgbjVnGdas3vAsEHr4oHV52cu8p2pHUSnU7WG/PTpw2CZhW45hAKaJ
         4DrdX50vmspeysCR07401VXrWXHZzqntoCVQJlg+cX0+O+qXiv4rkpTwBFBRSFDOYmio
         w5Yw==
X-Forwarded-Encrypted: i=1; AL+hErFRnPSVLBVc95hY8TaOT4RpoSetVkxtOedAk7QllXvH2j880KfSNcAtnQX2pdkBvghJGz2/Ye/qIcB6NA==@vger.kernel.org
X-Gm-Message-State: AB4q+uE8UGnOQzuDVWW036NQtizVnSdlDTiCpX+2FGEvFuv9w/nP4ZMG
	eQrEYp/l2CsuvP/22g4xgHYtoYZLy1ZRGTtAoyK8sgFF6D2L4x53Tu505ex7a/TsB71QqEnyhB2
	g12+tSXRANeRhIg==
X-Received: from dlbqw30-n1.prod.google.com ([2002:a05:701a:815e:10b0:1bd:8a3e:f72a])
 (user=cmllamas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9c:10b0:1b6:2f33:5344 with SMTP id a92af1059eb24-1be9a489ee8mr206030c88.30.1797551141910;
 Thu, 17 Dec 2026 15:45:41 -0800 (PST)
Date: Thu, 17 Dec 2026 23:45:36 +0000
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217234536.2274583-1-cmllamas@google.com>
Subject: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
From: Carlos Llamas <cmllamas@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Jiri Pirko <jiri@resnulli.us>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, "T.J. Mercier" <tjmercier@google.com>
Cc: kernel-team@android.com, linux-kernel@vger.kernel.org, 
	Carlos Llamas <cmllamas@google.com>, Leon Romanovsky <leon@kernel.org>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey <Brian.Starkey@arm.com>, 
	John Stultz <jstultz@google.com>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>, 
	"moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"

In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
attribute flags. The DMA API expects the flags to match as explained in
commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
as well to silence any "device driver frees DMA memory with different
attributes" warnings reported with CONFIG_DMA_API_DEBUG.

Cc: Jiri Pirko <jiri@resnulli.us>
Cc: Leon Romanovsky <leon@kernel.org>
Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Carlos Llamas <cmllamas@google.com>
---
 drivers/dma-buf/heaps/system_heap.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..0690a85625aa 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -178,9 +178,11 @@ static void system_heap_unmap_dma_buf(struct dma_buf_attachment *attachment,
 				      enum dma_data_direction direction)
 {
 	struct dma_heap_attachment *a = attachment->priv;
+	unsigned long attrs;
 
 	a->mapped = false;
-	dma_unmap_sgtable(attachment->dev, table, direction, 0);
+	attrs = cc_shared_buffer(a) ? DMA_ATTR_CC_SHARED : 0;
+	dma_unmap_sgtable(attachment->dev, table, direction, attrs);
 }
 
 static int system_heap_dma_buf_begin_cpu_access(struct dma_buf *dmabuf,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

