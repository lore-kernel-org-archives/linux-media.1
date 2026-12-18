Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569716;
	b=bXuGFCAMIdQ0jvT/68SzG13JGSSvvEU8NOu6utVvpZ+y19bPD5zPRofUjFEkLs9J8S4/
	 s7jMSU7LYxSn+BHakp3VSCVWe6sStXk+VQYXiiY68PR/cgCCP3k4mhrUvpU+JhhpYlooB
	 W4DcGTxY968I9pYfbeKX+8lQy2U/SXjcnEtNGdhY4dgxAr5fIXmcbyPBm6OrxS5wYK4Rd
	 SGKQ87C1i1RqpiB5sLVHBJ97czSKKf3kVHC161ZIzcfbQC7JVPubD/Q3AyBnDImI47PND
	 LlewpZ2E944U15WWjqpMBfb28L+5qtnqSSrve5RR6tK9oO6wWT+NayiRvHv366iVSvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
	b=IT98i5dujTbWNHEEXJFwLPusLflDTEXMzpLoKrRbeh3tN6hs0y1tiuXgc+35bALCUHkA
	 pSOqcNn7HbmT8dniB3pCRL/OiONulIW8K0hqBVEv+SnTTOWJlKX13TmFBu86WIAZD5y2K
	 ihKTAGj9XjPP+RZ2ylDqZyrEgjX0pn+7LO0vqmD+sdRzGflpYOoFPKtLHWbiS3C+6kyM2
	 4f+AJ60VHX8OmZCDOMhRx6jzBdaPZEW/ssvyXnh1OeLed41VGg3DqfzhRqfz2vjehhszb
	 SOW9bmHvUAolJfzfgDN0YejEwOkMc8w8j9+nGveRA0mT2WpvBj+RynjPmUn+uu+ruug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9QxsiX;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31CCA606A31D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31CCA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9QxsiX
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387486ad5abso2639652eec.0
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 20:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797569715; x=1798174515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
        b=HQ9QxsiXQroTQDE8ADE7FpF6NJFQEbUY/FWe4A/0+3WGViqHmv+ob/r+hLirk/YT16
         XjL/HDKO4jmWWDEsUUY4EMQIDxicXfzk8uQjmvDHD0T00GgpSQX19cGwuNmRwR+MdQTe
         Azgb4kDhy9w7ImJuvvXbJfD13/tNGNyDGiGxKxIDRy8I2SUk76phtl3xaH+cUQueoyR8
         LkMzp0r3Eh1cPG6aky80FGMIKnQFR65lNJ7qgzqL1S8dp7by3AgyGW39wdMvJYh0+70M
         GBZn8ldEVsyIJ6tbhpXBfJjcnPQemaLS0YG1AFp2RhcoK+g4lEhxd9B+cHVpwyWHZ8rL
         5y6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569715; x=1798174515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
        b=HLyrdjcWw5niNyglhRrGFMX0hL18rZkfxq6+8sS7KXbVgdt9B8rVlQqSsXxiFYfYAM
         OQl3hqjs5qJp0y0bNWY/ybqxcKoL6kw5WBjTQioD3w//l+//wE4Gi/C8RlhTN4M9ftaL
         IhfLvvsgYRfbXpCp9WQwHmfRqvpQPd9wjmOp0zzYXWfMj8GBMQat7pan5BcU1McQMALA
         8/YQRsk69x1Vbdz7K+J23S36IsTKV9IwfMV87fxBX7ejngS3C/GVM5JIhiW1iaoriR/C
         LtjuyOi4hYCdPuzSuZ6MsGOhhoiL8lhn8ZxAEBOoTORe/r3BNX/rfXc8Lt+eITWiWZly
         pZxg==
X-Forwarded-Encrypted: i=1; AL+hErHK87lGdyngaZyhb27UvOSa0vwMQpiuwrbgDKA9sxVWRnMVV6jh6PPrpI2m1UI839J/eIClt7Gx9ymtcg==@vger.kernel.org
X-Gm-Message-State: AB4q+uE1toYDGlPMGuxcj8POXYry/ZzhS+lvVWZ+bHFWVQQkvQJnusJz
	grLsrt1+ZGmmsL6M1ZKQUsGlhC8SZ3IdTfDIBH8oXB56RsaEKMK6dFI2
X-Gm-Gg: AZFdTZePQRxvjI0OsFXfpARflbYLC2fedLO61uc9mhrJ8G6N8VPME7E4Irwxwq0NBZj
	68K5myHemkauaGmlxJcX8bZKr2teE2+FO027dh3deYgAkSjNz2ABh8hg17N4Wq6pvBuJG0ZaWdO
	QsSiwlehCRM3y2pIiqr8c50nsodJqC5e3Q0wRwr+ggElr9Ea7orVdxBYkWheFchuoyWtZyyGQny
	1r4yGfzr6S1KRHxB1tFqYBazAxzg2UpreP3KWI0u1TNJM+2RviTAeQUPX9eL4Ck6cHhXk1d641N
	0JnUI2duGsk8fKQGuwIWF2simOWuJvN/ZwKxqlmGtsGXoLvYC7KGlRw5QNMweGjoNoBcvkZvOeF
	m/wcZA2dHJRuzFHns48bJUCGwF5JT1vSGcpOBFlrymRu+c3hdILz9QdmgBB/+QYDaSkzWmas4rs
	/KYlSxunOCUrZv6NGU323wCyl3mRcdaZjLfc8dpXMsGxJRp0MGlQr7xY6pTxBvVdVUMyMh1BQyZ
	ZVpT2noAGxYUAWJZbQ2pANgi3fFS4mLVuNx8sc3WM+VTFmRdZpgRF6IApvXYFVgz3bJ0lDcGMSi
	wc3Ffqrgcm868YA96D2koRxH8pLYW7R+XzKeFI8RBOHRj726D6sV8LGvjqbKk695epGrd3zbW31
	kQ+OiPwRsEbQoMNUgR7ScFz62gqpuKrjTUwc9
X-Received: by 2002:a05:7300:320f:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a84dba22bmr1181950eec.28.1797569715286;
        Thu, 17 Dec 2026 20:55:15 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm24198036eec.28.2026.12.17.20.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:55:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Fri, 18 Dec 2026 13:55:03 +0900
Message-Id: <20261218045503.319447-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
References: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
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

Hi Dan,

Earlier in this thread I told Niklas I would rework this patch as a
series on top of your "Introduce v4l2-isp reset buffers" series [1]:
move the copy of the parameters buffer into the v4l2-isp helpers and
convert the four drivers that use them (rkisp1, mali-c55, c3-isp and
rppx1), then drop this patch.

Before I start I would like to check the base with you.

v1 no longer applies to media-committers next (fe39b5f05004). Patches
1/7 and 2/7 apply, 3/7 fails in rppx1.h, rkisp1-common.h and
rkisp1-params.c.

In the discussion on your cover letter you mentioned two possible
changes: moving the "reapply on resume" flag into
struct v4l2_isp_params_block_type_info, and adding the block handlers
there so that the v4l2-isp core walks the blocks and calls them.

If the core ends up walking the blocks, I think the copy belongs in
that walker: copy the buffer once, validate the copy, and call the
handlers on the copy. The drivers would then not need to do anything
for it.

So my questions are:

- Are you planning a v2, and is it going in that direction?
- If so, should I wait for it and base my series on it?
- If not, is it fine if I rebase v1 myself and build on top of it?

[1] https://lore.kernel.org/r/20261104-v4l2-isp-resume-v1-0-06aeb8cf2940@ideasonboard.com

Thanks,
Hyeonjun
