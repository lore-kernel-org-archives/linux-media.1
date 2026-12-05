Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458870;
	b=Xj5HRQJILS5dz4Z3ilTzJwpXmTVRn4RkSlrDc1DNmOma28Oh3BBeV4ij7Z5/RTnjEyQc
	 QnubmJuXzqUCtZH55NxeM+pqAlXUt1dyE6kDXH8/n7McS6lpgTIaZNv2k3YKTVFT/Tuw8
	 UwyitB6Dnx2e//omBfJkGpQMbOHQitVdfCEXDJJho0Zs+Dsyf0+bAeJHf64Q057Htiq/Z
	 5TywsL0mSI6S9E/NKWoLcBqhz1/rm4NHCl4aAjR6AW/Sv/SlBBf6omBfnm6R+y5QXtMCX
	 CwtlooLt/NegBHb7kgWYK1+jPVm4AIpvmGZ+oRA+4Qs1gHhhaNw0t/lv2haXlsvfr6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458870;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=4EeWJNvu8PlP2YwOfHbgqZypVwv/8tQICAz5y4qIrP4=;
	b=hdRrp6S6/AgRV1nwJ40DBFnlNO+aRuRZFi9f/wBjiVcLQVEyIKoq0sz9dgqfIJLdk1Jj
	 +jmwwFwpi3cfzprGnipHjmLzYnVX25+yhJvfECCI5Mfjnc0Kr/4HR54KGaaQ0iyz+a8av
	 P+6dBCqIHG9l6zPCizw/SjybM6BLutyWx9HS0YhQBWSCSU9UA1nFR/8QBrZvUHgmbKqsZ
	 K+XtCFHejHE232I3g4sD5R8k2cQHtDW5mK8Fem7LU04v4Q+3i7BCiacmd9CMEkecfLWYH
	 XllIEwhNZHm+6fgxy04E7916VaGhWWqgLd7YpjCfT4MamuIu15dhA7zN76rCLOyLCHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YUhJnYuM;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93238606A33B;
	Sat,  5 Dec 2026 08:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93238606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=YUhJnYuM
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fd3103de;
	Sat, 5 Dec 2026 16:21:06 +0800 (GMT+08:00)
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
Subject: [PATCH 2/2] media: solo6x10: Fix potential invalid access after mapping failure
Date: Sat,  5 Dec 2026 16:20:57 +0800
Message-Id: <20261205082057.3036190-3-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
References: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2454ae65703a2kunm9e92b6b47167a
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGB1JVhpCHkNITk1KTBgYQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=YUhJnYuMtZznX88VKqQY1gBJjesaPE/DIbOnhyPLf5oTWYxdv9EYlH8zU4SfsnyfeV6w0G3ZziH3jdehnqMGqYHi6ZxEIvUjV0Ht752+Za1rsIb0XjuH+H7fD0zBTnyKYNlRRNE715WhWPNSaI+leHGdwEFbL8XVmqqIYF+9vZI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=4EeWJNvu8PlP2YwOfHbgqZypVwv/8tQICAz5y4qIrP4=;
	h=date:mime-version:subject:message-id:from;

pcim_iomap_region() returns an error pointer on failure. The probe unwind
checks reg_base for NULL and otherwise accesses device registers, so an
error pointer is incorrectly treated as a valid mapping.

Clear reg_base before entering the unwind path.

This issue was found by our static analysis tool under development.

Fixes: bd2ad1a08a4c ("media: solo6x10: Replace deprecated PCI functions")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/pci/solo6x10/solo6x10-core.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/media/pci/solo6x10/solo6x10-core.c b/drivers/media/pci/solo6x10/solo6x10-core.c
index 282c2c87151f..3d01c6f3fe05 100644
--- a/drivers/media/pci/solo6x10/solo6x10-core.c
+++ b/drivers/media/pci/solo6x10/solo6x10-core.c
@@ -479,8 +479,10 @@ static int solo_pci_probe(struct pci_dev *pdev, const struct pci_device_id *id)
 
 	solo_dev->reg_base = pcim_iomap_region(pdev, 0, SOLO6X10_NAME);
 	ret = PTR_ERR_OR_ZERO(solo_dev->reg_base);
-	if (ret)
+	if (ret) {
+		solo_dev->reg_base = NULL;
 		goto fail_probe;
+	}
 
 	chip_id = solo_reg_read(solo_dev, SOLO_CHIP_OPTION) &
 				SOLO_CHIP_ID_MASK;
