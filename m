Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391101;
	b=BD0X43+30ngw5UttlUIbAH0kDgiqMRqOFq6BmdDMHZKgHdxjsg54FepRLV1wySwhAXCp
	 3ObPYUPMLUYUmvwjQ/R4GBjIWuuTb9IfxWGm7ERM7T56jVpChQlL8DOHMfZ8PzUR3WkD0
	 JXoSgBz8DKB+KcojlBtR4+Yuz3jb4UB7ghCkzPLzkoQKfMHk0E+wqNTEjq9ogL4Cxha76
	 hT16jOc9gvaHU/H5rlt5sStEILF+tMk32gCvUy1ri/T44R9CHdr8oLB2tTiuwhajD4ap5
	 WRZx2NKyGsXpkhLfTp6YGeXv2IWWsyh+fJ9yB3kGgd2prc8i+NbXde2aOfpoL/E2TPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391101;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=NN19nkPmG58lRe6ry0n/Yv4qAyhYf1wVZQcl3dOfRaA=;
	b=gjSUywSwLmP/5t+aEEAkYiBl9sPdBmB5y/nNjJWh1sZdRsPXeQJmkblIOpVijDtJU3yr
	 Bk9y4QxL1/D7q/M5FsXaEZ/k4zv/4flqpXH21PoGwIyt79iWSAuiWs70Q4wrVGHbPtKLV
	 LIhfixFk4Jvr8V6Pu3gbvNInhnxqk4APNeZ8zn/23Ejwcz6VpjTo/hdA+0WF4SGO+wGUn
	 hk6Ykif9kEgLWTXrueStO/aI4ovKQko0MTPPq4L751+DR0Hu30CM1f4LzOgnZEnNTFshO
	 g0VU64osYdZil1olzqUvOU6c2ZwrsRrp+gNIXModzP7jyPdC6nxZWcCIqxKXReAdmUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fknqAUv6;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54728606A336;
	Fri,  4 Dec 2026 13:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54728606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fknqAUv6
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e67d3;
	Fri, 4 Dec 2026 21:31:37 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: mchehab@kernel.org
Cc: hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media-go7007: Fix resource lifetime and error-unwind issues
Date: Fri,  4 Dec 2026 21:31:32 +0800
Message-Id: <20261204133134.1954814-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa24140d37603a2kunmc1544a8c448b3
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQ0kdVktPGk8YThhOSRlKGlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NNQlVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=fknqAUv6yM9AHnWXBJbm+74hSv+1lwSyGFmpSZWU9BKZuWocpGBTaKKGNkFdt542KknQzramsBOcZRzFgKuDfWfDkUw1b5S4PyZAJ5b5cHWIjOvtGHmf9+ih/WMyKUKkAO2yWhR1d8T5TFxI9CJ3WOKNMlKEuJZbfPTt1efG4Os=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=NN19nkPmG58lRe6ry0n/Yv4qAyhYf1wVZQcl3dOfRaA=;
	h=date:mime-version:subject:message-id:from;

Fix the resource lifetime and error-unwind issues described in the
individual patches.

Free the boot firmware on the two initialization failure paths.


Tian Xuechen (2):
  media: saa7134-go7007: Fix potential boot firmware leak
  media: go7007-usb: Fix potential boot firmware leak

 drivers/media/pci/saa7134/saa7134-go7007.c | 1 +
 drivers/media/usb/go7007/go7007-usb.c      | 1 +
 2 files changed, 2 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
