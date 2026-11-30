Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063482;
	b=mT3uU6Mnm29zVJoFT9neX8/9utg+2n1pkvMOUwQmIS5Z4h06xKYIfq0550CW50g0nxoQ
	 Awb7h8Cc/zUa38XSoQ4F7QE8F6LhSchoLDpdfUV3JXcwhCxAWzo9p/zr1SndaHl+p58gC
	 J4n7QlQAXeQ1b7kRBBC3nGbASRU6u4qYXjOekqlyVIQWycTWykivpL7wSbEa/MrmFRWQI
	 yMLH7ldlX9niAxHbfv4lJ/Zgou1BrRe/p7cj0MiA+VbmFVXwH1K0jr69Ca8obdgRsJtkT
	 Qh3fXUt2vLtxplQLmOPw9nZlKJfuIWDOnIIad/OqtqA1IvXK3gZL2roh7ezaUrvsAww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063482;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=zwfI1/ISWNPUHNRagErzEtkwzHkNuEgciZPffPeMIog=;
	b=H56Uenk8PxNS0iy3oNMmFwQ9W2G2g9nozLIq/RlXFE77/f67vWzdrRK6PDgrB9qEakhv
	 JextAgsP93QRfOUkMcD/U5FFq5F2spdK5JUVQWOBIzpVMbERiQEdBopDq5jDAJDGMDyEb
	 CScho5mJYL1C5jNRwvfwixVpqCUf4VvSlMqpdUIDVjXVbpaSUvdLiI6TstYsT4Aipfxjw
	 hOOEQfAGxrHYh/w9fxw2V38w1ENbSD1BF6wyN+WiLpt4uNFpj46wVv67QpI6jX3PN0EPA
	 X3xi4fVHBDgdQr8coFE7TFfviJkH1nc2UCXXK+S3Tf97jgrRVBBv7i9GS8VvVB7y1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="aGKP/U5i";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8906060A5BE2;
	Mon, 30 Nov 2026 18:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8906060A5BE2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=aGKP/U5i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063480;
	bh=Buop3cOtSVLdvXZ/HtKtJWBs5INcTJMdpEfjHpRvyMM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=aGKP/U5iZ/piq1HUNiYq+cYWXOn/TDP0myPEPEs8gQiICHNbiuFAEzK7zQDGD3F9V
	 clXIPMSyuTbU0Gv5mdHRuN5LCGgtIe5hIR0rZLZ95/VFQZ0uZOFNfd8i+UozySI/5c
	 A1jDt7CVDMCT168ds61DfpRudivOoGMRXdt+rm0Cumy/7myqJ2v8dFHNwWIGM6IF0/
	 pQaYsvaxyynI7flloHr1OMGeD297prXwwsl/dgHFch09NzUMkDKjWjv/7XLCBp00e4
	 XarBCnjDnI5HsWjQhkPEuosdMsvtS75d26BmFFq7zXktZiVDsz+aSgmgO9aa/w+CX2
	 pWlw01E5QygbQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 8C80717E09D8;
	Mon, 30 Nov 2026 19:31:18 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: linux-media@vger.kernel.org,
	Thorsten Lannynd <t-lannynd@ti.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	b-brnich@ti.com,
	k-willis@ti.com,
	detheridge@ti.com,
	Nas Chung <nas.chung@chipsnmedia.com>,
	Jackson Lee <jackson.lee@chipsnmedia.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: chips-media: wave5: Add system suspend/resume support
Date: Mon, 30 Nov 2026 13:29:50 -0500
Message-ID: <179606297680.348956.18119070144020378913.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260707201655.781174-1-t-lannynd@ti.com>
References: <20260707201655.781174-1-t-lannynd@ti.com>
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


On Tue, 07 Jul 2026 15:16:55 -0500, Thorsten Lannynd wrote:
> Add SET_SYSTEM_SLEEP_PM_OPS with wave5_system_suspend() and
> wave5_system_resume() so the driver handles system suspend to RAM. When
> suspended, Wave5 should gracefully finish the job and shutdown. When
> resumed, Wave5 should resume the context and finish executing the suspended
> stream.
> 
> 
> [...]

Applied, thanks!

[1/1] media: chips-media: wave5: Add system suspend/resume support
      commit: 31058da0ea49a47bf4cb88caf30c40f999b2675e

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
