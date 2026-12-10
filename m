Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921561;
	b=As6JIbY0OeiqPp4VM8P6/aGkSSHYFLiVxZIVAtV3w8iQ0AnBCTpxytHT8qfnYywzij43
	 DhY1NNzTkX5MQj6AxA0KRXLYriVUSGjkOdXMuvFF4cTprsdCRl0CpRk76u8QfLSR+xT2v
	 FAAVXIbWYxbg3vUPVAPKlUUICZvei5qUqhiJEU8J8YNCDcpMcCAuhjlMWcM8deKIyyJjn
	 pCe2rOyK1w+btqrnOn0l0GbasMov/jhnuf3UjSdRW8xLxSKIwi7JycL1ITSfhMC9DW/lC
	 Y5hNsXKDYQ3Sp8UhR0jL0kSz/Dy1NyrVan+wP9Mw2Qc3aL9CMpb/3pQyLGrOogS3PdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921561;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
	b=Ng4eR/XfG9QPbKZX4QoGKNaNNyijtz7RDGeVb4J4jIrug2PJTScDowJd1NR2Uq3V+KrL
	 j/UmWTmLzj5sAxCY+YvVmBgovuLmvOAZsHkPRDBOfmO+xHROxmfym85jg37RQsZ0Aswcp
	 cahzPTQJZlFMuQIE2aF/MyMSR2HOjqrEVAvEyqTDW5ALCCddi56B2uYFba2M725Gxk/re
	 AMUP5LrcsUUDTbAItR7E6nOHD99V8riJMrriGivIYD8KcWTWmvpnmXadlYlKT2V4awgrD
	 hZ44QStKNyjFhA6FXlQNhM9ASYTZMYGlyu5PAVN3weFqz3u3XJ6pmeEiTEquklvF4BA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X9oX9TPy;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8768A606A335
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 16:52:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8768A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X9oX9TPy
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1a2af4c8d00so174858c88.0
        for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 08:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921561; x=1797526361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
        b=X9oX9TPyKRSZOC6F6zjhnScDM/HIY6U863+c/8d1Ji0SJJLCBNhe1I61iT34D0iT1v
         HAR8a8cxHOf3pEkJ6pf5l8Hcdxc17rL13OBLhW/Ofii5ExDn6iHDpuZOGOpZQYoVYpnO
         Anns0/Nm31FKz0aMQFv5Nr4D5PRaP/T7iE9qBGhkz/R8MyRKxV42c6X/uh7wFURwErbE
         /t2XpAIJajwfTVU6Z4/HNKSJVkEPUeNrFI6Y3w8J4fmA7YqCR4MbwUMdEHs3lXTJUXuc
         UAlUQJHsdZ1HtZILHQq7Ya8OWM8F6w9I0spuoUEmR0s2r0Drimh0U8URsHAH7jqBz3M9
         aYDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921561; x=1797526361;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
        b=uoe2WItTRwT2QL7EBUHl44ReH5C6VtNv+KroU/ScOT1oDlhG6mkp2yyr1Eyy/n0Ix3
         IlORklIaeJ2CknixlG+gR6diAfyTVZHLaXBFefAwkFNtidpy2nhtzKjWkkcqCU0G2mhO
         ugzpM20IjOEAqrQp1rTow0o1+zTiIuHb4ntBWWB53coUIOBqw5ySH5h6H17IP2s2PyJL
         2+r+GNWJYC8Q4ytfraPTKknjt3dr6tG9S/+pRhp2iipG1jsz4z3RPoXLW8r2mswTrT6A
         kdXXZmN9QgV5F3IfgSfn5ahGk+yaVYUlnnGk1cWdIafXt2BH1puhmg3G7M1/rl46vkrD
         n5xw==
X-Forwarded-Encrypted: i=1; AL+hErFoOpI5PFZRJ2/V3zOfwNsR3wsmPXBm9igvl39Z2yWd+XPAF0DZET1Fzja8USGoq+ICWvRzvjlCVoc1ZQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z/eU3xwk2lW0KS9G5nmAU+ncddnf+qVQU/0u9NhWD9ZIbtXJ2n3
	qQtGCBxwS6W5qR65ClqakeFK7xwfeOrTNb4GdxI+VYwtaodRCVQEvJ95phq9XDAOeQbdLRZDfLv
	/TxXn
X-Gm-Gg: AZFdTZcQMadnw6847vIOvtBMF7IxkkeGtL+BNfkB3grYhIBK1OBamBRFJErfwnztRNo
	t6GbQi/vP9irasR8e0fsiTHAYQB72zCAZsqxRDU35HURCo9RxIas1RToy1zEbVUbLMTe1FrA+vf
	ZZ3KgZBZE5Vsx2r4jWae7F0tJdGQUnskudQDOinahxnCfAd2Let5bLYMWbuXOBeVMCz260+OfbN
	WU3RwCJHaI+I/ARRnetPbwH3k3SEfDX14ZOipW3h01c6PLOmAJwBS1udmbMIKH0hRVEYNZujPfN
	NBQEuChvQn6Png0+rwo8QeIsmExWzp8e5Xh7O7WWSaGU/eT2NQluvFmp2OEc8MQIuHTvnWAQkc5
	MtHSFil+JE+ePvRe4+c8WXk8hAcL5QOFW1r36BXuZCgbIlfJRaIbAJe988Y16GDXxiewvrBfeO3
	pPg8gqa+8e4fG8fu+m/pLsh0p3esCjmUZ4bVrTLmnQqLczczb7rXO9osWBq0vxFzhdVjg4ihqIn
	M2p7MZITDN9fTxVnofITtKyVzrg2ufVvx6SjqsW1g/mXxcNIZfCKLA7/vWuhPT2bgjFW24e+/sS
	JhJh1IVHeHKKV6GCPsPRKnUj+X8F/W34q01Tp8XFQBMlh84JWA6m
X-Received: by 2002:a05:7022:ec86:b0:1b4:e533:ff50 with SMTP id a92af1059eb24-1b614e02728mr187719c88.40.1796921560337;
        Thu, 10 Dec 2026 08:52:40 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:52:39 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org,
	akpm@linux-foundation.org,
	kuba@kernel.org,
	sumits@kernel.org,
	linux-media@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/2] Update Sumit Semwal's email address
Date: Thu, 10 Dec 2026 22:22:25 +0530
Message-ID: <20261210165228.111290-1-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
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

I am moving into a new role outside Linaro, so my Linaro email ID
will stop working soon.

Update .mailmap and MAINTAINERS to point to my @kernel.org address.
While at it, remove myself from the couple of areas that are not of
my interest anymore.

I think we can take these via the drm-misc tree.

Sumit Semwal (2):
  mailmap: Update Sumit Semwal's email address
  MAINTAINERS: Update Sumit Semwal's email address and cleanup

 .mailmap    | 3 ++-
 MAINTAINERS | 8 +++-----
 2 files changed, 5 insertions(+), 6 deletions(-)

-- 
2.53.0

