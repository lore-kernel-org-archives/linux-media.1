Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063467;
	b=pQSUKhrd0S+J22U4ZZ+2LTN1z0nwnqeTiaeG8L0fjqgWBkHpQyiP85Zdq5yhoS7L9ZKJ
	 P1za3y+Pa+Oeac9oaYW9/dJnQB7yJ2J2scSofyCww3WVfNW7PPCKt33kHKjgkFL/ytcin
	 5y5YDE6IKL/QX3rHIv0u332Va5GpmWYz1NJ3x1otZL+lAO2+ua6FV6QXhVDVsUxuqp8PZ
	 QNjhNXwGPWbnBDS0QnZlMCupAf4+oDI3qAzP7FPB1cJrLEGQao/PlUBqB/Ndln3a54SEL
	 5EiYS07vzWv1QcvKccLye9hOuZpqwXBy+Vwj3izp/Z28vuX5Kf54Yopz4PQefE3mfjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063467;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=O5rr0hHaL9FbyHSxlhuzh6O36t565UC85sJy1SQoIRI=;
	b=rlpJwOrSmCw54V8JtU2DtztUmNlYzxFsmV9gQO0O/a4c5KSp8EJzzd2iRoZmt4+BOYAe
	 DMOpr+5Wpt6HUMnZUx4CcWZZU4c+v39uKvoX/v/d0tk8/pKGqVFc+brfYtWc6qciz61SN
	 XEQ5QeDKikvk7UZS4eBYoNz1fj9iKWNI0e76s7aBYt1DJl329O0ephTHEMCm2KGUK0mem
	 coN/vLbf/zXWjRrkLvTR+TnsYw0lHuxT7a1X2mrFFUJLMs3WkoEN4owbbheXeJQRo27gP
	 rmW81pm3Zq8CiJMEsdwKdMj6YbTdtGjMvFXec+PTQxEY/aU0zdvjgHeIpH9Ics4RLGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZ4CAiYz;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1CF7606A6BC;
	Mon, 30 Nov 2026 18:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1CF7606A6BC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=VZ4CAiYz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063465;
	bh=VgapIyMcSEB9jqoR/CzcotryKSjo+WjI79eMBcistCs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=VZ4CAiYzs2pYI0Q+FAQdC8t+RtJoon6siSaCXDMvmfrLBB0bhLZbYrF8OA6u3xhCB
	 kh3k+St3RnDinzf5RtWKVzzbovpgb63SnbClpDWfOAQbbIzOuNIeKdFH2azksHYB4e
	 yeTwkgjFFh9lIVR+KKK4EakrHl5SI709g0dLo000RuJNJo5ltjJg1uSIan2Fm75O0k
	 HQkjjI2h4RiqdQsmn+rfKcEr2Pwgf0wKAetlUMWvn3rfNaJqmnYslZLVLZFy3T4xXr
	 P/r9dtGpSnnT7qhXcbliAh9OFFtgcEG1ZDq0fr6MsKJC/WlUJmctciVhSLTKN/TgXk
	 0zSy6odRTxVeg==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 9553C17E151D;
	Mon, 30 Nov 2026 19:31:00 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Daniel Scally <dan.scally@ideasonboard.com>,
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Minghsiu Tsai <minghsiu.tsai@mediatek.com>,
	Houlong Wei <houlong.wei@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Joseph Liu <kwliu@nuvoton.com>,
	Marvin Lin <kflin@nuvoton.com>,
	Dmitry Osipenko <dmitry.osipenko@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	Paul Kocialkowski <paulk@sys-base.io>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	openbmc@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-mediatek@lists.infradead.org,
	kernel@collabora.com,
	linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev
Subject: Re: (subset) [PATCH v2 0/6] media: Use devm_of_reserved_mem_device_init()
Date: Mon, 30 Nov 2026 13:29:44 -0500
Message-ID: <179606297686.348956.5101815177909265989.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260902200703.2016410-1-mukesh.ojha@oss.qualcomm.com>
References: <20260902200703.2016410-1-mukesh.ojha@oss.qualcomm.com>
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


On Thu, 03 Sep 2026 01:36:57 +0530, Mukesh Ojha wrote:
> Several media drivers manually manage reserved memory lifetime by calling
> of_reserved_mem_device_init() in probe and of_reserved_mem_device_release()
> in remove. Drivers that fail to release on every error path between the two
> calls leak the reserved memory region until the driver is unloaded.
> 
> devm_of_reserved_mem_device_init() was recently introduced to tie the
> release to the device's devres lifetime automatically. Convert the affected
> media drivers to use it, removing the manual release calls and any wrapper
> devres actions.
> 
> [...]

Applied, thanks!

[6/6] staging: media: cedrus: Use devm_of_reserved_mem_device_init()
      commit: 0948cdb2ebfd7359f9f670341e003017a7323ce5

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
