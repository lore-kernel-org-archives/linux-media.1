Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826289;
	b=H68Lfw2LCzhH+aVrhFVRsiv8Ferqq4VDJ/xle29gFZGjrfakpxFF56PIqth9m4uN3p3K
	 zFlHeewsZvAw0wEZsRXVpMRJISTYEixc25AAbaZrBul4UKfg39opHGUJ/8/rrASHiK9q6
	 LN9PgItyWa2oWa/ZDDeltjrbWAJF1ZN4uuyBUo1GTA7eijJ/ztTKagO0tefk9hJgjwiWD
	 GKO3krdq3ShWi+Di2GSKx3E2Yq+8k6GvExSyISGQCvDsm2zRBdRAVktFdxh4Zbr662wXz
	 wGVpg/vZGSnufSnnMErXaLqncnvkqa4RrZ8kpke98VJU1hKJ2fwcpHc/TGSnPjEXYIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826289;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=aJN1TRKYhUTLQ6+AmPt2I40+TgdLbllShfQBvILqkeM=;
	b=lML6hdtUlwcKw1RghSJTJJKAOD2pZs8E5dnbsAOBmTsKJ5DmdvNkh531jwbIzQ/Ht94X
	 iqDgHX31nR6Vghyx2iFfg4IHFyV9nvykasPF4OMIulDaytFz1Ttv+WbW2eMuMf7eJgbqs
	 SosMBqnywB9ib2PMlULiCWin5k0gwsJtlAZGKab4z7h55lo/ci3Ci5gUfhPc04K2jMH/E
	 Q5NNiZBfJT348hesboUmwLPvn0cL08k3U/erQG0I1wdKTFrE6DTHxQ4dbBwDQg3tWxNI1
	 9jxbC35S7JjI/RD9tGihd8hZZfZGO2/VGTOsGgo7iGdieBwYAuYalWb5w47sbzsNwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=w8k3OeCX;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70108606A683;
	Fri,  1 Jan 2027 17:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70108606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=w8k3OeCX
Received: from 192.168.0.102 (unknown [183.34.200.217])
	by smtp.qiye.163.com (Hmail) with ESMTP id 72f6d09b4;
	Sat, 2 Jan 2027 01:58:02 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Yunfei Dong <yunfei.dong@mediatek.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>
Cc: Lewis Lakerink <lewis@retsim.com>,
	Yaohan Li <shunsheng1218@gmail.com>,
	Kyrie Wu <kyrie.wu@mediatek.com>,
	Irui Wang <irui.wang@mediatek.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 0/2] media: mediatek: vcodec: harden IPI instance validation and lifetime
Date: Sat,  2 Jan 2027 01:58:00 +0800
Message-ID: <20270101175802.59107-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa2d266cf2703a1kunmd4854064129331
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaSENJVh8fGB0dQk5NGh1JT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKQ0hVSE9VSUtLVUlKTFlXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=w8k3OeCXLEgrQQtnAmSxTpAgDkvvGZmJjJDGiQ1+A5BRvLPQcya2W3W/VanlU+z4xGsAafTTc43pQLk7cp/7I0u38a5rJa2SjlzXS7W4MyY7ykL8HLvnY3ymXj7qZ85hNNiCqpH7Y3WasTQX3yuceTvL0Hf2rFLg8s8kfMmjJU4=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=aJN1TRKYhUTLQ6+AmPt2I40+TgdLbllShfQBvILqkeM=;
	h=date:mime-version:subject:message-id:from;

This two-patch series fixes unvalidated vpu pointer dereferences and
teardown lifetime races in the MediaTek vcodec decoder and encoder IPI
handlers:

1. vpu_dec_ipi_handler() and vpu_enc_ipi_handler() read the instance
   pointer before validating priv, data, or the IPI message length,
   dereference vpu->ctx before or after a failed instance lookup, and
   write vpu->failure / vpu->signaled through the invalid pointer.
   As Lewis Lakerink observed on an MT8196 Chromebook, this does not
   require corrupted firmware: a late VPU_IPIMSG_ENC_DEINIT_DONE ACK
   arriving after killing ffmpeg while encoding is enough to trigger
   a NULL pointer dereference in vpu_enc_ipi_handler().

2. As Yaohan Li pointed out in review of v1 (and Lewis Lakerink noted
   remains in a simple early-return fix), two teardown lifetime windows
   also exist: ctx->vpu_inst is published early in vpu_{dec,enc}_init()
   and never cleared on init error paths or in vpu_{dec,enc}_deinit(),
   and vpu_{dec,enc}_check_ap_inst() drops dev->dev_ctx_lock before
   returning, leaving a TOCTOU UAF window against concurrent teardown.

Both patches apply directly on top of current mainline / linux-next with
no prerequisites and are intended for stable backporting across both
decoder and encoder. (Note: Kyrie Wu's stateless decoder hardening series
also addresses the decoder side on top of the MT8196/MT8189 enablement
prerequisites; this standalone series fixes both decoder and encoder on
mainline and stable trees.)

Changes in v2:
- Document that a late ACK after teardown (e.g., killing ffmpeg while
  encoding on MT8196) is sufficient to trigger the crash without
  corrupted firmware (Lewis Lakerink).
- Hold dev->dev_ctx_lock via guard(spinlock_irqsave) across
  vpu_{dec,enc}_check_ap_inst() and the full IPI handler body, and
  publish/clear ctx->vpu_inst under dev->dev_ctx_lock on init, init
  error paths, and deinit (Yaohan Li).
- Add ABI-aware offsetofend() per-msg_id payload length checks
  (preserving legacy MT8173 VPU and SCP ABI v1/v2 layouts) and use
  ratelimited error logging for malformed/unknown-instance IPIs without
  printing raw untrusted pointers (Yaohan Li).
- Link to v1: https://lore.kernel.org/linux-media/20261209192802.65789-1-hujt25@mail2.sysu.edu.cn/

Compile-tested with W=1 on ARCH=arm64 (full drivers/media/platform/
mediatek/vcodec/ with default config and with CONFIG_PROVE_LOCKING=y +
VPU/SCP enabled) and ARCH=arm (CONFIG_PROVE_LOCKING=y), and checked with
checkpatch.pl --strict --max-line-length=80.

Juntao Hu (2):
  media: mediatek: vcodec: decoder: harden IPI instance validation and
    lifetime
  media: mediatek: vcodec: encoder: harden IPI instance validation and
    lifetime

 .../mediatek/vcodec/decoder/vdec_vpu_if.c     | 147 +++++++++++++-----
 .../mediatek/vcodec/encoder/venc_vpu_if.c     | 127 ++++++++++-----
 2 files changed, 200 insertions(+), 74 deletions(-)

-- 
2.34.1
