Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462672;
	b=5qXxOvfU3JXnEC8MNh9MmemXzaxSx73obhNESVfntB9b6PyANeN+8Sg5RkHZ8iaUfaEZ
	 jIMpCGeZs9tuOCob5vgcYCn5KVMYFEm8XcqE3IdBimyrCQwRwqPxaLiYT9Uv5vrYQidiw
	 FsfBtvDkHqXZUd1KsX41MPzFCl6lanN6K9Fx0/Ihrog7xq2ylSMDt9vO3t8pKrmVbRXKL
	 bDm6VakHG2+M1uNTMAMxMkft6pQKMJ7CrHtYM7ccpL5Z9XGQKKAETQe7drRx3scGPl8kx
	 faXvvSKrChJHvql/eNYq/uqU2cPJmovOwpzhQvVDwPRlBvvR7e4TqFoHLmytle0v75A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EnA/T/O+FtuRosaHfMcQHzYHwB22LjvzkH49wA+ePmA=;
	b=FevAiDgsXTh0LneiKM9IGZDS0qq/QQaljUqjif50Pqu/mzXgOdViPHpscG5QGSQaRTD2
	 lu4FLnyMQ5LxhwpH3GY5Q9JQDRn5mqkivRvuAPZ/Rfh7CukI6p+euz9gtk7iaWXMTx4rd
	 gvR56lCA/LDGHnr45Lq2aUBZyx9WxzEU6z1nKoeJLEZkl1oR9D3fCyKBsQ0mmgJIp95bv
	 sBcS4ahLDQZ+ePBvxrln3MXY4hn1QChGS0AOv1g5/oobhPExIofW+u9R64pwpV7vTOy2/
	 +1tAO9PwOfQ78qjVQCEUDD7wt95scwtIqN9vulB8rCM/gg93I1B4DnQ8MTMw4AbPFsQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvd8mofu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37EC9606A335;
	Sat,  5 Dec 2026 09:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nvd8mofu
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796462672;
	b=FL0hAoI9T5zxdUMdMmuaQIz34MzBhEhNnIDZv2lYn//98snUm2ctOp1+YW68RgG5/2CH
	 5Mp7xnaWJu06bptuWwOhekyjir+KU3tgVi79rlRjmhb7mVVSkK9sgw1YHrvL4bdH/byat
	 O1wdM1Pls6APbvU4/fzIjaeDvAcXH9WTsJVwXokP6ar3U7kMMPZ725rbW+usDc0wGmyQW
	 LBB16JN1XfyjLz0ROeVkfmAayg9cNqsz05W9+Irp+UsaMZ4PG9QwBuxESabSt6n6sd+Rf
	 Uh2Cwa9SkPjG8FfuDc8UdqvcryMt1RHtAweb2N70B7OMOWo+FAwTIVUhXD5w2g3V/Dw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=EnA/T/O+FtuRosaHfMcQHzYHwB22LjvzkH49wA+ePmA=;
	b=AK835BRNId+UtOyJqS4xydeeicOaJtCDZWv+1iOR/VpwXdFaa7vP/EL6jBje192HOjzj
	 Y8PSYYkxrAuyi5VDuSOd+af+o/R06vSgFod6gB+dWE4vXY3WQ0eiQQqZ8DxYxgKPgMZ7f
	 0+DvNJTlGLh5/2cFjpiklqyvwahEYz7CaeZZSp4bK3eIwigfD0CwnoEPte1cvbhiqggVV
	 rUT8vV5fGHWVq5THrJMFz35//2pS3Y6N6pG52aP65sN4N+OvFyTJBYywh+5c6OwfStIiP
	 +Z+MYJJiQcJIO5kwnzZmYjQ/SJ5Juzyf4bgcRj3AjNeOo8dMc6uF1mFjwjIjrpst+LA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 618851F00A07;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462671;
	bh=EnA/T/O+FtuRosaHfMcQHzYHwB22LjvzkH49wA+ePmA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=nvd8mofueY2x2DzZuUdToDxXEKbIsbt4EQPm0JKz+L2ALgFir6m3QeB1H0ALYmsv1
	 Fzx0UosihmrloBvcGMydqmxTyiYnVx4S2+7BoHt2al/X2NBT3HwxlmvQ96PH2pmPfw
	 tg08aCSg0NrW8nC+FJgLAE9aElu766zB+tnql0Wo+I2cYLApzK4q0/PxrWAlcK1b35
	 66CxMAdplAN6ahzTkCsOUIW6WBiT1ZjMvv9dWZJz8U4r2zOn2pjS/2ofg0nbjmsqj7
	 QTz1fTCpH8piagM2q6OTc+a1b7gWH8ZbRP4WQqCnoDASonfMVNp0GkrgelaSgK0CqH
	 +5vOQrsD39mqw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E5A2C5025D;
	Sat,  5 Dec 2026 09:24:30 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:24:31 +0000
Subject: [PATCH v2 2/4] media: v4l2-jpeg: check the segment length for
 16-bit quantization tables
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
Message-Id: <20261205-v4l2-jpeg-dht-rewind-v2-2-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Mirela Rabulea <mirela.rabulea@nxp.com>, Ming Qian <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462670; l=916;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=mwwjXEGHWzhkUswMNfYb8Dkf0yLVAZJ6FH+PBg/jbBE=;
 b=yxPaifhiPYcpXjLQs0PzoJ0R4qx/Kqrux3Sfn8iGlwg0WjbZBq19DL10eQteUX337P/evEnQl
 fyKsTq0yynBBm9O8YLZffZ7zQyHWozWrel21j3BkKfORm1Cc9EaMd2n
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

The table loop only makes sure that 65 bytes are left in the segment,
but a table with 16-bit elements takes 129. Such a table at the end of
a short segment is read past the end of the segment.

Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/v4l2-core/v4l2-jpeg.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-core/v4l2-jpeg.c
index ee2b4d91d6086..f900e29f9a84d 100644
--- a/drivers/media/v4l2-core/v4l2-jpeg.c
+++ b/drivers/media/v4l2-core/v4l2-jpeg.c
@@ -453,6 +453,9 @@ static int jpeg_parse_quantization_tables(struct jpeg_stream *stream,
 		if (tq > 3)
 			return -EINVAL;
 
+		if (len < (pq ? 129 : 65))
+			return -EINVAL;
+
 		/* quantization table element */
 		qk = stream->curr;
 		ret = jpeg_skip(stream, pq ? 128 : 64);

-- 
2.55.0


