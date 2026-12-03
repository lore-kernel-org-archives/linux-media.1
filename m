Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318200;
	b=1wCbdXKNzjmvbgGs1vlR6Va++2+Mms7O9g9m3GpA/NAB8fCYgzc2NsRg+uSgxKj1uGJC
	 yWojI7dglpdw1TEMUGZcoTeRwCxngrHxTzXUSPRd+LbX8Mi+cmHPcu102cJdU4wJ88Z53
	 AMK45p/iv2X+5UvfECo+0jX1ag3RtoRxzjPNoydcUJtWMEyZ8EcyahNdxQ5slXlGTKgKg
	 uCQ/kVUvAqa7xn+K/VNyCSyTaUNR00LfYNUU4VOgiyyBUiHUOHblhnguuT/fgh+tw4EM9
	 MOe6nypdBNu52169k2s5eaTyRZEf4dCiNGMVY7RhWXxwTp1z8LW9viFegfzDNYwX7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318200;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
	b=RT7W1z5uJw3n7biSjTufpoqa9qEU87mj5ZpPT/pAfgTz4puvxZNwN2EYV7TR1apWOxTI
	 a6E9Qusol4v1CvdJZAfo3F/l05pGYRms1PQGnK+m7eCJbeq2DLCDvFgOb7527KtX1ZTZ0
	 EgXEkVvdvBky8QOui/CgfFSgd13KCC42zi4AYkrdxvt6P4kfYrp0sGzlnNVv3ef6OfkBx
	 0BuW46+/356Qa2ESDcZvzvbAZlW3tgbmRC2lYhb8mVUiBeZ+fseLhYExAcweiYvYeSyno
	 4U0zqJVotq7gj+xFLGMv2jGfGV6s1Ny7ecw/DB89gwxc5d4SIRVx8DQ8UltL3M01ldQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8xO8Xul;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21B3606A337
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:16:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21B3606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z8xO8Xul
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso17550535eec.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:16:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318199; x=1796922999; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
        b=Z8xO8Xul1ZAIl+QJsxifzDPDLQqGEo2uYQde7hQb4+DxXRK3EwktD9Qj8gLqrrevl3
         AsnzQb4tM6zdYrXG4Fl2Cnsw/DPA5HNBGwBNX+8dXiteC40SWd6wHLNxPdLfbimqWsyU
         QERzgtZXxQe+GDXoOcLyueviAB9xcGamaM3FfMPsowzZVF4ob9ih3C44ayPwIbTl0eFH
         +Wm2mDWQKsuhmVta8Bh9AGt9ApXq6q0gtUozB2DNvmAktHpdHynXPODrIJVC5gA22nyQ
         3nNhwebDCExqW+kYyW0gDXCl/XOHfzZi5NruvGai0UOFhWRBMllrFuPnWWLTNkfOmRv1
         s3aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318199; x=1796922999;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Iexy0xjTfcf+IxHbDoI9KqL5krGNGWE0GWHjcBrciDw=;
        b=rrcER11hiKcLEeUl7+QkDWpGt4M83JLXHBLPD87aH0ObA2r6AsdiUJeChoLJtpi/jd
         bhHRqB76oaWVHiI6U3CC+xx6woez94Vx8rA44+BbBNWBX1Fm4wQErC2L7osDN3lOkqzh
         PswkGqExO0VcfTj7w/MrYJksOEkKfiP5QxO/R004nKBIQzB2Oh+arSY2arO23H90qvV7
         NBI1Lqp07IxeuI6JdfCkF71Qx95jr8f0LjSPH/gB/tL660GG4XRTiJujr8/iBw7dwaAC
         dNAT3zyTi2hwcA0KaszNthjZrlnsEMd9xe+5ZCZ6G+rzh8UL3XwFpndateCc0HejQJ63
         vaqQ==
X-Forwarded-Encrypted: i=1; AL+hErFscuIP1c+17ukLj24ZJjpJ6S7ApaPsoTqmdW5ZXel3RAcGfBZmYxUTIi4zrnNcOYhBzB/bvGFQrzBNqA==@vger.kernel.org
X-Gm-Message-State: APuU4Z/a6qhVoI3dwL/WKwf1eIproGO9O7dVPbPXrlInbgLM/C6tU7TB
	lvxUYGMnmJ96m15neLUw5fiM6UN8lJ+fMj+Z6kzpmGBAiK/0ZIzcPZqdHp1qqa+dOsmuCqOEoOz
	vOeepU00t8A==
X-Received: from dlbqd2.prod.google.com ([2002:a05:7023:b02:b0:1b5:25e:958b])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7022:c84:b0:15d:fb47:4268
 with SMTP id a92af1059eb24-1b5568c9b56mr40983056c88.21.1796318198534; Thu, 03
 Dec 2026 09:16:38 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:46 -0800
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
Message-ID: <20261203171549.438355-5-irogers@google.com>
Subject: [PATCH 4/5] staging: media: ipu3: Set .owner = THIS_MODULE in v4l2_file_operations
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Yong Zhi <yong.zhi@intel.com>, 
	linux-staging@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

video_register_device() passes vdev->fops->owner to
__video_register_device(), which sets vdev->cdev->owner = owner so
chrdev_open() pins the V4L2 driver module while the device node is open.
When .owner is omitted in a const struct v4l2_file_operations,
vdev->cdev->owner is NULL and the driver module is not reference counted
on open().

Set .owner = THIS_MODULE in imgu_v4l2_fops, found with Clang's
require_explicit_initialization attribute.

Fixes: a0ca1627b450 ("media: staging/intel-ipu3: Add v4l2 driver based on media framework")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/staging/media/ipu3/ipu3-v4l2.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/staging/media/ipu3/ipu3-v4l2.c b/drivers/staging/media/ipu3/ipu3-v4l2.c
index 61fdefe78c3d..12b808c2bf7e 100644
--- a/drivers/staging/media/ipu3/ipu3-v4l2.c
+++ b/drivers/staging/media/ipu3/ipu3-v4l2.c
@@ -951,6 +951,7 @@ static const struct v4l2_file_operations imgu_v4l2_fops = {
 	.release = vb2_fop_release,
 	.poll = vb2_fop_poll,
 	.mmap = vb2_fop_mmap,
+	.owner = THIS_MODULE,
 };
 
 /******************** v4l2_ioctl_ops ********************/
-- 
2.56.1.839.g22a8290db9-goog

