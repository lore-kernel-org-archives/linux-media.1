Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450868;
	b=F5aQUT0vyFl6uQQSC78GeFhIERGvyvRRVdNUfCFWZn3XzDtWJXQSSSoie9QydYrVmZXn
	 G57NVVZFX0kIOWPVm80ri6joOtQ+FJwFeG9NKRHhFzS5XbWqYTq+AVFrpuzYheYfzPcHH
	 fwPtVxdX4ptywNyGL83/gAYt5rrMD3pQFtaPphcp3uz1Ps6shIl04IY16Kd1lIsZNwO0a
	 KPvXwL4iVF8HYXFbrPQHpvdv+KvWfYbJtLfFiJJ6rywQyZKhZp2A1K4Utmn7j1gUyZupD
	 zsteGrrDGVm6t+J9RBn6Xs0kPQUDJF6hmZeKO3TOfYe4C6UU4AovyOFgVtN6uVLg/Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450868;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
	b=BQiygDstVEXeI7XtW5paCevomfyKERZVQjqmrgJtf1T3rmwkkziw1lL15oN0v78fW232
	 fkxLl3sQjENJJPgjlFRBiipc+ern0Ru8+eaAywISWi1o9+WgI5sOnT9KPxGLNwUIcsPF3
	 SC1+alkPkZHxKwi6P4V+oiCg1m4+x8fBjujzJk+ibzovBl8QB4xZm0gmXKXQ9oEMCOCQM
	 HRf0yMlWIX9hPGYKUw86LsKE6Xb6dEUgi3nTFpffYjQjKLOElGcwOQJRXnQ9RuRRVJxkW
	 2ylhQuej5icfPxHiJZ8vWxzhpYvZI/F46MyQm8YnlXfOK21mec8Z0VdNqYmUx5OZ3PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NksVw4Uj;
	arc=none smtp.remote-ip=209.85.210.171
Received: from mail-pf1-f171.google.com (mail-pf1-f171.google.com [209.85.210.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BE0D606A321
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 19:54:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BE0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NksVw4Uj
Received: by mail-pf1-f171.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1317423b3a.3
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 11:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797450868; x=1798055668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
        b=NksVw4UjT1Sz42T1wTBxTkBWresfT+fjAwp8BNUYKJMT4y1Xu9CtjL+x8ellOsLD7O
         zwchZIDF2GXXI1hKgj2djPRKlJaeE/39Jn9ITKjfFMo4tJil2wkpHqMIlAT2p/eTYRz2
         n7g6wEfm36tv2Q6UqUmlLGF+u7UGoEdi+G9lmmrLxTRwo7l2JFYXSPdWayaLxM56Hpzq
         CX80O3bq/Pwbm5LfDU/ia1zyymUNtD46fTZalPyEitpU0i8FS5XNDEuBTfvQGvQGjfSq
         Y/szcITTR9yfijjlkYyeo7t0r9x+jMsdN3al5C3JLXbqYFBsWl/xPZyx0LwfgSIqnJPY
         NJlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797450868; x=1798055668;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sf4P2B0vdYKCCXFZyHfNZfM+nu6LxZBcVEEbqHd6kWY=;
        b=1hiuxG0LejEMUORmroIV2Po60gtr28uSvE4ujNi17GIGOTtceCd3vo+YC/87c1hNNf
         D5K2aGp47bCOF7AH6S4mrxxJATtEUqJ0fTaeiqTn1J/giMqSLAt6RlpqmSBY1oinDalq
         m6r+OtHRZcNVpyyCsq4+TCWtTPozlJ+VVm38uKRs8XoJt6wx4892CIut5AYE2dGGwlR0
         VG9XbeptjyAmyrPGiU9KGBIaimTipbZRICPLrd1wk8DOJX8gjur7v239zmLdwCSTHzJK
         TtRyT9TMTQUQr8FhaArIKoZt+RpxHNWicSpn09GmObQq4Z3+qWvkF3+6e2GXT/AaBtpb
         iPEg==
X-Gm-Message-State: AB4q+uGZD23q4zhcRgju4ycqQnbEpCTslv145TlMS6S3zvyym+oAetRB
	6zPV+0ixSndL0bDyFWr4DUnmSCrSIPQqTz1YLRbIbarvQ9ABQ8BE4u31
X-Gm-Gg: AZFdTZdtC14rUFL0brIZfq/KzYGQia+KoFqR27ojL5HNTaK3+EPxshSRUq2GaiR0CQ1
	aw+9qB92HysThA6Au8l97ZDccAZjKWUlHwurY70TU+qo90cMA4wUKU6ri7futv96JjT2innUv89
	BRcvXFXoOOJpsa4/Q1S7SwlTVHx7c4LdX2iPUx91WSf4VHwAwWKCMQCZrTtGJ/LBY3YRaR+Onpz
	ts/+qQ/6RA/9oD7l6doiKSPkdgARu98T97dlYRMGBR9tz6Iwql6ZdqosiLwKekTSmgJqJs5hx7T
	3xQ7dNpnXEAzb1YeXLqYkJN5Z/8WYDOcyBTZYKZsQAt+0kBZFdPOPFP1xlU9zTvKePoYrsJrf6Y
	eR9JieHDnHMwKfz9Dljphhf9HJvx27Md9mc43RXHRcax42OD2eBrZtGbGTn4QzpUmGN5HIRWr1v
	EkrSkWi/KPBtLNYE3jEz7K0eDKBafn0vy5K2ZlDpDXPA9GsKmQTVclKTWB+M7fGX8tbzOcg6PvL
	S0nHaNGWRq8qaTymousv8r63K+jebbAsqAdGg5IochxFUL6wx9RQxnqYkpwYOlY4iX4Db6W9shj
	5if97h8DZinwFHE3cSgo6zxG/PXt9OJH29a0gTWcMrqalM9laSXrBZAdQMx0wOl6Y/lS4Q/R4OR
	DGLmtLwB6rwuBMNqj0kudODvQNT5drEvMRO8DOOO5yeAReVWwa3hMKPgqnHZkEc8nWpDQDkE6Z1
	uAL/EL13Ct5gc4Uw==
X-Received: by 2002:a17:90b:2645:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b94ca418c3mr2921655a91.56.1797450867770;
        Wed, 16 Dec 2026 11:54:27 -0800 (PST)
Received: from archlinux.localdomain ([223.188.117.216])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm54106225ad.29.2026.12.16.11.54.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:54:27 -0800 (PST)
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
Subject: [PATCH v2] media: atomisp: Remove unused version header
Date: Thu, 17 Dec 2026 01:24:05 +0530
Message-ID: <20261216195414.7382-1-anandajiths2006@gmail.com>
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

Remove the unused version.h header and its include from hive_types.h.

Reviewed-by: Andy Shevchenko <andy@kernel.org>
Signed-off-by: AnandajithS <anandajiths2006@gmail.com>
---
Changes in v2:
- Add the missing period to the commit message.

v1: https://lore.kernel.org/r/20261216132522.10586-1-anandajiths2006@gmail.com/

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

