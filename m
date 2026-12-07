Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667218;
	b=BnIcv1VW2GFlZQLBMJtxniC7bIwAJ/cu7vvutRp+lYSt2ZT5una4Ofn90a6CvIaf/jkm
	 HZpJSjBn6jyMAEMvi5VdgEUfDf5B2C323/InwSNhBVeymqS2wIazVN1j+bZT+EtnisOwJ
	 iDtWJ/eKNtoiKiriI7Jj99GeOejEgzLzAgzPdWjUaEvmYOdC41iD3BKZ9024r0UNNNvzu
	 7sFYOsCvvJ5N/u5A98n/mkADMjrwfe78Be+b6qXoJKulQIimn/WTflOBWeYW/S980wOoC
	 ZHNhhbrTFh8SH9Fk5S6iPcjwlenfpLHFsir8hbaS05424jUrey6as/aboIlMsSjquZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667218;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=+Q7D0BHbjqKHGEwUd2gJbhqjwB3O3iJq4Nja3Uw8d6k=;
	b=ZCpGLcIp26c0PKfbhgaGZOPGtphH6327MK7P7efO466bdzWH9L1Rs/VZFDL8TjFc6GLS
	 9lgVw3w+f9IY6HQn9UKbSfT/U8o3xSPA+9vTD7dgugHjdxaJPFW/Q8j8AqeOOw5V3g8xc
	 i8jayjxL4w4o5ynYToEGs/j+R85VjfwZg9wkvzM3S1UfqVVQ2G/AJ3MxTbHzD06IaRs3k
	 sQdk6e7Ac0hYzmiUwT77RAzVK768FCV3bONmtORQ94/UoutLJabKiWaGBec7Os7IAAyot
	 5xWohR5vLDzS2NXyviwy/LMPAearwb2bZ/g36HHBHl9/bNb4TZDJBBZ/tyd2fdK8gpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4Cai1R1;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F97D606A339
	for <linux-media@vger.kernel.org>; Mon,  7 Dec 2026 18:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F97D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4Cai1R1
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso3039787f8f.3
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 10:13:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667217; x=1797272017; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+Q7D0BHbjqKHGEwUd2gJbhqjwB3O3iJq4Nja3Uw8d6k=;
        b=O4Cai1R15lf15qNu3GQfM6X7xVpznVL8RhESXXfraaeDPbPcy6vcZa+ojZaUaA27EK
         STsIMkzXOgYGZtgJ2kOfXM9gGN/mySkufzl/4hjvbvQ/EvP7RCJZ8Hy+k8zj9/7CvGeg
         yBAepJG4dthc/vyopaz/yu/QsjIpG4sKDIfojux9Ac7RYUEMHjMyXVlii30fe8qA5Y+o
         aHfzyiGraZMfo9QuIhVQVJIl8/tWXWwWFv1a9K+XxM9MOIGa4lIc19A20qkJr9YPJ+1S
         8Tv3cajnvaX56nNOUqXr8hibcUCsNGg1CNieuX45szp55S4AAvTuHn4lGdyde25q9uiV
         gnuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667217; x=1797272017;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+Q7D0BHbjqKHGEwUd2gJbhqjwB3O3iJq4Nja3Uw8d6k=;
        b=Yj22VkxutQRn9eim/w9DahhWHRHToA8ebatry10VomkxLN9Soq23a22BUm52pL6dPh
         coLatU+xRHcPU3TJUJooIPF2E/rio6goRZJvBCvyPSRLh5EvwfsPTi0EXQL8E5NhOKgb
         9zjSs4EeAsQvH0cZ484l4Ab6ZAAjjlqW5VGxJL9etTMue5jufEw581f6PZ6nJwv4+Hos
         udXqWrDNcgVwM4dqgWdGOu6RX/nToOTL1DkOMGi91+AJFQk4/W06riwiF5OGJEsv0QvS
         qs3vTtcHPU85ctNKdgk+jmURaskDDm88PpIpA9xislRntjeRb/qM//hleL2UWNvKj/S0
         aZBw==
X-Gm-Message-State: AB4q+uHKZXvb8WZjCXduzq3MHSpmQVSgc8PQsxX0uxPS0iEqdjHDNqcs
	cCWH5cBDvQl6eiz5Vor2wm6m3QeU83mnF2eFm6pBfZ/zVwQHyx/Mgewx
X-Gm-Gg: AZFdTZcZhTZZd+ouHu050MHi/atjYnyBvY3tqkXIL55RgQxbnLcISdmpe6uMf3MIXqo
	1GEOLK8i37Zw1fH2UAXYJmOYMCPQFAFcGtTBPc4UzzDlSiEim5UMoGWy6Oa9eN89hyOtP6+lwEv
	JTP1D49OL4tL7eC4vpNm6LVX7NAtoDqQZ5bDhIaDANoZJAQBtr2EEbSkBR7uW+ByY0lvfQ/3Irv
	NQQXIhzoSrx7+aQWVVjocwFGlhVFgbuZVyFMOf4kiRKiVy+7j9cS+dQABA16+9Bzb0VymsOMQ1M
	dAq40My1XPOCL+FM/g1dSwWwcsWHMsSdhdw6CFvRk8Hm0amjL4wgfEbp/uZnHEfKhBEHuY9zTt/
	qI+infIikoa/KzaJAyz3jgyAF9BV6i+ZxnQ8w7VUW1fSW76ae7C/h5iLTS3nNnwPTv3CdFyZpw5
	AdJ3GdLO5eY2X7alg6WNx2dPuDwJZH7i4RvLxW2mSLwOW1C54dqkJKzaFWpTG00hDgjuRRooPCP
	fgxwxA5RfDIEFt7o0w0H4PO3KGC6/8IwsK79nOwni4JLgrOk7Bcj7s9n88d1c3XftJZJsai5w0G
	IuML+c9CeVRH3Ory
X-Received: by 2002:a05:6000:2308:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4d1ea1d5dccmr25196118f8f.32.1796667216560;
        Mon, 07 Dec 2026 10:13:36 -0800 (PST)
Received: from q ([169.150.196.161])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4dce37dc422sm2264613f8f.37.2026.12.07.10.13.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:13:35 -0800 (PST)
From: Egor Rzhanitsyn <valtrec2@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	Egor Rzhanitsyn <valtrec2@gmail.com>
Subject: [PATCH] staging: media: ipu3: remove unnecessary blank line
Date: Mon,  7 Dec 2026 21:13:01 +0300
Message-ID: <20261207181301.308355-1-valtrec2@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Remove an unnecessary blank line before a closing brace in
ipu3-v4l2.c to fix a checkpatch.pl check.

Signed-off-by: Egor Rzhanitsyn <valtrec2@gmail.com>
---
 drivers/staging/media/ipu3/ipu3-v4l2.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/staging/media/ipu3/ipu3-v4l2.c b/drivers/staging/media/ipu3/ipu3-v4l2.c
index 61fdefe78c3d..550dd8aa78b4 100644
--- a/drivers/staging/media/ipu3/ipu3-v4l2.c
+++ b/drivers/staging/media/ipu3/ipu3-v4l2.c
@@ -753,7 +753,6 @@ static int imgu_fmt(struct imgu_device *imgu, unsigned int pipe, int node,
 		} else {
 			fmts[i] = &imgu_pipe->nodes[inode].vdev_fmt.fmt.pix_mp;
 		}
-
 	}
 
 	if (!try) {
-- 
2.56.1

