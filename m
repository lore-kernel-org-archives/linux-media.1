Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796490311;
	b=Z28PdbQ/52daC6tWXe0/QrV75VWBpaShGwBedUHa90G9CQHfMFuCI8pSycGW80cllC5k
	 O+lHzy6BAWVTs2Ka/cA2OdYzSfjnq9iIu8DFZsYsa1Ph+GlVrx0xRLwDXJuU7brMUevwC
	 wzpb3V+pQwa5g7Njyq+OrKa8lDbl/w4IqeLbkkk/nGXA7pBzAOuiZ6K/7R6Dz+0ziNtqQ
	 hQgLo6DgdkDujZJnRaqUC4dt31NZoM6Clu5xmYw+EKEAB2VmH0JwsbkGiSZ/rbYwFYgt+
	 nxH5jlo1E/SDpl8aAx1de3rOItEyxMWzYpa/ogpnoZHSwFMhL5QerF/HbFf+XYSertQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796490311;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=idYYSb2Rl5jgXzarS2SsuYgFgsPypULWZkY5zqJAjGs=;
	b=3d9dD5wMRXhjaF+hQyQM/Atrd7KZJ9X6NEPjvSOSj4mjvci2wnIJUnLCNudxxZ9eUxGG
	 INuDBaWB8l33miULK4PCqeC9j3c+B4qhoWN0ECHqqOX8JjyvkWHztKLKQndC9Uzmn4EUq
	 bxBMy2DuM658Ka+Nt7fZqMDU1rJkVQJDDZ3apzcHWn7IoWwWnTN0ckHSGDUoYBRj0wt0y
	 TwDKHiuNyPmZEV2b4JguhQkELYo0dqVYJkhT4TxRklovQEFjIJ9k8hJFAGNn6t3adj8t6
	 oO/2brgY0pIe5GHPWV0pdmwZOITMD62LRlpKTIafuGZqnE9WeTOHY/OoATy0jjhFU5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Z6/PLShM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83479606A31F
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 17:05:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z6/PLShM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796490311;
	b=B2jkhavIDTGdC0A1fgXmFOTELCjaZupyza7tK4WuXfdWIddr7KyzWUq1InN7un/+dPzV
	 hXdx53VmIRd8qtFmzQLTOk5RSLRpHqXNhwAiblrQtZ+SjdXsYPmI1zV0xJhxKKLCcxo76
	 Huypz+DPG34Wm+w1vybM+HPlMCE0OXgmJQ1OXbcmvtM3/ekiBwj5F0v07dfPZuVpOw2yT
	 K18IS13jQcP1k8qAWLGkYRzH/jo532LnTUCpQ8mlbaH6rG1ErIXxbebRIdKY7MchvQ1Gf
	 bzvKIT5WEJQulXGP9X8juj1spfSusy7LQTE1EcyITW9X9XqzXDqcP+WYJVlYtric2HQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796490311;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=idYYSb2Rl5jgXzarS2SsuYgFgsPypULWZkY5zqJAjGs=;
	b=r2SMVun2ZVOjCuBdQUmOJuMtZ/UJVdLbRB9/5iOcQ28LMT4HCDdaWIM4eF4NgQS9Q/iu
	 X0OAQZn3Gz7cKEvTsnmkHjtU/2YvZVETfo55ObCT7vr4GRjd2HRWd7l9QN4AF/22M5CrP
	 +cg4QGMzT8wRIXGTNS1vxohnM1kDEsTO9VztHvi+F4GJbBkCKcn7xvsP1jEIZgYrrcWSH
	 zK5VIFNSEVd7StJiJOCQvCr1Em04rkZxFrekgxXBZWdV/4QmVAJ1u625m5q0K+Wx5ogw8
	 BpONDTPOZQUQZlAUX2XQ+zYROdzppnyJFnrhhph/qUDCrKt8kOJJOEO3W80Rf5a02Ww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BCB291F00936;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796490311;
	bh=idYYSb2Rl5jgXzarS2SsuYgFgsPypULWZkY5zqJAjGs=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Z6/PLShM8JS2JtSgya3Aqws6Wja3HRNQ6163wMmafCMESJmttI5HcJ1d2RbuGk96D
	 cnxscsovfAdhVtmlYsrr+Qj4pqc/EuRp5bt27kSAN8J337foXGGle0u4OM8hJbARdX
	 /5OrmKv6q1cZ7zSR7cF/DhjcJ7b73WWYQUaksiJoWvSYWH7vPPt1fLd1NB0H+3WV+C
	 fff7v72lIalab5ZjwpskZbHAOWYkE8FZR6ZhDaPnLSY74Q+E2knwM85xJNIMlxTia6
	 p7Cwfvu3bxwWkMD8qAaC3yunomujDbLg4ZcfA1jG6JBJvH4wI79VdpcrZOXPPqjs2x
	 e4mzscihXetfw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 49DE7503C7;
	Sat,  5 Dec 2026 17:05:10 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH 0/4] media: cx18, ivtv: fix four out-of-bounds accesses
Date: Sun, 06 Dec 2026 01:05:09 +0800
Message-Id: <20261206-cx18-ivtv-bounds-v1-0-8d451af5ec19@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEVEFGsC/2WMTQ6CMBBGr0Jm7SS0hKbxKsZFO4wyLorpQENCu
 LutLl2+7+cdoJyFFa7dAZmLqCypgrl0QHNIT0aZKoPtrTO2d0i78ShlLRiXLU2K5GgIwfrR+RH
 q7Z35IftXebv/WLf4Ylqbpy1iUMaYQ6K5RX/G1sN5fgBC1eSynAAAAA==
X-Change-ID: 20261206-cx18-ivtv-bounds-c6c3aa285685
To: Andy Walls <awalls@md.metrocast.net>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Hans Verkuil <hverkuil@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796490309; l=1204;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=d/lTFE+CtRKyaA36Nh70FWu4HLZaMkKOi+NV9vzFR3k=;
 b=/M0ZrWLRYS2n79viPuXFdspAZpfSuUZ/s8YFObjFOc+N8fdIj5QdND9m/GE7N6vXoHy5shROo
 J6FPShd8tl6C3EBASpmL3VhK5pzPEtuKNI894bfmxYe+flcdRsg3hpr
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

cx18 and ivtv have the same two out-of-bounds accesses. Neither needs
a faulty card. An application can make the ALSA PCM copy write past its
buffer (patches 1 and 2). The pack header check reads up to 8 bytes
past the data (patches 3 and 4).

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness. Not tested on hardware.
Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harness and these patches.

---
Maoyi Xie (4):
      media: cx18: keep the ALSA PCM copy inside the buffer
      media: ivtv: keep the ALSA PCM copy inside the buffer
      media: cx18: keep the pack header check inside the buffer
      media: ivtv: keep the pack header check inside the buffer

 drivers/media/pci/cx18/cx18-alsa-pcm.c | 13 +++++++++++++
 drivers/media/pci/cx18/cx18-fileops.c  |  4 ++++
 drivers/media/pci/ivtv/ivtv-alsa-pcm.c | 13 +++++++++++++
 drivers/media/pci/ivtv/ivtv-fileops.c  |  4 ++++
 4 files changed, 34 insertions(+)
---
base-commit: fd568e1139cc43b39fad1108463d1f7681d82ce2
change-id: 20261206-cx18-ivtv-bounds-c6c3aa285685

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


