Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916163;
	b=CnIM13FQDCr33Sd5LDZ5nA4+3GszZZQQF+nvGz4o6KMzkT6a6JT6M42EledA7rdoWIpg
	 LildA8wXb5JzcygeUKPEHRQ+KGL84hZ+dnO0lBdhExF8aTNrlJKR5ud2SUMksucfeuqWm
	 g+FSS78dKRPDoKCqMveiIPuORv1BDVF4aV9liA4KjEI0ESrirdzZpkAISt7ZqgadbN6es
	 eSdAlKsTfOK/n0fsFRp0INiJzn6hcGNzuIdAYcLkuyuAr+NKH08KtskkUqZbFvvbhsyJD
	 zT5c0/8wfBCumbfnRKkTD7NbR4yjmsP7Ecl7dIyNtbgfLd1/iXWHbSBLPkIY4nkYUMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916163;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=z7G7oFqkEjXOcnPHrqgOxZrwKdQiIR2/squS7tWuz8Y=;
	b=nxOrqQ4PbsqTOYkaoujbDKPxa6cHbLSF4wLr39OD6pP9CGEPExTIhAZgNsJTN4MN0rAW
	 C/EW/jRD7YhotmnnVweZEWycjLqUwNe65gyOW4wajfA01ls0R9nqAJHBCkQyPbuvosBRw
	 NfUR9WA9Lpkiu4lDccwYRK5pzX+UTg0yW64vO9P4UdefmzFRsHyvlnrNjFUXJR5T3Jrxw
	 DEPvM/3jktIDH2bGsgypxECo/HjpEBW9FuF5iW+X1UiEaf/GPnxI8jrwJCNHNP5lZgXUS
	 3uup6O9WWHODXUkNtII0eWubwcZ6KNJ6Ht5Gf0klYugKvfXtYyM134IdGilyq5Jsvnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Gs97RMTK;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12CAA606A327;
	Thu, 10 Dec 2026 15:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12CAA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=Gs97RMTK
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7079c3726;
	Thu, 10 Dec 2026 23:22:38 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: laurent.pinchart@ideasonboard.com
Cc: kieran.bingham+renesas@ideasonboard.com,
	mchehab@kernel.org,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media-vsp1: Fix resource lifetime and error-unwind issues
Date: Thu, 10 Dec 2026 23:22:33 +0800
Message-ID: <20261210152236.445219-1-202300460064@mail.sdu.edu.cn>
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
X-HM-Tid: 0aa2608c9ef503a2kunmc188013588fcf
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHklCVk5IGR8aGExNSExNT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVKS0lITk
	NDVUpLS1VLWQY+
DKIM-Signature: a=rsa-sha256;
	b=Gs97RMTKCaSvN3G+A9RqE8DoLHrWyBlLBDaSx6dHeYfXsV42nmohVGlfZJ0kH19TFVsZzCps4kbUOlBopIa3oRqu8QpGOXvofhO11b3g1k9NVgIL7zuW7U4fE11r76d7sUslztW7UKWCn39uYq1T7lVL+xkYmNgDil4hegcIkFI=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=z7G7oFqkEjXOcnPHrqgOxZrwKdQiIR2/squS7tWuz8Y=;
	h=date:mime-version:subject:message-id:from;

Fix the resource lifetime and error-unwind issues described in the
individual patches.

The changes were statically audited against Linux 7.3-rc7 (24a19b953e2a).
Target object build results and limitations are recorded in the accompanying
review manifest; no runtime or hardware test is claimed.


Guangshuo Li (2):
  media: vsp1: Fix potential LUT entity leak on pool failure
  media: vsp1: Fix potential CLU entity leak on pool failure

 drivers/media/platform/renesas/vsp1/vsp1_clu.c | 4 +++-
 drivers/media/platform/renesas/vsp1/vsp1_lut.c | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)


base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
