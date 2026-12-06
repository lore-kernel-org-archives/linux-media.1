Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.158.117
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575393;
	b=03ksFripz//BBO+fM8irqp168LskfUI17+RmMI+1md5kfjp1M1a2JFA24DtpAqWu02mB
	 b1y3d0aFpyK79b+jZv2AtaudLWK3vkU8qFWCADbX+YNH7UxTEdGwMM6p0VwhUFJMadC0K
	 DXox3lcBmZxDsDsHLdgseqjz1CyF2nT5kU2TmDq0a8rMVd4S8g+SfX01eJ/MQamY3dRYS
	 DxPNiDdkVJgO4TiMITZ+dPp5CB9fE8RhHgLJMQdlKN1yqzYAzvPM/rRqhFHI65HKeMeBs
	 98Mo2Y5Ob4rtpa06qz/Uwu1ufyzepITjM/yhOrkByblJh4b13dJH0kf+uH3UhZq4s1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575393;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=rRv0LLfEnz35z/IkdplEN2xxiro29+jEyCP6NkE8vr0=;
	b=yJqFzKBYNI9zGouOdZVk23elggn7h9WG/1ii20g2NG7ETHy+AiRwJbjnfrveP7jGP/va
	 Yf4E+dZmsJOFbBfS/yj6qp5uLJW1gNKEUAQPtuZmDXeoCWHNH8MqT+HrA9E7/OhQcLycs
	 EF5ig0AduuHyVugTPl1Xvbf9r1X3/dbxAp86ux7QTcVlLJYmQ4ul4qxXtMSbENGZWV1c6
	 w1uzGlPs7i8XcRWgxdKSItN7zDFwdbw4AUL6yQhTWf4EOK0PUWFBMU21pWDQJ8z17ZtWM
	 S50N9BCKvaKpBWCyzwfdDnMEm8MAtt7MwJJVtzFO0EMuV7mtq/XRop5IWdaZupPdRgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cv6dJF6R;
	arc=none smtp.remote-ip=62.149.158.117
Received: from smtpcmd03117.aruba.it (smtpcmd03117.aruba.it [62.149.158.117])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73719606A321
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 16:43:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73719606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=cv6dJF6R
Received: from localhost.localdomain ([87.20.76.210])
	by Aruba SMTP with ESMTPSA
	id aFKJx1QYJuR3TaFKKxG2nt; Sun, 06 Dec 2026 17:43:04 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796575384; bh=L+UU3XxrheCO246XWlRSU3HxaZxQP7Eim/Dej0+htz4=;
	h=From:To:Subject:Date:MIME-Version;
	b=cv6dJF6RyCE2m0BDxN4S2gOwdfYsVFDKFDWz5SCInFjUBnr5eXpQ7xH+1lbC/EaTR
	 mEHOLy5uwUQtV9l0YQByycFC+HLm4sjEqYOEB5eH/RkA38lssHJNUXvTfTG5erhS9q
	 XoSjiQ55vG9dl/YXCBhVCPq3d53JE2wBNzFFAYHrPoTsaK/MW4Yq6gwYS7itx/WbiF
	 aFVeKaXXZwhNQuD8rvBbC6YHzKHBocwCqEwcryM5f7Y7/GwsTv+hjOUM0OV/drGB0r
	 hP8D/HYQnyhXzDzWXCorINzL7HbtXUOS5aTXtUlNXQc5tAw8+08jTentHwPWpiWxC5
	 N3fOFq+Pe6lOQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>,
	=?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund+renesas@ragnatech.se>
Subject: [PATCH raw2rgbpnm v2] Fix sign-compare warnings on 32-bit platforms
Date: Sun,  6 Dec 2026 17:43:03 +0100
Message-ID: <20261206164303.1570127-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
References: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CMAE-Envelope: MS4xfHIqh25oAApyn18xlOBaQ8SJTwzpvCIaTVHKewTvXpHy56MyYf6fRf3B40P5okUd5SryRZBNmjxPGSOeB2SYsHFIjZM83pVjN4zOy0MNR3NF1zfZ83mG
 nt8LUbgrsC5VK0LUBwJ+ngusBHegPHtD7oKmklp/DHG6UA9WtjqLSgy0imq5LPiALlqMfajmzeaid5Xc5/qlhdhVqkFS06zH9Wcv/xGg5PLDiKfJiINRwk8m
 7UHEE+iO26RvDfSJvcpf0/BUHwSEo1NxDynIHkJKyr/vOrHXOxcgnP/7BfFrCP3a0cFWH5/zT/iNK8qSxOce9POhKfHWo4Z00HM4/CWg58SlajOVGUskCO+x
 PibTEPzOtNf6/wXRGCmfksBYflot9Y78opjDH3HsGk8dCbRDSiVSJA8X/+sCUPncB8VzeQJOssxqFW0XSYG8U9xfnCFGUWXefgxeewLBg7P0YjTP2/tcMZOr
 eL0B6iJhrPivJw0G

On 32-bit platforms long and unsigned int have the same size, so
comparing the long file_size with an unsigned int value triggers
-Wsign-compare, which breaks the build as werror is enabled by default:

raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]

Check the value returned by ftell() against UINT_MAX right after
getting it, and store it in an unsigned int variable, so that the later
comparisons are between unsigned values and the casts can be dropped.

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
Changes in v2:
- check file_size against UINT_MAX right after ftell() and store it in
  an unsigned int, dropping the casts, as suggested by Sakari and Laurent
  on Paul's earlier patch for the same warnings, which I missed:
  https://lore.kernel.org/linux-media/20261111012621.1701729-1-paul.elder@ideasonboard.com/

 raw2rgbpnm.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index 0c71be3..fcff6a0 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -159,8 +159,11 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
 	if (!f) error("fopen failed");
 	int r = fseek(f, 0, SEEK_END);
 	if (r!=0) error("fseek");
-	long file_size = ftell(f);
-	if (file_size==-1) error("ftell");
+	long size = ftell(f);
+	if (size==-1) error("ftell");
+	if ((unsigned long)size > UINT_MAX)
+		error("too large file");
+	unsigned int file_size = size;
 	r = fseek(f, 0, SEEK_SET);
 	if (r!=0) error("fseek");
 
@@ -182,11 +185,9 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
 	if (!line_length || UINT_MAX / line_length < *height ||
 	    line_length < *width * bpp / 8)
 		error("stride %u is bad", line_length);
-	if (file_size > UINT_MAX)
-		error("too large file");
-	if ((unsigned int)file_size < line_length * *height)
+	if (file_size < line_length * *height)
 		error("out of input data");
-	if ((unsigned int)file_size > line_length * *height)
+	if (file_size > line_length * *height)
 		printf("warning: too large image file\n");
 	if (file_size % *height == 0) {
 		padding = file_size / *height - line_length;
-- 
2.47.3

