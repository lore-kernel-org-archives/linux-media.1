Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796547842;
	b=hjza3fRmp7ZmuvzeVAHay7WZ+GJ0DPOXixyawZdSHhB7l9otbyDEWm6O6lYoGZcHrVq4
	 WPYSLpiYlx8ScUf/f1iZQl06kSq8XGuO4fg4ciccCo6fCFsJg+skM45Fxda2bSkI/H9Xn
	 syKvuNBJhY6PeyYheClAiMV9q1++GKTyH+OKUxcU2cs6sQwAPyQgFrISWpRW5P5dBcgFp
	 P/YrOlZYzG298pHFIq5e6yJ2jXsilcpan7Ni+ra9G9R+ROnk7wCXeM+qo9G8m8lix6Z03
	 avTKtfciooQdtBV7Cj2ZnQFCmiYLPpixYJ79UBATPSSmOLsiFCU5UtvBlidfAAqpaBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547842;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=KQAv590QkpVCscsl/DXxCqp2w/KSYxoAR7w7GdwQicQ=;
	b=xbrpeOD22TC32tB0QM0QQWp3iuytR9WtYcvU88eXhSlVfzEBjKaf+8K4vaXLE1as048S
	 RRX6Yg4wslQ+4oZq0Y0f4ZS8DaboWOIK3OQypfkGuR6L1aSqOrzL2+CnQpeouGp5rGPGx
	 lvI8/w88jojdq0KbxcLqIVVlfpnWy+QdTXqP29xdRKSQwFQXI5aEGcfaOcYzHw23SWLwG
	 AXATytnFbko2wG1zpkxUpIM513EQbK6ASzXcKrsCLKT3aFQZED05meD6r7Qjd4upMCg71
	 aeO50sihLRl7zYLWqQVV+rlyBPWqyJmDc7FFozv0n9r9Ql6iApaCvDYBix44gldLtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IV4HOv4p;
	arc=none smtp.remote-ip=220.197.31.2
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BCAC606A31F
	for <linux-media@vger.kernel.org>; Sun,  6 Dec 2026 09:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BCAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IV4HOv4p
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=KQ
	Av590QkpVCscsl/DXxCqp2w/KSYxoAR7w7GdwQicQ=; b=IV4HOv4pmq/54jbEvA
	0jMm0F+GWpYj612c+RbpXLTGyhhdVEVIlLC/vJXlOLZ5TdA28ZgPEzG7OW0HlVHu
	JmOMRfBVVzhbjKG29jYevRGilZDhYlqav0bz70nwmdNTQ5P+CIQ7pw3hdd/cfQrv
	s/2z/g16ofcEHHsHx8uhOM9x0=
Received: from localhost.localdomain (unknown [])
	by gzsmtp1 (Coremail) with SMTP id PCgvCgD3n4TQJBVrUUmUJA--.6769S2;
	Sun, 06 Dec 2026 17:03:13 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: linux-media@vger.kernel.org
Cc: Patchwork Integration <patchwork@media-ci.org>,
	Linux Media CI <media-ci@linuxtv.org>,
	Andy Walls <awalls@md.metrocast.net>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: Re: media: ivtvfb: fix integer overflow and access_ok() check in ivtvfb_prep_frame()
Date: Sun,  6 Dec 2026 17:03:11 +0800
Message-ID: <20261206090311.10296-1-zihengw03@163.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <6b151c1e.08f94d98.7d721.af89@mx.google.com>
References: <20261206071830.83639-1-zihengw03@163.com> <6b151c1e.08f94d98.7d721.af89@mx.google.com>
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
X-CM-TRANSID:PCgvCgD3n4TQJBVrUUmUJA--.6769S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUVcdbUUUUU
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7hFdrWsVJNGbnQAA3C

> [  133.888626]  ? device_release+0xd0/0x260
> [  133.890307]  ? kobject_delayed_cleanup+0xba/0x1d0
> [  133.921515] Modules linked in: v4l2_mem2mem vivid cec
> videobuf2_dma_contig v4l2_tpg [last unloaded: vim2m]

This patch changes only ivtvfb_prep_frame() in ivtvfb.c.  The panic
is in delayed device release, and vim2m is reported as the last
unloaded module.  No ivtv/ivtvfb function appears in the trace.
Please recheck this as an unrelated CI failure.

