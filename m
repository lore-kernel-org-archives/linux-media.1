Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318193;
	b=Y5VM7oHobKdJ3FmvnRKg+2nXPy1LXtBBc3gx5Qj72zRvGUuMRpMeRLqSkjibWoMZ8EOS
	 yDp4HFe2rru34XmZr7lTrFzqidSl+4NJtiCHZSmC6gCXQubY1esNDWqbXD09X4jXnr6Y2
	 TON+ablgLkFSgQPOwTrUTJ0tODzizDDyU9gKr1BB4JCezGSR8uDqvTp8VeyGNbyvploSw
	 Nqq8wtb/qcm8j0PNYF1F0PiX90XlXKhDBOI4IV8kliSVumA1btd323RXyzVjKueEreHII
	 IYy9w4mqh/0uY7RUGEHhpyHpVkJcW1bzxF3r+mzq+cDB/Ssw6fKivUtdQInShgii8kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318193;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
	b=bTFYeDSesRL0+MfS/zgjrWal/6LNuAhIZ1sWw97FmupP3PGpTakZ9BNmFAziKzSGi9J7
	 TSd8zso6I/ET+MyT2+ZK2iwCHGbiImTNY01hFLn50PDC382I5FyjlMaI8LMuktnTup6EX
	 1QYfJydc2SfRUSA18D/3lDIGcI1gObk2BST1j94NwukRebQNODzLTpRBxQ1RnCj1JdLvL
	 alVmbQGnAUnFSx+IClHogJlQ5S3vRSL19yVGQBiIxZxtEF0hePcsTIUb3upRPKNwhpfdm
	 /TYlVWpZzFNjkEAXv0SFMECgJ2nUojYJlvdgc4h41eMs5Rt2beHNLbHjJ9VOu5T29HA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XNVHrZi1;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 734C5606A684
	for <linux-media@vger.kernel.org>; Thu,  3 Dec 2026 17:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 734C5606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XNVHrZi1
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386b8624cf7so6214930eec.1
        for <linux-media@vger.kernel.org>; Thu, 03 Dec 2026 09:16:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796318190; x=1796922990; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
        b=XNVHrZi1Uq1Ved8F3p0pPFJ4hiPK0+dc+CmrUMnfDYs4fC8PMb67wlC2lsnkcCmHgZ
         xsZP5yjVF7O71wjgm8OdDLzCUTGvQNVO2P6BAJWHLcwuVd1GadNelADRMpwaqVkHOVpA
         iJ2CLKlOVwaD1feAKLCOyFJ8t9fMA8lqLb0gJcEP2SthL/lXhxQ7/el1FofIw5LM6XTS
         iekMxgKMqgh13Bkicmg3OtQluvBAcUHDzcfEJPsX9YxaGrDjjc88jtEIUGRgAe3bdR9m
         TUlHEkoYOk8osdoUskwWL1GTqSPBdNZusCSF5grSZ6tNY0f8iak1gSviApDpXTHa10si
         cbcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318190; x=1796922990;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4vQdzmGlgA5hbN5vbGAblfqOXD2NLcajL9R/J4oZpFc=;
        b=tEdmTPlZxEOlqfWeXiXYcHgzzK46TIYpAo8aCbHY4sEg1J1Nsd0gSKALvZmtTn54w1
         SPhuYpBuX06AW1EPY7MjtK//VpwXWJ2AFsJDxuixTpLgALyqPNDMs28ookeKJGQmz/c+
         WO3YFOhrLo53JRVX7Xwb8oyVMlx+3TY73+bpLPt4Eu8x5kH7JZ9fPTwk1LrW1sPTUQsw
         vBv02AIVfN6lKkhxGe2tg5EgeOM40OWscORJFHCfc7+oZlj8XXOeVtsPjTwvJzXNaiXH
         soKcoHHQAdELibMPG7hR02pGgdWHvH1MkmYAEFW4qbrcVI4rEe4th/2oYCR5z2KVgh/6
         jwvw==
X-Forwarded-Encrypted: i=1; AL+hErG3i8lgyuZslVQbJqboGN4KftytaBmi1yO1ie+8y1EhMZj7KT6veVmP+M8USQMTXW/6iMDwNcP++OhA7g==@vger.kernel.org
X-Gm-Message-State: APuU4Z9vTCGEmDfoSuwWlF2aHhtpO6F0U+CnXKF4+Gyvqd4LeXK4z10S
	VMe47iYfbt9RqEyoZlvEIH6gC8q10Z62JfT+ww899AgUElX1PpbNVw1eKx9askoHUWAnqKtAvtP
	l+hQM/pJ+dw==
X-Received: from dyba22.prod.google.com ([2002:a05:693c:63d6:b0:385:6092:b1e0])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:ce11:b0:384:fe97:8ccc
 with SMTP id 5a478bee46e88-3856fb58443mr47689428eec.29.1796318190213; Thu, 03
 Dec 2026 09:16:30 -0800 (PST)
Date: Thu,  3 Dec 2026 09:15:42 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
Message-ID: <20261203171549.438355-1-irogers@google.com>
Subject: [PATCH 0/5] media: Set missing .owner = THIS_MODULE in V4L2 and D-PHY ops
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Laurent Pinchart <laurent.pinchart@ideasonboard.com>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-media@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Five modular media drivers omit .owner = THIS_MODULE in their const
struct v4l2_file_operations or struct phy_ops definitions, leaving the
module owner NULL for chrdev_open() or phy_get() reference counting.

Split per driver to simplify review and stable backporting.

Tooling note: Found using Clang's require_explicit_initialization
attribute; an AI coding assistant helped audit call sites, verify Fixes
commits, and draft the changelogs. All affected files were build-tested
as modules (-DMODULE) with LLVM=1.

Ian Rogers (5):
  media: amlogic: c3-isp: Set .owner = THIS_MODULE in
    v4l2_file_operations
  media: rockchip: rkcif: Set .owner = THIS_MODULE in
    v4l2_file_operations
  media: rkisp1: Set .owner = THIS_MODULE in v4l2_file_operations
  staging: media: ipu3: Set .owner = THIS_MODULE in v4l2_file_operations
  media: sunxi: a83t-mipi-csi2: Set .owner = THIS_MODULE in phy_ops

 drivers/media/platform/amlogic/c3/isp/c3-isp-capture.c         | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-params.c          | 1 +
 drivers/media/platform/amlogic/c3/isp/c3-isp-stats.c           | 1 +
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c           | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-capture.c        | 1 +
 drivers/media/platform/rockchip/rkisp1/rkisp1-params.c         | 3 ++-
 drivers/media/platform/rockchip/rkisp1/rkisp1-stats.c          | 3 ++-
 .../platform/sunxi/sun8i-a83t-mipi-csi2/sun8i_a83t_dphy.c      | 1 +
 drivers/staging/media/ipu3/ipu3-v4l2.c                         | 1 +
 9 files changed, 11 insertions(+), 2 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.839.g22a8290db9-goog

