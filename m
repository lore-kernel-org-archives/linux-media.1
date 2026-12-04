Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373798;
	b=ed3dtwYB32fc+FEyvEVcFrCeea3zzYCpft9hbfeVHJMQjnZmLI2Cw7LcdBH7myn+omfB
	 dKCCj6q07T11ZC2AJ+iP1Ks/dX2sbEotpV1V68hkiPOhP3dONgiSrPOKZkohIw+tXFMWU
	 6t/sK2wQaI3tsGVC0hHi7DAUERRg4KYTQcLmi4t0baxVAs/tUKPRKlVeOMw9CVOhpFl6P
	 oKpsNQBTk11RLnCWLSykcCVI+J9z5TcdRcPceaHFf04XNMbDEv9guky4RfKPc8YYpJJMv
	 SWXD+6IKyRjA3Nt3WhM2RSiPx2qQXnFVXSHVNiXsBkD8KFyRFiC9ps4oM7z7CywFyFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373798;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xj6ZaajZwG48Ki4WzuSGYOBh75sDU64QRhCmhvXjAUE=;
	b=ux5DpldLW5NWjHPIRy7J9yLul1fPkXyksGHG5uLHIJb2L8tCegO7PKqMUdu5oVtb5Zz+
	 9RpVY33Oatj4BguiujP3zpi3XZNogKqnVw0NIOEtCAbf+8m+Xv9Or+VEX4hZAwhN19+I/
	 tLk6h6JC09PLTuWtHU5FiHr/i+Ol8MWTK5yHQfGacsprqkCJeYfyvNClknbjwaoVQnNh9
	 CuGsb1QBNHIPtt9sGZNEKcg/exgWVHCVD1yM11HfZ19ETrk5x7MFT2tFBuCC18bhCGbER
	 eZ1nVBvQHOZ7LM7156HMe9krcTucBaZEoJT93iFBt3NZwTHz4MZXIl+Zl+19/wCgWQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfmxFwQ7;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E34E606A32C
	for <linux-media@vger.kernel.org>; Fri,  4 Dec 2026 08:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E34E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kfmxFwQ7
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2e9ae391a05so5218205ad.1
        for <linux-media@vger.kernel.org>; Fri, 04 Dec 2026 00:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796373797; x=1796978597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xj6ZaajZwG48Ki4WzuSGYOBh75sDU64QRhCmhvXjAUE=;
        b=kfmxFwQ7jlQbEWbj4uhVYeZcbgoGm356EBivdduvjuuGv3xK3mpRSPqAAzyYoXfCy2
         Fh7dVmMu+eqaO1zi5JGnzDjiTqjObwHTFNcON5NuIAeGK3Har1ZhGnyjnSZKKYmZoX08
         MaY1zfQVO0LFdHXcfOjLgKBW9yiStwA77EAZWbk0XIOLYi0a1u8yhFzPjSismgHIgPfr
         hquQaIEH/NQlAcL3IjGlCuDUhpXs0MkscT44hxVa6s8wAWbTQW98SuUJ8XyxxhtdxWrh
         Y0WqT+yC42A4vKgOv0PiEcwVJTSB6PahRUaJUnXSQpTglOYGZ/99bnqLuqtctjR36q1F
         96vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796373797; x=1796978597;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xj6ZaajZwG48Ki4WzuSGYOBh75sDU64QRhCmhvXjAUE=;
        b=CST5kyknYKEo19SCesVPPuh6OHouciphZetJ5D6L2YTHfjnn/Oeqg5bq3WkNFUDCdU
         koq9xQUK/mOeGCnCEFlO69K1pVXUKXFW2c5PRn0rzD4HyhMsy8OAkcJyDouSJibrb+sP
         Pvm4rcV2SVWxLzs1gcL0tu+TDVQxOdgq2AO2mJRzYs2XkXAJRXImPnHURtGyxCZgUcjb
         kQ8IBqXFj+ct4MLtt/edDe12CWWNoUz2BxuUalIIRk+0AfKWkmvY8jMXFYLS16BXZQz9
         puaBMGuk0LtTdnngQG2RMeZPL7OtrcEDWu+FOLPVbtqL+NHifgGa4v29RcoSqNil+N60
         HPmA==
X-Forwarded-Encrypted: i=1; AL+hErGE73LEvNTNYmOYNhiP7FeK/Wy0cUWfYdH5jep3qQjezOctV3oSaaSx63J8VxzxF/H0TjKqMARjHBRYBg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9Htous+06il5YmMeDGdXu7EXsxAXnrLCgR5w+k/KhHdTeEIvsL
	bplegWiVwQE5nkXAYrLQg+fAGTXmcO1Hkdf5/YW796eflG+lunAe0q8A
X-Gm-Gg: AZFdTZcVHqIj0HV46l7aLN1rnI1n5K/LeHxBYX+t8D25KTG66aRpC9VlSvNUHz0hvTf
	80zuxBHwHcR3n++2CtqB+LFBhMb2SKjpMageFh7OuMzZSTY7RpfrACaAjTdZubOXE/36e2vuzOE
	XuXNzaBd2HRuREZJWZbQmQv6qcWTFTYiptQgkbjukPsEVR7NhB529nL04sgTD6VKZYL30Z8vUdQ
	oM5hAkT05BFMhvpB7lB2nkdamck/1JmT7p/K5ojG7OEn1+mQ3SHXWmbLzRpuEfyHMW+TAAQjlqs
	EnkB4pDcczx5J01CBn6fxq6Vu3Gj2qCbzn999UKiD+RiOejlu3ETKRYRuaRjhPHxuARlbXQFOnQ
	L0TaMoUK+eV7g9snotItAjh0uaGjCwAC66J+SGmmejzLUuHtrz2+W83WOxRb62F9/6Klkou0SBO
	dXNgW4zocL4MQeSFdaSkqQjc1mQGigZqTMm5ihzOeA6MgsQsx2Pz233uC2cSo7HAdXXPfB7R5hN
	8bruyOp+zj8Q1YzQfeg6+KvBr6C9PrR+oXXz4wDSR50HX//NHiLArLSAieyI4LxQJWPr3G4ubyg
	cAWgEPureFNBmLkf7iZfF9Q9c9nXGeIGWKvh5nO9TP4NM0+FcOLZoQ==
X-Received: by 2002:a17:902:e54f:b0:2f0:d40a:cc21 with SMTP id d9443c01a7336-2f19717d3c0mr34283475ad.22.1796373797351;
        Fri, 04 Dec 2026 00:43:17 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7967c19sm7834905ad.69.2026.12.04.00.43.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 00:43:16 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Hans Verkuil <hverkuil@kernel.org>,
	linux-media@vger.kernel.org
Subject: [PATCH 0/3] media: saa7164: check values from the card before using them
Date: Fri,  4 Dec 2026 16:43:09 +0800
Message-Id: <20261204084312.3053621-1-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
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

A bad ring position or firmware reply from the SAA7164 card can make the
driver access memory outside a buffer. The patches are independent.

Found with a CodeQL-based static analysis tool that we are developing.
Each case was reproduced in a userspace harness under AddressSanitizer.
Not tested on hardware. Compile-tested with W=1 on next-20261116.

I used an LLM to help write the harness and these patches.

Maoyi Xie (3):
  media: saa7164: check the ring positions before using them
  media: saa7164: check the register access length from the firmware
  media: saa7164: check the video input in the firmware reply

 drivers/media/pci/saa7164/saa7164-api.c |  9 +++++++++
 drivers/media/pci/saa7164/saa7164-bus.c | 10 ++++++++++
 2 files changed, 19 insertions(+)

-- 
2.34.1

