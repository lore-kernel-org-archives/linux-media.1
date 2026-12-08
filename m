Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796710181;
	b=OtgmEY10Exr4zVb9d6K+TF8Rbjo41qyMh1irOxIbrjrqk1FARdv84g+xrOc5kGykpZc8
	 uv/aKlRCfjnJ4gLm3v/q2hk/nQ8ntonRhLqnp/+FW2PaS5I+19Z+aCORxJM0vT76tK4ZW
	 UrPu9bGErC219qNsQyaEXvK/FBSdqwdHu1N3n8cT4xxXWiDBzxrBBYajNXStbi7Vv1j9a
	 WUU6CL824xiqav4uV21u/Szawqk4I0hdHQZWR1Fw6pf1LepMldyl5Q8i9phL44WlDwxBT
	 SVpXNI7ILvNST+Iftaq1oX4gYNrLJyikp9jSpRFzXghlLKCaPoyfY042uTsRQ7HR6GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796710181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=jsKBqq2K7mQ0Npl5IaLs1NhuJ5q/qbh2iLdPZM0OIwo=;
	b=N0z2s8TFMeZDCeqCXlrxEGUKwoWaM+fwUu/M/QtAlySrn2I5m9C4CfPIqDzQCmWIUx7r
	 eq4lsZ1qxbMCHWaWdC3Or9hqoKAS0gWofwpe/LJQjNhLCfM793UZ8beFMNCw6dlebyxRl
	 yEKfSG+RDHV4lorFQnkzKh0BML0KrIID1dBt66E4ajmgQduqDataVXdh9F5puplJf/Iv5
	 On8sOTPG9tlGGj1K7zXQ3rN1YmWoLC/MzckcQVVwLpa9YzYaWqukyk4X0w9PmYlWDT14Q
	 IqMOC6H0p4blA94u5hVc4nqvKsYhNGwdmx+1vjaKcjrglEBWhxtWLX8CqQJogOOyh0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4y3aLjH;
	arc=none smtp.remote-ip=74.125.229.6
Received: from mail-dy2-f6.google.com (mail-dy2-f6.google.com [74.125.229.6])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC79F606A31D
	for <linux-media@vger.kernel.org>; Tue,  8 Dec 2026 06:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC79F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S4y3aLjH
Received: by mail-dy2-f6.google.com with SMTP id 5a478bee46e88-35adc681e1aso5138077eec.0
        for <linux-media@vger.kernel.org>; Mon, 07 Dec 2026 22:09:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796710180; x=1797314980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jsKBqq2K7mQ0Npl5IaLs1NhuJ5q/qbh2iLdPZM0OIwo=;
        b=S4y3aLjH9fwbOaxfmPUHJby1x9XkTIbNXClxpoFFlS+LLeuHp4R0tv5PHfZB5z8z30
         IWGWDzJLOtclMFCT6ntvBZF/YJn3XOX1Vk8v3Tn1iYxZdrz1tZEF6rvfyT+3ml1Ozf/u
         vGKbcoHMvYmtoC4LQDmLe/Qf4kcm01jafxI+LU9B4JIqIC1hQ25F6ai9fpOma60rhzMu
         LKu76tmda4VpOrFegiztIsH9VUl7fhb+Fc/vCBaved5aea98cTfJMxs7LmkYcaEFta/t
         Uym8v7KS7nJGcnjq2Gtq9Q4OjxrerKzRhzrIv2a6HDP99k1TaYMpQZsYWCC5zkPjiw1y
         Z/Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796710180; x=1797314980;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jsKBqq2K7mQ0Npl5IaLs1NhuJ5q/qbh2iLdPZM0OIwo=;
        b=rjQcI++/6XkovxMnpHqnHu1qaL42b1bAjD9gmikGq7Cy8rl8spRxzfbSxZUUgiH7NV
         O8Z+DE2/xxkzLw9chLxf8ZA0tGuP5w6N1Ck1kVfIcD/T+S1dAxbyuDVcYFNGiidDO6og
         WlGox1K5jWuPDzEp9lqwVI/KxGIUXazDMbhU4+XGIaRa1SZgpIzpFo+4bK2PveGabJJt
         Rwkww7+mCTyKlxm1lkaDSgPV84OTZEkenpzSWZLyn53V9CWipV6bVXFiQvRh8vUoS9Uo
         yc4VeeVEpeAFxdLYQEXsfel7CpL+UHxUtycAp+Zcuq9IYJCgaMywN7t5XIUsYDtv462Y
         QUVQ==
X-Gm-Message-State: APuU4Z9/Nh6WIM5zcRftVQKz28YqzkzBE0qXpaweGPdf5Hy4GZf36F7x
	5kMesib/GHUTFlWhhkq2DiTnY8KtogzJbv6AYGQH1Hx9Tcwtssg7xAXQEiooxBX4
X-Gm-Gg: AZFdTZf74yRWGnaMIFLYmvxh1W1HBZJuYEdTZOok+cpWozrmCpsdXg7KN+s/QjFVeBb
	g/tBA+GwiSyhrecDJW8l9mx8Yzztzu510mZHTbeGIOde0NL6x47E/TU608em8oXSj72+ssNKFy5
	fW7B9U4/GrjS89PKO4ggueBgEeZVIMrVWwsucbUbwzlZPZSqVFENEYESE+cJxEmUVvOfhNRhl5z
	evcvOGVr73069sZzCeB8/fP3u1BnnoYyr1pmF3Ifeeq/sUyjxKPA4B0H+5liQWgu1Vl5b+J00qo
	1CGcziG4V4S4M9W4HeNAxhGmIM4KluV4FesoKumSX6qQ7M9bgB3fcFnkCDFUElCp6mB2agoiCLJ
	jHZtge9DRLR7bE1udrSbrAezFvHXk0I3mLDnkiXktZ46cs8F79BtZp6m6u/OwgMC0YbTuEWhCZ3
	xoMsp9MVb15O/b+QzicupxQu+v9C1aoOvg08n4J+LtrDSgOVYBsCRg3XK60W97GhK6onOY211gp
	BIuWmLXSyC/VhBgMRQVWtcggWAM+eZ9oKyIg6jgx2shEvfnrhTfuFTOJijpAKTVP2kNUHdYvqFU
	X0YwjVMU6x7mM+ioOYO1bU7iHg5f436vzOPE/ultRu1qopJhAgKm5zTscuKCWE5Xc907xoulSnn
	TylaskxoozOoRZBUwH8q5r4OFbUlgtj3KbywByy6H45pXuJozOUzB7wpMZJ+nPt3Rtm8sEjcyDl
	VGxH9/HaNLGA2/sp2BfIk=
X-Received: by 2002:a05:7022:b1d4:20b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b5d70fe4a7mr12675258c88.16.1796710179707;
        Mon, 07 Dec 2026 22:09:39 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm50381763eec.13.2026.12.07.22.09.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 22:09:39 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: linux-media@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Eduardo Valentin <edubezval@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Subject: [PATCH v2] media: si4713: replace GPLv2 license headers with SPDX-License-Identifier
Date: Mon,  7 Dec 2026 22:09:27 -0800
Message-ID: <20261208060932.92890-1-enelsonmoore@gmail.com>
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

Two si4713-related headers contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments. Also take the opportunity to remove the file paths from the
headers, which are bad form.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
Changes from v1: also include platform-data header

 drivers/media/radio/si4713/si4713.h        | 8 +-------
 include/linux/platform_data/media/si4713.h | 8 +-------
 2 files changed, 2 insertions(+), 14 deletions(-)

diff --git a/drivers/media/radio/si4713/si4713.h b/drivers/media/radio/si4713/si4713.h
index 29d0e1f104d2..e21de60e5afb 100644
--- a/drivers/media/radio/si4713/si4713.h
+++ b/drivers/media/radio/si4713/si4713.h
@@ -1,15 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * drivers/media/radio/si4713-i2c.h
- *
  * Property and commands definitions for Si4713 radio transmitter chip.
  *
  * Copyright (c) 2008 Instituto Nokia de Tecnologia - INdT
  * Contact: Eduardo Valentin <eduardo.valentin@nokia.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #ifndef SI4713_I2C_H
diff --git a/include/linux/platform_data/media/si4713.h b/include/linux/platform_data/media/si4713.h
index 13b3eb7a9059..20f2e0bafb25 100644
--- a/include/linux/platform_data/media/si4713.h
+++ b/include/linux/platform_data/media/si4713.h
@@ -1,15 +1,9 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
- * include/linux/platform_data/media/si4713.h
- *
  * Board related data definitions for Si4713 i2c device driver.
  *
  * Copyright (c) 2009 Nokia Corporation
  * Contact: Eduardo Valentin <eduardo.valentin@nokia.com>
- *
- * This file is licensed under the terms of the GNU General Public License
- * version 2. This program is licensed "as is" without any warranty of any
- * kind, whether express or implied.
- *
  */
 
 #ifndef SI4713_H
-- 
2.43.0

