Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063425;
	b=L5Irl6OIwNutNa4ChRyfetRR0Ubsoe923jKv5XEbAk1NI3rrlGnqfZLLnFGIE9D3HyhY
	 JgVPWZMSYVAAqYqak7cegLHZotRoiF2TvCrD2Fwq5PV1tGbjLp8swDopXFEYTGrgZi87E
	 zmqj2AwN/FsftPLOIgr14lBsrDAxyaA/LGEPlVPeaqRCWlEND2LDYD/cQPp0mMo+ro9HU
	 cqiOs0UYeZublmB/sUvMAg1ARUX+rzJNpiV1bGvGo/ALWpk2iqhOdxYF57MRazRVcw76v
	 ZiYMKLDULQKGk/TbVK2TFsiw88YhskT7JIt00WCYdYWaNz6VYfG9RbxXebdE6kgOWNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063425;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2FwQ7tYp01M98Y0OgU+TBc4Z1XWMtFPN/wR4plK8Uq0=;
	b=2Rvx3pgysTZ+xT14rqQxfp3jKfYfxw8RuMsDF+Cv1SXxF+gqMsY3KGNwvgs7Uh4+ijp5
	 YWDJ8cfdercoLeXGWVs1mIKhoi1dAHo+2/aDTkuLgliFqyhOamoGq6iTccAtNUB8y+2CI
	 G4zVjKMXBWaaoTtsdgFgpbZ4bJopy/e2+1Vpb4Lnmg1UfQiE8+euTXk9ZusNGptkqma90
	 XIuTHFePCZD1SCG2ni1pZUdKC1eTSR+1XHILcNaAoqOhSrkJwzZTNYbaNTZwtqPkUPo2Q
	 tfSoblqzXsjquh0eQoxY7DvA3NKGQmcpzGXP/kO+yQxJA+OleQEg3IbNANOt+m/KKig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=m9WFAUHp;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DEAE606A331;
	Mon, 30 Nov 2026 18:30:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DEAE606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=m9WFAUHp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796063422;
	bh=KordWpiEZxiYMAmfrNJYOUfwvH2vuQktTwBJDFCZU54=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=m9WFAUHpFy2L0yhF1cIpCfDC82akEX9IrSCOIRU5HmrCW2xy74nFNN7A1U/IvkvYJ
	 o5Aw2vHWA+5dUjGMb/x0DwvOPlqGB/Gjb4HdiPud/kvgwmlYrEZLBXPXMvYECxEeUN
	 DMJeacMRKmKngSEy0VLtyl+JvkP4ib0W4rfcdQfFhT6IgFBIRm4gV6oZEMjBE/7qZF
	 WxaBDvGNC/QPL7v4saG9M99UgXw54+2vT5lgMlbBxfQJm+du+VGZNgzWc1HSMWxX0K
	 lqPQgu4X/EDmyH0BfarNtnJa6Id0n1enjNCvocTpc989YBitg+OjrwYofZVRjco2fA
	 SPYCJgZg4/Eog==
Received: from nicolas-x1.lan (unknown [100.64.0.214])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: nicolas)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id F161817E09D8;
	Mon, 30 Nov 2026 19:30:20 +0100 (CET)
From: Nicolas Dufresne <nicolas.dufresne@collabora.com>
To: Detlev Casanova <detlev.casanova@collabora.com>,
	Alex Kazinsky <a.kazinsky@ideco.ru>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: Re: [PATCH v3] media: rkvdec: Handle interrupts without a current context
Date: Mon, 30 Nov 2026 13:29:25 -0500
Message-ID: <179606297687.348956.4377531584519999165.b4-ty@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113102456.4155237-1-a.kazinsky@ideco.ru>
References: <20261113102456.4155237-1-a.kazinsky@ideco.ru>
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


On Fri, 13 Nov 2026 14:24:52 +0400, Alex Kazinsky wrote:
> The watchdog can finish the current job before the threaded IRQ handler
> retrieves its context. In that case, v4l2_m2m_get_curr_priv() returns NULL,
> but the variant IRQ handlers unconditionally dereference ctx->dev.
> 
> Pass only the device pointer to the variant IRQ handlers, so they can
> acknowledge interrupts without accessing the current context. Retrieve
> the context inside rkvdec_job_finish() instead. In the IRQ path, this
> happens only after successfully cancelling the watchdog, while the job
> is still active.
> 
> [...]

Applied, thanks!

[1/1] media: rkvdec: Handle interrupts without a current context
      commit: 16aeaa611a7af47426322dda56ef2ffd53932681

Best regards,
-- 
Nicolas Dufresne <nicolas.dufresne@collabora.com>
