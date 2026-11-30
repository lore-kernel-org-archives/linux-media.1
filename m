Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063441;
	b=RaPAX6CKC72nduAJ0MEnWkWrH3d5lqkyb974e776SZUSrntz2mRrK6RB9C4bUuhhssNL
	 fgTFk7iRsrB1oG3DNaPLUdsN7vHw6aCQOJkZgvAsQstNqEeZ3P1tAS8KVLUwcsta1daio
	 x9Fk2vJTXiaQm4wBVzxj8pDgxFRyl3mERerYTHjoRQv6PBS+ZuX4acy+w6tSv6DA2NrRg
	 CLi5+duB681XYpROodFwJmYeRz6KG8dElciYvaQ614TdS6JOP3XwE8QX9QY4XlmpmdNtG
	 P2c9M0P+1lOqWsJT0jiCRVMJ13hyHUPQOOJaZoBA65wrxImvH6a/x72g4kLpJVdSxdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063441;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=JGPzw8c6QuKrvNxxsFKDt7ljlXQvCsTnTI4U1x6dStA=;
	b=KpfwH76k8Y9A4pZwHCeNhpbVx3u4J0ABlUZVXr56mDQ5mx1IRsxmLHeVu6NnvwcP04Hw
	 osQstzK8bjPVT6zSOWmeZt7aCBMLNSF85L14dalFjvglBpExcKDFjPjW1+Pzoa8tk+YjU
	 EDZuj1BpFPnUN8J/YE1hcEBm6k6SCZpJFWpkDX+soN6YgIRsN9irVKenaTeTOfhuFDBGJ
	 hpmme2TWgM4FHB2/UqzKLcUXt9EYQyJRua0CTlzPEsMpnCDT6z2KG6tf2s2P6aN/EpHzg
	 a3r1wxHVxmiVwVmTlvlwnCIhksoKdTngT7343PJ2c/GuV+K9OBS1BFCFMlh4BSmqRuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oO3Xxg8V;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41835606A69D
	for <linux-media@vger.kernel.org>; Mon, 30 Nov 2026 18:30:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41835606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=oO3Xxg8V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063439;
	bh=G41rTdtJmLgpFtVSFlPO2Jo4+8PfNP3qKrfGg80TT10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=oO3Xxg8VP3qph6diSZlpXNCqPnrHOoov27lBCd5qnLnerdYOuy8P8aqcwTofsVIaT
	 rBhLrEzcbF9GLmFunMd09NDvbh7n/BFn+97vgT1RZQrNv0kWAbaIg2KCAznGPzA47S
	 ehz8jj4UnT/O06F0ad1IXb+0z3sgL7I1ihNEHp3SlghcTkxTLjeG2oYhr5khw9fv7o
	 F55j/P842QAtekhOVuyEZe9HNRBYOHaNxc8PRt1dzAWiGpOgwDHUlDdTdZNSxm2cxE
	 Y2R5G1q36VKOm9N51PN+V7Qap8ff2Gd2qPL+ogpq1GxMSjhGFH8IUUsrleBZ+fhllS
	 ORWncETqL8TwQ==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7B6C417E0048;
	Mon, 30 Nov 2026 19:30:38 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Philipp Zabel <p.zabel@pengutronix.de>,
	Sang-Hoon Choi <csh0052@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	Changyul Lee <lcy8047@gmail.com>
Subject: Re: [PATCH] media: coda: store context ID before error cleanup
Date: Mon, 30 Nov 2026 13:29:33 -0500
Message-ID: <179606297695.348956.16277925585702601573.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179075213853.3.17591166088476877916.idr-bug-26@gmail.com>
References: <179075213853.3.17591166088476877916.idr-bug-26@gmail.com>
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


On Wed, 30 Sep 2026 16:08:58 +0900, Sang-Hoon Choi wrote:
> coda_open() allocates an ID before formatting the debugfs directory
> name, but stores it in ctx->idx only after kasprintf() succeeds. If
> kasprintf() fails, the error path calls ida_free() with ctx->idx, which
> is still zero because the context was zero-initialized.
> 
> When the allocated ID is nonzero, this releases ID 0 instead and leaves
> the allocated ID reserved.
> 
> [...]

Applied, thanks!

[1/1] media: coda: store context ID before error cleanup
      commit: 32bf28078dc3ca5040eac014d1a1ddfa24ebfadf

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
