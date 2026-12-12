Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797037148;
	b=iXuswG4RrNujG3uXy71436IgjZ7YBIKq3EQXDrGE3vVWoRdiDS2f+vZj02YCwt9cO4aV
	 P1k9+UZvvQmuo2XuingjdXFVXXjlyO5IhVkyohJwmTf4Z0wKlVWGJJxT6mAWH9vPyWwJd
	 6fEOr9a5Mt1zIvGdn+0VAGF4QUfd+5Z76xgj900qSu3y/IMuT1sh8H7bJijup6H/2kWsl
	 H+6OlvK/zbk4lCzr21lrJwiU1oLkhSVw8uoBpVKFNnTVQtiii2ACrVN3NFj1SOSyw6Q6j
	 qeSzquIstvAcdvOCbViwE6G1yC7M2Ud0evscsETnHFDeVqp4PhXv3W0Nijk6YXivG/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797037148;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=A41owjw7agkJvlloIhNox3f35zJKGfLlJ+D4CgfY+os=;
	b=Nli9Ea6aQUlbm/Xs4ADcyPpYoZO9pvWSYH2Il1WWNn2QUUrlOS2ug48XcdlGMHg8Y3Yp
	 7ZdDsfNxTx4lVXe3biPzGLbSlbd6wosnI9gXO8LL8zupqdfEhn1wcdYQqxGLhdEcUOeNr
	 KV06jaCi+DTt3G+m0cmwiQsP/JnP/eQYNV1xS6r6kIwqA2wfQdCiiLj3sMPCkHy2TXpkX
	 80sG3zdqYGZBTVG5EJkJDvhyRm3i+pwHwf72xwqF1s7bk9W8Qt5yNBZAEsc5a6+L2Yxrq
	 6rJd9R6YMv5qd8bXuXSKzHh+hloRhjM851sWaiNZmEa+rQk4v5vhDCjtbFF+Ql9ODyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aev7Jkfv;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCA4606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 00:59:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=aev7Jkfv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=A41owjw7agkJvlloIhNox3f35zJKGfLlJ+D4CgfY+os=;
	b=aev7JkfvEzHevexbb54S9OSCG9RHsrEMYvSesNiy14P8p4pw2pKtk/cCpRCIGD
	S31wG3V2SASVIpx1a7jnN684gZRJEYANDAH0Q516CzWeb9GOP2RhaI+SNEhmcIUd
	8VzX5uPMmt6R7SaF+RQgyTYzibgd834xwcqUZd3/g5ckw=
Received: from Ubuntu26.04LTS (unknown [])
	by gzga-smtp-mtada-g0-2 (Coremail) with SMTP id _____wD3nyhDnBxrcmOkOA--.49153S2;
	Sat, 12 Dec 2026 08:58:44 +0800 (CST)
From: Jiaqi Shi <shijiaqi_develop@163.com>
To: Vladimir Zapolskiy <vz@kernel.org>
Cc: Jiaqi Shi <shijiaqi_develop@163.com>,
	linux-media@vger.kernel.org,
	imx@lists.linux.dev,
	linux-staging@lists.linux.dev,
	Frank Li <Frank.li@oss.nxp.com>
Subject: Re: [PATCH v9 0/3] media: imx: staging cleanup
Date: Sat, 12 Dec 2026 08:58:43 +0800
Message-ID: <20261212005843.979632-1-shijiaqi_develop@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
References: <20261202171827.867089-1-shijiaqi_develop@163.com> <axB4IN9AfrGH2ivr@SMW015318> <46bf7d8b-04fa-4438-8eb7-0ccc340f4e90@kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD3nyhDnBxrcmOkOA--.49153S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjfUnD7VDUUUU
X-CM-SenderInfo: xvklyxpdtlsvxhyhz0rs6rljoofrz/xtbC7wQabWscnESpOwAA3h

Hi Vladimir,

Just a gentle follow-up on the hardware test -- no rush at all. Whenever
you get a chance, could you let me know whether you managed to run the
series on the SabreLite, and whether anything looked off? I'm happy to
help narrow down if it hangs, fails to stream, or produces wrong
field/frame output.

Thanks,
Jiaqi

