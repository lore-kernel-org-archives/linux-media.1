Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318194;
	b=25ZRbRGge2JgWbXrIBIScpQ0hoI5N8TNiO6NBc01Fmsl1ZLfQa3HBjVI2CiWtNY3jt6P
	 fFWy9buoMhjaXUF4LJ9N2JUkICTjPZZ6fbJWeEkCFy2OhyRqEXCxJVGb7D3VSdV6UeYts
	 CHr3GZd3dfw9tH9812EQqo+m4j/K5kqxdkNFhQ0Q2E7CqMp5DiuWNuGud0zh3ryaLtGhr
	 fpnKtYSSYNvWHMSbPS/kK/LKKm7AlGK4zDzsSYj2rZGZFgiwC0UoG5sxfqR3PwUCrcqgn
	 DtsWX+79QF1/qCBvP/TkQhOvsbpWLaAR9PveY8diRID30Gv7D77eKI1GrxCFc3P+Exg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=C/CDZELtf1Qn+xgekwaFKQVKW6bjV3IQjze7b01pdHU=;
	b=dojSGjDBFuLzo/NoYDZ2bZzoysc6xP6AGK/llNN5eB/evfzPg/ryWcdYJ278eedGqojP
	 3FxlfehWrINSICiWxPiUrG+BK1o3lhn5lwm03uX3SXMHq91b4ZaoSIRN6YmT898uDHzd1
	 WFtyAfnue9Qg5Vm+pr083cTKeNhKrth949gSUENibrUQJihtt7cWmXvIwBzPIJv9VUOA5
	 5GfqqrGit8V7nptpUoYwMeW47F4brlFNYu99kr6T92IP/KuUN7c+W7Yb9EzWCxaJlVXVr
	 1eMLiV2Fi4Tfy8n+r1KZcZOZUmSXtZChFoQxWPVVRvLpfWyi/JE2WFu6TmdvPGG1TeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=em6cvNuw;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF65606A333
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:16:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF65606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=em6cvNuw
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so21788977eec.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:16:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318193; x=1796922993; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C/CDZELtf1Qn+xgekwaFKQVKW6bjV3IQjze7b01pdHU=;
        b=em6cvNuwmPelU4hYqvDlKMxc48E1Kyt67wrMFQXrpXmVVwUcP7Rr222CTQJ4LfX60Z
         LSzx0P+5Xv2ywmI3Bge+TII9wdvHFmHGD9wefCN9AMRKn0vAE86OEbeiKiLtNnxkJaXx
         OqdINmwDfb4fr2TC0h5Bkx5W4/W+XJnjlxPDLufFB7FFU5TKwPlhC6LiLOMnoogL8IFR
         ZapFSPERt5U3Bj4x/mRo9knlSrG1gMW6KLBBs6/yqK7hvlJUIS3wjO6CUqn1146hX35n
         +HLlErqBXx2WUC7RAEClJPx5x6KiRImK7gyLY0mDuw3/WdkyJsKEQJs0U50ErzyMbC1X
         vX2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318193; x=1796922993;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C/CDZELtf1Qn+xgekwaFKQVKW6bjV3IQjze7b01pdHU=;
        b=jR8G8PogTScfpTyc0NgZNAAk8G5Vo9ucwcjfX/h1G8FNsNNazojRpoA9LsuzADRe+o
         SHdNOYIEr8R6GM14aVV5vez3lhjdPmXP34gy9Uzoul6LRtuT1uVGY9TwvGLOmYNpeG6C
         w/0W6QggbX5c++Y4Sk9lRGd/ivzOpRF5rVdYp4H3Ah3uN/eKcmbyjcCVhGotILxTeMFb
         NqYe+EViBdpR9yQ3nNFg9m5iljiGv4h7JYrJY/bZVM6D7WE9u0GUAH9gImIHhK7EkxSp
         zK7QjEODpl3urAzodw8y2ruKF6NB96b1R16/hx6s2jInubDyq/rfHau9mHBff8he4MW/
         Bguw==
X-Forwarded-Encrypted: i=1; AL+hErFZpV3m9xx3VyIdc7ZfE6apqesp978oS+aZOmuR/PudkUjhTo0f0FrzSf72CrroS5SMT8KcRYNU30KzjA==@vger.kernel.org
X-Gm-Message-State: APuU4Z8QhEU0PWH6BsMysYtYb0cqPquBsHV6hVSDHBxtJIoldFam2lZj
	sP/RBXwCAAw/RtXwtp0Okr3rAMZYoe2QhPfHBt/aKrZF2R0zB2aorrHr87m4EXlUzVu27EbPNlx
	2sUD3iUaKqQ==
X-Received: from dycf22.prod.google.com ([2002:a05:7300:50d6:b0:36a:1f25:64f4])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:c01b:10b0:386:c3c2:a37b
 with SMTP id 5a478bee46e88-386c3c2a444mr34336454eec.4.1796318192423; Thu, 03
 Dec 2026 09:16:32 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:43 -0800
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
Message-ID: <20261203171549.438355-2-irogers@google.com>
Subject: [PATCH 1/5] media: amlogic: c3-isp: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Keke Li <keke.li@amlogic.com>, Jacopo Mondi <jacopo.mondi@ideasonboard.com>
Content-Type: text/plain; charset="UTF-8"

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in isp_cap_v4l2_fops, isp_params_v4l2_fops, and
isp_stats_v4l2_fops, found with Clang's require_explicit_initialization
attribute.

Fixes: fb2e135208f3 ("media: platform: Add C3 ISP driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c  | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c   | 1 +
 3 files changed, 3 insertions(+)

diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
index 11d85f5342f0..da0506548d34 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c
@@ -502,6 +502,7 @@ static const struct v4l2_file_operations isp_cap_v4l2_fops = {
 	.poll = vb2_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static int c3_isp_cap_link_validate(struct media_link *link)
diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
index ae0777a20bda..686f22c99d69 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-params.c
@@ -764,6 +764,7 @@ static const struct v4l2_file_operations isp_params_v4l2_fops = {
 	.poll = vb2_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static int c3_isp_params_vb2_queue_setup(struct vb2_queue *q,
diff --git a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
index 8a5d7e1a30c9..888a4a6434e8 100644
--- a/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
+++ b/drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c
@@ -140,6 +140,7 @@ static const struct v4l2_file_operations isp_stats_v4l2_fops = {
 	.poll = vb2_fop_poll,
 	.unlocked_ioctl = video_ioctl2,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 static int c3_isp_stats_vb2_queue_setup(struct vb2_queue *q,
-- 
2.56.1.839.g22a8290db9-goog

