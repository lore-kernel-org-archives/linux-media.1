Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797902285;
	b=E8cwnIbnZMXMll2LtmOj/Ydfu5CoMelmNvdeSHUVvCgDdb2PgLdck5FU7kBC0p6L5m0w
	 FGvadNLHpikVSrzTAugVWHGJj7hDpPvTtuUw79Hh5LOlJWjicOUiHlhZjuQ9f0D94r6wa
	 FwoILrjCRa2uvMk+8KTMtHPzmXv/9867hrBZ7soWpOB5Zl6mPByfhSvELL1KDNQPVYeyI
	 m0wvc/v84OqCoHqTlG/R2h+ph2YJdCddvU97xr+IDpwUKbyxtcbjpqWpoBhTvwgUIwdgt
	 OcDW/qxOJWDDT/bAbK27p0giDZH/YjWQkyCBLLfZMNWRfG9+GJAAqaLlySrCRDdI4kQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797902285;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ohZtCshrFZIIP6XiedrCbIa2NAs8nlgSU5fsuYASxZU=;
	b=fcxzA9gwP19NELDvZKGQjyMw6IQuFhI3jIUPLM3qIMLpkfAgChG29zOAhzfoy1Hph6rl
	 loODFPyAXzuTMY6ykPdnyrZ2QgNv4NA9Wvujj8WbbNUx/iYMdYSOswLPoHHQeHs8Hnbta
	 q6u4ErnqEe8NsOPqyubxrsrPNfs6DuLJRyyKonL/iCt3hDZNH6VS7MQKNKpLD7GTGICcT
	 OjRv2cnUakx1/K1LJWUB2AqMix710glfZ8Gw6sDcxIFcxk3QDMtz/yzjsp4L8nZZn3AlN
	 BlNGmDNmWy+FbTSbFXahxLG2b3anLhT+xGYHcJ7YhFY+VM4mFURay5ODQr5f5dS457w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C13JAwV8;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26CD5606A31A
	for <linux-media@vger.kernel.org>; Tue, 22 Dec 2026 01:18:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26CD5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C13JAwV8
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so385312eec.1
        for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 17:18:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797902284; x=1798507084; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ohZtCshrFZIIP6XiedrCbIa2NAs8nlgSU5fsuYASxZU=;
        b=C13JAwV8Q6DmO7MZdRvEaxISkZQJaFLCTulkX/P/t7rQnkSbLmFZ10CG5Nr0grlqK/
         g1765zxuTfGuHvumdfWAeOEmj+P5DEsFms+0xzQMGOgj+kIOuHhMi6UU0rYA+GiKOTpU
         ItiWILMtXsZZIffgllvhNo4PfbBImutpYv1WubK9aZHVY/YlaKSyCynTbCi84XVpmrWx
         qjY2tm9vG82jGnlv/IDaZGakuKS8g3I8rtP/K4hxqEf+ibGty5VELBN1JIqfh4OOjSoQ
         AVYEFPxphZGA2LpoeQKKwLULt54KMon1DjNssdzYtqvlynXPQe6Dnyj7+d0or6QCMqIW
         jySA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797902284; x=1798507084;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ohZtCshrFZIIP6XiedrCbIa2NAs8nlgSU5fsuYASxZU=;
        b=BFujQ42GIfimrmmlw6LuRvaWS33wHGd4mBA/gbnmPC1FVf6Vm7WCoft4a41TgRd0ga
         Lz1Timsu/bOWT01fCyWGPy+TlIa07+eyztmPCr93NzkYdMNBBO8PGwqaAtyyGeIqat/J
         ff1tcHGJvEBA1CoEJbZryYVqK+Bm0a+mCDf6R0sDucgU2ETiKTNn2/S/my7Dgvcavo7N
         31WjCJlu+PeCdtNbhL86MVRIJolNyfSFuVMV2eE0z37fRF123J5Puk8PXBrZum7zEYEJ
         1R+1fnRd4owtq7E3/DlgjrDLqchEcyd71JyWKmo9/LwjTkkAO8S8DA70LYZpYRo0Kr8K
         DjiQ==
X-Gm-Message-State: AB4q+uEOBw+1+Y8TWRJtnkwkco2WIX73KOhU5rDpI1Gk8CdRonGsrn8w
	avpGV8Km+FyxxbQXWaKcFG8OGVR3J7uf/JDeoekUxNLuWWgZl3TYoSMt
X-Gm-Gg: AZFdTZdexWKiQh/jJpaINNxlOi0Z2YAdwGlOm+QP0g4tLOryRS7ezXYNKOtQM69/F8k
	ABwszISVmD+GyyQxDxM/Kzx9TE0AgpirE46aE3adw28w9SWi95y4aM3uOksfnLiSgFAxC93EhdQ
	x+UEyPNy4vDjtcVfNuG6FSTnpZp0KDTuzS0rWRbb/p/zhhgA+XYMkg23yGRFPXh+9cuMCsvCVJo
	LZrTBc+yWjGi63vYx6ZrIV09oEpAQLGPQo9+x0mvtvgDRF2h8lzl/g1X51Bi1CJJkOvzFkaqxX0
	uUvH9agYcBkFPybGAk83Oo1/ZO2+gnE1rt7Ks7zs+cXPEZIOy31WxULJo6VSghM9QlXBqyR8WNW
	s2XBgfiCW13jupqHd7q4O9kBOFrNQtM7Za4WGd/9Hpqun7nYcrv6qUTqCt/P9SceS4/Sc67+s2v
	A/Ksz2MkFIcD0aMaSedubJlThK/NVdQr3H75GK7iHP8UN3jYSpeyeR7exgpb4/WFRw1luEzkFaE
	6cguLLoUrN9mgWhnGvXBS+1y+EodsxegTTB5gu3l77gB+1wzilJfaBoVGQ8KkInHw+KQCQn8Q8d
	SKpE57Tpx7dct3Jdbt7fQoeQJ66SMwgsh8PZuA3nSL691yjzvG+lhYIumngeWfW9HQlCNzo=
X-Received: by 2002:a05:7300:72cd:b0:378:1191:43ca with SMTP id 5a478bee46e88-38b182dd204mr538292eec.18.1797902283981;
        Mon, 21 Dec 2026 17:18:03 -0800 (PST)
Received: from LAPTOP-D7M84332.localdomain ([104.28.232.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm21270268eec.4.2026.12.21.17.18.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:18:03 -0800 (PST)
From: Prapti Patra <prpatra1782@gmail.com>
To: "Daniel W. S. Almeida" <dwlsalmeida@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH 0/2] media: vidtv: fix max_frequency_shift_hz
Date: Tue, 22 Dec 2026 01:17:52 +0000
Message-ID: <20261222011754.48503-1-prpatra1782@gmail.com>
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

From: Claude <noreply@anthropic.com>

vidtv's max_frequency_shift_hz parameter is documented as the maximum
shift in Hz allowed when tuning, but it has two problems:

1. The value is stored in a u8, so anything above 255 Hz is truncated
   (100000 becomes 160, 256 becomes 0).
2. For DVB-S/S2 the shift is computed in kHz, the unit the DVB API uses
   for satellite, but compared against the limit in Hz, so satellite
   allows a 1000 times larger shift.

Both date back to the tuner driver's first version. Patch 2 depends on
patch 1, since without it the satellite limit is truncated as well.

I tested this in virtme-ng with dvb_vidtv_bridge.max_frequency_shift_hz=100000,
using a small program that tunes at different offsets and reads
FE_READ_STATUS. Each commit message has the before and after results.
Not tested on any other limit than 100 kHz, and not with DVB-C or
DVB-T2/S2 (they use the same code paths as DVB-T and DVB-S).

Prapti Patra (2):
  media: vidtv: don't truncate max_frequency_shift_hz to 8 bits
  media: vidtv: compare the satellite frequency shift in Hz

 drivers/media/test-drivers/vidtv/vidtv_bridge.c |  4 ++--
 drivers/media/test-drivers/vidtv/vidtv_tuner.c  | 12 +++++++++---
 drivers/media/test-drivers/vidtv/vidtv_tuner.h  |  2 +-
 3 files changed, 12 insertions(+), 6 deletions(-)

-- 
2.43.0

