Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797715855;
	b=eXUPdxiWoN0/sH1ThEKpOySw6t+yyYqUvqI+UTdBKdYSrTm/lrRg59oqa//PatuajZ1z
	 QnKl+YyHnBYsU1wE1gFxK/Qpjf2FH91NSTsPWDg+RiKJ7AWzzegGF5Mt11THYpjX9uTAa
	 OE5Jnv919OEf/2eXGnuLs1MPbSwVEE3mK5jG5otkNyM8fkWXkvGD+3arVwWc+rKKkbV4F
	 E4U6vygDPRN13U1ud+V/7hGG0GIKau3q68+tWe+NPSgErbfa7CdqijkbQxjxbYROeKR8e
	 NpwbijopkStxzZabeLv3db3aawXzGEIX9A+wBAc/S2y6Zb144mDyNpZwq9FczMAm2XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797715855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bpBVxFu6EozONiwgujWkAX08eXNcMJDC23QzLwTlMAU=;
	b=dpf/qTck4b8uYsRjJTxU+fPBYagSUL4q98T0Z3oWQ3uXiK+hHexOIlX6tjO8K1L7xbCJ
	 7TrCS9lRuMwMQO7RkKDcIOSU3s/K6PtafDVloYsDmuNeNsl5BNoKAQqNP7UGfllk9JGiS
	 u8zZGEVBHLc7ODkm6SSjH39wVRE9aQusO8ZeRTtFIgJcARowhwvTmare7w7dafozEd5rn
	 aaWH/IucNnCSfIZYzVIVmhbJmbrjBdN5G4D6FnzTcTWWPQsb/0WkMMtQcrwaCglC33fYX
	 0MlqxIxTcC+9Iv2gsHLqfrWtnm6hdVg48IxktJFtjrlb7Dbarhss3tAlSSATNzPziYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="b/LMGmYe";
	arc=none smtp.remote-ip=209.85.221.169
Received: from mail-vk1-f169.google.com (mail-vk1-f169.google.com [209.85.221.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE989606A686
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE989606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b/LMGmYe
Received: by mail-vk1-f169.google.com with SMTP id 71dfb90a1353d-5f1c50656d8so804591e0c.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 13:30:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797715853; x=1798320653; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bpBVxFu6EozONiwgujWkAX08eXNcMJDC23QzLwTlMAU=;
        b=b/LMGmYemAk0rMRA6rtW+AfSbDJgJb9SJxhN/2pKcowfYC7FCE0RYtB+Mh90cuseqp
         cYh52BqMY9bgJqfQwcfsHnJZA5rjj/VYURzFm7TgakMb3U2rSNsS1bBthvJFC3ck+0GK
         DExDAWHdVwZyjeXIbuMyZf4xnjhn3fmxBcO51RwXrQ3hFa5A0OzdDRkEZJJEbsjXvPXw
         69q88/HH1m3Ek866uixZq0Cu45HAR2pyWKTknOVtdizUhn9tnAmBjeXgAgKtJhB1fWgb
         Fl16JviSxZXwFHgzD/MnPgXqyOkr17TCF7qL7rRZa9pSSHWvnF5+4cGmIj/BxzF2fiiP
         uJgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797715853; x=1798320653;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bpBVxFu6EozONiwgujWkAX08eXNcMJDC23QzLwTlMAU=;
        b=yo+xW346RT0fxaQLOQI8MniS7Qm6MrMEND5VPd79kggYaOA5sxSrYIj3z5mHfVS5tb
         +pfKKfheHRtTlFDnuZwvhwD9KHhqJuflo/xfZpL+EH4GWplkMB13praBLhASSRj6Ay0y
         MRZqhjC7oo1bi6zF0UfztOhZCo5wTaQN6aaRBSC2Hyyzi6ZvUZlc2TTqdC4cMHDvGdK9
         Ci1JB2B5l6lI/U9jhuM0qa50XjJXwM+nsVB3Gt49o048rkv/oHggAX+CiTVxMsfGqsiN
         ubXOXdikIQ+Ju5hKaDkJ41zSPPFno9nPmRQsdhu5scd1FM92+kwGde7SnvkccuxIXPCP
         o8Bg==
X-Gm-Message-State: AB4q+uGYTMSw3c2e0B65YBT6fWOb3neayQKRCDZwrdAo4hb9hITD805O
	4Mn/7ffUQP3v0Qi60CkXGR5I7ZqnU82LGEb4kZrilvZsynwVQFF0DTWe
X-Gm-Gg: AZFdTZfD+7RuGZDWb7Z/Ubx4LurHRR+SQxGQrbYHS5kCVV46eYIfaG3htykGOa0KXnQ
	Ngxfh7gFrP+l0zdygaVe1ioYKr5Ehb4AMNX+mdtPzBuazWVNSSV/w2pQ2HY2KC4Bh4pL0rz5bXP
	g5Dkr0OZufQ7WyXI/yrQ2h7nEsbSP9gbRtW+jjfDBVw6MEHMk3VV6ivgMONRYSebpvujTGhmSSr
	yzrL51hKOTP6D2xzxRVIYxREXZ2nxLEh+ZKoCPOqHA0TRhuJwUY3lypkPIhDgSP3CRhMPpdC2SL
	RRhhJgnO9G/K8XyWONZad2/KGWEOLvFvz++fLPzo5IsWqkPr9aEdUKdKajeScSZK49OR8mmgeTq
	yHQVOQwCxlC/e9koNiCWDf17PmzkLRODlLRx12ash7uD93fV7Zj3FVeZhWi/u4os6q5XVjslKTa
	PfcH24NIM+OjeIKVvVdueuLoEAQVmkD4YhpbfTL2SiskUY2BV/Z7dMKYTSGy+Dx+yUKp/ENSBUF
	w9U3tECK1XjkbNXrxHQ0uxw+MQp78C1lpY0abjTOM0HB4r3VZoGkyPKcSiELjqgXWX/uxVHIoMj
	TKC/Vdy3PjAeKMH4lz2G8vLpOcnkZ7gHcZe/B7ijSze1r18sroXRm2jIEZHobnP3+iK3KiHiAuS
	AE5maJfwMx+V6zL+zRBfUvF/QVutAYf9uDiJSqf3W31QQFwRfNAvQDgznH8G5Kb+yj2Ct3asibW
	LNtw==
X-Received: by 2002:a05:6102:6892:b0:7db:21f1:67bd with SMTP id ada2fe7eead31-7dd908ca295mr645367137.36.1797715853531;
        Sat, 19 Dec 2026 13:30:53 -0800 (PST)
Received: from instance-20261219-201330.us-east1-c.c.kerneles-bugger.internal (12.7.24.34.bc.googleusercontent.com. [34.24.7.12])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a359166c41sm630787241.2.2026.12.19.13.30.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:30:53 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Mike Isely <isely@pobox.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH] media: pvrusb2: clear class_dev on device_register() failure
Date: Sat, 19 Dec 2026 21:30:48 +0000
Message-ID: <20261219213048.21949-1-davemadmaxxx@gmail.com>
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

In class_dev_create(), sfp->class_dev is assigned before calling
device_register(class_dev). If device_register() fails, the error path
calls put_device(class_dev) (which triggers pvr2_sysfs_release() and
frees class_dev) without clearing sfp->class_dev.

Later, when pvr2_sysfs_internal_check() calls class_dev_destroy(), the
non-NULL sfp->class_dev pointer is dereferenced and passed to
device_unregister(), resulting in a use-after-free.

Clear sfp->class_dev to NULL on the device_register() error path.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
Found by static analysis; compile-tested only.

 drivers/media/usb/pvrusb2/pvrusb2-sysfs.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
index 678e069b..8d73642a 100644
--- a/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
+++ b/drivers/media/usb/pvrusb2/pvrusb2-sysfs.c
@@ -633,6 +633,7 @@ static void class_dev_create(struct pvr2_sysfs *sfp)
 	if (ret) {
 		pvr2_trace(PVR2_TRACE_ERROR_LEGS,
 			   "device_register failed");
+		sfp->class_dev = NULL;
 		put_device(class_dev->parent);
 		put_device(class_dev);
 		return;
-- 
2.39.5
