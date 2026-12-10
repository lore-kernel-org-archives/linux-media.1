Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906600;
	b=n13sv/OBdrBzm9XnW4vrRe26ZAhZcM9Q0andwOi7nsePxq5q3l/IRmO2n6pyk2OSNtKd
	 SWWWZp6wf8/K2kK7+F0BxDz8Omd9W0JBjbwKwcHRi0zJFgvTfhBr+EeBf1tKMWYUj5axS
	 7DZiVUtorQaCep1X7V6jpue5uj5dzLEZLtmMZwtrBCruGWTeTdzuVlIl8hmbBlk3ylHkv
	 bncYD5M+jZ7VmyUPnYbyjoiHXwZ2g5rftL8txTW5vK6Zo/e+VRXtksK2lVIA7U8Fn5f/Z
	 XtuvOA+24nshAVXes99Pcb/uXrAeUOcDiFP02pPpMTjz8h92vsBaVLMATKT/efRSbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906600;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=3lXIYsF8q0pW0OXi81SP+r5PUyAwYodvkse4Bz8Kn2Q=;
	b=FOUR5DbqAi8MSK7oW5rtvPqwFGcPJlR2YuG/nBDeo/kcbZ7ZH28IQQXkAAhjGTkHkBKz
	 LtlXbFa0XX+Y+2p3hSClUmynsnSBwDOuYOwcESLHmhwIUCMQjEqCgjp2P8iAQs4rIXEOg
	 1ijk5oNvL/tAFtB5O0E6rMJvvd2RAUSIO9jfKfcqTYlDJ90aTh+4isbtOE+WHcAyNoh/w
	 3pXuN5NB+shRt2Sdck0PBKyQY1eZTuhBrPjD3UQ8jLh628/rwPA77yVMbZ2jcNcaQ8k+F
	 SCA3RNEAteGEk7zT7Gw3bHRymX1oWbaIJ8hlrYzwyKRl47BS0hkqDx5vVvFMB3XVRfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fs4C63ci;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1BA9606A31D
	for <linux-media@vger.kernel.org>; Thu, 10 Dec 2026 12:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1BA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=fs4C63ci
Received: from lgs.. (unknown [101.76.249.61])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7076955aa;
	Thu, 10 Dec 2026 20:43:12 +0800 (GMT+08:00)
From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
To: laurent.pinchart@ideasonboard.com
Cc: maintainers@bluecherrydvr.com,
	ismael@iodev.co.uk,
	mchehab@kernel.org,
	ribalda@chromium.org,
	hverkuil@kernel.org,
	linux-media@vger.kernel.org,
	sakari.ailus@linux.intel.com
Subject: Re: [PATCH 2/2] media: omap3isp: Fix potential use-after-free of IRQ data
Date: Thu, 10 Dec 2026 20:43:11 +0800
Message-ID: <20261210124311.149420-1-liguangshuo@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203131438.GA575190@killaraus.ideasonboard.com>
References: <20261203120005.2319481-1-liguangshuo@mail.sdu.edu.cn> <20261203120005.2319481-3-liguangshuo@mail.sdu.edu.cn> <20261203131438.GA575190@killaraus.ideasonboard.com>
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
X-HM-Tid: 0aa25ffaa7bd03a1kunm51354715931df
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCSkJDVkhITBkZSk5CGEIYSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKS0pVTE1VSU9CVU1KWVdZFhoPEhUdFFlBWU9LSFVCQklOS1
	VKS0tVSkJLQlkG
DKIM-Signature: a=rsa-sha256;
	b=fs4C63ciA12yIh2AX8Pctjoo0o0MLX8UM+/4i+g2XR6e+w7XZTRRkTTxJi7qrYoUkxU5i0fXYM49XYcwV00CPzBF/tJook93PGsfmuN5tvfm4/FWjErZLMCRvxOKMhDNXsV/nSMR9pMxKsdJbcwvME8XhdtjhtLyC/jQy9QZoo8=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=3lXIYsF8q0pW0OXi81SP+r5PUyAwYodvkse4Bz8Kn2Q=;
	h=date:mime-version:subject:message-id:from;

Hi Laurent,

> Please explain how you've tested this patch.

Sorry, I don't have access to an OMAP3 ISP board. I reviewed the
teardown path in the source, but haven't tested the patch on hardware.

Thanks,
Guangshuo
