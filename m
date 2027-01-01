Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.27.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798778901;
	b=OPJx+qSsv0veczZoLXYUBrB50xCycIMvOil12GWYHPPFnYqLgzDVo4x/TsfeFLdaJ3bf
	 JoYPkwohCn/K16SFQ4NrX6I3jrndupiKLlnIJtFjOiHJH7IPIwCd81emF+oWGJfGuRYUG
	 uYYu+7JN4M444wZUTsFHJkNUF6BoQTZh34rRmKonEQQiR0H5HrW/PynS7eDZQ3LbOJsl9
	 i/6aXf9PfXWmMoqT9I3C6r+wuwXVEvZ4j1yEwNQbENu4JEKkJJbWOjiap00zDowHBFGqx
	 4S2XzUrXMANiOW+jhScIk3lutJCyUdDVV04qHs5bWEtc+7hrzh+ox8D7SkI6JjZMAyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798778901;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:X-Virus-Scanned:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Feedback-ID:X-SES-Outgoing;
	bh=EnTFnVJIWN5CNYmymGEqp70R63yTKfFWSwvlx0iW8f8=;
	b=14NZWjHOCjWY3zbHh0mKRswnyvfqIw/+mNlS1V87Kj2AYuBNd/Wb2gqGPchLEUJCnPZ+
	 FqaHda7f9/PGrJnFX2pR+APdkcz53CTWcH8aV8DiBvQj7KjM/oM32V4wclnCQYjKzmKbC
	 gakKeM3Z5nomf4Q2nK6kEEazJbJVS7xRhzYcFt4VETVH1lR58lVEFZVmLIMzbhtZGn4xw
	 SVqtNPJSdmKqFJgKmlsgYYA0NCsdAZtO/GWsJUyNYCTDoOunY4nUHE9aOHAvq/crApKL3
	 w+aYdiKfWg1S8mjVU+sFhxq4PD1xZ1o3ypCh2saiQ8Mb4bneNZZ5n9tTbsMxnA6R0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=retsim.com;
	spf=pass smtp.mailfrom=us-west-2.amazonses.com;
	dkim=pass header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=t4c+kdDH;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=qbH4LrlU;
	arc=none smtp.remote-ip=54.240.27.34
Received: from a27-34.smtp-out.us-west-2.amazonses.com (a27-34.smtp-out.us-west-2.amazonses.com [54.240.27.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63770606A685;
	Fri,  1 Jan 2027 04:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63770606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=retsim.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=us-west-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=retsim.com header.i=@retsim.com header.a=rsa-sha256 header.s=abaygg6onarqet2uti4t4yyiczbpngnf header.b=t4c+kdDH;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=qbH4LrlU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=abaygg6onarqet2uti4t4yyiczbpngnf; d=retsim.com; t=1798778900;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=nNTATP3v/3JMZTh6JGu0oC7mjUhAorCrtsdlyor3Vgw=;
	b=t4c+kdDHGuQuDOl0jAwFocRA/Klr+DeSx9pp4KAcMBZXf5dIC+TFghCaeEAfXIec
	aYtZiBkSLkngYF6RSsQahDl503qsPyOcSSdiDDFJ5DmUv9U735YonbWrWJt0WXuDhsq
	F7wX+LTNR1oj5p+ilszYWMZjW3SS6uiCPDOWQ4Lc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1798778900;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:Feedback-ID;
	bh=nNTATP3v/3JMZTh6JGu0oC7mjUhAorCrtsdlyor3Vgw=;
	b=qbH4LrlUEZcLtUORKacTsbRQ6pbDok3/Zsn8YGUp+6OSXijuQUOH4UMTZokiAL/m
	p884BB7kJkpMfdLjp/sTut7x6XvumUiDO/tR5ovTSuoh4jQbFFgiQThIDhySetNNFkb
	DbffE9MsTXOcAojrE2Bs5MR1w0r3gG9C+/TGUGVo=
X-Virus-Scanned: Debian amavis at 
From: Lewis Lakerink <lewis@retsim.com>
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>
Cc: Lewis Lakerink <lewis@retsim.com>, Yaohan Li <shunsheng1218@gmail.com>, 
	Tiffany Lin <tiffany.lin@mediatek.com>, 
	Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
	Yunfei Dong <yunfei.dong@mediatek.com>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, 
	linux-media@vger.kernel.org, linux-mediatek@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] media: mediatek: vcodec: encoder: avoid dereferencing invalid vpu in IPI handler
Date: Fri, 1 Jan 2027 04:48:20 +0000
Message-ID: <010101a2cf93d0e7-90a77d1e-8213-4be2-8893-c97dd3351db7-000000@us-west-2.amazonses.com>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20261209192802.65789-3-hujt25@mail2.sysu.edu.cn>
References: <20261209192802.65789-1-hujt25@mail2.sysu.edu.cn> <20261209192802.65789-3-hujt25@mail2.sysu.edu.cn>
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

On Thu, 10 Dec 2026 03:28:02 +0800, Juntao Hu wrote:
> A malicious or corrupted SCP/VPU firmware returning an invalid venc_inst
> therefore triggers an arbitrary-address dereference and kernel panic in
> IPI context.

Hi Juntao,

Thanks for fixing this. I've hit it on real hardware, and the firmware
hadn't done anything wrong. It was a late ack for an encoder that had
already been freed, after I killed ffmpeg while it was encoding:

  Unable to handle kernel NULL pointer dereference at virtual address 0000000000000009
  pc : vpu_enc_ipi_handler+0x168/0x30c [mtk_vcodec_enc]

The message was VPU_IPIMSG_ENC_DEINIT_DONE, so the msg_id was valid. The
instance check failed as it should, and then the handler crashed reading
vpu->ctx->dev to print the error.

This was on an MT8196 Chromebook running v7.4 with out-of-tree patches
that add the VCP support, but they don't change vpu_enc_ipi_handler(). I
haven't tested your patch. Since that crash I've been using a similar
local change that also returns early when the check fails. My change has
the same gaps that Yaohan pointed out earlier in this thread.

The driver had stopped waiting for the ack because of a separate bug in
Kyrie Wu's MT8196 decoder series, and I've replied on that thread:

https://lore.kernel.org/linux-media/20261219093423.2468448-3-kyrie.wu@mediatek.com/

It might be worth mentioning in the commit message that a late ack is
enough to trigger this.

Thanks,
Lewis
