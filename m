Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796462672;
	b=ux7suiYjcS+BmJw5mWhVqqCfEO7t0rYhMOnxO4H1MKO5ziTsaN12PZNj1Fdqz2QxDNGs
	 KW/1DyqNxsQ8CPzW1iTbnrsSSMK0La2GxNFzEnOughMN1HT91lzxYqyQM2moJ4M8JiCxZ
	 NJwAwhAnScJ3iIqcdC4UQ/aQIIr3yupfD89JNXJD4h+MWAvT6HkqvScAelifiC/7R6X2Z
	 DLE60YbqYnTALiDFW2cwTsuoUvlnizp55UpGetocjX/IVx/i7+thQCOCVg7Ekva97Wkbf
	 C5H6Dzyf9okCcXSFvBrRbECuRwY66ejxWsr59BwUCHGgiNRtPxSGVXGezmFlrvrKxeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462672;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xpiumPaT8AdOP/geUiaNE2Mdir+S96agfg3LPCf7g0g=;
	b=Sizn63FwVPI6j1bMZ1/O9lc7SlkDMqpOe1sXqOi7B8eo2k8QyOKf+b0Xe/ZbO9f+k0xZ
	 uRhZuMqDIhjvkdwlNnGQDA4fZYTF1ZT0u3By64x0taNpjci5Oth/LIp0WLZZYezf8Ll2I
	 PN1PfujMHKISbOM388FfcfxlPOyXCOQJFWn7b4VultspzVWNAHnKY6upP8KETuN1GLmqV
	 K5pd2vZ+xVWX9CRGD2Am0F/YL9yrkqyDwDyVElj7QFeKYSeQJuCdPSo/A/EnGQMGmnV/A
	 h7k784obbt/RcAVZq7N9BQXpm7hl/28txNsYZrBWTiwCH2/inT4LPK2iGcYnDsMqIGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdqHhoac;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D335606A336;
	Sat,  5 Dec 2026 09:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TdqHhoac
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796462672;
	b=NJOsVhbtGYoYxm23MKyoivfTbbBD8IluCKsFeQDLi9RNePCdjclm4RBLCA4ZlMV3vZ2j
	 WwhwM+M6Tk/tsw4EmKjFliWC5qE0sjr/cV2d5wD9VxHxHAb3GUKqqS8TzaTgRupm36BWI
	 4cAH6hrDwYkFninGeidWRXDY+JxPeqvY8VR24JzxzvyqZxgHqzYdX47pDbgCMTnWFimo7
	 9107Bi6GFRnidUPXox46D+T+HgWG2ZZ9xfOuZEcW30cAkEb/HX5Xph0O8KYuYmdO/kIsi
	 ZGDwCkZc+utgYSTCPA33xPYln79deSfnpvzfgyVi7s7H5DbidlDNiAqLAr1vYsvxU9g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796462672;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xpiumPaT8AdOP/geUiaNE2Mdir+S96agfg3LPCf7g0g=;
	b=Ke3eiLBh+YCfJXwcQrIGg7Gq+1qgJHkFJ/ZKKcCl1WzE0DgwRUmwpW9kKFURuMgtf1Mv
	 GPETQQ9XmSSxG6lENUPjpmmRrWQZUiHRB9trmCHUxe9ALH8RbZguqE/Hv6L5SoOoL4lNP
	 IJzLx8xvOguq2FRG2bHzAFON0oha21/AjDXPp3FPKXt/qMJnIBoB4KndBCgWAEKWVlSac
	 SekHsXPkEw/TqUIz1LZW2+Fiatitb+K3OLrymtIUmVQ/I3/C/YB7ac5n5VU+KayCKQu1D
	 Sls0yJ8fBTPzeDFdaChfmEhFNvFws4ZNduZu1hG0+DXRCkmcOLQdys3NYs9rFrQIArg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7191F00A11;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796462672;
	bh=xpiumPaT8AdOP/geUiaNE2Mdir+S96agfg3LPCf7g0g=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TdqHhoacQlqbuMEmfq9pkqqT500AUm48713eJXDAD6cLRJyv+XlFXIviZhfQIvdwo
	 CW3/v356Xi7VJ73VBN4uMJfCD5TISOghSKyp5FQG2iDME85em7X21GVqXKHLMjz9YN
	 SN/NpVCfI2pOm13ShQzRvkUOwdIX0xDSFSPmqnH2Nc8JQrIeb27ki4a0F1AcEfgXPF
	 KzLO8tYSrrwkTP5bODzqLZvSOcWvYUUSTLyQk5BaxLeD0VS5ZySf52GJ3gBAPtqrnW
	 EDBAYKUYINpoCVn/lqdDw2RbNusrsJAecyM4z39wzU9HE2KE3263Yta6b4EhiKvv31
	 OA8a780PbkAuA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1AA4350261;
	Sat,  5 Dec 2026 09:24:31 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Date: Sat, 05 Dec 2026 09:24:32 +0000
Subject: [PATCH v2 3/4] media: v4l2-jpeg: skip the rest of a quantization
 table segment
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
Message-Id: <20261205-v4l2-jpeg-dht-rewind-v2-3-45a4131c9c7a@gmail.com>
References: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
In-Reply-To: <20261205-v4l2-jpeg-dht-rewind-v2-0-45a4131c9c7a@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Hans Verkuil <hverkuil@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>, 
 Mirela Rabulea <mirela.rabulea@nxp.com>, Ming Qian <ming.qian@nxp.com>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796462670; l=894;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=FiaQ0ltw//4tudEvxu2402lCwDj5x1om6bLEvhcrH9I=;
 b=b/CLheqF1wDWb/wYZfGbBCJIwsk/rQnGazjmCKQKsb8JnJo5knJkJqObVo1ZdRPXaiQLT9ay5
 lICF9d5ITS1BcpvOjxaY7eLwt8GF/6VWKGsv7g/IhrD1VseiQx1E+4a
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
Reply-To: aiyengar1990@gmail.com
Content-Transfer-Encoding: 7bit

From: Arun Iyengar <aiyengar1990@gmail.com>

Bytes left in the segment after the last table are not skipped, so the
next marker search scans them. A segment that ends in FF C4, for
example, fails with -EINVAL.

Fixes: 50733b5b9102 ("media: add v4l2 JPEG helpers")
Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>
---
 drivers/media/v4l2-core/v4l2-jpeg.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/media/v4l2-core/v4l2-jpeg.c b/drivers/media/v4l2-core/v4l2-jpeg.c
index f900e29f9a84d..3951e4b56a32f 100644
--- a/drivers/media/v4l2-core/v4l2-jpeg.c
+++ b/drivers/media/v4l2-core/v4l2-jpeg.c
@@ -470,7 +470,7 @@ static int jpeg_parse_quantization_tables(struct jpeg_stream *stream,
 		len -= pq ? 129 : 65;
 	}
 
-	return 0;
+	return jpeg_skip(stream, len);
 }
 
 /* B.2.4.2 Huffman table-specification syntax */

-- 
2.55.0


