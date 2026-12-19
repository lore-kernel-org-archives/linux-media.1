Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797706204;
	b=1iC2gpxlFJl3sYog84p1cT5wCUKZR7ubLURvXBWO8OnQfLYxoQy4mpFn16EnLvTpnG+o
	 4WhOWEeZfjMnof0vxDX6rhUAS9HEmmDr4bOLChfb3ICjGhid7uGaDSAzrc5SFWbpDB+2I
	 ub2Jk5ZYqBa+5SB7G5iqCMvVlfm3AvU/cFBCagS9yQLy3UeXHexTK2F2RW53SL1DpeC/t
	 TmWnYdpjvm6uJyFQXMdt0d0+eOyOEWiloPoONdKJ0EsAX2fbha+KFBU9Ra7qt9dt5Bc7I
	 IUTejHIc1HuI9x7t2OTc1sCXQq7fMfFVrxaSmIdY2Wap2Xh5myQgYsE/zvVPZfoZsnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797706204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6g9KuuCx/Fyc42UCLfMMpnQ74hEEXZioekiqhWLeaf4=;
	b=zOPcTDOQBo7pSY1ZdREB24I+lfQgJJ2WFlwYzmC/X/a7l5miOQviuNv4r9IilbvRpGQS
	 zufm4fBrS3y9tSaaWS4ZO82/RcXZW0V2k5P5NonKhR6QNqcuFmmFW72pxHRBvALoqpkm7
	 ExGxe4H67yD73VnUQ9BCIO+NQYX23cnba2mPoRN/ntW+JDTb0jP/IRDPlcAWgqOWwEyaN
	 1A8uQR0su9PN+04NxqWeK2CJw082WKaR62PgoSPsm+0f3VY5Y0EBzCgDveRksYjwaAizD
	 +HdpPyjmtI7wvAk8Fo1bJRHK100HzKxp5rjtYGEiVsX64cGBewtdY3WSuYloIjdiWXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bh4lDGM/";
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2D4E606A333
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 18:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2D4E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bh4lDGM/
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1622303a12.2
        for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 10:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797706203; x=1798311003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6g9KuuCx/Fyc42UCLfMMpnQ74hEEXZioekiqhWLeaf4=;
        b=bh4lDGM/i/MwIMLC8oyN/rXCcuiRgaL8uKtp9YUZjJ0RXRewfFmFox9GbPSGOErTL9
         O21hWKNLCgSsaI5iXjZYeeEQrR0q5sRgQJTBaGn3e5yIHoYgC+ORIFGChNKLZ0FBsIWu
         /Mwg1OhsMcXjI9x2+Z8esoPpc4HmFkj/8pPuPvKPFfIwWCSSufHuh9Muf9OguHq38EBw
         XdOOHAywfIR8VQAG7nkwxTOfNXdNmqBT44GzBUbWBqrAexYrm889HepK4cu6KTfEV+cr
         wwPAqzvbjjvxlw2pUScrXezCjCOJ+PGvA0323x3gi2MBvqQDjtRsd3UQE7UFZEp/xhgW
         hreA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797706203; x=1798311003;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6g9KuuCx/Fyc42UCLfMMpnQ74hEEXZioekiqhWLeaf4=;
        b=lRsXN+KE+2/IU07YugoAjw87H1CzLoCVmRLkPZvkXsQI+G4PrTIJ/VD5yhHF6KHpqV
         eCtuVWBfWbdJTEZhHj9KyDJj31cErkYZ6YpOjiBTINSy4vIIFLkURjKCLfFwUUJdNa+6
         4xJV4wFWEL/wQhJ9AP3dOqeDo5YABcuKgcWVIvD+2qyKEKBOePS/LLLLyhT0Blh9VRlA
         KlSWDkf1N4iJCE84BJydczR2+9pkN79VA6FM/jVhzbtIyxmP7G9cBxFQiz2tpfm9rp1o
         UJLqF2P4LtdEtWwA6zvS3LEM0UvbD09df3K2ehgpUdSCqiwRkSMcA0cO6iN1uP1kfhWo
         9eig==
X-Forwarded-Encrypted: i=1; AL+hErG72l3RdmD1bMbN12VibLkJcw2yB387FidFj9U3MVSJZ1Gdk0Dak+RvmKfU4jSG2+wXLpmupY5TPAwguw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHBhmioiBXHBrZs0/l5cP+FDoLgOb13XiW3QFSYqTv3d41Xwv/n
	eutfTqj5krHR9mCwkaTHtdmuDpe8sSAb8Knv4QE7DD40pAqW4j+8kKJM
X-Gm-Gg: AZFdTZddjJAB4Q/TeQaUE0UPyjVY9Usi5S/hJr3CSKPV7KL7CAHtCJ96LNTj+tqPWaa
	HiwHyFQ8qOAzSCjOSnzTgkzfN0kCeaZHBqG+JSeMfcYNA+jAeQKTEP6JJDLRVsvN1wVscd90nJq
	HibEzYADoZ7CZOjX3GUbkqkugmokQuvsTclIvYst8tIjn0zIY+VxONRZHSMuHTxffbtWTo4nhsO
	KjvooI1WyPFe1H4XwWJVO1iO+nAXBkwWxzBoRjTGLi2Xf9OYahRDgOCMP8KwxkMHQ5znAwPKwPK
	Bvr/x/znDc82bslCWnwTcaEtTCsT5RhxurtMZUBQZucQtprUejItus1VGdd4hHy6k23vo73ODp8
	gW2lH1IlBrfwSTsacb5nh2Hbbx/aLc65AcZxe7GEml1bvl1yQ9TBVQnXJ3N7YE0OyK3iMLZ7Eu7
	FRZNIXFv6A401qEOdZAkqj0Trz5+0SYo54mz+F5YUPFZPdPhWTqdwhIXd2BuQnc1JZF+bhk+idL
	cDvBpghpyx9xcd873FN/ATP+19d3IJ2w0/F4+0Bma9BZBAnnT1G5ft3S95NsujDGodkPTEaC2FN
	m7KvipJs3g/n4dQwMvfii/0avdfXERyRgCUAhahg2/1ArOfkPQr2xTLYRvEdac7EKcUioQ3BLBZ
	li/0fhiWDKlA1u2NwoTwKNuKFQaJU
X-Received: by 2002:a17:90a:d888:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b9b3c28a1fmr1923359a91.46.1797706202968;
        Sat, 19 Dec 2026 10:50:02 -0800 (PST)
Received: from localhost.localdomain ([112.158.192.173])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98939d534sm5471287a91.0.2026.12.19.10.50.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 10:50:02 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 0/3] media: rcar-isp: Fix ConfigDMA buffer overflow
Date: Sun, 20 Dec 2026 03:49:47 +0900
Message-Id: <20261219184950.913310-1-hyeonjunhong330@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

The bounds check that protects the ConfigDMA buffer of the R-Car ISP
core does not account for the 8 byte header, so one address/value pair
can be written past the end of the 16384 byte buffer. The number of
pairs depends on the parameters buffer queued by userspace on the
params video node.

Patch 1/3 fixes the check. Patch 2/3 makes the check in
risp_core_job_prepare() use the same pair size. Patch 3/3 makes buffer
preparation fail when the buffer is full, as the result of the write
callback is not checked by the rppx1 block handlers.

How this was found and tested:

- Found by reading the callers of the v4l2-isp helpers side by side,
  with the help of an LLM (Claude). The v2 and v3 changes were also
  prepared with its help.
- I do not have R-Car hardware. Checked only in a userspace model that
  compiles the function bodies of risp_conf_dma_prepare(),
  rppx1_params(), the CCOR block handler and the v4l2-isp validation
  helpers, built with AddressSanitizer. The new check in
  risp_io_params_buffer_prepare() is mirrored by hand in the model.
  Without the series, 171 header-only, disabled CCOR_POST blocks:
  heap-buffer-overflow in risp_conf_dma_prepare().
  With 1/3 only: 2047 pairs stored, rppx1_params() returns 0.
  With the series: 170 blocks (2041 pairs) return 0; 171 blocks (2053
  pairs counted) and 756 blocks (9073 pairs counted) return -ENOMEM,
  no report. Calling the writer directly 2047, 2048 and 100000 times
  stores 2047 pairs each time.
- Compile tested for arm64 with W=1 (rppx1 and rcar-isp).
- Not tested on hardware.

Changes in v3:
- 1/3: Shorten the comment to "Bounds check" (Niklas).
- 2/3: Add Reviewed-by from Niklas.
- 3/3: Increment the count before the bounds check instead of in the
  condition (Niklas). The check becomes "count > max" as the count now
  includes the pair being written. Same behaviour as v2: 2047 pairs are
  stored, -ENOMEM above that. Model and W=1 build rerun.

Changes in v2:
- 1/3: Use named defines for the header size, the pair size and the
  number of pairs that fit (Niklas).
- 2/3: New. Use the same define in risp_core_job_prepare(); a pair is
  8 bytes, not 16.
- 3/3: Drop the overflow flag. Keep counting in the writer, check the
  count in risp_io_params_buffer_prepare() and change rppx1_reg_write
  to return void (Niklas).

v1: https://lore.kernel.org/all/20261202151718.694973-1-hyeonjunhong330@gmail.com/
v2: https://lore.kernel.org/all/20261218004914.72493-1-hyeonjunhong330@gmail.com/

Hyeonjun Hong (3):
  media: rcar-isp: Account for the header in the ConfigDMA bounds check
  media: rcar-isp: Use the ConfigDMA pair size in the job prepare check
  media: rcar-isp: Fail buffer preparation if the ConfigDMA buffer is
    full

 .../media/platform/renesas/rcar-isp/core-io.c | 21 ++++++++++++-------
 .../media/platform/renesas/rcar-isp/core.c    |  8 ++-----
 .../platform/renesas/rcar-isp/risp-core.h     | 12 +++++++++--
 include/media/rppx1.h                         |  2 +-
 4 files changed, 26 insertions(+), 17 deletions(-)


base-commit: 62dfd7c0e599b6f02392b117ee77a070796ad765
-- 
2.34.1

