Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318198;
	b=qgvYtMXw5pWqqo9l6MqN80KwEbG8O4SstS5K51LbEU1o9OKId4qKuDxLVwVe8xFB3v+E
	 9rOt7bc6LNhHZEqidXURhLTWzu8C02dNcTlMXGZaEYaI5oRnzMBEWDGG6sTnCQcbgkHsL
	 oCUdh4lHfZXd+fi+KembvlyyFqWaSjqE7n6mCvUXXw4qbP4I4TfI+gsSzL4ACCb+3CnDV
	 9w1ezOVO5ojR6ZZEBpQk1GF0WuyJ5AheHNmiV4meaOnl7qUMF19R/jb8u/VjFzRjT0/r4
	 4tsMPMoTvilu7vB/+ZVjErVMQoY9fzLTtc2Ojbmlnkf0/wEdFnwWxuHalfvfwsl33Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
	b=tgiRMNX7cBkiOqHlwcVQWzAubBJNtyGuCS/Yecl4kfEHH48UNICaO3TtiJPnSb6E+1Fh
	 izyfnjJzn5AUQNzo33ZqN8ztI5lwBYAMcvBzKHKg/q6BuCJnbg3RAlapAi+4TqTm6SAc3
	 c+oGcGatGKW2sU3uErhhSHs6vXa3YCjO7mM+vQfcswxU89j+O3o5cl7i/AqDNVcJcIzQE
	 /1DliHzOvZLEP3F4GriPXOciwl7N8m5W4xiw5w9czzKhzNdABwmHr89fc7BxVeq5nC0dC
	 L27I7EchCu67I2eV8ZneqC5490RUcY7LF0chKjaaJmaqn6C10g3eIxfz29co7W3j5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WCpxpR1z;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE9D8606A32D
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:16:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE9D8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WCpxpR1z
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-3854627c1c8so18852252eec.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:16:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318197; x=1796922997; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
        b=WCpxpR1zPHBjM959L8VNp97TFu7QTgSAirzApRTuXAPzqqBB2oqCa0w3k0b1LwqJah
         06Uju4QhTvvFkHO8Bg2X9jE9x5V+NKITLTUsw5Us5IprkVd/LwZaqfdEH80xpFT1X+S4
         9bDdQrrZeGzGLxg7/1tLBcuqfx+p71XrAuCyeGcLIpWoYGNlc3Uf64UcSJ1To6m+5cu4
         bw9HhmDJ5navbOzeUgVEFjb3sa3+1bRwUVHwRrDrxEqACIJJ+K6sIOrOwOL8vA47ox2/
         S8bNP+XvgEfUmt6Mr+VEAJZjA7Mv1v1n8F7KVcsi2WNKUsd6JCv/rx6cBpyZi1QlN89L
         jy9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318197; x=1796922997;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99oTDeLGAhqTVXE1m30lk1oKomPMmxSsXT0iWa8Ivzs=;
        b=LtVuQJkdFkCOLp/Xm5gltq3JdkW4dbAiIRw/5IrYtvgF0fvUoePD7D3HDxblj0GQzI
         arxL+/M/x2+ZWMtI0/1n4nOAjR0PHoeLFgsjEHvAHE4oNnsMohCJmpFwcI+srHqv01HW
         KydAeuuvXzAZYgXHg5rEf0GiGYehENG8ispgUIEOY+xxh2lWebrXrOUXamE/vqc9uQ4N
         Gj/H1RYy1nUrYkQq8VJB5Yky4gB8CJvVnDeFnK2HDhoBRp+D8rA521ihuxKFr9FG1ghL
         vvAn7xECp3bmAX0009C/O/m4gPmZjYPNUEPpdobXVJQ3rlx3hXnIzam1Cz83oIzrpbeA
         J5Kg==
X-Forwarded-Encrypted: i=1; AL+hErGv6iQjDo4FHyN9Ng6B0+IHJUy7Yyj9S9WAwfGE0/GCjyxuWCKAC9BGLDgheO33LyNVnJ8aX0nRFWnR3Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z8zDbuLGJlfkhQH1r1ATzf8L6Py9h25E8G9LeasrRrOzg9LWMKX
	8cx8nxYXuPyg7mAC4evUsF2NFiiRlLwBzvyOlpucBgd3DPmC816FnnpOgXkjY0Wz3Qttz6NSpas
	CVHsQGIS6Kw==
X-Received: from dycib13.prod.google.com ([2002:a05:7301:d60d:b0:387:c8d:1ab6])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:7c08:b0:384:3123:a0cb
 with SMTP id 5a478bee46e88-3856ff5b880mr66669854eec.27.1796318196627; Thu, 03
 Dec 2026 09:16:36 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:45 -0800
In-Reply-To: <20261203171549.438355-1-irogers@google.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261203171549.438355-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-4-irogers@google.com>
Subject: [PATCH 3/5] media: rkisp1: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Dafna Hirschfeld <dafna@fastmail.com>, Heiko Stuebner <heiko@sntech.de>, 
	Jacob Chen <jacob2.chen@rock-chips.com>, Eddie Cai <eddie.cai.linux@gmail.com>, 
	Allon Huang <allon.huang@rock-chips.com>, Tomasz Figa <tfiga@chromium.org>, 
	Yichong Zhong <zyc@rock-chips.com>, linux-rockchip@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in rkisp1_fops, rkisp1_params_fops, and
rkisp1_stats_fops, found with Clang's require_explicit_initialization
attribute.

Fixes: 56e3b29f9f6b ("media: staging: rkisp1: add streaming paths")
Fixes: bae1155cf579 ("media: staging: rkisp1: add output device for parameters")
Fixes: 9a28dbd65a88 ("media: staging: rkisp1: add capture device for statistics")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c  | 3 ++-
 drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c   | 3 ++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
index 20d88865081c..29a1f99046f0 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c
@@ -1503,6 +1503,7 @@ static const struct v4l2_file_operations rkisp1_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static void rkisp1_unregister_capture(struct rkisp1_capture *cap)
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
index 042b759eba62..034470afadfd 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-params.c
@@ -2806,7 +2806,8 @@ static const struct v4l2_file_operations rkisp1_params_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.open = v4l2_fh_open,
-	.release = vb2_fop_release
+	.release = vb2_fop_release,
+	.owner = THIS_MODULE,
 };
 
 static int rkisp1_params_init_vb2_queue(struct vb2_queue *q,
diff --git a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
index d5fdb8f82dc7..02dc144152e5 100644
--- a/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
+++ b/drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c
@@ -85,7 +85,8 @@ static const struct v4l2_file_operations rkisp1_stats_fops = {
 	.unlocked_ioctl = video_ioctl2,
 	.poll = vb2_fop_poll,
 	.open = v4l2_fh_open,
-	.release = vb2_fop_release
+	.release = vb2_fop_release,
+	.owner = THIS_MODULE,
 };
 
 static int rkisp1_stats_vb2_queue_setup(struct vb2_queue *vq,
-- 
2.56.1.839.g22a8290db9-goog

