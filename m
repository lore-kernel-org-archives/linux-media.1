Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462672;
	b=IE5nLAOC8OVetXYSQnOGnsOFtEMwSx3H4rslaQzXzakO7NS9yNCVHGAEkrbHY2V15ZLI
	 pVAUhABv5Q9ayqDPMxIQwRW/k4lDGBXaICAY4wucUzbDQF0DynVADmjAGEsr38EeVHJoD
	 6C+gy1D0k9q6SNXiXFHHAsFc/La7esvC9zRGbXS/lZaTyb5ccQsQk5yEVX4f3TIZXp3ja
	 eNMWbYfwkbyTakDE/0j3j1oeL705a1JMthAbLVYGjnnKp+5nFLFefifPYnDYMG2UM8WVu
	 qzALh58x8GYMTzxKHiTI6lT4KEL9Eb826LCZd4y0TIan6WDvUFHceQ/uRx+lO5WF3rQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PLh4eR+oGjVYSwNm1RovTVYznL6LXYOKjO1C3FAEO7k=;
	b=05S/hoRDZMUiNY/CQqrhj/y9JVpoN7eUGlAtuGcO6nPXQjch44V89LO+lCGxf+2//zGw
	 PkzCJvXQ0LPGfv3jSAPAZkHA799htRge3G5uDiZ8rjxaI/1ybsO5EgHOxvCYu2zBHBctH
	 GCyOV/rotApldnt6FmTer7W/QJ5HhMLzwd8b1uhMQc836Uq6vFLNlhqKpD+ZxVKRvaFh3
	 260UlN3wX5qPcnrQCtZDCbmgHRVR5lydFKsye9EyIxeYHi5/lraUSjzD0IvgAOuJyhZRO
	 kqKbOjr4aGh7+4i1B3U1pL5tdqVjLQHYpuhwtyt4NHbc6Wae8H9vbaDiQrGJ/MhcaXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS24yqb+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B79606A334;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GS24yqb+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796462671;
	b=thVEcSgGKCaDb2rSoyrcA0tyz0oKeCWtBScOUktUxJ5qh0j/CzskAn6mBEWn3jSIWB2K
	 Am3vuwz03HNIwdC5dI9w03agnc1xk5w0XwkfgR7f0n2RuU9LyYxGPXqIJEH7SepAvSmb7
	 AiPl9Bzb4ZE4gvQRbkwCMNOLf4RufjmOZfyrZy/HbRTPWiVBffvheP3oKWffKO7JoHsfl
	 WgLQPZyFs+ZivAivE66yr4P0UuzeEg02MQaINeK9COEQH4qE/q2a84aQ7ARWrgvLluBio
	 g5xmwpZBgmNjbbjNaJCsdrWGDPpgZdY795qjdT3wAWPFMcmrXrius1UykmWVfy0XTKA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462671;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=PLh4eR+oGjVYSwNm1RovTVYznL6LXYOKjO1C3FAEO7k=;
	b=xlpDOINXPGrIXlnMn98DRWdnfuMGyLY8VaRttGJGAgU4RgblmkSpB2vUjA28XQcYYR8a
	 dknUQVqKd4EuyxOeL8uNCre6T9deUUWSswHTedNBqD4RABWzwICW9r6UfZluXmxnb5cYg
	 zFdlT0XYQ1DQ/46Zz8AKnM99yVhhNizxdTlLn0oLGOln2Eg3fVHLCct0pQfBJ5R6DYa+8
	 BZ+RLAR/QsWQ4TQ7b+fLvrUe05slBk4QeRWKdXnLJauE5a5P2KtEPmkuQkEtKtFV6GAz0
	 QqnT+jAt+frDrYnJTNEqJAUimnaRy8O3U3aPGLCeFNfffuDPtIWTjWO2iVUd1wZdxXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 384181F00936;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462671;
	bh=PLh4eR+oGjVYSwNm1RovTVYznL6LXYOKjO1C3FAEO7k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GS24yqb+XB7KKgBuP+JhGoxdrcJyArflLlYM/AQUMF+5yJu2XViWH9MNCU3KBeCX/
	 VfuQvI98hX9ECa6ZFpAtZJfKaY1xO7qLoa4GB9Haw0v/tEBy7z1TzrLx7ddFcrgBit
	 +yeN5i44qlvWe7V5OzOSflTwDBk9qJvE3eNjnqO8Q8FOFaP5y/QpmL+2IVLZXFpoEs
	 H5VRVXdpJlV44IVfOzwMBFZx1+/6oHqxhhHHzaNliMbyx0TkwgYzqOktqb9OdHKBZS
	 JOd6TpEG+mAeoroLuya9sLf1gfM8MbNdk+HuGVIQdb9E1kHVNalTEBTrdH1yNYKI97
	 B942YpLXoOLMA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BC3145025A;
	Sat,  5 Dec 2026 09:24:30 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:24:30 +0000
Subject: [PATCH v2 1/4] media: v4l2-jpeg: do not rewind the stream after
 Huffman tables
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
Message-Id: <20261205-v4l2-jpeg-dht-rewind-v2-1-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Mirela Rabulea <mirela.rabulea@nxp.com>, Ming Qian <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462670; l=1301;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=xJ/qixnhI5wSCtcmYN7vtEvxDC/fNBoLb5ol+O+jXac=;
 b=oM8l6tq5ZCLHUGz9FUSrVH/V4mvm+I3XjVq9bUqi71FwbHQkvwcxiONi7nm4tu9EfMiQh+8nD
 zMBM9a6vR0WDlpYOh3cO2skVXe+l8ZQeM80ECCc20cd0gavu5XFxQMj
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

After the table loop len is the number of bytes left in the segment,
normally 0, so jpeg_skip(stream, len - 2) moves the stream back two
bytes and a table that ends in FF C4 fails with -EINVAL. Skip len
bytes instead, and reject a table that is longer than the segment,
which would leave len negative.

Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/v4l2-core/v4l2-jpeg.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-core/v4l2-jpeg.c
index 36a0f1a1b0d97..ee2b4d91d6086 100644
--- a/drivers/media/v4l2-core/v4l2-jpeg.c
+++ b/drivers/media/v4l2-core/v4l2-jpeg.c
@@ -514,6 +514,8 @@ static int jpeg_parse_huffman_tables(struct jpeg_stream *stream,
 
 			mt += li;
 		}
+		if (mt > len - 17)
+			return -EINVAL;
 		/* HUFFVAL - values associated with each Huffman code */
 		ret = jpeg_skip(stream, mt);
 		if (ret < 0)
@@ -525,7 +527,7 @@ static int jpeg_parse_huffman_tables(struct jpeg_stream *stream,
 		}
 	}
 
-	return jpeg_skip(stream, len - 2);
+	return jpeg_skip(stream, len);
 }
 
 /* B.2.4.4 Restart interval definition syntax */

-- 
2.55.0


