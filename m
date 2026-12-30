Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608180;
	b=XVHK85heQG8ZrxEpwFsU6NgPQmEJLuw2wqYNDRbNQCJhJOq/4gqUbcrfHQE/pOWXksxr
	 PFX23ilSeRmn0xDLwlJgwNUBrSI/qTkW1wpIPzn6Fk77C7qkTaTTmw1aA89FIC1vElVDv
	 sg8cOph2bNYf/LasQYl3I2p7YTeM+ylA5hQnkdvNvSBna6dVnM2mjezo2b+ULf3SdbZ8i
	 iFe5b+mYsBADwvQQ4SF2rnvEkyZoImpkMrMYBOqqCj6KJ4OmOpETFvGX9XeDdMdsqTVR+
	 vqyOJRsVhTi1fLVpIMU35v3EQQiNCrR92W3FUnzRsNyZJjAARswecOIareLYHskf8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
	b=uRBEhhDRtD6RtkoEf0snSfNqCVHtggFXPsbo692tz53BgBaaOyu5MFnNwEP2CQ+0IUNM
	 PtDzLPgmjuC2hL39hWO4iCLjhkXNvsPQ+Fd82Gf5g7NtRIYlLGTlph2uUqVIJ+4AMlhSD
	 h9ZLvkC7I0jGxy8vbz3TBXmnk9QOrPLfReggjKVeeeA7QFtHSyyA41o+xf7+80yIABu1m
	 sch5fgsVAVOV03uwxy8QfJ0os/k8PPGHCVbYwlN9D1mPgqA4KReQXHuTfD6FM4Avl8lfj
	 vUPKunzFEO9z8UYrPCVQ1/Qp9Du1ykuLP4XGtdlB1+wtpBu2UdLttk4iLWQ9LgcnBGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK2O9lMg;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2534C606A31F
	for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 05:22:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2534C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wK2O9lMg
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866d2f23036so3141991a34.1
        for <linux-media@vger.kernel.org>; Tue, 29 Dec 2026 21:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608179; x=1799212979; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
        b=wK2O9lMgnNSKfCua0jcVpnIFg3gReXJRAfZzAiaJcGND3852u8c2qtcplLW3m5qJF3
         9hk63QXjzL6X76bNRzGvOoR8aV+YD7mhUwj9vcxc9OLTR+Oofk4nciNRWyPhetcOVzW2
         qVDBoQxTvFGq5kiBCXN0jkMuvzjCE0UsxFtPSaeQIJ9imDpjcSac11iDYIe2MB03GGcU
         8chXNt5AQA9lDAZTsolCezN9bEm1U8knZOAyVQVefKnBcItqisnYo5hV2OwBtgBhB7/J
         bwJZiveMssmmc220zXbD3YINrPLCB3vRgPAo5BpDlhaz1AWyrdWDPJbTJrFxaLlO+YaJ
         37zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608179; x=1799212979;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2IH9mge8Ey+MKBvsqtoN5QPzeABRmiA12xq0RnHxA8=;
        b=tNT7/5JEusG0Xls9UwStxO39l/fBy3u+Cse4AgXNFT51sQprMdGpoxTLT7H7COn58M
         XkRvxWO+ao12U+UA6n00vjj6zKc0hXmgYSe7Gpt88KKE7uc0I8iquFNAfpRINsg1DYFs
         H0o1VxHNliKQ+VudaDom416meEYtSPcWh/BUuUwsFt8YF/J2rn1dXKxsMTkAbRr18XkD
         RkKd+vOBg4MdO/ANuUz9wC9sK2fuXO2g4miaUnfpM/tLbM3gdovs8wFyGox1HwsF5QxX
         xgIpDe8RHAhI6rMPkEhOkHF2ZonXHrG265iT3o8VoxbvozibvCJR8TJZ5v21LVBkjFsW
         xCsA==
X-Forwarded-Encrypted: i=1; AL+hErF4ybqXOi65HsT2JgyYVFzJup0XBo8T9Fv/gPrYUUbK507CnQRJsgCerQ65+5Gf+db2UkQl56hLhlAPcQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHTUddAIDztFiWvehtSEHo6/AGxLvH5rMvgWcw0whE6yyxfDv7y
	jO8RC11SvT6OiBbVM02U6sACuANejx55j0g/0o0xXD8Tz+W4Vn2orwQZ
X-Gm-Gg: AZFdTZdkOtt8pdxTafxawVqjwUuhmuzkTOWsdyUibT/C+tCyRJYD/+4kQ6ruXymJVSs
	X3cmPK1K/JyfLuGDlOXhY97ClRkKbArxk3+MygJ6bwHZmjtUEtQo34VxGlbm9j24eAF8EISnnea
	W/mG3DEIWHRQRbyQPa8NDt6VC7LbGk7ssiePTWQFjjQN4me89ZoWZicaENmzdqc9jo4AeHe7Yk6
	xlHbnLf+YqaKv2uc8ZnPWhT9onOaJBpVbje8QJmd7U78p6RLxQm17y2bjAeWAjh11w4SlfXyWIc
	rb6Kcc3PAly4eWS3I17nak7gnVLaqRPGO9E1djMCVkX4uqa/c2OjIKOKBEqhBKOYeuMtr6Rs7L5
	EhUZuc4C0DFLxI4o7NM0x1exlna5MjxIAs5f0ctTbLO6JZBKXE8PtOmiOf/MFYZ22aP667dJiQG
	t+O3UErx9b4U8H1DC841HsgGSyeUb+RhdPUAuZMWVD27pGIl0dQl+z0SuoH9zFw9+KHruJGPUE0
	GXv2leXBPlJdHQYwuHlTkpoLmdDjWDU7zSBjNT/MwNosgWJVN4AnGCvCIp5JOj2L8HAncoXV/pw
	WJNgmx0JRkZshT1GaJxSS4yBH0aWYi7IVpPBREMwck1Ai0uEElAjcKlLG+3AA+YvpmfJDo+X6Qw
	uXDRUnwuvBC3c+07uqQB7WuTpWv6i19i6YmXIGDT4WsSFDWAbIrFPsGT7cDZ51Bx8BNaQ2jJXG9
	y15ZPBAE6fR2qH
X-Received: by 2002:a05:6830:6414:b0:866:78a9:d719 with SMTP id 46e09a7af769-8668404d7f2mr15762582a34.13.1798608179104;
        Tue, 29 Dec 2026 21:22:59 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-866540e8e91sm31176686a34.23.2026.12.29.21.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:22:58 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Alain Volmat <alain.volmat@foss.st.com>,
	"Lad, Prabhakar" <prabhakar.csengg@gmail.com>,
	Sean Young <sean@mess.org>
Cc: Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 0/4] media: Disable runtime PM when probing fails
Date: Wed, 30 Dec 2026 05:22:43 +0000
Message-ID: <20261230052254.667640-6-oss.patchbox@gmail.com>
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

Four media drivers enable runtime PM and return from probe() without
disabling it when a later step fails. The next probe then prints
"Unbalanced pm_runtime_enable!".

The patches do not depend on each other.

An LLM helped write and run the reproduction tests.

All patches were tested on next-20261221 with KASAN, on the QEMU arm
"virt" machine with test-only device tree nodes, fake registers and
test-only kprobes that make the later step fail. Before, runtime PM is
still enabled after the failed probe and the next bind prints
"Unbalanced pm_runtime_enable!". With the patches it is disabled and the
next bind is clean. Nothing was tested on real hardware.

Yuho Choi (4):
  media: i2c: ov64a40: Disable runtime PM on probe errors
  media: stm32: csi: disable runtime PM when registration fails
  media: am437x-vpfe: Disable runtime PM on probe errors
  media: gpio-ir-recv: Disable runtime PM when the IRQ request fails

 drivers/media/i2c/ov64a40.c                    |  5 ++++-
 drivers/media/platform/st/stm32/stm32-csi.c    |  4 +++-
 drivers/media/platform/ti/am437x/am437x-vpfe.c |  8 +++++---
 drivers/media/rc/gpio-ir-recv.c                | 10 +++++++---
 4 files changed, 19 insertions(+), 8 deletions(-)


base-commit: c912c0c963de8cfd561de2f7711a06eb3a623f6c
-- 
2.56.1

