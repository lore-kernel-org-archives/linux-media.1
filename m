Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429033;
	b=uYqWlCNWavH4nHOuoVoOCQaGzZ5dUqdIOS4vreJjypdpvOyxCR0Z4DmOODMDPcE17kec
	 Pb0xXpmWCjqckU8NL6NfRpEYVFKAbnDSfIu5cD2PycCyzHYvD3Hd/nynlMGGhKJqOEJO7
	 XjzocwQKNq6ybjHUQtfVra/yseF2V131HHRLL9QpkVLYfQty4fgA4qpcg7lc+olpccycR
	 vkvrmzQDR2UqJMU1slcLiI/PBAbF9V9vJGWU2Q7Z6rTUDiI6tqDHJw9QnKU/8fHlU+y0C
	 HPajkF//kgKJsdVJsb1U9R6Dzl0jNWaRED+tASNERUrXvn+RvUAbIOVL5yzg6Jj3G2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429033;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dlKHUKupnptSMLCmcRbGnSYfEyj/cB+yYNTTtQ7G8Dc=;
	b=Vh15QBx4CC11acl0zsTV2RiB0SX8LSdju1kmo8waIZfxGnavQSSeYm9y2SoHSQiexnN+
	 qyWCe8f2ezvObSLB+JkK120IBKbIktGSPBJUX57O3/Dbpu9OqMsYD22iJOkwmIF/6JsbQ
	 3gg5Tx+97cE0RjjZ6XAXNKyLkknv36WILQXfO6f+WmOiIUfosMYIEp1Axh8ESRk2PJV5a
	 yPzM1OGhoaJlbRFaRQD4V0cpC+F3k310g/YzY3XdcdYVcxrc94fefkOZsaQc+BgBSzS5Y
	 fC/aztI3Irf5VBYJjjD6lTZl7nBgf73Okl+wMSLy0Sm7M1vnhm7sJxWTQXJYPKcBSLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=yxhfpb6a7vdqxk7jk2ybgvnxhu.protonmail2 header.b=iQeeBIqX;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F28F606A31D
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:50:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F28F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=yxhfpb6a7vdqxk7jk2ybgvnxhu.protonmail2 header.b=iQeeBIqX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=yxhfpb6a7vdqxk7jk2ybgvnxhu.protonmail2; t=1797429027;
	x=1797688227; bh=dlKHUKupnptSMLCmcRbGnSYfEyj/cB+yYNTTtQ7G8Dc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=iQeeBIqXF/XFQxQv9FSZbr5yZpVMXCjbG9qpZXcgTTkwp6GXjJhZKuZML2ta++qvc
	 O7CsvvVUZdM4IYAytMGnFPoYzxr+aWZkQu9ho1CcNKwuP7VXKevf3YBVNAzOrMg7+p
	 nEzuk/97EjzkwKPv6eu6XF7wf+9rYTngYyasA6ctoY2pHtrZ2Q3dBZwX2YBPAbVwyx
	 mwGwVPA+uW/WfeTWWVy3NFJMvwm6/+9Tv0e6T6bc0o2FUpE3sQkmptCy7OzgaOlZt8
	 Mop71NXMCfJcFfcNsqCwva+/vQCf6rnK/DQQo2af+DP5Cq1k5PBJbNnQXWKZ0W/ln0
	 VHxcJ9zqEza+Q==
Date: Wed, 16 Dec 2026 13:50:18 +0000
To: Yemike Abhilash Chandra <y-abhilashchandra@ti.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>, "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>, Hans Verkuil <hverkuil+cisco@kernel.org>, Benoit Parrot <bparrot@ti.com>, Dale Farnsworth <dale@farnsworth.org>, Sukrut Bellary <sbellary@baylibre.com>
Subject: [PATCH] media: ti: vip: Put remote subdevice fwnode after adding notifier
Message-ID: <47KO3eYYtYoQxjuX5_i2NbMPdLI-xoB1LVZrvILEqG-Bzu7J1IKPmPeCOePiB85QcXDeWg5Sx2HwuIVsGXqGJaszegU0WRgu6YwqI8ooxV8=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 13f08d1afb2245ba3ba8084b3b9fb79517420159
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

vip_register_subdev_notify() gets a reference to the remote port
parent. v4l2_async_nf_add_fwnode() takes another reference for the
notifier, but the original reference is not released on success.
It also remains leaked when notifier registration subsequently fails,
since notifier cleanup drops only its own reference.

Put the original reference immediately after it has been added to the
notifier. The existing add failure path still releases it itself.

An x86_64 QEMU KUnit test forced notifier registration failure after
the add. The remote node reference count rose from four to five before
this change and remained unchanged after it.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: fc2873aa4a21 ("media: ti: vpe: Add the VIP driver")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/media/platform/ti/vpe/vip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/ti/vpe/vip.c b/drivers/media/platform/t=
i/vpe/vip.c
index 4bac34eb8feacb5cd47c008a02e1625288285437..ae7d30fd6b178781e0651b42204=
0d340d970b7dc 100644
--- a/drivers/media/platform/ti/vpe/vip.c
+++ b/drivers/media/platform/ti/vpe/vip.c
@@ -3384,6 +3384,7 @@ static int vip_register_subdev_notify(struct vip_port=
 *port,
 =09=09v4l2_async_nf_cleanup(notifier);
 =09=09return -EINVAL;
 =09}
+=09fwnode_handle_put(subdev);
=20
 =09notifier->ops =3D &vip_async_ops;
 =09ret =3D v4l2_async_nf_register(notifier);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


