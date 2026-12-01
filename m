Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796138966;
	b=KPrUPT1Ew+E7HgnX5moPkmtD8mOy3DHOKJaZrnS932z48A9YRK+lYFxJ79TI+NJ35mbN
	 G8F5lv9sSNIuin/88LbS1jxuk6sARQft4tSdIjytsvKXNGdQPSF/r0r4yRSLKAvpCjK/8
	 KhBlh37+83bp6AhnbUfuV0a+0nBpV+SpSYCf1xz7hnlFdVJHkXrNgZpHPmyLd+7AT86QX
	 R/KSRv0vgEHWYlExVTS7fQQBjhFL2BeYuuA74m32cKfajeD2T2bwnQ2++epURP61aKFfy
	 of/Lfp8QbhmbBY+Xomr5SGiqOsmxY4lbddT4aDhBZXwyuOlgBoNkblomlxRItpJ1lyw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138966;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9NjnTYX/gnlySBI6upJiJ2uQNJV0kIqfk2WSuIb0dPY=;
	b=BWEydVGfnFBPQlts8WTT7ORz+kIUSO6LfKPw24KdrewQF2TsBRJTKER+7oJgeq/vbwQS
	 lceMzNQwnatjjc7sIfSYsWYYh/z+ZYqpYq+ZfzTBOQhLFpkm/kCPxNQUVtffFB5BpsDBo
	 5ywqqZ4kd7chi/PUk7EPDj6h1IghLNt8FACCQvtzzXl+RmrzfVb9Z1kY1/OBD7B6Nru8A
	 CZ+LBDBGeplwezD/pNUbGFvgDT2tqYp+3wS9L67SSdhgBYaVCJOa3f7r8pqYCbnEld8gi
	 fNg1fMwgfUPPvl1p/AgzB3uzkRqxVvATjnI7aITo/8ar7N304saoxuDt9G+fSH9F4GA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMjCb7hZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B376D606A320;
	Tue,  1 Dec 2026 15:29:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SMjCb7hZ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796138965;
	b=cI/aVt0lijEoZvlJ7F0cHDf2B85EzuVtCTmwyOr/1xKDTTwIifIQwt4DVHeO+vSkKH/s
	 3VcTGK2GXh7aY6+a5KKJY12pTdVJqjpEAkh1XbTeFFaEeo7csoZcWGGxKgbabwANPh7kI
	 aS4ancADdmjdGbFahVEO0myaTyIer26rRDJMI6E+uMSTClLpM7JxXijgm3cBKmhS6/Mko
	 k1yG1O1Ysa3WGtUCpLyjO2LNLUG+Q+vaVpIHKr4HWM1cOXykbRcZuYerFe703qM+JWnlO
	 FiEvN9u9x6rkqMctcowrjDpRqc5Ixzd9OOoJbaKOcsT5VLKnWH5OvX0MonZAGTTItPw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796138965;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=9NjnTYX/gnlySBI6upJiJ2uQNJV0kIqfk2WSuIb0dPY=;
	b=e64K8WvhlqyEDKXe94jyUBLpAwej1r32ijLHITkzqtNdjor8gxzrKODv9d7yEFGtsHyO
	 cJ+VYS9ybMvwCTXjP3L3F4lmhf1KXDRvXZDQVI3dFZzsVQfkrN2Jf9yP7KQvFpuiWTlQr
	 jbIZ1lBrzlhaNrbDZPa23Zoo88eOQ38B7qXxaTpLA+6cVt2i9sTf9X1Z/cZTZI2X6WXAf
	 ns9+QwJ4PSX/mux8LlSnC3mMNc63g1zG+kSZw7gpC7wg5BgcFIM9hLLB2bxCZpiQqadiA
	 dZZoNe80RVf7T3vYTErmjxBHg61JVMIXWkLp/DtorWaVaXQ5uBlliKZQFiaCeACTU7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6FEEA1F00897;
	Tue,  1 Dec 2026 15:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796138965;
	bh=9NjnTYX/gnlySBI6upJiJ2uQNJV0kIqfk2WSuIb0dPY=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=SMjCb7hZbnfC8vgPO3fI6ZOBpeFdW4vq1ksjJdfnA8QL2A/r3pXG8/+LaXfCfQH6r
	 cLrqMU+mbnWzQ+pRBx2JoXlnCJeQvg9D/qNikfUKBD5+kSIYXpAnBP254Ax8qzRm+N
	 v3MI7V7+xUen1Hr2b2MIdO+gfG0gu+YNbe7S2Y+xPZmXYc3T7Hi38eCYMV+Nlh2xdl
	 Uv5fB0DqPng9STcjlqFSpRl5a4nceQPTUaGNjSmy5s0SIytHBVdZ8KO28d1FA9yaQ5
	 77ENabz46oshEh1bumWFxC8VajZ8gE7t2K7JYLl6JVVQZYwqsg1/aTYTgvzbtk26Rr
	 QU4eJvYCYtjAw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id F00504EE3F;
	Tue,  1 Dec 2026 15:29:19 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Tue, 01 Dec 2026 15:29:20 +0000
Subject: [PATCH] media: v4l2-jpeg: do not rewind the stream after Huffman
 tables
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
Message-Id: <20261201-v4l2-jpeg-dht-rewind-v1-1-edf8b91a5c0f@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSwqDMBRG4a3IHXshCcU+tiIO8virV0oqidqCu
 PdGO/wG52yUkQSZHtVGCatkeccCXVfkBxt7sIRiMso02ijN6+VleJzQcxhmTvhIDHx12t2UCnf
 rQSWdEp7yPbdt93de3Ag/Hy/a9x8QEyTyeAAAAA==
X-Change-ID: 20261201-v4l2-jpeg-dht-rewind-7b1b800d9ace
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>
Cc: Philipp Zabel <p.zabel@pengutronix.de>, linux-media@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796138959; l=1344;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=aWLp6MqVSailSi0Kcnlrbz0W463h6eMohJFSQQc9yxM=;
 b=jaZty08v8i9xNLmpau+SDOaO/CIFQD/DGTtLAglBn80Y1amrzagIZJ/qTkkVJUXnEjwFwWba8
 Gz7ZrKejLqMAqIDIdOUIV5z6+BlBibZEN+1RUUABYEql+RIYQcgmlri
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

After the table loop len is normally 0, so jpeg_skip(stream, len - 2)
moves the stream back two bytes and the next marker search rescans the
end of the last table. Return 0, as the quantization table parser does.

Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
Host test, parser built in userspace: a DHT ending in FF C4 gives -EINVAL
before and 0 after; a normal header parses the same.
arm64 allmodconfig W=1 build is clean. Not run on coda hardware.

Developed with Claude (Anthropic) as a coding assistant, which wrote the
code and this message. I reviewed it.
---
 drivers/media/v4l2-core/v4l2-jpeg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-core/v4l2-jpeg.c
index 36a0f1a1b0d9..8b80f4b5311b 100644
--- a/drivers/media/v4l2-core/v4l2-jpeg.c
+++ b/drivers/media/v4l2-core/v4l2-jpeg.c
@@ -525,7 +525,7 @@ static int jpeg_parse_huffman_tables(struct jpeg_stream *stream,
 		}
 	}
 
-	return jpeg_skip(stream, len - 2);
+	return 0;
 }
 
 /* B.2.4.4 Restart interval definition syntax */

---
base-commit: 95c189b26efb07257888ccf9d873a5c366aafbc6
change-id: 20261201-v4l2-jpeg-dht-rewind-7b1b800d9ace

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


