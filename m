Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990782;
	b=q1lLx0Ptm2f2HZv6HWaY475AbI9yiyd4Nk6Bz4AHTGjCT38OfclyGUeNW5xBuuF6skk5
	 m42JNVfqC+GeQzBiN6J74/Q+iUIDocSiToJ7/P86OXadx0CW/ZHHzknPrNe2+M9mTMB92
	 91PWP6rEkZpRkQd6ZD/eUjbBgwFDE4eAf/ZliyzFq57C33UugbZllhkSjHyGPv4ReBKBC
	 iBIjln+qnD4LtPB59qd8L32Gd1G/9rp0oGOhtND1qarb52avvoWWoKjWaMDzEYfN8NY1h
	 fUgKqREogiAsDZBURCCNGNf4sJzmlEOsJmtUtO4FPlujTIW1mKFxgDNU4phUCc0Yzgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990782;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
	b=qjmhphYA55xUKZsosyw7G8EVAhLDMYzlWjKgNLZsgWfMyZd/+1dwG1F4zzlrsXnUmspK
	 j/oFRc1NKRk6KZ6ntqP+wpY1n9SIbgU63twmR8w54jnS4w7q96P39klnZblmFSQ4orTIa
	 tYK7kzCaX/W7TibAvxTpVUV+eoOYxZhJtF3oaDE0vNzooCPsT8T4892iv+d34JNLJ8zbG
	 vnBxDERRC5v9lOiYlro1/Ax2y/vVX7IZ8MblmIjU/UlqMAmfIm7efJGkX3RXe/JDhbhvH
	 PwFFFMU95OJnwCnH1oKqoKvMEcKZlovS3IBE5H1PTgJ+gkuQ0rJ6fjYqjRD264ltypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw6xjp74;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C68A606A31D
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 12:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C68A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bw6xjp74
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso950460a12.3
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 04:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990780; x=1797595580; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
        b=Bw6xjp744bQkyTMJwmAC3gxbLtcAeT1jPFrWgElvLx5NBdVfDvzVc7wvv80ddmyZ5H
         +sW/WbOAUaO+mwgyO7zdUwOg3ZAoQkOAKJGbhfmuixf8WrwgZJQe1JczJ+W3HlCVIdqO
         OFMRvRng345HKA0+JUpeD5LI84Uu3294QJknpdWeJ2f0MjlpMuJYEEDEY2kniZEw8G0z
         pxJ0C+D2SBx4rkw/KHIvpSr+Tkm57R+ux6ThPHbAjG86mKC2kk7nx5lvoGp4fEr1ZASL
         MLtoKwafpASNVBVPKdIDB2So4mbcCY6EHo8Ip6d1XUmEU85vpvBXeiC+dG7A1xtuc1+u
         mvIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990780; x=1797595580;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bw6HP1OgsTGvHJj91OyxS/6bWtO4DNkCLVqmhsh0izI=;
        b=Ml7BPSH3jZ6O7aQ7+BsW3Cx1VU5KvhM2IJbd/zo+VbYq7x0eYOKOTuob7+x7LZWlFp
         M43HsvdUOhNt9uFGRvCQkV5k+if51YemIP20JrY5WxPvlauIA3rzEndGB3sNX3Z/yA+k
         GirkythvMXUMPfrRr6eQ2fihQMOXv5LXW5t/G1dzb6t72rQdvjpCL2dsBlcw3q0H6kpJ
         uexckyHmwZKLG3Y+dX5ushF1dyV7dvIl6Uj34F678o4SfWtS3LD++NdnRjbE304vVTm8
         kfdsTTJR691g2uw8EUefJoM/ItAZIPACa4pwbaPoDz5tNvcc7n5qEEJXwhSnG8psxSEZ
         U2Xg==
X-Gm-Message-State: AB4q+uHJlwYLxcn3csfQvjrDru1FacAQxbcpkYxHK7IYP7efbxXpNe1q
	zfMR0U1mpRf9yZa/5n99x51eAKPuDnuj9Xp/2aVKkfe6D8WBqsDO2Is2
X-Gm-Gg: AZFdTZdYPjOZRblF5vbDTKY8sjPSOIPaI3oM8emMyXEBG8KMbgKGstNiWeTxW/Jcw5E
	WMyXSj8956ehClDsudgvJl070D9kteJuVGORFyg0dOgYcI0FeahTngx23QEylMjoLebtTDdfS6J
	zNBoA5vNY+vHiGgGUQzXvidPXTJ/m/r1CYzJfGRKrE0b8kUhje8MRhDLOs0dnPgCAUOsogaunOF
	ieauF0aQbXpn4Pp3Sv14r3aeqnEVRrd0c/73fjTVh8PabAgdChcoFfN2mDxWXiUl5idOWMNy8XE
	3RHoLxKIxWyQ+ZchIOSV4R/TA83LmCKzsTjklAFo6yg6Yw5S3GZZkx4wpUdHe7KiEAq72UGsk8j
	kuAXWbiRD99KBWTzE9KXSq/vCkg3kZy6JIO6jjn+N4OUjYIITiOodzvz9ab/Dxfuu6QJ2waDmXI
	hJGFCsfX1v3vUeMix1Wdj/JAODeivvTJVfiwoG2hVTiF3D/RwgMt8yxL5SMfxdNLbMGys8IkcBz
	Sl6kxfgQ9O6XerjK4bYsoabckJHNFACN8QuH+B1P/v62WflhSoMw6x1ATT+vAEmPfTsyGf8IY4S
	avcm6jdyiVtji9W8xghAoJ9rt2cOYT6mDRvUPi0EDvF85h3wOp/oYsrcq8aySkk8cI9vygnUgha
	oqbyIc0TqLg==
X-Received: by 2002:a05:6402:849:b0:6bb:6df:1fc1 with SMTP id 4fb4d7f45d1cf-6c16d74d41fmr1418016a12.24.1796990779799;
        Fri, 11 Dec 2026 04:06:19 -0800 (PST)
Received: from xeon ([188.163.112.48])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c16046a9d3sm634140a12.15.2026.12.11.04.06.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:06:19 -0800 (PST)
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
Subject: [PATCH v1 1/2] staging: media: tegra-video: vi: Run channel_queue_setup() when *nplanes is non-zero
Date: Fri, 11 Dec 2026 14:05:47 +0200
Message-ID: <20261211120548.152463-2-clamor95@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211120548.152463-1-clamor95@gmail.com>
References: <20261211120548.152463-1-clamor95@gmail.com>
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

Signed-off-by: Svyatoslav Ryhel <clamor95@gmail.com>
---
 drivers/staging/media/tegra-video/vi.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/staging/media/tegra-video/vi.c b/drivers/staging/media/tegra-video/vi.c
index fa6114f4b9c8b..12b61ef5b071c 100644
--- a/drivers/staging/media/tegra-video/vi.c
+++ b/drivers/staging/media/tegra-video/vi.c
@@ -112,8 +112,15 @@ static int tegra_channel_queue_setup(struct vb2_queue *vq,
 {
 	struct tegra_vi_channel *chan = vb2_get_drv_priv(vq);
 
-	if (*nplanes)
-		return sizes[0] < chan->format.sizeimage ? -EINVAL : 0;
+	if (*nplanes) {
+		if (sizes[0] < chan->format.sizeimage)
+			return -EINVAL;
+
+		if (chan->vi->ops->channel_queue_setup)
+			chan->vi->ops->channel_queue_setup(chan);
+
+		return 0;
+	}
 
 	*nplanes = 1;
 	sizes[0] = chan->format.sizeimage;
-- 
2.53.0

