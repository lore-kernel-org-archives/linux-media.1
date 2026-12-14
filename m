Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224309;
	b=bfzHYmE86BQenY/4Uuq7CYBuTNu7Qt5H4ByBbqvbF8ofbyxe9Bs+VuQ/ECFrmYPwZ6gP
	 mBYtQQqcC13CQEH398GwblK3yBKg+9VqQtoh1gRixBP4D1PBdrl/yZTyYqSqvDrhHMH5e
	 V5eyTCFiRtI23Zj9N1ol0cbeIwGUVYLKxRyAsb274ZNQPEWn4lxwLaI5Nybz/1egsshOU
	 QupeIq3JrzanY6WTZNHhakMEW0HVrgY/OUw/xsaMKZ5fgGgoL86u2yT3nZ4GkbXbbp3j0
	 K6btTYOaMmrIcTLDIG3Vww0/CnOadLX0F0S0rlQCipPx8AyALUfLpmneckbedn32xfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224309;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=PB9uJNoJJwsQFBUK+eyoxftdVMybQznw9ZTXwqmkAw4=;
	b=NqPh8j8TaMJg6Dul953314I8ALwdIFBKYnCe4coCaYmFtTMM5mUFt5UTxS8RnrpwAKGN
	 4yOIZhWD+XgzqPxGS6ISEy9gYOiaC+q4mTipX1iPBIu47g7Wx45nIuSwSVCiRmUUAwXZh
	 wGrRgtYtRkMY2OYeL91kfvSIK0veDM/gnPjmhuN7duuS63o7WjCYSzsG3IJJhJbbPOeOP
	 SoPViPV/abbPDFHQRliLktXnPK2z5Udzo8kcQbp/kr8YpQYxFyQL+V+cn5Gr+8lF3jbJu
	 ivtuTXkOFlDRXOlULvClfDaWO020huydsR1Vk+E7xksWk+SM+7Mzf+kPkk9PCg54YAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FSv9bXrE;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E48606A31D
	for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 04:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E48606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=FSv9bXrE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:Content-Type:
	MIME-Version; bh=PB9uJNoJJwsQFBUK+eyoxftdVMybQznw9ZTXwqmkAw4=;
	b=FSv9bXrE/paH/nNTtmqKMVBPIucdD7alqhbdQZlDHrBSngU3MdCKUEqAJhiM9p
	T6jSBjLF2UZj7iUE3Z0T7PMW6nYcor6Toozz22PV/toDaSuxWYPYsCt3PnCjM6DA
	+a0MFfqgSeacfqfvW8yYwWcdEtpRTYQ7ofcDJRNoSbP64=
From: Yi Lu <cod2643377464@163.com>
To: Patchwork Integration <patchwork@media-ci.org>,
 Linux Media CI <media-ci@linuxtv.org>
Cc: Daniel Scally <dan.scally@ideasonboard.com>,
 Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org,
 Yi Lu <amatri@whu.edu.cn>, Jing Chen <chenjing@whu.edu.cn>,
 Cong Wu <cnacwu@whu.edu.cn>, Ruichao Liang <ruichao.liang@ntu.edu.sg>
Subject: Re: media: i2c: dw9719: Disable regulator when power-up fails
Date: Mon, 14 Dec 2026 12:57:43 +0800
Message-ID: <179722426326.29896.13204682152007141911@163.com>
In-Reply-To: <6b1ea036.def8e1cc.1c8ba1.dc26@mx.google.com>
References: <20261213074710.437-1-cod2643377464@163.com>
 <6b1ea036.def8e1cc.1c8ba1.dc26@mx.google.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:QCgvCgC3_7NHdx9rm6WxLg--.27991S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7Kw45Kr18JFy7Kw47CF4fAFb_yoW8Gr43pF
	Wqqrn8JFWqyFZ7urZ8X34agF4YyFWDWF12qrWvqryxZ3W8KFn5Jr9YgrsxZa9xZr9Y9a42
	yFsFkFy2y3WDZ37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UB89_UUUUU=
X-CM-SenderInfo: hfrgjlyuttllquwuqiywtou0bp/xtbC0QmSgGsfd0kBfAAA39

On Sun, Dec 13, 2026 at 05:40:06AM -0800, Patchwork Integration wrote:
> # Test checkpatch:./0001-media-i2c-dw9719-Disable-regulator-when-power-up-fai.patch checkpatch
> WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
> #27:
> Reported-by: Jing Chen <chenjing@whu.edu.cn>
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
>
> WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
> #28:
> Reported-by: Cong Wu <cnacwu@whu.edu.cn>
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
>
> WARNING: Reported-by: should be immediately followed by Closes: or Link: with a URL to the report
> #29:
> Reported-by: Ruichao Liang <ruichao.liang@ntu.edu.sg>
> Signed-off-by: Yi Lu <amatri@whu.edu.cn>

Hi Media CI team,

This bug was found during an internal static code audit within our
research group and was not reported on a public bug tracker, so there
is no public URL available for a Closes: or Link: tag (per the
exception in Documentation/process/submitting-patches.rst: "The tag
should be followed by a Closes: tag pointing to the report, unless the
report is not available on the web").

All other CI build, smatch, sparse, coccinelle, ABI, and media style
checks passed, so no v2 code change is needed.

Best regards,
Yi Lu

