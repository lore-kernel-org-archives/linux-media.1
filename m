Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797816130;
	b=JWSv833sg4OmfKGv21vXDMahs6vHRjKLpPUYbtZKSi2jF8DrXJaISAWZxK49yGgCnNgr
	 KpYXgmjrNHdcOLjTA1Yow1wJ8I+nQJUtUEZ5RqV3bEVAa2/Yg6y/LNrUBnVZHHuOCeuIa
	 eu94B46lqpVrII0xkTnW7sNuGbdALgYGtDWN3aqdumkrV3zbnYctEAqGI8ZJXOGbnbJVY
	 lC+fe9ClW8WVZ4GjKFAiffm1n+VHtlH26zp/nTHd6gbiHHzEEP478Ylklvt/Unf69eCyF
	 GZCre/NLv5Q2+12vYWh4E9WwGqiLBcNneNk0QYd9r8G/JUrWSZrEv80S40Oeu8x+Bpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797816130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=QX6iO5mdL5ZO7KePESa+J+ut+ad2pNNaLdKgGeBiTXw=;
	b=WY90GgibaWJ7ub8/M8wEUTosanXyivAWDfMbi29trynYccDzzW+aSOvc2Y8d/ZwzG6NG
	 Ub3Pf7mWsMV4E7sr1MNep8kxYO0zfr+auSmu5aKG9knRMiL5mwdHKtRq4iI9szsbFhmpv
	 BBkZgQfGfxDh2rXJxHy6yVKs+XuBLFZAHbFZ/VQ+BHyeVSlmkT6IKayUCeAFVg7/8OKSB
	 z7bmZVf6swWf2ya6XEssv9FGPf16RjgP6BW+VoRJmZWPZYcWc1YjrmZd4zJLK0/20J7gK
	 zwPi/dXzcesEIXegNQ/1FrcCPGZWswZxPLXguf5NOqbTlVEi64W63YHwfberb9cT5RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wS1mGvyK;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C24D5606A31A
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 01:22:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C24D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wS1mGvyK
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94c3441515fso292515585a.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797816129; x=1798420929; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QX6iO5mdL5ZO7KePESa+J+ut+ad2pNNaLdKgGeBiTXw=;
        b=wS1mGvyK6StD7x2vyuJyL7bPa4071IK+3mFSQEpAUmlqyHZmsMYCJWq3O43bhYyoqM
         B9dYkH+jKxNWfINB9kxYJ/NBa+sjOS95CJt7hLsEQTXbO5obHdFH+KUmgJ34RFZw9MPl
         XrKKfBr7HNIF6DT7zTw8ketwfLMfWOfFwW0hyYRDGWhfsGJDPuNaDYydcjnp+Awb1Ebh
         uJpiPPg0HZUklX+kxHFbh8lIm7UYiyIpJYuWYdKOPNRip5ydTy8jDGzcToNlIddpO3Zf
         KuC/mqoLkygNIqkC4svjPDrLsnBA8IS6L+O6X60PnTKsgvZugW6NGS17UB6xjHCDutpm
         qYgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797816129; x=1798420929;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QX6iO5mdL5ZO7KePESa+J+ut+ad2pNNaLdKgGeBiTXw=;
        b=QlkCFz9bA9n/YlxxKDBFa3ECOJGe2xO4UKUny+N9d1hVSL+zWq+G0Bdfhbo8A82Hf1
         B6Wnos7KoKa9JzPtEd1dQNImNQ4Img9Ssyw5o/GvXuZXvk4R5fTa+rkQP/+xAC3BZp2D
         3BbfPOarnFF6UadYJ1ZiT0Xl9Eik10JO65+NhojYWrQQDU84JqTrzCWk6cLbLCLBV6s0
         TNNhkh6Imnqq+rgYqy+pFz1YZBHvhRfDGZysEhX8E1Mt0IxnBOwBlBIlqnPNkSHM2sBF
         xEebsvaoL9PWOMBfIWrzP3P37xdqvzg1T1oW48K+rE6rxmz2ZAJDgIGsZHh1ZMUO/XAL
         PCsQ==
X-Gm-Message-State: AB4q+uHx175ghOQaQ1/8ya23wNCcLBCaRW0tV2emgDJMMHqHVWAFJac/
	3nEJi5EMoYIE6sQsx4QxN2Zp2rzAbDC3bPlbxnpXGKnVNjp06nRug0Y6
X-Gm-Gg: AZFdTZcReHR8IZcydmyrH4Vc4YocZBie4cENoCuYcYPl8i72XLNT26IaS+Yla9Xlatp
	Ai4PuXcbfmfdaZo2OZWqP8qwyxXMUAgj+Sd3POfodK5ejNhpk42IdLOcz1swDGvInzm7rfGwQf8
	6o96bj6GSeScYMOgJ9JqYlf0bUgrmFj47uBKPTsD2AFCU6LkXsrI7E+pAwcQgZIj8V0GkHqc1pr
	P3eRi5HcN/cng1C2A1aJH+LNcP7WSLIDExrCQbScw57AotODVEGJivy2Xolap1Gdx1Y5vr7JnrC
	wAKbs2h981QWIgpBd1h4lIz4cEI9v3JjsJ6fNOO2HyZwnrzCSMR5XwV/CHvHqJc1hrXzcmGgn4u
	5ksaDxrwbu3VVo+I42vPr4R5P5T8oxQfpEySeD4AJSm3/kPu0ebT1wPMiH+9U9KXc/cNXr1dOtC
	GX8GJe+jm28VfLPZdhi8Rma8Rrv7uNBbHY4ONz2XzDBrtrDZEFF7lE33hVKWyAJgCsBhg5Jj+y9
	s+bNAt1OVdRpNxBHDMDAryhudlvG5D+5nUhAhNwt2M+3X1ew3oo0li7e3/xR3ELRBGT3N5ncac7
	q8nfYEwut/2+pj+xDfF9+r+lwVs9cZ51se9ytD1VKnsTFXNWDBWLbqAtzzB10k4sJUooi/rM3OE
	JSGX+zCQsaulyG83nNEhwFnQqPf8QcQ==
X-Received: by 2002:a05:620a:458a:b0:954:1230:ead4 with SMTP id af79cd13be357-9541230ed42mr371375485a.17.1797816128718;
        Sun, 20 Dec 2026 17:22:08 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm334571285a.33.2026.12.20.17.22.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:22:08 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Hugues Fruchet <hugues.fruchet@foss.st.com>,
	Alain Volmat <alain.volmat@foss.st.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>
Cc: linux-media@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH 0/2] media: stm32: dcmi: Fix two races
Date: Mon, 21 Dec 2026 01:21:54 +0000
Message-ID: <20261221012201.22580-1-gyf161023@gmail.com>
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

Patch 1 makes stop_streaming wait for the irq thread before returning
buffers. Patch 2 sets up the source subdev and format state under
dcmi->lock, so an open() or ioctl in between no longer sees a NULL
subdev. The patches are independent.

Found by static analysis and checked against the source. All patches
are compile-tested only.

  media: stm32: dcmi: wait for the irq thread before returning buffers
  media: stm32: dcmi: take dcmi->lock in dcmi_graph_notify_complete()
