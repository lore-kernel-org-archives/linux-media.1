Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797431296;
	b=GfbYk8NxIPiVhxw+Fjv0r6hCYJg0GEK6CqOp+CpTcKVm7UET7wXWud9L9afCsaPgRYCv
	 PNPkNbrAybntgwQub2vya8shQ2hVa96CIJ+EO6kOMR7rGZ2jnLY5tE9AuQnekiHVp2JBY
	 eANNB1oNDE4QQYxbfyoc9oTK1MVDt2tsfMqOTxBaLm1T3H1lHRy7s3VxDaPeJOhd0AC31
	 qwhSfRIS5Z4J7+VsWHcd5aAXeFybfMUniAIjE9vGUf7KJgsFZ7YsQRWyxZrpgQtfsWJ0S
	 z6yiPQsIFC5cDIlSyNzJCtxWfYimGUtAZATg2PzXSUU0JlOD2HsQGsgq0sToqutRQdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431296;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
	b=UyMdA6B5Pz9QAY5pVhr4/42K8PwLiKhPr+mu3mRij/+5nizxCvWdeynWWuAfiVOo3j6D
	 eCQCeTYqTp2CprGo73ZOAeJdHVjEX7PATOcJl9lYLBbhRXYLSFnc/5E8dH/3rdc3OBTjp
	 450TMu29sZGmIMP1lVBR/Zii6eGtmf8zXOeZrwq7e39/oU2Q6jD7RtTg3lWk68+67NSGc
	 GeWCZW81GsAsayriv4c/bTu4/8LtBPiIoO8QkgaCBXkH7/P6rWLtwh3LOUVTTEuwK0jr/
	 a178vxdMFQMdHBtjpmNiDuU1itFItzZVVML6ckS/HMFUCwM+qectdJLAhU58X4H43dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ED94606A322
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 14:28:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5ED94606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ky0780+a
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0464dd6b6so10125395ad.1
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 06:28:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431295; x=1798036095; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=ky0780+aZiOiWQLYKiQdo4XcAZsZeXLjcULVbdaN21u6mruhANj0eoCjlC8bXtIr5O
         H8DnLjiaUvM1Rnh61dLAbxgytHsvHaYvCXMVI8xrrbPLCz4JhjyNJFgdnzdySbF5SDh9
         /BqZcs+aqjOWEAM10/GPHPiBFdAqxFp2LCkOzZgdGFLwVlyAmQlUfGJOMPQniRsXJM5e
         hZHpbr4OoJR3+K8FyACjPnFxZy5hPezboS/kTglej7FAHd3D0t6WKhty043Ccdn/zFcM
         Hg9HcfDcWeZlByp42gW9qlGsl9X9f0RbjJhvf7rjnApcsuPPWCbtdrirZhCXPWIfZX8X
         WbRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431295; x=1798036095;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RHDcOdCfTO0h8Y5dtKnu5MUteLqmWAPMWpL+RrV0des=;
        b=Wmf5/ikS7BLzm28zi4ETnqLHLGUMCe55mqbah3UGxc9CzrTDTokdRwaOrl02AjyuMw
         ht8pkKUNO8gechmm8iaxAoIwkk/mdDcgBTpsKNHhPNL9DVHAD7YUf36Us2mxdJNs6tWR
         m0lktRUU+vxcO93cd65KWscYvaHnSeg5xUic2Ze79x2cu+EUB0GF1NR8RAOnR9EvwCPS
         nUhNfMgSCdCNufQ23QCcOfiyLsVZgFpL2lKWPz/42PkIaM9NKmkTWpX6UYeAplFn+4q5
         Y0eS5i7HAjppqZ68xacy0iel+BeuHO4PgieOawLRmrVhPF69xUuwSlRlBX642Bk6L3PY
         mgQg==
X-Forwarded-Encrypted: i=1; AL+hErHWLZfHfceTUzPqMkKIk2XQCGCFR5FYf6+MAqE89lmKHuyghaNJPexOZxceGKxeRxBZQ4G9JNNkvHwhSg==@vger.kernel.org
X-Gm-Message-State: AB4q+uESe1Eetxt48mb/gDaK2+jIVIOlgg23QchCeOoQH7o4E+pwsWba
	nErXB4jOtQwY6uZMjQQXXdmqt+dEUP2eWByiFxbxQsq2yH+QnwJwbLdd
X-Gm-Gg: AZFdTZeE3OB4TtgyYhFMl/GbOcxZxeyaH5+pFWrgWlIZOLgby2csG926r/bAQuQxN4c
	15rmZ2RTUYYci6bWtJL9oBdC45ROisAMLYGCPKfREqiyDHdYcjGjpI4a4Ww2BeNkZsKKZ9N1RyO
	4JN1wGwUJ8Dj8CLzDTREfndNYu1mZgmvqwLcPVqyjKe4C0fbTrL8Muj3YlT4dBb69NnMh4CJU/H
	879jnS24aAGXXxBYYDDcHPg/OoPpKloqG9Bimvro/4pU/CvHaTOb6yG/9cG7zhZ6BnHkgFEfoRW
	IRL7w3sXcXYj8flv7iO8Jw5wOlQmiJPP2eHFG0UoUQG0szfLBo097Iz2lAbO0ZJiXudvg5MLIkm
	RyskC6JSKt0FOZapN5rcY2y1hMqQ6vd8ix8n/ezhPQhACuYH/6jfWMEUSdC+MHF022xn5x8PkSl
	iXlknLHgqaXV9cMmU1wnrqERchpDc1lNGw6JQSmJ7a9YiuJ9CefWsIEHm/oOby8+JcIZxBSiQdP
	jOIWP4erXGdH5ai7pGEOgfqtKFcFiUHNFxHMe+xxdc+AvYT6HWnvCtDlWMz1h3f29q6LGAADItV
	qgPXvh6yjgcfNkyu1+4eC+Caz+Fin0Z4rwzHHZglpfJz1QEPhunraTTPie5UWDqfGasHvJYz6W/
	px78sFQ==
X-Received: by 2002:a17:902:ef01:b0:2ef:e864:e0fd with SMTP id d9443c01a7336-2f5211daba8mr24280975ad.5.1797431294345;
        Wed, 16 Dec 2026 06:28:14 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:8842:f437:1e12:8a3c])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm50071985ad.13.2026.12.16.06.28.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:28:13 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: ramonjesusmiranda@gmail.com
Cc: abhinav.kumar@linux.dev,
	bod@kernel.org,
	dikshita.agarwal@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	hverkuil@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-media@vger.kernel.org,
	mchehab@kernel.org,
	stable@vger.kernel.org,
	vikash.garodia@oss.qualcomm.com,
	Shigeaki Asai <asai.6265@gmail.com>
Subject: Re: [PATCH 1/7] media: iris: return pre-queued buffers as QUEUED when the instance is in error
Date: Wed, 16 Dec 2026 23:27:53 +0900
Message-ID: <20261216142753.59936-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
References: <20261208184253.3579777-2-ramonjesusmiranda@gmail.com>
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

On 12/8/26 18:42, Ramon Jesus Miranda wrote:
> Give the buffer back as QUEUED when streaming has not been started.

Tested on a Radxa Dragon Q6A (QCS6490), kernel 7.4-rc6 + the Radxa Dragon
Q6A DTS series v3, BOOT.MXF.1.0.1-00549-KODIAKWP-1 version boot firmware.
Video firmware: qcom/vpu/vpu20_p1_gen2_s6.mbn (Gen2),
                QC_IMAGE_VERSION_STRING=vfw-3.4:rel0059-6b205d3781e0dbd192a3ba6fb1ef00733bac58a8
Also applied: Vishnu Reddy's "media: iris: Fix issues exposed during
decoder seek" v3.

- Without this patch:
  When interlaced H.264 (MBAFF) content was passed to iris, iris
  reported "unsupported content" and the session went into the error
  state; meanwhile, each time Kodi (via FFmpeg) attempted to re-issue
  the STREAMON command, a large number of "WARNING" messages from
  vb2_start_streaming were triggered.
- With this patch:
  - Following the same procedure, no WARNINGs related to
    vb2_start_streaming appeared.
  - Since iris remains in an error state, Kodi does not switch to
    the playback screen and instead remains waiting. However, it was
    possible to return to the menu by selecting "Back."
- Note:
  - For this test, I removed a patch from the Kodi build in LibreELEC
    that forces interlaced H.264 content to be processed via software
    (normally, such content is not passed to the iris component).
  - With this patch applied and the Kodi patch restored, there are no
    issues with the playback, seeking, or full-length playback of
    standard H.264, VP9, or 10-bit HEVC content.

I used Claude (AI) to help check my English.

Tested-by: Shigeaki Asai <asai.6265@gmail.com>

Thanks,
Shigeaki
