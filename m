Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413516;
	b=JnQOcoKuaxCTttnHE98KXbtFqYE10PFp+WAyHKPjxyRHDlk8GY+/czg9NJiMZCLhOJ7U
	 LVFx/9cSHrnSdMq+8xCeXZolbx8FsoTdhNLl3wL++HejJv1kGK2/Y4c95GmpoZtA0BD4F
	 Kk2dCLnU0067XdzKzHgy5+IX+G/6etgE7KjIdos+fk1aNOV6jbQFvuXDlnTB8QsTxYv9+
	 LX60RVXF7yFS57Ji37XYYs7IEqBOA/mT3q0BtgX0ag054kIv/DIeNpqpMu+8yp7zHn92s
	 261JzwpkP5ba0eV0an/TzlljmXY9Qrado5bGxFuzFes/sY6oHQZKdXAiw9zFdU7otWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
	b=KEMO7CYu/dvxt6vAmn69/Q5IpJ4S67XwSarlzSkvowmLslfGS6n6rkL9WO8DOkunr4DP
	 ap+HFKTRkbg/Q5UtcfoHdmS5ON/HYFk0/BJ1GzKQrhMSPp5+tq8vajqj+j/3UwsRKV0BP
	 qjUhMzduObqDONe7eY1y3DAfCtvYF4ihMZAjJBUxBxPpx8a2HqDiGE3xRDBs85CCWGLTk
	 wKdEjjk00hNnNUBSf5xL0cw1tusXr6N3B3DJYWoxHTq4peAxh8WA30jRvygrpmXyOJYfB
	 XZvB3Xb4TxHmVQRpgAnrFnErsigeBmgs7JFFkcbM/DBAn9dd6a7eStYrdEWQLV4PI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s92Ce8Tl;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48429606A32F
	for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 09:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48429606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s92Ce8Tl
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5272b99fabso251114166b.2
        for <linux-media@vger.kernel.org>; Wed, 16 Dec 2026 01:31:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797413515; x=1798018315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
        b=s92Ce8Tl79Z817Zn/pCR3zbk0vO2n1rOAU6N1weey5RAtd0rk7wZ4LkfP4lWmIJ6Ft
         J/lLlQ5ERiAemNjswtmnz5xHxjZERrcp3eZamf99SKUqiYG7BbI5GuG9+sA1XEkWhdAN
         tOlMIcVm6+FcyPpMaYF09mFWGnKQ+CLKVM+ZciWW+2e3ra7aN9UwWpzqkyjB8BucK1Lk
         PP+Fwi9SRi6hGSHPfEYRqHDkD6PsIMb7oP1v/bM6CpliBkesTzrYwLvCzl7xS4v93Mjw
         0WELpRJrkVs5bufu+0Fs/fhqMz9bu5A1YP7YISFOW9noZ/d1WNypHRdvU2m1mtMUJtx9
         8BdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413515; x=1798018315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vHImcLyYXuzGT7B6XS8HKLQ+64q7rx+5JUdPKhhBxpE=;
        b=VT69X1CZfPtybmPSxZa+upwMd3Uxvvf+vKn2QitjBOH7E2+g5P3qTTlzlDU4T71RXO
         vgKmY/W5fUSQ5Zo4wQT6kOK8o8I/hwSxmhLkKTPAwIzWdh8n2CfgjozWE7kly34EgZhb
         vrZLIZDLx7hJcBVTlXkzr/Tu40uNFvanc8at7WDPwLe2JJNuKP4iORAcjimjfINGH9SB
         i126kVX/5pvzz/dpMjxf4WfPoR3SfUOIvznAF0lRziQ/xAfn67N6vF43l5ojAMV4CDHL
         +jZGXpWjq9n6HxFptEVASsuNQGmEdRKU8hCu5CP1qlHHu/ic8RPPkWfSm1SGtPOP9uCO
         dNag==
X-Gm-Message-State: AB4q+uF4j1JQwPZ0jYMCy1EIh+oDJD1UZ+I+Tyu47/s4tN0lpE5jNGSc
	gQagfD7+N/7Wsxuxtumx3v3pE95wi5s+Ltm/3q9U9U7oeFVCNKOECUpL
X-Gm-Gg: AZFdTZe6lfja1Zq79gFOOjobWzOwXC2+rp551nW/HvXl6ClCGBxc6uf2J4EO/u97ttJ
	7ZlPigXAfNfTMPu3weKVXQRQeCqKkFiD7XzKW0j8EMUtm1tx1uLP5DuNr5qHEOGPmp8oF00VTle
	61IWWK4KDtHxER5fl1JITTUqfH1fSprnsiXZtWsqCV38IJjDW2sfJszPZWr+P/S4FQ0FKvhHqsw
	IuMR8D+qkhirDFEs86wgV2d9rJaeEVszg1Oem3NY21zkpZXPqSt3CvePNxFxtNAs3Pqaw3M/GFY
	4o8wrIHscoqLch2ourYHZVO15Z5X84uv+dPW5WP5ug+pPbciS9ttP6RYT/iFhpNjU80HezhR0RS
	M2n7zKofmdV2wdp2+IgjOrM5btVKpDr29ZwEBXURafW2asOS8XnGfGiZKYmS7TpUDLMhBG9Dja+
	F5l918jkCtFnzXl++SLAOSLw0s4uBJ0xUKsi3CSjU09p6B+vcem1aHvVXoxJUb9goVXIR8zDlEe
	X0s/URXfq+oNtjAqRDBfnHLa6XHwDnzhQZojyIY7BRz6hKktTkQLKDZZzNYsSoHyGhNl1CvEtx2
	tQKpwtOdK8VriSj5iCBQgumqzFW4olfBKHUQt1mjunBInH5kV11MouJQ3j/TLFRLKVeLSv50mXi
	DaU2DcD1uluEqBe8RW6KvbfKVhFKP2+4=
X-Received: by 2002:a17:907:9281:b0:c55:f4e3:8485 with SMTP id a640c23a62f3a-c566e4400f8mr169263966b.24.1797413514299;
        Wed, 16 Dec 2026 01:31:54 -0800 (PST)
Received: from xeon ([188.163.112.69])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm63761366b.12.2026.12.16.01.31.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 01:31:53 -0800 (PST)
From: Svyatoslav Ryhel <clamor95@gmail.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Thierry Reding <thierry.reding@kernel.org>,
	Jonathan Hunter <jonathanh@nvidia.com>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Svyatoslav Ryhel <clamor95@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Hao-Qun Huang <alvinhuang0603@gmail.com>,
	Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	linux-staging@lists.linux.dev,
	linux-tegra@vger.kernel.org
Subject: [PATCH v2 1/3] staging: media: tegra-video: vi: Run channel_queue_setup() when *nplanes is non-zero
Date: Wed, 16 Dec 2026 11:31:31 +0200
Message-ID: <20261216093133.148097-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216093133.148097-1-clamor95@gmail.com>
References: <20261216093133.148097-1-clamor95@gmail.com>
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

In tegra_channel_queue_setup(), when *nplanes is non-zero (such as during
VIDIOC_CREATE_BUFS), the function validates sizes[0] against
chan->format.sizeimage and returns early before invoking
chan->vi->ops->channel_queue_setup(chan).

Skipping channel_queue_setup() leaves SoC-specific queue state such as
start_offset and chroma plane offsets uninitialized or stale for newly
added buffers.

Call chan->vi->ops->channel_queue_setup(chan) on the *nplanes != 0 path
once buffer size validation succeeds.

Fixes: b4e2572267a1 ("staging: media: tegra-video: add hooks for planar YUV and H/V flip")
Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index fa6114f4b9c8b..7bf17ed5a91a1 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -112,8 +112,16 @@ static int tegra_channel_queue_setup(struct vb2_queue *vq,
 {
 	struct tegra_vi_channel *chan = vb2_get_drv_priv(vq);
 
-	if (*nplanes)
-		return sizes[0] < chan->format.sizeimage ? -EINVAL : 0;
+	if (*nplanes) {
+		if (sizes[0] < chan->format.sizeimage)
+			return -EINVAL;
+
+		if (chan->vi->ops->channel_queue_setup &&
+		    !vb2_is_streaming(vq))
+			chan->vi->ops->channel_queue_setup(chan);
+
+		return 0;
+	}
 
 	*nplanes = 1;
 	sizes[0] = chan->format.sizeimage;
-- 
2.53.0

