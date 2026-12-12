Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797101011;
	b=ayVTBDIqSj68bvpnO7xRZDQOt/Uh1qweeyJG3j7Yy33Vhka4RgJtXB1NFs0TlhwGLzRY
	 YEIsQLywmH59WMqmoM7lxqRNzKtBZ741344UhrSn6nu1QMA5km6B16iEj21JO24ncbG02
	 2NTstWKhpSyux6bggbC4bMpqX5rW0mFQmh7IYAxoTlsgIw5OdDWpw1t/w5q3hVaGktpuh
	 TpYRCQUY2D7LA/O9fEUZ7HVImc7oFO0rYMQZRnDHW3+BBhVtNzU7WH3RSy8XHYGvP2OcP
	 Z1tDKNtwmxK00ZPCjVuD7GV/g4DGlRHLdEXIbB/aBaTNFqgbuDzYyx058Bave42YEbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797101011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=UdS9n19CU149hfWxszk2MutO0R58jj9yzEk8+7pDgvM=;
	b=j6yCIMTgz7NSt0h4we1uwB0znRbXFdHtEIiukV7b1voKTpr4CzyMBec/XZfLX6hFMtEh
	 wPRc6wPh2k2WqzLazOSJSS2wGrvr+dcKpqE9HB2eu5NcO0MfzPvw9zZ7d4IiO82prQC+H
	 3QP7w80hZxxhWD3IJBAG6491+4tlMvMfCFGxBtWLbp981vSZkA23Z5sXSVVWwJ8z7qxPx
	 3W38Y8WI6vDhCqZLsj/WoxM/lkCKoyin4s2bi3/OqpXaTUymjG77rvKu7WQZ7+3gvs93i
	 9Cat5cwVQWx6phk50uXqHTCItnm7IzAbMADl6QqNktj/X5GYg5c4cyGQsc90QLi5u4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnoPQUkk;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7373606A31D
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 18:43:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7373606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MnoPQUkk
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-85ac281604dso1193460a34.0
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 10:43:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797101009; x=1797705809; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UdS9n19CU149hfWxszk2MutO0R58jj9yzEk8+7pDgvM=;
        b=MnoPQUkk3kzAgQTCbNeoOTn+KpTn8qtRYmyGUlIDWNeSSKrbyjGuZq/CQsm4dZslZA
         jOSFhv4Yxs8u4gzDKixH3hswaM+hsXl6MEtjLM4CT4paSsCSI69rZX4HigWO5+F426Pj
         GHmlSBujiIor51voGy+RF0JuDBqM2Ub/ZHaPhS5S1ADsajuT/SOikoTOl1wRsn6gyqNA
         cYLutfFo9JLsnh1QIt0C9je3gLg0PjCHPRP3AwE2qNH4b3hHQaqTZVEabKbCiTK1VBHC
         tur7qAWSF0nr3lHBdubjpFjyyqdIuKGVYO7NouDQzrghPYCBFV+Xq6WVVs5gVuLvOfHb
         V6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797101009; x=1797705809;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UdS9n19CU149hfWxszk2MutO0R58jj9yzEk8+7pDgvM=;
        b=20DHcF3M1F/1ndnjcREV6HBSWevpQ+TVSoZUpq5XGElnAcYfEGXffteHIGHUwgTtoL
         xr5dM1WAGE1Nb+ccmEoCbr6FN5umTA1HApr6RzYscfZoWNIdB3dtYimzkEudOjvL2wDB
         Er8IIHM9+RFVd004IH+yPJjfj1/9qvfyTfSUreXmIeWNQSd391wSa5p17Ff/TtQXerbH
         Th/gpdetdVsIcc76ZrQ0gF7uPJN1Bn6rYWJPJY33TCaatQLPc8p3tqttkv3YcBe+NXEw
         lwsCrWcCXfAPDKq1HaNL9FjOpqHI8TzTOxVbxa1ngGH+6OWf5jFuAIJxIjTAlrKY/rIZ
         IhPg==
X-Forwarded-Encrypted: i=1; AL+hErHi+aU593t+eSt3oCDRG0bfH7OSVDbktfAvo0Q9XBIqfwwJRlsgfmHtcDYPSfkXTDC4/YRQJWB8h1dBmQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8KA0xYsk/SfIGhop4GOaGqAx4SfxKzBEVF+81RmKZ2SmTczLLF
	kGww+xjhC0NtIi6CmjsrjjlmcbTyOwqVU7e8dSbAVgcxJeDJKmygV3M1
X-Gm-Gg: AZFdTZd1qT6mhSWgBwQgomIEfelkrZVUqdBOplBIRbc+9Ij7jCjYE1OhXIFwujVDbvL
	pW5L9+8Osy7ZMoXK7HOc3/nBtkojARM6ru2qW5J/4bNXkQQONfH+KymT25KXvSSFSno/Qwg3zer
	SopUOsqBM//WCUsFneUmkB9LG/05R102OQv/nydogrpUy5xDSVYWmE1rVvA4C7oxLKTlM9mEWSF
	YNlPK3Oy+L8cb29KqBqFCeA5yM/w+grJCcfCjh/X22IZD6anBN6iDNMccll8OZr9wbWdfViER7f
	sAw8giy/vXKayCZJFO6DaRNP/udMcFI56SqBtdeybA9mtMk6Z2pUlvK4gV9GyBi94A3YoR6UbVr
	erFRxE8gfSepzlIotds2laCxmUS2HmcJuCj4/l8R58KS1YPofrDUL07Grf9KtDnlE3g/CIO2v1t
	NMZfiL2TN/AF/eixb4x4Z9NMUbv831jhhnS3AS3VVGBy1Y3LfKdrZGMbWvt0Psz/NTVkoqCSKkM
	hPKYDezk+eA9uBPpjT9Wa8xjvQHsX8vgtlUMAP7OrUo7QoLMSLr6UTpu54aBUvE3JeTpkP8qPi6
	3R8EdTaJv76g69jVFfqTvQln6N0zZYaunFAUAT5St1hUC+gzF0E3yER2Mm1am05+yVRrSB76YFD
	Ffbjda1KzswythA6T9VYbkYVX6H9KqF6fL2SjYvi4j7v1V6N9CAHHZtd22kQ6ZU3/uoM=
X-Received: by 2002:a05:6820:f02e:b0:71b:7d6f:d41f with SMTP id 006d021491bc7-71c621cd7b8mr1759440eaf.3.1797101009460;
        Sat, 12 Dec 2026 10:43:29 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd3cc2dsm1792744a34.13.2026.12.12.10.43.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:43:28 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Eugen Hristev <ehristev@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	Jacopo Mondi <jacopo+renesas@jmondi.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH] media: microchip-csi2dc: don't put the input endpoint twice
Date: Sat, 12 Dec 2026 18:43:10 +0000
Message-ID: <20261212184326.1160370-2-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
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

csi2dc_of_parse() passes input_fwnode as @prev to
fwnode_graph_get_next_endpoint(), which drops the reference on it, and
then puts input_fwnode again on every exit. On OF_DYNAMIC kernels each
probe leaves the input endpoint node one reference short, and once the
count reaches zero of_node_release() reports a bad of_node_put(). Take
an extra reference before looking up the output endpoint.

Fixes: 2de0b3c0f678 ("media: atmel: introduce microchip csi2dc driver")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
An LLM helped me write and run the reproduction test.

Tested on media.git fixes 870d766e7558 in an x86_64 KVM guest with
CONFIG_OF_OVERLAY. A test module applied a DT overlay with a csi2dc
node and probed the driver twice, once with a parallel output endpoint
and once with a CSI-2 one (the error exit). Without this patch (3/3
each), every probe dropped the input endpoint refcount by one (e.g.
6 -> 5 -> 4), and removing the overlay printed:

  OF: ERROR: memory leak before free overlay changeset,  /csi2dc@d0000000/ports/port@0/endpoint
  refcount_t: underflow; use-after-free.

With it (3/3 each), the refcount stayed at 6 and nothing was printed.

 drivers/media/platform/microchip/microchip-csi2dc.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/microchip/microchip-csi2dc.c b/drivers/media/platform/microchip/microchip-csi2dc.c
index 0368f3e80c0c..fe18180f6b0e 100644
--- a/drivers/media/platform/microchip/microchip-csi2dc.c
+++ b/drivers/media/platform/microchip/microchip-csi2dc.c
@@ -593,8 +593,10 @@ static int csi2dc_of_parse(struct csi2dc_device *csi2dc,
 			csi2dc->clk_gated ? "gated" : "free running");
 	}
 
+	/* fwnode_graph_get_next_endpoint() drops a reference on @prev */
 	output_fwnode = fwnode_graph_get_next_endpoint
-				(of_fwnode_handle(of_node), input_fwnode);
+				(of_fwnode_handle(of_node),
+				 fwnode_handle_get(input_fwnode));
 
 	if (output_fwnode)
 		ret = v4l2_fwnode_endpoint_parse(output_fwnode,

base-commit: 870d766e75582759e2cb3d214a4c39aad4b031ea
-- 
2.56.1

