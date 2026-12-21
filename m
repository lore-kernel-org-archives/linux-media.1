Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859834;
	b=Q1upIG+PGyVtkoRmu1FiFuCOzbCDNtTw/ufDNmk/ga1WnTggDn7RAsRu9NzjwliSIIVy
	 sT1iE6nMKVvx8HtLxORY/tHjQ99QwbmKiUr84AVj8bxEeHBoA2ujcnTNkQgVMFwRGTUsh
	 4fiUXTUHpSUhCCxTbjFqDfhHJ77WIcWnfea1S8SIEtqfL8QIQLUnXZa/c6Vk7mNtpRT84
	 SEZotNes5qWToeDMZA8TiBJJTIoiWSvcHhL7qYCT4/WCLnMQcQTbIi+0fwWve+7HRC5Yg
	 KK9HYY3/R+IdOWlYR2+Z4UWtHcjHxz4e8hBNbKoBn7I1xqtIayFymLfqq42wsNNsUyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859834;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=sQ2ayy5N7y6npap+6Q3y9BfWgfDf+Y00uS3xLZNPGnM=;
	b=TQ/4My9NSD2K+YmlXxQiQZVwMtRTxf0qlBJVlkbXQ/Anpqni9fCrT+6Brme1V7fpZf01
	 D+SmkQG68SLX2DLkjz9Kw7C4vt0/inkPjUvGfUb26BNA9M+YoMAEsCIWooyJJwXgTthEz
	 EOb1+6URYvNjRDpzvdxsHjfuuk6jnYahCql4MZHq6xuaM7yBop64T4qQ/1EpdBDf/F04c
	 j+1Kou3X093MS4aOZPGynZzyR3koVsAmH4MCYneLs1eAjNu0N5jf21rBZ5CUNcbRwxivA
	 wMBWvvGwk5Qj00+IYHT1laPAY4ZQ2qd0tepf2ZbBSs6naPvL01dZaR7Qe42FNWT6/LQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=XYDj9MQU;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F80606A31A;
	Mon, 21 Dec 2026 13:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F80606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=XYDj9MQU
Received: from localhost.localdomain (unknown [113.81.84.235])
	by smtp.qiye.163.com (Hmail) with ESMTP id 71b40f651;
	Mon, 21 Dec 2026 21:30:21 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Yaohan Li <shunsheng1218@gmail.com>
Cc: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing unvalidated vpu pointers in IPI handlers
Date: Mon, 21 Dec 2026 21:30:20 +0800
Message-ID: <20261221133020.37431-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <179757860666.3168229.969475411157155499@gmail.com>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn> <179757860666.3168229.969475411157155499@gmail.com>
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
X-HM-Tid: 0aa298cbc61d03a1kunm2e987291fd1c5
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDThlMVh4dSUMeTk1ISE9OT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSkhVQ0pVQ09VSUhOWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=XYDj9MQUjR9/CqOar9NXPmyow26VV27Rx72xjfm3xwir8faq4/B5ShiINxaXWzRp1K0OaBEWKFVsd08ePNhp9lm+TzT9fzkPAtOPwHWQPct/9GORocADzHU+XKHhGhKlzXstQ/RrDYhnxAJw8BMEqjq6UwhsADqwivaE4b9wYvM=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=sQ2ayy5N7y6npap+6Q3y9BfWgfDf+Y00uS3xLZNPGnM=;
	h=date:mime-version:subject:message-id:from;

Hi Yaohan,

Thanks for checking the series and holding off on sending a duplicate!

To keep this fix minimal and easy to backport to stable trees, I would
prefer keeping v1 focused on the immediate unvalidated-pointer
dereferences and common header length check in the IPI handlers. Please
feel free to post a follow-up series on top to address the ctx->vpu_inst
init/deinit lifetime synchronization and ratelimited logging.

One small hardware ABI note if you also add per-msg_id payload length
checks in your follow-up: older MT8173 VPU firmware omits
vdec_abi_version and inst_id in vdec_vpu_ipi_init_ack (20 bytes), and
SCP ABI v1 omits inst_id (24 bytes), whereas 64-bit trailing padding
makes sizeof(struct vdec_vpu_ipi_init_ack) 32 bytes, so per-ABI
offsetofend() bounds are needed rather than sizeof().

Best regards,
Juntao Hu
