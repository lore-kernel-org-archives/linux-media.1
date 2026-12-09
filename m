Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844486;
	b=TH8OQFdQztMZ0i/psMv/a4UQAezlv+v5lUJVtLrc5xcNqH5pZ7J71XGle14u5fax3t9y
	 y9DtYmJ9jg85yg2gSg9Z5g8SIWaYsC2MGWULJZaRGrsnTcKTmLNwwbficdFcpC8p0OAiS
	 Dvf7rc4xK+WNIBJ7pv9Y8NoailjCpGdJaKTgiDaQNLzaNghsJXln7SS0/yJ7PK2dgnToG
	 9V2XHP21MWbB0fy7tpsu7NmJhfTyYwSftOHbq88oCLHGIPivK5KsCnT9m036KN2dHiB7u
	 MNBObna5shjmu4zFi2PJm9b5Nn0EhsmYV7uSoEPUY2dBugIpiE7kMDcwMC1QAx11X5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844486;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=NZ4nyAsw3SFzUEz+5Lkw9gkOQyu0yCm9Ivs9qc2j/5A=;
	b=p7i7E4z2A4GmsUwcKoVRjRk5lwS+KcwN8Y2PbmfKZ4Ppn/7pBxLn0q4+JjCx0O2uOcB+
	 N6ZmDWbmTZsNnlDB5+mrN3wa7Z+mkn/DLyARIJdffU2ompC7jtdf6a4RzJz7IbhabMwwq
	 MVCZCbmGoRln5StUEBZD4JnOzsVLsikIRd3RHFUZibTHQiJVhM+pE+LtDICHNSPLuJyhm
	 x+xWVstbcc7jGgcHfNxbI0Q1pJWEteCAdgYPUz+9WRmNLHce0AU2YDpbNP1jWdsLPiZwl
	 yokRMZL7Bdt5QhzcU6v72of1b3y2TTHN3fU+VhlvD2p9eNVY3uPD9Fq4sYauAVjDwzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="NzAhxLa/";
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DFDB606A32E;
	Wed,  9 Dec 2026 19:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DFDB606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=NzAhxLa/
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7057b6a2a;
	Thu, 10 Dec 2026 03:28:02 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Tiffany Lin <tiffany.lin@mediatek.com>,
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>,
	Yunfei Dong <yunfei.dong@mediatek.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/2] media: mediatek: vcodec: avoid dereferencing unvalidated vpu pointers in IPI handlers
Date: Thu, 10 Dec 2026 03:28:00 +0800
Message-ID: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25c46ef6b03a1kunm065d1e185aa58
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTUhDVh0aTElJGUpOGhkYQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=NzAhxLa/Uco+wvIwBLXZ+TxMulLM9d2FXcpdsQ5BgOvHXwFvQZy35GvKaboLuBWF3WEuyKbQn1a8sXjXB8/RxZqySj1UvJDAcobev4JkPQu4EFH0JWyh+tTYrTCNHuec3eNXI05DeqYZ9chN+vAyuSrPMHG9E621/LH7BfDsMy0=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=NZ4nyAsw3SFzUEz+5Lkw9gkOQyu0yCm9Ivs9qc2j/5A=;
	h=date:mime-version:subject:message-id:from;

This two-patch series fixes incomplete firmware-supplied pointer validation
in the MediaTek vcodec decoder and encoder IPI handlers:

1. vpu_dec_ipi_handler() calls vpu_dec_check_ap_inst(), but on lookup
   failure its combined error branch still dereferences vpu->ctx and
   writes vpu->failure and vpu->signaled.
2. vpu_enc_ipi_handler() dereferences vpu->ctx in mtk_venc_debug() before
   calling vpu_enc_check_ap_inst(), and similarly dereferences and writes
   through vpu on lookup failure.

Both patches validate incoming IPI lengths and return immediately via
mtk_v4l2_err(dev->plat_dev, ...) without dereferencing vpu when the
instance lookup fails. Both are compile-tested with ARCH=arm64 W=1 and
verified with checkpatch.pl --strict.

Juntao Hu (2):
  media: mediatek: vcodec: decoder: avoid dereferencing invalid vpu in
    IPI handler
  media: mediatek: vcodec: encoder: avoid dereferencing invalid vpu in
    IPI handler

 .../mediatek/vcodec/decoder/vdec_vpu_if.c       | 17 ++++++++++++++---
 .../mediatek/vcodec/encoder/venc_vpu_if.c       | 17 ++++++++++++++---
 2 files changed, 28 insertions(+), 6 deletions(-)

-- 
2.34.1

