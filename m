Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=62.149.155.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796571913;
	b=xEC6JtBZFJKR00J5s9TceKFokbEX73V4D/v217xAb1g5SXwMXJnwAz+rfH7XuArTYe84
	 z6hBCPUmjTyfA8SHpMVMBZVaemNPwZ2VWZVzkOFYFPFjB3Bk6rfSIJ0tyaOsc+bdE6nnA
	 xo98j8swcOV0a7mYdqeKUUlzUmac5jNc+1tQ6tWO0fj6ZUKmrUqJNE00W1s9r+yf5N5NF
	 vIfHIcq75GCnS9CCrfhgOlsZI39MzV+qr2yuX5Q/g9FCnqRzJRBdTZPq+zjtJDmcsGIE9
	 c42n+aBDhoi0V4mMQ7KVMVXogQWO8oDxxFrz/WPwkXcTY/u7+4b1qjMNSb9UEK3Fn1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796571913;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CMAE-Envelope;
	bh=FMjmQ/NBN8KSZFtvl0JtE/r03M5lU1Zo+7nHHF4lrRQ=;
	b=lrv5J3sAxf9dsidrVgsXYGJbFbuQIB4c+gbmXetYZ/HAr6EoPwBW066BWA7IBa0TUI4u
	 j4QjVxxQ6TPXXDO11S/DrXMDUg+QAmRacj/DfngAWoUmo7jkTZ/arooKhQjwDcaptWI11
	 dO7RvvgaipkEf0ZBJl+MSfoZ7YUmjb3+ZSifKP9vjCzhJUQruUVlxrXCtl3oIlQ1bdKy7
	 twXZ/xgYWUfIZyzBHCEL1FdlgkWFoxALMHOZX8rOQef+FSm3dlq+7xY1ccYyMXAxXCdts
	 Pv3D3jWFUJK3j4fcfgTWoseTZDjjEdDtrB/qBHRAGYFOXMO+EUowwzV1VwAROjQVsjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=benettiengineering.com;
	spf=pass smtp.mailfrom=benettiengineering.com;
	dkim=pass header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y8kDLWRR;
	arc=none smtp.remote-ip=62.149.155.165
Received: from smtpdh20-2.aruba.it (smtpdh20-2.aruba.it [62.149.155.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA4AE606A324
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 15:45:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA4AE606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=benettiengineering.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aruba.it header.i=@aruba.it header.a=rsa-sha256 header.s=a1 header.b=Y8kDLWRR
Received: from localhost.localdomain ([87.20.76.210])
	by Aruba SMTP with ESMTPSA
	id aEQBxaPRGPJBKaEQBx0Txk; Sun, 06 Dec 2026 16:45:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=aruba.it; s=a1;
	t=1796571904; bh=OnkDnb+XsPMhBGZTV1YmN6ATwDIWZSPpbSetrbfOWaE=;
	h=From:To:Subject:Date:MIME-Version;
	b=Y8kDLWRRNNBuEa/Zn5AcpSwGRwNtjtklmLAPjDfF1yhT+f9h/tCXPpTh1HPYGLbH1
	 jIYZCe/JrHlQuA1buhcI4B3Z9y970WuWyaDH7BaV+wAOZWf11i/ESQ4wJpuIrsT7dL
	 qtMRu7DD5hk0fUtxkGyCVuftKVT3wg9X/IU9CI/9PScXql99AoCuYxxHNciTMJG7dh
	 emngWefTESjOteqj//HfKhROw8Na7xGqH0er0i6IZo1RqX46FafrwCHZ+hlYv0eVOH
	 Wt0Pxbl4+IJUcxS+dUW2xxrQqau8mxfZq6pzOj5NZVW3KAE6c4QDniImlFIohX5eWk
	 Ci6PWrm1uswrQ==
From: Giulio Benetti <giulio.benetti@benettiengineering.com>
To: linux-media@vger.kernel.org,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Giulio Benetti <giulio.benetti@benettiengineering.com>,
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
	Paul Elder <paul.elder@ideasonboard.com>
Subject: [PATCH raw2rgbpnm] Fix sign-compare warnings on 32-bit platforms
Date: Sun,  6 Dec 2026 16:44:51 +0100
Message-ID: <20261206154500.187343-1-giulio.benetti@benettiengineering.com>
X-Mailer: git-send-email 2.47.3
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
X-CMAE-Envelope: MS4xfMrzy1DceSVPMe4M/i7vFuHVdg83DEYI4uLJBB1FVp7vIBzGIrk334laUcXAdoyyafGVK7SxxEFgF1H7S9m0MhrrDyalHbkkdybTZBu9cjhZ8VUl5bCR
 CwdwILY0b0kFJ14kdXGjnNgcOkTEiXS7P/ddf8vbTTkXb1UX7pl6kA+ae4gljSu8R+WzIYo0Fj340Ivhrj1bMgRjLPhrvS+ysjf4sPIkJOCe65b1RQmCtzxO
 Q/mH0FDyTcg0olSeg6JPcPNfYfNUuJJwq9sf10S6NyrWKyic/fGt939OQ6Tpcji3Ljqw/o8P6XKUlYCZe5CA/sx8fOYHX1kMqEzYlQ/+r/+qwP3sk5Y793g4
 WGYP+5q4VCsfIQKv6MYQM2w/mAG9kbaonWCemlKKPskQUEcJQVd9CltEbTm9oQB3v0NAN/zB

On 32-bit platforms long and unsigned int have the same size, so
comparing the long file_size with an unsigned int value triggers
-Wsign-compare, which breaks the build as werror is enabled by default:

raw2rgbpnm.c:173:36: error: comparison of integer expressions of different signedness: 'unsigned int' and 'long int' [-Werror=sign-compare]
raw2rgbpnm.c:185:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]

file_size is known to be non-negative at that point, since the ftell()
error is checked right after the call, so cast it to unsigned long for
the comparisons.

Assisted-By: Claude Opus 5.5
Signed-off-by: Giulio Benetti <giulio.benetti@benettiengineering.com>
---
This was found by the Buildroot autobuilders on 32-bit ARM:
https://autobuild.buildroot.org/results/800/8008fbc421bee58be3e180b118710be2c0fe1f3a/

 raw2rgbpnm.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index 0c71be3..630e4f1 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -170,7 +170,7 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
 	}
 
 	if (!*height && line_length) {
-		if (UINT_MAX / bpp < file_size)
+		if (UINT_MAX / bpp < (unsigned long)file_size)
 			error("line length too large");
 		*height = file_size / line_length;
 		*width = line_length * 8 / bpp;
@@ -182,7 +182,7 @@ static unsigned char *read_raw_data(char *filename, unsigned int *width,
 	if (!line_length || UINT_MAX / line_length < *height ||
 	    line_length < *width * bpp / 8)
 		error("stride %u is bad", line_length);
-	if (file_size > UINT_MAX)
+	if ((unsigned long)file_size > UINT_MAX)
 		error("too large file");
 	if ((unsigned int)file_size < line_length * *height)
 		error("out of input data");
-- 
2.47.3

