Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.167.242.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796954506;
	b=mGjQHieE1nctCK124ni34GVDUhGE3fh6CARWAGpkBNKRBHAO/DRZLKf9mg5dariPdqVh
	 bi6c/VZpwp015FyJY8UeNA/QKOzMVYgsNGZAyaCfD7xfxNWm7Dk8dx4YbYR4m2sIOog94
	 xMqHF/VqO6ta7tjBXHYrASbPcT4xnuNiviWY5VXiHm5JojLYJo3109sgGox9YCzAU2Oua
	 iaVODlS/WriiBtU/qfs7YdQJ02f28/0eRHRYh2m2FJ/w5mzcomniI8yw7xn1LbAIW6lod
	 ImtKpf+xyArE9DQj0rlga6988UkAfiwAaIDnhAlr+/VNVmemBCmMNdXdMJYLSi8PY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796954506;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=K2u0y1QH2j74ytX34QCQU94Qfl/KRKf6TdS6OG6MztQ=;
	b=TrhZYboleRA7SzciZkPhvK1Owz5LyKqkw/0dznYo+8jLjuIqCQ1DG5IZZIb/lBji94zL
	 ZP8cBIRRbigNyUFo/oYDyrIiaDFLUjA5S/rF4kIvyMEs3rhB3drO3/GwGgQr4vPpsQGzA
	 iaHXKYxTksmOQgnmtFTq6TrlzNQp3N3/10RT1iWeG90slRQYTI43ZA8Hk5/cpMmumzx24
	 w8kpgRy6UMH6aX5sZ5tJ7TVXYeiNBB5ozutGi1dBfeSuUos6w2OlP5CXmJi+ukJdR0937
	 R2MUGMfiuRftSoWOKU/TOnwOhOfG+eHaWlYid7npT2fcCFOGOhJaKIphmex/6rT/bkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ideasonboard.com;
	spf=pass smtp.mailfrom=ideasonboard.com;
	dkim=pass header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Q8rkfQmD;
	arc=none smtp.remote-ip=213.167.242.64
Received: from perceval.ideasonboard.com (perceval.ideasonboard.com [213.167.242.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EC5606A31A
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 02:01:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ideasonboard.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=ideasonboard.com header.i=@ideasonboard.com header.a=rsa-sha256 header.s=mail header.b=Q8rkfQmD
Received: from neptunite.hamster-moth.ts.net (unknown [IPv6:2400:2411:160:2f00:52:1097:507b:555b])
	by perceval.ideasonboard.com (Postfix) with ESMTPSA id 3D469227;
	Fri, 11 Dec 2026 02:58:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=ideasonboard.com;
	s=mail; t=1796954338;
	bh=ihln/k4CTy2qa0stiWhl30w6LYnejlSURh/Y1nsZwJ8=;
	h=From:To:Cc:Subject:Date:From;
	b=Q8rkfQmDqA2qUUhMNY6r00gnrVfBtr8379L54pwc4Z6J+HJ5VI/RjfIJ78eF5rWMW
	 d6Lz4DvyMB5dCQLNStIPER5K2KvzUcWYZKixgJO57Sb6UMmNn4+/kdETRJlb3AW+Zf
	 YcEAzC6JFn5tfIZ0HgfGFn1r48RwWskrnMy0Xfcw=
From: Paul Elder <paul.elder@ideasonboard.com>
To: linux-media@vger.kernel.org
Cc: laurent.pinchart@ideasonboard.com,
	sakari.ailus@iki.fi,
	niklas.soderlund@ragnatech.se,
	giulio.benetti@benettiengineering.com,
	Paul Elder <paul.elder@ideasonboard.com>
Subject: [raw2rgbpnm] [PATCH v2] Fix sign compare error when checking file size
Date: Fri, 11 Dec 2026 11:01:08 +0900
Message-ID: <20261211020134.1164453-1-paul.elder@ideasonboard.com>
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

Fix the sign compare error when checking file size by casting the file
size returned by ftell to unsigned int, as it is a signed long being
compared against UINT_MAX.

This fixes the following compiler error:

FAILED: [code=1] raw2rgbpnm.p/raw2rgbpnm.c.o
/home/autobuild/autobuild/instance-5/output-1/host/bin/arm-buildroot-linux-gnueabi-gcc -Iraw2rgbpnm.p -I. -I.. -I../include -fdiagnostics-color=always -Wall -Winvalid-pch -Wextra -Werror -O3 -Wno-missing-field-initializers -D_LARGEFILE_SOURCE -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -Os -g0 -D_FORTIFY_SOURCE=1 -MD -MQ raw2rgbpnm.p/raw2rgbpnm.c.o -MF raw2rgbpnm.p/raw2rgbpnm.c.o.d -o raw2rgbpnm.p/raw2rgbpnm.c.o -c ../raw2rgbpnm.c
../raw2rgbpnm.c: In function 'get_file_size':
../raw2rgbpnm.c:78:23: error: comparison of integer expressions of different signedness: 'long int' and 'unsigned int' [-Werror=sign-compare]
  185 |         if (file_size > UINT_MAX)
      |                       ^

Signed-off-by: Paul Elder <paul.elder@ideasonboard.com>

---
v2 is rebased on Niklas's series that got merged recently.
---
 raw2rgbpnm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/raw2rgbpnm.c b/raw2rgbpnm.c
index d90d4b5ccc91..e1d31711f41e 100644
--- a/raw2rgbpnm.c
+++ b/raw2rgbpnm.c
@@ -78,7 +78,7 @@ static unsigned int get_file_size(FILE *f)
 	if (fseek(f, 0, SEEK_SET))
 		error("fseek");
 
-	if (file_size > UINT_MAX)
+	if ((unsigned long)file_size > UINT_MAX)
 		error("too large file");
 
 	return file_size;
-- 
2.47.3

