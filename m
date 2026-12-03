Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287629;
	b=hdZlP2xxJPknueHzUHoWdAss99twXwJ3zlnWXCTdlzuf5sT4aAdf2vFERMgGQElxpCKd
	 Ix2knK39TdCNCLOeWYL6/8Sj8+Tbpk4Nbp5aoBRAex6heb05jAKy1Uyhcrs5VdG1SAcjC
	 fEcVjylh9uw/QCO80FUUbzYuTbqo6gPSaifbb+R8/2gCiMMVq6fGsEovaabm15+o0S4NC
	 2KMUwlRthjCVjU5vVopXXtfi3LMjm42aWWtzF4OQ4Zu6OptI9rJRBd42ghLtLd0xqMDDB
	 f3RofFvcz+vmPCHgELu/2abS3yNB+aE0TvdDPAtPekX9Ds8VOqxF9GkuE4YAUK4fNNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SfRwh6r9O3M5lrHL+QZMf7U0MVPodGGfVs1BquKdg2E=;
	b=3MzwF+L18Hs6kAcGUerIpTIdxNNMCtI2Jf3yOmCUc2hmgepAMl7EqkR8CisYCghI7G99
	 HprDb+ofJxNWBl2VUn7lP5EI+/9e1Ps4eij6crp0r/q45wL0ht7ETvD+xvdfgke22zdiP
	 DM+FWb5kfSb1TIXmPUZEE6fuQktzm0vwtnjni+dRw8qGSU5CXGImlD3eZLGLrtc0n2Z4p
	 ytBatdHJI7JWvTWMhMZkACg9N/fPnCt7ZjSg5zNLt0fgc1C+iLnhc7QeN0HAarXNTHybu
	 WzBKC39K3ufNY54yk6jdpadY2kB9EIZM9ihBCwYGwK/0g3tO6Mj1tMx7dFfRG4X+oTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvReDFzX;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C952E606A32C
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 08:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C952E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bvReDFzX
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-380c28f9e35so709665eec.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 00:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796287628; x=1796892428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SfRwh6r9O3M5lrHL+QZMf7U0MVPodGGfVs1BquKdg2E=;
        b=bvReDFzXGscp+lfefjjL6UBo7bkJ0DCCr6nCnckFSqL+aSu9jNWh7qxJk/V3cuYj+1
         iJVWeu5Z6hfb7rUDlFANkUU+qbQpEKiYV3m5bkMpgsT2lCknpCgSFZDK2aLFnARSV8oE
         XZquhRJlI7UApcRuHOvz0oiPybsfuZevT5h/maiHaf4h1zkH75aDDcg+0/Lo87fQEsqw
         nBiO40pKP0nu8nOUjYzw4XATS+18DjFhm/MV73FxWMz8YP/DUba5FJTuv+VVeKBZS+zB
         FMCxW1KE6C7s6/3Qtjv595lpb4GpX/BGT1vM0XWiGsaIlbJFJ2FXesLWQ+2vU+67/TAe
         Ii1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796287628; x=1796892428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SfRwh6r9O3M5lrHL+QZMf7U0MVPodGGfVs1BquKdg2E=;
        b=dBX2QokBXfttyLL502PXXpStDTrOKrUgpwTjcAhNY8HnqZv6JLzzDWvLat9L4aMpsQ
         VMLcxn8XjrzgXndMjdb029zQCaaI9C1P3EyvsrfHVzixU5kD8yxyRy7h/ipSFxyu7fGM
         6sqLln/hmWvlTumwQQc74zcj7jnMHwHC+sfRU5xS42ae1SqMthAf6Ht7L7TUMvACpsfa
         9gGk0ZwMmnGbRLc+fIrfMlxV6B7WJD3+Psz5sBqAWzlOJRm2UqfJPd9E2ZVZ2iUAGnhl
         rQZxhqrsDy/lWTymikOWMICmwEreQ9oWG3v2KAxccPcIn65UwAyeBTPI8JJuFo8yJkNL
         34fA==
X-Forwarded-Encrypted: i=1; AL+hErF+G2koyO/iKE15qYm+AFhtCjHuUiqgFucqGRlCkf1LqGf3rDsmoNjHEQ5OFE6OZidIrfufdp1uX7TTVQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZWSJBVfF3fRwAsEELA93O/46WHrYf8iiduvwo1mqfh6fPCir7
	BCefv1bGQNbpY+oZUeonm5MIYdkVpBHM+izF+VPQ8P7nypU+pm+iI4Q1fTyk5A==
X-Gm-Gg: AZFdTZfL/twKQYAbw5qc1bGXxBdB6Y3Si2qfs+Npt6gXCUfNWhvPwhZHHwK8GZD4TVZ
	kO1FPD9R+qqarLvOGe5qrS/APVbwdc2W50xDKgPWFmweYqkWgPv2yw9hGFxNSyFymmuVMLSDiGB
	iu5wpJBoDvS+OxZdD9RBlr2b7vMkBKErzj13nUsxQDTbMFNqZvBD0R4CR1KcPE08X4+U+9/moJf
	QBcCo9q/Ykft99bcITpbaVUO8XCCPd0PqdXYpG/jskfwlK1lG4DXjazJHYMFJwuJoEWMSbP7YJI
	TC2w4FmeYdkU5QdAz27QJKS1CIruQ8+JFDKaoZ0YS1xgPuSElf5DR9L/0UpQFVDdKSL8cr6lZnb
	sBt5Fn+HZ5aZdPJpueQd8CM4M5neMo0d64CL4ADFGZ9S1lU+KXf/ed5806iEWTHw923jBpnz6xn
	OdtHmtnR8/yM94XiQePrrpFP6/2ZfOr6zK+mq/lNvWphaDdXrpPER0ewAFQvlfBBvC3VvDk6teo
	l0CGq8dePhOGtB1U6UE7cHlzaTpx4lrUjCPCMJNLe8O2V66GtngGt0CFqYXXqhkGv0HytpPRcPK
	PqiHznHxj0EL/Ep0b7L21ziTNlp6g82tvPictQNDuT14dcQS1//4viRYHz7oNxK2jhVj3m6x1Fk
	=
X-Received: by 2002:a05:7301:160c:b0:386:ab85:a011 with SMTP id 5a478bee46e88-38742e09632mr1163942eec.27.1796287627669;
        Thu, 03 Dec 2026 00:47:07 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385672c6f31sm124300261eec.15.2026.12.03.00.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 00:47:07 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Ming Qian <ming.qian@nxp.com>,
	Zhou Peng <eagle.zhou@nxp.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 0/2] media: amphion: fix two out-of-bounds copies
Date: Thu,  3 Dec 2026 16:47:02 +0800
Message-Id: <20261203084704.1181994-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Two fixes for the amphion VPU driver. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harnesses and these patches.

Maoyi Xie (2):
  media: amphion: store only whole messages in the instance fifo
  media: amphion: reject encoded frames larger than the stream buffer

 drivers/media/platform/amphion/venc.c     | 3 ++-
 drivers/media/platform/amphion/vpu_msgs.c | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

-- 
2.34.1

