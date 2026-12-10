Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906679;
	b=SUcs1EtwmtRneTQSORHToTrAbOVefd+WRN/WDUmXYTr6efvgso7TpRVPecw+nI4rhNOY
	 V2rgwGdnXRJUx3oTcBRz+gI7N7h8QegPaN4VRtKT+j3rlbRpGR01HPjhpwq/hi+Ad0Piv
	 IUewCXf4JxqbL1KwYrC2us/9YmPE9uOEVnaxBExjTkN8dS9aw1L7H59Fw3bY/CnPNL+4F
	 5cTNZ3gAi5kcLarHisvl7BPCkw58imVq/ykffrtMbnbGO4CMqFvHy21F1EQyuStv1Q5nr
	 w+iIVU/zCKZAbfyNtsGbQTuMlAi9mrqNR56kWnPPq0yp2vN1OLoxznLRekNHxunPSEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906679;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=sNEr2WyB/U17V4cwwoo3ogCzbGKPuyHIJH5iGqs2er4=;
	b=CJsaskag7NxlLxVEQLDnZekpP/6/Ixp1QMTUVvVkKzwtruZf0o2TI81jfMTHr0K/pbwz
	 NXA7h/nrcVANgcG7vuC5oNhKuqwGC3dEEc5Ii9EFXxUwSg07EJWkZS3hREJAiThDvZ6aU
	 d37f10Clu+aX/WA1PlYV4p5eso5R4E38E8leJXXtw6jR1L4c1Pl+a6ulXf+AOiQabfXvV
	 pZlpKdwpqoAf46Y2y7rR79gj9m7wesExIIbDNh20fYmohInEEzZPV4vyY86qHBHdi5Og2
	 VTHLoEDWmyzwCnPqYRmx3bCRzUAzwe/8Uaou9lEI/6zSSjr2FY156RkzPnHiSQFnxUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FjqVn3No;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B477606A31D;
	Thu, 10 Dec 2026 12:44:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B477606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=FjqVn3No
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70769d6a3;
	Thu, 10 Dec 2026 20:44:34 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: p.zabel@pengutronix.de
Cc: Frank.li@oss.nxp.com,
	mchehab@kernel.org,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] media: coda: Fix potential use-after-free after VDOA removal
Date: Thu, 10 Dec 2026 20:44:33 +0800
Message-ID: <20261210124433.150553-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <508510a91e4b23d5d78f2844edaa0176a0a0d7d2.camel@pengutronix.de>
References: <20261107-0d0c29e10a-media-coda-1@mail.sdu.edu.cn> <av9mwwAmlRoDdU0d@lizhi-Precision-Tower-5810> <AFIAnACwLNbQUd1pcUL4gqo0.3.1795528942002.Hmail.202321181@mail.sdu.edu.cn> <508510a91e4b23d5d78f2844edaa0176a0a0d7d2.camel@pengutronix.de>
Content-Type: text/plain; charset="us-ascii"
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
X-HM-Tid: 0aa25ffbe8fa03a1kunme27d2f8093318
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTh1PVhlIHUNJSUNITx0fQ1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=FjqVn3NoHkzDg3RCbbVVveYNsTWsVdOu8DpOND3T++J9ixAiSR5glHX5W7jvkPNAH4PhbLEuoPNUPeYSiVga7zPDg7wyTa91BSDxq/ccL/i6rKQV6bf4PATONmAv0ZRLrfwLMdc4c3tAj5B9ZsOAFwlW+vKlQuHWe39SN4s0uyw=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=sNEr2WyB/U17V4cwwoo3ogCzbGKPuyHIJH5iGqs2er4=;
	h=date:mime-version:subject:message-id:from;

Hi Philipp,

Thanks for the review. I see your point about the formats exposed
by CODA.

Would you be happy with a device link to unbind CODA first, then
clearing ctx->vdoa under the lock for any contexts still held by
open files? CODA would keep ownership of those contexts until close.
If so, I'll send a v2 without the extra reference count.

Thanks,
Guangshuo
