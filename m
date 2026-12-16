Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395003;
	b=KPWLV/azfxc9D7hv0xj4DOCNwT/PXmId3AkPVqaq9igkQAoUKXuFhIAPo2RiXkQ5onwk
	 metbeiX3f3PW0NtTieObiAXClOG9sNfx5sR/sninPK8uXzykNKbRASzqDjdDc4z3SAS23
	 znqC1sz4Ht+0WqRd5aWRv2A4QXZNYg6Rb6Y9G54McaKsBYwZYxDY7yGGXUPiebfOEtrgr
	 BZn6H+Jc0yFQONR3Yu2B/ZgJ/rBei9iaw3ZsLF6JfNN03gxJ3LKII5hbGoYQSKEES1Z6d
	 edn7AF2vrzOUARhayuEIPNvoJDOAetPwPQD4Pqv1NzCna08UwBauM2wjQx20YkoNHmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395003;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=cLkbZ98SCGiusYfO4LpBBKdbt58/cXysUbpMk6iW1jk=;
	b=4eQg6ojtLFd2TCdKnSiZfxQ7FGNgZ3v7/ST73AuBl9Q9OyRn28B6VW7Nd8rqkgPysK1v
	 /CgH/WKz6I+0+uoEgZs0N46Rh3rgb2OEXIdWnZirr94xCnIYUl0t3JKpZtCnrZz56+cVw
	 cJfEaz3ENGtE+4Z7/R/f123cemqT2FleaBnUYlLi4q2X7fOzopsP5QjEplfKc0SPmTQoL
	 wQch3WsNQHEdX1ABGj4cXUNq7sYzU1VHlMW4t9020FGI4mI2xi9hkJhzfnimmw3bjvJlr
	 WEMYo4fljQC6pXJEz7O7q2OsZKTJadq/izS9MzD1Jv4LejketJ/QM+8t7+hpOKA3kHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ubx8SQWE;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3E9C8606A322;
	Wed, 16 Dec 2026 04:23:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E9C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Ubx8SQWE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Transfer-Encoding; bh=cLkbZ98SCG
	iusYfO4LpBBKdbt58/cXysUbpMk6iW1jk=; b=Ubx8SQWE7PsB2yYXYZFWjmz0Ls
	eSIhk3SnSosef+3iQZQfa2YQHc8Wc8KFF06Ln1Mhm6p2hMYR/CU2Okj9/P1dIG35
	0rxThOCaloqaXETp8uT7+nmmZmAbLOgGIMEMdqDK6C/VEHlwkjNEQC6KkHErRUra
	gZezbbvZUmuQOWvfE=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.190.185])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgDXRisuEiJrQDZrAQ--.262S2;
	Wed, 16 Dec 2026 12:23:11 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: bryan.odonoghue@linaro.org,
	linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	loic.poulain@oss.qualcomm.com,
	vladimir.zapolskiy@linaro.org,
	vijay.tumati@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/1] media: qcom: camss: csid: unwind the power-on path with one error label
Date: Wed, 16 Dec 2026 12:23:09 +0800
Message-ID: <20261216042310.3583631-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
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
X-CM-TRANSID:3pYKCgDXRisuEiJrQDZrAQ--.262S2
X-Coremail-Antispam: 1UD129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UjIYCTnIWjp_UUUYa7k0a2IF6w1UM7kC6x804xWl14x267AK
	xVW8JVW5JwAFc2x0x2IEx4CE42xK8VAvwI8IcIk0rVWrJVCq3wAFIxvE14AKwVWUJVWUGw
	A2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj
	6F1UM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r
	xl6s0DM28EF7xvwVC2z280aVCY1x0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv
	0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z2
	80aVAFwI0_Jr0_Gr1lOx8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JMxkIecxE
	wVAFwVW8XwCF04k20xvY0x0EwIxGrwCF54CYxVCY1x0262kKe7AKxVWUAVWUtwCFx2IqxV
	CFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r10
	6r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxV
	WUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF04k26cxKx2IYs7xG
	6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Jr0_Gr
	UvcSsGvfC2KfnxnUUI43ZEXa7IU8WCJPUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREDB2shzaUf6wAJsL

Version 3 of the camss fix, on the same v7.3-rc7 baseline.

csid_set_power() repeats the same cleanup in every error branch and
misses the parent device put when pm_runtime_resume_and_get() fails.

Changes since v2:
 - use the "media: qcom: camss:" prefix
 - patch 2 of v2 is held back: it touches the same camss-video.c
   functions as the streams API series under review

Qianhui Xu (1):
  media: qcom: camss: csid: unwind the power-on path with one error
    label

 .../media/platform/qcom/camss/camss-csid.c    | 45 +++++++++----------
 1 file changed, 20 insertions(+), 25 deletions(-)

-- 
2.53.0

