Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458866;
	b=RUv5spIT/7nhLfajW0fHfJogMwkiPxpZ1ykvGIoxPaUIh5TFitfcOf6/QxuG8EKCyKxT
	 eyXWnEpJQ6Dd8LLELaqCYfEFh+kzUdEV1JtN0EUcbw32yc0nwUKxVsAMKRJnnWDFZm/tw
	 CxBGfIhB9bCweD1mUdp6PVrmt+pdHdzvwC1nd7Xa8LjIKcY/MybZTes5RVwljR1i+yIlj
	 RnFyxdkMg9TAlNpvZNeVWaLPSvRthmO70xLO7435sCzKkc1T/AVECx4jFMiA+3nP8W4YE
	 jmCmLQq88kjFg2KTTlKm7HxDnp5WBXLhPBrx/w9Qe7PVVVeSWoqpFGlFbI9gHTEmbJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458866;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=rzK9h6mRT0UWQF9wX+ilXkeeZlqvMeuLtiOro8fEP8o=;
	b=1WDtgcLGe09I/0kAIJmkheFOxLxjd3X1LZjT6UYenW+uO6lzKeQHWsTjE0IZR4tLKc0k
	 9uhsrYiVcRn5xgKKWmG1u6MFbcr2aNBsyWlkA2loFs9Eu0kpCtkuVytiJzwK1oSs+5DFS
	 JkhStWJXlhNSN0WkjkOQcJvARaZ7qnaBh5431sWz8Mtym3wrBEbmxbkJ5a2fhgJ134HnF
	 3PF2P/RSaW20w9US0LTC0y5xuDSfkA+5QTJr3W+pfuVryMln1HDEkBwvnGEwsQMx3HXtW
	 s3CdkF9dxTvGr2EwZ8Qt47g2Vi3AEifGGST9uIL6JhaUavZkG9itbIEcNV07cINFSJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bzZ8z0Nx;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43AAD606A322;
	Sat,  5 Dec 2026 08:21:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43AAD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bzZ8z0Nx
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd3107f7;
	Sat, 5 Dec 2026 16:21:00 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: maintainers@bluecherrydvr.com
Cc: ismael@iodev.co.uk,
	mchehab@kernel.org,
	bcollins@bluecherry.net,
	gregkh@suse.de,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	phasta@kernel.org,
	hverkuil@kernel.org
Subject: [PATCH 0/2] media: solo6x10: Fix encoder and MMIO error cleanup
Date: Sat,  5 Dec 2026 16:20:55 +0800
Message-Id: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2454aceba03a2kunm9e92b6b471660
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSUMdVhhIHR9MTR9CQ0JMGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=bzZ8z0NxvDFc+0OGSkMfc7K5TUY62w7tY6Bzrad4J3NXLMuPTxsqSM/uUrg21xtC2n/RnrPQ1Lsi42eDGcQWe2PjF9B8Jc+6e9FF2YnjydJauoswugDg+Ji8Emq+LBxkDFbd0Z6hicQ7Lm0sBLOqF8SEDoRkAXbz6954YjwNz4o=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=rzK9h6mRT0UWQF9wX+ilXkeeZlqvMeuLtiOro8fEP8o=;
	h=date:mime-version:subject:message-id:from;

Fix two error unwinds in solo6x10. Clear the encoder slots during
initialization rollback and clear the MMIO pointer if mapping fails.

Built solo6x10-v4l2-enc.o and solo6x10-core.o with x86_64 allmodconfig,
GCC 11.4.0 and W=1. No runtime tests were performed.


Tian Xuechen (2):
  media: solo6x10: Fix potential double free on encoder init failure
  media: solo6x10: Fix potential invalid access after mapping failure

 drivers/media/pci/solo6x10/solo6x10-core.c     | 4 +++-
 drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c | 5 ++++-
 2 files changed, 7 insertions(+), 2 deletions(-)


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
