Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063484;
	b=meqF+CW80QVfxuHFViq6an1Y0uPZ1CCe+Awq9SJj+76rzuNfZWOO6fB+A/cE/L4P7cp5
	 D4uFSgZDFIpRGQfhZ4+O9vZo4AuA4GjIJt2xgiqwMHyZEL6ATLu73Yeq6ZAhRci3fcgnj
	 Rfkeu89Qt4R9JZuOS/25cOdQNQ8siQhgUx9f8xiGCCTG166/qwHySjnxX52C9I16SqiEK
	 +HHxwxStM4fPkreJc8AGNMJtFxU1nEIROEiM+KJUlfGuyitkEzGnmzpXzfLEhejKgJs43
	 XVHfOlKKHiaXamFs4RleIQpqa/67dMVmLA6SmL/Ok4/9FsvVUiqTYeJ7aG44revwHhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063484;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=6amu1oGj4ZEyd2uSTin8lR63pV6gnkFW0vpYQT7/SFU=;
	b=c5MLn+7gNMogoD9VucceIjeJr2UBZvchehr9i9h6M7k6EDn9+X3Buy1R2Rrl+UR1a4Sj
	 gJNeKItpnyx1MQcFcQY52bnrDL1rkysDwXM//SMDIAu7VHoWzYKq4+EJzi1LJQwUgOpgy
	 9rreh/kH26n3cQ9ShJL1ix1NpnUi8BJ9XEQ+2Ri9WVAlPMuR0AGgzJIg+9mvrJnuS/LME
	 tVFrrN0NuKd3svMFkFtBUhhpX2YRqmhfQF+V7ZODg0s7nx15jvAFzfpdIOLZJSNyqATdk
	 mSXPt2sjlR+HVMsQBsuPornE/umWuANOmcMLrCYVHv1X7keP7NylyHa886Af2g5egAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Npock1GZ;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD4860A6F4E;
	Mon, 30 Nov 2026 18:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBD4860A6F4E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=Npock1GZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063482;
	bh=MbnYj4aeeFIvNDqVv4mbKwyLFdIR1NbL+uvfp352hys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Npock1GZ1SodZOB5Ys2PjTIo7UzCcWOOzsgKBe8wAmGfwEik+HInuVMdiJs3/kXWe
	 lq9ody+YA14Ov8Ut0aBxcTNrox7pqQHk2fsBlIBTxA0QBXWHl8lhrQ9gu652yAwVNr
	 qRqZGIkXXW6+ukIivkWGbLvUMHqcUyY3gbmFWMem893hoN9L5oq9hhQbsngKIEyjyo
	 iGmm3pYbum24OeZY4piGX9ANym2xtyZflDN2dVCHaT4LK3hk/kzZcGPKImQmrJoqR6
	 BpLTbes4w/4AXENzBW53bRU6JBA0i+1Y5LoYmbLkSEjKbIka6iHGM4IVYkZMHgVIRz
	 ggQGqPghqwFOA==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 808CE17E0A80;
	Mon, 30 Nov 2026 19:31:20 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Valerii Bokov <vlry.bkv@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] media: rkvdec: vdpu383: configure the reference read cache
Date: Mon, 30 Nov 2026 13:29:51 -0500
Message-ID: <179606297700.348956.288451311704197508.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261030-rkvdec-vdpu383-cache-v3-1-ae188ccda977@gmail.com>
References: <20261030-rkvdec-vdpu383-cache-v3-1-ae188ccda977@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Fri, 30 Oct 2026 10:40:43 +0100, Valerii Bokov wrote:
> The VDPU383 has a reference read cache with its own register region,
> "cache" in the device tree, which the driver does not map. Its
> configuration and read limit are therefore left at their power-on
> values, and those differ between power-ups. On RK3576 this makes H.264
> decoding of a 2688x1520 stream take either 22.5 ms or 65.4 ms per
> frame, depending on the power-up, while the values the vendor driver
> programs bring it to 3.6 ms per frame.
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: vdpu383: configure the reference read cache
      commit: 08e46c097f21ce1da0f2ac42c3ebd25379c98229

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
