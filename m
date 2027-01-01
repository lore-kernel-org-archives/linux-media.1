Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798778896;
	b=3XrlrWUx61Mv49vgvNEw1boDRcXGzNk/cg9mAcQU/qhzzUOrUo2T5gVM/cSdmDNY4wXB
	 AgvmhqfaITs+5s3reWLGqZXC1I9x+d41GaElDIIMO8UQCRF2ZzIL7qxQj2Kn7YV0cTzGO
	 gf/Bs7GA2X+E8QF9SLu4eQnBJnoEow34Nf991I+7DcefKVTtkUCi/f5kfSJfb8JBLp15S
	 BR1ah7zcgYSD6O8dX+OMFmYfE6Pye4EpICrU0StfVkjwA9jYjGwiwNa8aOkwY+8HAipD7
	 pQSCzbNofdNVn7chS8AwP1Ei0EBtC4QjO9oGuzQjmAICD8G5k4oTcsuzFYRFd+rSClA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798778896;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=cEIoOD5MQLdt+lh4RYjTz3ps68hanZXFkWvZCnavDiY=;
	b=vQ+QXnRAzct0nEsfAFEX5cm0vtAKgTP7SJ+Qj4xub0lOlpkhbA2+bLLORiRTNTcsitFr
	 bE5NcMTeJSdm+ovMF/zErEqHA8eNH5ddpDzfODRQkpUB4szcV/hy/7ZZKrR6Hwh3KDtRz
	 gLZ9sNW92RKU2FOjymZoiPc/pjoeDvSyZ0/wzQC42ItjCPkYg4PzFy8eQhbdSs0MN9vUw
	 nE+Z9NRYwIqjSk/Lnafr/6gP5tfv+rvUq1kp8+4Damgo9DA3IoPon2ugVDDkwyepTp3jb
	 NeQfp7Q4EpWxy5jkebnW1zR0r65lh3Uo6gCvuCKsh/F827m2YqVuSFbwTDQk5DnfYpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=mC6ceaP1;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=rBpKksxJ;
	arc=none smtp.remote-ip=54.240.27.34
Received: from a27-34.smtp-out.us-west-2.amazonses.com (a27-34.smtp-out.us-west-2.amazonses.com [54.240.27.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 514C3606A31F;
	Fri,  1 Jan 2027 04:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 514C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=mC6ceaP1;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=rBpKksxJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798778895;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=x+8OmYa3nrKyMKnEHkbuhfs7c83a4C5W3XOja189vnM=;
	b=mC6ceaP1T3S3FO+N8Y/NHrRFTgzqtwA6NjBLVGe1wk71j6O5A4lURa7nNgGr8Zvc
	mBwkcJ5hZYMOCixfza9kBBtH8AG8pHbm89U0xXzfcJnxfrjNESz1zB3AkYvoO3SGshe
	bEuEhAZpjDmzXiKjoul9nox1UNzWAgZGUAC8BNXI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798778895;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=x+8OmYa3nrKyMKnEHkbuhfs7c83a4C5W3XOja189vnM=;
	b=rBpKksxJlCuQU1XUCZAh8kK/Aghd72rn0d0X77jT84dBnzfn+k4DfAyt3fbC8ggP
	RP85V2uDXS2snVDHs+GrGd/x1ZMBq/gO0nVgtjB7kiomAUsKMlqnEKoW84zKvoAv/Gn
	ZvDui768uuEHHHsvGfS1taYRWM+oOV6zPiCu55bg=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: Kyrie Wu <kyrie.wu@mediatek.com>
Cc: Lewis Lakerink <lewis@retsim.com>, 
	Tiffany Lin <tiffany.lin@mediatek.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
	Yunfei Dong <yunfei.dong@mediatek.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Ricardo Ribalda <ribalda@chromium.org>, Kees Cook <kees@kernel.org>, 
	Hans Verkuil <hverkuil+cisco@kernel.org>, 
	Fei Shao <fshao@chromium.org>, Haoxiang Li <haoxiang_li2024@163.com>, 
	Chen-Yu Tsai <wenst@chromium.org>, 
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>, 
	Tomasz Figa <tfiga@chromium.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
	Qianfeng Rong <rongqianfeng@vivo.com>, 
	Irui Wang <irui.wang@mediatek.com>, 
	Jacopo Mondi <jacopo.mondi@ideasonboard.com>, 
	Fan Wu <fanwu01@zju.edu.cn>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, 
	Sakari Ailus <sakari.ailus@linux.intel.com>
Subject: Re: [PATCH v11 02/14] media: mediatek: vcodec: add driver to support vcp
Date: Fri, 1 Jan 2027 04:48:15 +0000
Message-ID: <010101a2cf93bccb-62873422-b9de-4fa3-bff7-42dbf75fe44c-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261219093423.2468448-3-kyrie.wu@mediatek.com>
References: <20261219093423.2468448-1-kyrie.wu@mediatek.com> <20261219093423.2468448-3-kyrie.wu@mediatek.com>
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
Feedback-ID: ::1.us-west-2.jZ+gdeR9TqNTaB6Dq50UPG8S0IjuYZETsFsi7SlhF6Q=:AmazonSES
X-SES-Outgoing: 2027.01.01-54.240.27.34

On Sat, 19 Dec 2026 17:34:11 +0800, Kyrie Wu wrote:
> +wait_ack:
> +	/* wait for VCP's ACK */
> +	ret = wait_event_interruptible_timeout(*msg_wq, *msg_signaled,
> +					       msecs_to_jiffies(IPI_TIMEOUT_MS));
> +	if (!ret) {
> +		vcp->ipi_id_ack[id] = VCODEC_IPI_MSG_STATUS_FAIL;
> +		dev_err(&fw->pdev->dev, "wait ipi ack timeout! %d %d\n", ret, vcp->ipi_id_ack[id]);
> +	} else if (ret == -ERESTARTSYS) {
> +		if (retry_cnt++ < 5)
> +			goto wait_ack;

Hi Kyrie,

Sashiko reported a problem with this wait on v11, and I can confirm that
it happens on real hardware:

https://lore.kernel.org/all/sashiko-outbox-279296@kernel.org/

If the calling process has a signal pending,
wait_event_interruptible_timeout() returns -ERESTARTSYS immediately. The
signal stays pending, so every retry fails the same way and the driver
gives up without waiting for the ack.

I ran into this by killing ffmpeg while it was encoding. The deinit
message is sent from the dying process, so the instance gets freed while
the VCP can still reply. That happened on 18 out of 18 kills with
SIGKILL, and the late ack after the last one caused an oops in
vpu_enc_ipi_handler() as the next encode was starting.

Could you change the ack wait back to wait_event_timeout()? That's what
v1 to v5 used. I think it was changed in v6 because Sashiko commented on
v5 that the checks for negative return values were dead code, but those
checks can just be dropped instead.

I made that change locally and kept the 100 ms timeout. I also made the
IPI handlers ignore acks for instances that are gone. With both, I
killed ffmpeg 20 times while encoding and 20 times while decoding, with
no lost acks, timeouts or crashes. I didn't try killing a decode without
the wait change, so I've only seen this with the encoder, but decoding
uses the same function.

All of this was on a Lenovo Chromebook Plus 14 (MT8196) running v7.4
with the cabochon/linux rauru-7.3 patches and some local ones. They
include v10 of this series and Irui Wang's v8 encoder series. I haven't
run v11, but this part is the same there.

An ack that arrives after the timeout could still hit a freed instance,
so the handlers need a fix as well. Your "harden stateless decoder
handling" series already has one for the decoder, and Juntao Hu has
posted checks for the encoder and decoder handlers:

https://lore.kernel.org/linux-media/20261209192802.65789-1-hujt25@mail2.sysu.edu.cn/

Thanks,
Lewis
