Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374446;
	b=sp3KtbijwhQ7KHuGOfTMKABkKIg33WI35JcUx7HilnG8ftWcLAZoLhLDn9XHGjlU3AfS
	 XRCuLONzLUdX4jpeVXXu1Bt9MzqzEXa1G60skBTsRC9MKju9GMXA40b+rGfaKoBf2zERz
	 KQGTsjYoRG4nWCgyEI97hdmxHH3c4EsQ0UXozlKZSgalYElIdHH1yijdcIPLcW5euk69t
	 EVb8b1KTiFcJvrI2P4gbZVR4K/k9r1/7LyBxLTcoWsk7gGdtZrCIrMvL1CjRUtVNUG4YM
	 sUcZ8lnAkiLFtz1ey9WNXeupjfHqmHNf1VX99l24gtVaLSNRnvF/AyPDrsFjPXBfoPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=jmTfviNBZ2PJ3obzZOeVksjOI3WbXia9+0fnOaCpyNc=;
	b=FNoe8OtLhF5vFwmQ5Gi/mvPy8joClymklZLh2Uqvep4jmYg4GngTSttxlJ4PyAOY4i3o
	 APBMR36cer3dzUCL2rIqGf64BGIfeB3EPt/qldYnRl3hoXKVCe5kRD6W0IIHUzZ3Vnst1
	 SSzHPwGkNZS2hRXR2C1njEbJAEnTdld+qXpAw7a+SvMw+ejSXH+GrYEUwycWwXZ8vQeEX
	 uQRCN6Aea4og8kQdWKVmQzbUW7gdOg6rOTehXR/ngk1zXtKjyQAFQYlXJzsz8EM3YwoBj
	 kUy2u+NLhc7kFBJLMbKKYochjNoO3ElG9Y0EPdtTUXREVBiikKKoI4a5hcogc4xMr6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQ+NNLWF;
	arc=none smtp.remote-ip=74.125.82.199
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F420606A32E
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 22:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F420606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=WQ+NNLWF
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso1522605eec.0
        for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 14:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797374445; x=1797979245; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jmTfviNBZ2PJ3obzZOeVksjOI3WbXia9+0fnOaCpyNc=;
        b=WQ+NNLWFNsDYQ28Hsi5Qp6hQqwoTqYvSkVJSNfs8Iz5JY4/cs/bz1yXqt7SXbgPVuu
         WEQP/GqkZzS7yrRof3PtKcTU+lrNI+3y/GnAi2IAnhBKWCpUcgBeDb4bhzy5EdKwuMQa
         GCLylLnUlHV+sNq9c14T95665uP6trhci4pnEKUYNIJD1TWRjU7UDnRYAHuTFQeR8u6J
         SsvUdXCFQ9Ju3Z/l7C3DJ7Y/4xzDvECm7anAlA3UGaypqfDtssExWMRzBoPAxbOPCkNG
         rDXDRD7/OEtzjTxzGB2LNP4RWAHn4Ehevobqkj40th4knHMiPIoB47DVT/2ZBjq9KkLh
         PzGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374445; x=1797979245;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jmTfviNBZ2PJ3obzZOeVksjOI3WbXia9+0fnOaCpyNc=;
        b=T1qyOgezlIm5hyJPuhGjWBUs4GmufJ0Pvlz5bwFBe4z2YFpveL5sKbgJP8dlWADGhF
         ktYUCX5qeoh6x50+QmS0ELZ4iZL8eSUbNOh6g1rk1A+sLeavCM3s34gDoK3bnae4kIME
         cgjIG06VdZAfpJoyZt41Fq09BG7NOzhrHGj8nDpJt9THTLUCI7ArcrlE3IVgQKGbwFSz
         cHOwZDnPjf/ZXa0n7LeMwDlQnQ3gBTfSHCpPtEkzV0q/eGchU0EI8oX4JbEmgSmrg4FA
         NtLw8xo7x4TPwh5ypwFQ9qSudMhMGmAcl1D4ygJmhUEcS7uCdVE6fsGxBwLyoJ07x7CE
         WDnA==
X-Forwarded-Encrypted: i=1; AL+hErF6Bl7b7lbmeWPMYgXiGA/wsC7r0L0qDUHzmvd1CGpe56/ib8Mx90XMt6og3nl1bF2QqoKNFsaI6PXnAQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGa84c4hx7zi7E0WHLjT4UZLgHqPQF6FaySvB97qwHgOGB15dYH
	qDjB8i8c7eSMUMwQVKRdM45/8pedhV1lGO3iBfkmrg8UG+XmtwfcioA2yIwZ1jBfJB3ORFeU815
	Xb87HFNZkUw==
X-Received: from dlbrx10.prod.google.com ([2002:a05:7022:170a:b0:1b6:23cb:ef51])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:701b:271c:b0:147:a685:9125
 with SMTP id a92af1059eb24-1b852638c20mr864771c88.2.1797374444997; Tue, 15
 Dec 2026 14:40:44 -0800 (PST)
Date: Tue, 15 Dec 2026 14:40:37 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261215224040.2178750-1-irogers@google.com>
Subject: [PATCH 0/2] media: dvb: Set .owner = THIS_MODULE in dvb_ca_en50221 templates
From: Ian Rogers <irogers@google.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Jasmin Jessich <jasmin@anw.at>, Ralph Metzler <rjkm@metzlerbros.de>, 
	Oliver Endriss <o.endriss@gmx.de>, Daniel Scheller <d.scheller@gmx.net>, linux-media@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

dvb_ca_en50221_io_open() calls try_module_get(ca->pub->owner) to pin
the CA driver module while /dev/dvb/adapterX/caY is open. All other
dvb_ca_en50221_init() drivers set .owner = THIS_MODULE, while cxd2099
and ddbridge omit it from their dvb_ca_en50221 templates.

Set .owner = THIS_MODULE in ddbridge (fixing missing module pinning when
the CA character device is open) and in cxd2099 (for consistency with
other dvb_ca_en50221 drivers and in preparation for __must_init).

Compiled as modules with Clang (LLVM=1 W=1).

Ian Rogers (2):
  media: cxd2099: Set .owner = THIS_MODULE in dvb_ca_en50221
  media: ddbridge: Set .owner = THIS_MODULE in dvb_ca_en50221

 drivers/media/dvb-frontends/cxd2099.c    | 1 +
 drivers/media/pci/ddbridge/ddbridge-ci.c | 2 ++
 2 files changed, 3 insertions(+)


base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

