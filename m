Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796299213;
	b=aXcLE7oqfoIoBTqIgQDbU2V++vnDAZE7A2kEBBQAzFg/5Vrg63kscTxNV/HGKcFLIDOe
	 1/Ae/W5/PAO/CNfY+0znVJTmn2Er3bDtmLK4E/SSs7xhdgHdLjZsqLFyiCXywYuUt/aNc
	 ya4DBXr/AP2yVJMsqC/IHzN2jr3Ybeh47WzaHEnns+rLRTJhuCMe+CS2iV9CuTqfLAZ0j
	 MHYSqdEdF4bOHWSSLyqw8jyX16Rf3PX9wHszH+ai+UHPxtiznVtnhn8OTuP0xyMEoG7ZR
	 U28WbY4J/Cd3K1VouHzz8oSq6VKe9xvPuu+L6yxuRdykDkSmHZJYycXp0tVPKNUfHRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796299213;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=lXuBq9ujoZrigvYeIummgVisnW0OBvAKJ57H9CMQs8M=;
	b=xMyC9fH2qvSHQS7yM7zI4Ccpr3mgOMxpeIlDrD1VYwPxtVnuY4ktoqC5b3tpe7Aehmpj
	 Fw3Vbknxp1e3ysWqtZkv2lpaCMVbDG6OsjE6RaVj/uyF2bc1XZ9hOL4XENa/qMN/+ylt8
	 k/w/xDfEihhpVg3akp086NSEwjdGqgL9ERbUNv62tb9NtUgDKsS8jhQX3+M2H575foUFc
	 D5zRyqEi+/74pvxIS9E2aEGbH64p6QWGSduY0xcnEUUSizf+TO0d2KTGBlYkL89DFB/Oy
	 xyqIAyrpSBD/uwbQLgzgcHeMHpNekz0ijIT4WliWRxXNNuJMYZAP9Tbp9l9oZi33l0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fwXDEPn0;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09958606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 12:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09958606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fwXDEPn0
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 56fbe41c8;
	Thu, 3 Dec 2026 20:00:06 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: maintainers@bluecherrydvr.com,
	ismael@iodev.co.uk,
	mchehab@kernel.org
Cc: ribalda@chromium.org,
	hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	laurent.pinchart@ideasonboard.com,
	sakari.ailus@linux.intel.com
Subject: [PATCH 0/2] media: Release shared IRQs before freeing driver state
Date: Thu,  3 Dec 2026 20:00:03 +0800
Message-ID: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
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
X-HM-Tid: 0aa23bc6b0c703a1kunm3d636b225cf9ac
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHU0dVkNNTkMaSRodSRhNTFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=fwXDEPn0Aj2x5atSsoHK7Wtie+0RHX3Uo6R+wQOjwqrrE6Id5HpPB/eue0L7mkxJa/vrKeGsk1NQjCImd8nGZQd1jaq4IPOFkqisl9tnvFMHQ7LTMwUU6lzHjiMyZUbDf4iYtyBHo1OazuoVmv6FaqTxL+ZH/CPLWbYQ0su6Ai4=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=lXuBq9ujoZrigvYeIummgVisnW0OBvAKJ57H9CMQs8M=;
	h=date:mime-version:subject:message-id:from;

Fix the resource teardown ordering described in the individual patches.

Guangshuo Li (2):
  media: solo6x10: Fix potential use-after-free of IRQ data
  media: omap3isp: Fix potential use-after-free of IRQ data

 drivers/media/pci/solo6x10/solo6x10-core.c |  7 +++++++
 drivers/media/pci/solo6x10/solo6x10.h      |  1 +
 drivers/media/platform/ti/omap3isp/isp.c   | 10 +++++++---
 3 files changed, 15 insertions(+), 3 deletions(-)


base-commit: d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
-- 
2.43.0

