Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427567;
	b=mfV7ayC5hYGDLUu6/hXXXREHNnfezKD2LuD9W3fKFw2nlu+YxHnVRLFFKLbshzYTBbQt
	 Lk19dBmLc4isb4b04i+VwTR3pVklqCCeszIChrKv+tt0uH9giIUTdj+S463YU29ZKGvAc
	 rJw6OtZAR9SESZKNF4dd315iGBC0xE26+OLoTHiBBuWSDTUg4y/apkkImS/85GOSxn/Q4
	 te1tDWJ7ZF76QdSInBEHkQSJJq4Cvs1LPYiCM7azsBy4YvVGtXRazbq6tjd7RE1n5SjfG
	 O6rtbyHHV8hmthDqxqLVdHgCoM773wgIV87QDisbNK8K8OkQqJ4K0HhKyjX8cPQlx6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427567;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
	b=bleRlDxbNu3ynmt2oaZbMrkwW+SQWRhkuGLGLu6i9kbOuByfXS8SAN6BudT2YCVucvdU
	 kzcScJWVELOKOqd+mIJGILizJx56f7KPjJtsTc2SmkHRxbe8A8LNMs+5tYDd74uV9cP1N
	 ZH9sX003ZTKCH2qL1rl3lB7DoTefsB7n4xJeucF2BSk+AbmZ4MPH5uyRqqSrCWVRhE41a
	 meYPi1gD18v3c0cApSUDeGEnoCUrMvgsxU9LP9QkxHDu94kkc7H7P1MfTdjG70ArhIpX9
	 MnBSBFCVU35H8PEWWuVLdoI9CEfgL/+DaZtkuWgiFsLZddW/3OpUEQv7Nt6L8jWuYYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQZADTRN;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A952606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 13:26:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A952606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQZADTRN
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b2f59de176so1281552b3a.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 05:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797427566; x=1798032366; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
        b=wQZADTRNzAQbWkk9UvWotoM7MyG5iFZqBYdlr+SjsGY2GIuS9MDigNWwGjMH0wSWtE
         QqRXQl+uJpZIfE8EDum5hns2VVxiG9R3oCqhHUasjat9z6PRJQglQoL55drUmUW8qiKd
         O3hFgccbzGVfFNjks/7oVlJUhb3YPeEDx+5EKECwTlo0swwioVJKtK5TDagGFYr9U6aT
         sxKnaZiS89zT0r2WVAwO5AUQjXmuzIiWwXPyDZPEZo9DfGH//qdY+D6ZGeGFg6rM9imT
         cEsIml4/xnEQa6a6/V8bvGeuR1jrthupPqJ6AWVmikuNXcaq9laTQciJ/jY4ag3RI3bZ
         BGVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427566; x=1798032366;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uc7b5OPh+97UFm6Q11r0yfKhXshES+lab0zEs0HwNhI=;
        b=gBwwfdIWiK3c1u5jQLTyJWweQywylX3aTNyIzO5k2YWV1+K9e+Vd53H3cUQzDS6pA9
         P+fVSUC5l6q39dgxbUK0b7eykKVBEyY+dCslmEl4aA3v3rInw7xCDAJFvVSrwLHDvvcE
         P1CxVW9OzKXpbpXdHcOjWHusj4wYvllS8EE50lfGIxza4WfmGZFhMSEqq68zfTaeUnrK
         cXrNhZA8foOOoI9a2MMbZJ4/OZYYQYJoyZ5+ndEtPoDaDKjiYXAbnxG78TuWK8bjgZew
         2YPOUjFXpGSmbY511x2exVCXf08Sax/iYSvyKSQA516web67imaTJ9K+OCf/vMCvE7Cu
         3c3Q==
X-Gm-Message-State: AB4q+uFoMZ2lwwlfPjB7WMdrgbpd7XczYYFcxY7TsxlCO2RmdHq64wcI
	fAzK0mQLgepYDCGBw4cOGet+IpxZ467HKdZT49TKhIQkfy2+/JIvTD3e
X-Gm-Gg: AZFdTZdVBtxzWB3zAlrA6D1Ma+Er5E3rD1TNzkhfaTHoUAMY3+PPDnmYNwUSYDyoC+E
	gyEn2qPg/jIngee6b1hcOrYhl+S8iF5P2oq8/DKsygZtzIeDDdFlVQnIwc/+nrejzYycineMKtG
	PVTIg3bCZrX4CWiU7BRzzdiPjLaVtokN9QhN3WWgxggdymrVmqoC2IYDvhmw+tptwDKBm3Nclbd
	sLKN3FgysXoWQkonOy1VzmfqArS4VvFq0ik9MKSKU1YwDf3oRnibS2TRw+72eHWVCf5LGb0i0PK
	07cNKsQg6m0rfEJmfmKd2rA9say/8pxcKfl5ZYrI+bCCbxFtrdmMC7fao3OUqzipp9Kjf43eZPt
	25k5btzHDxVgYk46pHolTx2zwpl2yHM1npBpoRK9S/WCzhVaebVVsFATI3rtPMsJzdVpQ32rOTM
	w95lxr3exLGXq+2DbYEDDhGYNHTTONYlI0XifSXN/F/j3W3wAv9ml9W3TBFpH5BxgGDpPCTKNFc
	W2DTUFEeczEsCo8sfeUOSgyOyA38MR17+g4s5idD4wE4jGGPhkHGAO3gNY/lea6ZnmaaYGrVzRp
	Vicux87G5KxkiXyrBfDlo3fQPAAMsL4Z6ZNf5XhXeZ1ae5YNfurIXe4k18yJX3n5ndYMpcYMAHE
	3AUZ/0xbHR0G+aWbFyHR44MWG4ugILK76Mazrikpdo01Q/VDN1djO/LMTfJMnJIIPIp0ltDSsft
	fwF8nvdA1SIOMiy5ZH8bZZpJRKa4S8
X-Received: by 2002:a05:6a00:2e04:b0:8e4:311f:4f3e with SMTP id d2e1a72fcca58-8f0a45af29amr2079973b3a.52.1797427566076;
        Wed, 16 Dec 2026 05:26:06 -0800 (PST)
Received: from archlinux.am.students.amrita.edu ([202.164.151.178])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a2b0f34sm5407089b3a.41.2026.12.16.05.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:26:05 -0800 (PST)
From: AnandajithS <anandajiths2006@gmail.com>
To: hansg@kernel.org,
	mchehab@kernel.org,
	sakari.ailus@linux.intel.com,
	andy@kernel.org,
	gregkh@linuxfoundation.org
Cc: linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev,
	AnandajithS <anandajiths2006@gmail.com>
Subject: [PATCH] media: atomisp: Remove unused version header
Date: Wed, 16 Dec 2026 18:55:14 +0530
Message-ID: <20261216132522.10586-1-anandajiths2006@gmail.com>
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

Remove the unused version.h header and its include from hive_types.h

Signed-off-by: AnandajithS <anandajiths2006@gmail.com>
---
 drivers/staging/media/atomisp/pci/hive_types.h |  2 --
 drivers/staging/media/atomisp/pci/version.h    | 12 ------------
 2 files changed, 14 deletions(-)
 delete mode 100644 drivers/staging/media/atomisp/pci/version.h

diff --git a/drivers/staging/media/atomisp/pci/hive_types.h b/drivers/staging/media/atomisp/pci/hive_types.h
index c5c5ce3f2228..471b09bf391f 100644
--- a/drivers/staging/media/atomisp/pci/hive_types.h
+++ b/drivers/staging/media/atomisp/pci/hive_types.h
@@ -7,8 +7,6 @@
 #ifndef _HRT_HIVE_TYPES_H
 #define _HRT_HIVE_TYPES_H
 
-#include "version.h"
-
 /* boolean data type */
 typedef unsigned int hive_bool;
 #define hive_false 0
diff --git a/drivers/staging/media/atomisp/pci/version.h b/drivers/staging/media/atomisp/pci/version.h
deleted file mode 100644
index 90688034c491..000000000000
--- a/drivers/staging/media/atomisp/pci/version.h
+++ /dev/null
@@ -1,12 +0,0 @@
-/* SPDX-License-Identifier: GPL-2.0 */
-/*
- * Support for Intel Camera Imaging ISP subsystem.
- * Copyright (c) 2015, Intel Corporation.
- */
-
-#ifndef HRT_VERSION_H
-#define HRT_VERSION_H
-#define HRT_VERSION_MAJOR 1
-#define HRT_VERSION_MINOR 4
-#define HRT_VERSION 1_4
-#endif

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.56.1

