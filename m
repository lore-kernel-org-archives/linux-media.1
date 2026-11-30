Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796043801;
	b=sf+nVGb9URspiSQKLvZYbw2jq70DAT1WN9FJ6lzN+ppirTq+AiA/BOkQ6YB3kRmudDJL
	 clf8A04FzGvLZ+IWLcLR5Ft5d3HtCJPqqfngC5QhcrAG0OQTYvjUJXU9P2LN4v56iks0m
	 2E/enWvHuPdv4POIZ1+gxMapIsP7KRG30vCU8ILlgOwUXJpMH947GQSCFa+u0NOE6V6b+
	 u2uJzmWYDnK3ZpZH+F3c4azxDaSOvWpn4yNlyZXaP2HKpmXzWH1I+nXbYWdivuMFuE/iV
	 aBovleDGgLQc8t0H5hba+8fX28BHQV/QiM5qooVTfj/dYx42yHcTvOMnW0VLA8cgKMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796043801;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OIa3kJGkvhPMsR6IQDn6G87ibyrJ00a30U7aWLthDoU=;
	b=TFqvfyk6YQ4C+IjbPzKopJo86iP2nxCifICJIv/QTmjH3GEvdXM2HeIJ49KHiIVQd0xh
	 nbgScQPGO9fqI0PrGhPWWm6F03kY8V9bk9odUo4bgyCnGVcxohpWUcToTfv3dVetpb7a+
	 k/M6ZndlORvf8q6nay03RQYJMT0uKzh7DlfcNKqKBPOiRH+7uW1PllxZY4OjpTCdM38wu
	 BU8E8fhYXBLqTrcY5LufIAB+eZARrFiHAsYhIjNHA1BZXjoa6v/gZaT8eDvYOXF98TWOs
	 bJn4Ov6lzg9vkXUxL8Mfy7uY9IeYlGvjpEj9ykuME0cnAkpeD6XIDm9jJZFHxdOzX4g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao8xetEA;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EA44606A689;
	Mon, 30 Nov 2026 13:03:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ao8xetEA
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796043801;
	b=PzLlgT39Ro/55xhIysmtJr8Hu8H0DjCmQ85cEzrho1lMBETDgfkLdNVrdMHSsEq891I+
	 pzzpaZ4nfiF4OTC7DwZutKpCGRHcyfta6qnqtBaoqSrldE6wYkjZhQI4eLqmN9oRih/B5
	 n+xreez2qlgHgJJNSUzmHGfNaHaR/5koB1oqS8ahr6EdpsMtoMskxQCTtcEp5rqTzG1m0
	 U+H9y3TuRDUnw8fSi/CP8XO2pzuHitFIX0fKa4+xDWuTddDAGqYpWV2Upe2q8QC5YwDiG
	 szNVYDItTbGJNCgcFhX6ygk6W2vOjOyUjpRio52pTOn+HaRe1gZHfZDIiwUOJ1Q7jqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796043801;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=OIa3kJGkvhPMsR6IQDn6G87ibyrJ00a30U7aWLthDoU=;
	b=W1ARRgBga9zJ8OYIKUTiMhOa+cxRHJxgSiu4JMXsmGpT9EHSkRUg5n3ZQDTCg4UhnPd/
	 DyG74hfIYRSo0Xy1mw6opnGoDFQn/oB+1KiGhP7mnysHFJDel3HOzdsfmlYHdreyZjpF+
	 8/vDbjR7sfpWrFSJ5SEia93eAS3qtXOfoC6MimyZ5f+BW/3lNrheqTF+B7amNGq0/Dsr3
	 q3UpJOZQNmHfR9Vlxe6s9Pg3sSAciDvrxW1MWtIG1zIi828GUNUAU3wcUs/i8QlUQJOIy
	 3ik7pjC1rV4We2b2up1EJSdWhGtGzOD/SoGsBJZ/kIpgks1a8dyx67c02HGsYblqAUQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 7E0F81F0089B;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796043801;
	bh=OIa3kJGkvhPMsR6IQDn6G87ibyrJ00a30U7aWLthDoU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ao8xetEAt4/dtFCwQTWpDNmd5EVBEqsDZ5nRwwA89keBlbMd4wxjRxNkuSvvFR5UQ
	 ehOn0g3OAvtPfaLlxeIJDYIWyoTH1cvB1YwEagZCecvOJMSK6uazryssWoJOQyABuD
	 BdfVBACAOjqpOwXz8dRM8G67xyP1E5yEoVfQS5UF3gJRPG3/Nbe8qCFLiYaWgyyMUQ
	 FlATIPbopQfiTEh12F5Jff8ldUaW0C7+/0mQkJScE7+MGIojsgPfQNLFpIgh2IouuE
	 L9N0CQymmEJbre9Z0SDFczlQp75N3Qy77qxCX8uDAyuoEL4LW4EZtXrD/Rd5FHcaAV
	 wzF/ICRib7kEA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0A7FD4E874;
	Mon, 30 Nov 2026 13:03:07 +0000 (UTC)
From: Shigeaki Asai via B4 Relay <devnull+y-asai.0816.docomonet.jp@kernel.org>
Date: Mon, 30 Nov 2026 22:02:32 +0900
Subject: [PATCH 1/7] media: s5p-mfc: clear the EOS flag when a buffer is
 queued
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261130-s5p-mfc-seek-v1-1-6787e278c1d1@docomonet.jp>
References: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
In-Reply-To: <20261130-s5p-mfc-seek-v1-0-6787e278c1d1@docomonet.jp>
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Kyngmin Park <kyungmin.park@samsung.com>, 
 Kamil Debski <k.debski@samsung.com>, Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-kernel@lists.infradead.org, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Shigeaki Asai <y-asai.0816@docomonet.jp>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796043786; l=2288;
 i=y-asai.0816@docomonet.jp; s=20261004; h=from:subject:message-id;
 bh=xCpX/ncMpwYuRJ7jpZDiQpvipJkhphneSY4u7ib6g2g=;
 b=JwY6PP6+m+RlibWLy93qqXshKOeT1wpvEX0oHs3iYziQ4IASMraWUljH7wxHtI5m9wkgVuEdo
 /BGaNE3DWd4A3R/IrXvG0HpDJJMjmZKUWY0Nv6QioZdyms9Lre01xWj
X-Developer-Key: i=y-asai.0816@docomonet.jp; a=ed25519;
 pk=jkd95ViSn8i/X3oPMHYG1A8mae8IOwOKGE64kzLqC5c=
X-Endpoint-Received: by B4 Relay for y-asai.0816@docomonet.jp/20261004 with
 auth_id=1110
X-Original-From: Shigeaki Asai <y-asai.0816@docomonet.jp>
Reply-To: y-asai.0816@docomonet.jp
Content-Transfer-Encoding: 7bit

From: Shigeaki Asai <y-asai.0816@docomonet.jp>

V4L2_DEC_CMD_STOP marks the last queued source buffer with
MFC_BUF_FLAG_EOS. The flag is kept in the per-index buffer state and is
never cleared, so it is still set when the application queues the same
buffer index again after the drain. Decoding then stops (the context
enters the FINISHING state) every time that buffer is used, for example
after a seek in Kodi, which drains the decoder first.

The same applies to the destination buffers, which are marked with
MFC_BUF_FLAG_EOS when all frames are extracted.

Clear MFC_BUF_FLAG_EOS together with MFC_BUF_FLAG_USED when a buffer is
queued.

Tested on an ODROID-XU4 (Exynos5422) with Kodi/FFmpeg on a 7.3.4
kernel (LibreELEC).

The problem was investigated and this patch was prepared with the help
of Claude (AI).

Fixes: a34026e75bd1 ("[media] s5p-mfc: Add support for EOS command and EOS event in video decoder")
Fixes: 4d0b0ed63660 ("[media] s5p-mfc: use MFC_BUF_FLAG_EOS to identify last buffers in decoder capture queue")
Signed-off-by: Shigeaki Asai <y-asai.0816@docomonet.jp>
---
 drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
index afd28beabfde..1b6ea99bd415 100644
--- a/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
+++ b/drivers/media/platform/samsung/s5p-mfc/s5p_mfc_dec.c
@@ -1137,14 +1137,14 @@ static void s5p_mfc_buf_queue(struct vb2_buffer *vb)
 
 	if (vq->type == V4L2_BUF_TYPE_VIDEO_OUTPUT_MPLANE) {
 		mfc_buf = &ctx->src_bufs[vb->index];
-		mfc_buf->flags &= ~MFC_BUF_FLAG_USED;
+		mfc_buf->flags &= ~(MFC_BUF_FLAG_USED | MFC_BUF_FLAG_EOS);
 		spin_lock_irqsave(&dev->irqlock, flags);
 		list_add_tail(&mfc_buf->list, &ctx->src_queue);
 		ctx->src_queue_cnt++;
 		spin_unlock_irqrestore(&dev->irqlock, flags);
 	} else if (vq->type == V4L2_BUF_TYPE_VIDEO_CAPTURE_MPLANE) {
 		mfc_buf = &ctx->dst_bufs[vb->index];
-		mfc_buf->flags &= ~MFC_BUF_FLAG_USED;
+		mfc_buf->flags &= ~(MFC_BUF_FLAG_USED | MFC_BUF_FLAG_EOS);
 		/* Mark destination as available for use by MFC */
 		spin_lock_irqsave(&dev->irqlock, flags);
 		set_bit(vb->index, &ctx->dec_dst_flag);

-- 
2.43.0


