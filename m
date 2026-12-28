Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798475105;
	b=Q9xWv7mlt88Qwrz0TgV5dA+LCPAITZ0/ozO2LLXhYZFIJfxDGGKw8gRNy3XnERI6nAps
	 zUICydDeQiyXX9eOi5WvrGh/j37QktqUHPr+ft9KywiP+hkDp0M6HmJAG57rPC/t2pgjA
	 DyyGtV0JJcY4RyUn4JOpMUOAHK6IxslXHswEjXZfiF5uQzRO06GA1Fx9JMg5gJ8Es09JO
	 JIVaY4reC0XkSD2cutv7aqYYP8jltGsBWfMxWECTXV+y6bARIpLW4E5uqwt3OPPwYMA/b
	 mj7vZuI+cjtkVvSSwXFvV8Y1XJ8xfErtNfNnhdrS0ca+tQIAByaR6IgRx2WUuJoJ8Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798475105;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=zbavqhs/GiUYrBd0/sFRTf5J3IT8x+hTqoROAqTf4GE=;
	b=b8/tBoNRKoVW/vS8PWW4KZIAEH9HOLjg6oI/8b1iu/9F4QDL1pk9SA3wIEx6zuRXeTgq
	 khXdqdJ3+AwNrgtm6yAqysi7s/klmIe+v/q4XPU/t4Kf09oy+N1SzTKKfb1xnyr3b4QBe
	 Zzmk7URdfYfcVUAJPk4Mpw0wUz+AeDEPC79KaSCcC0GQz5Lu3Th1Ek+zO3PGsY2OSA9sf
	 NIdBxDnOBhPX81BRluuDfuIpXcZxp3eZuWwQF5YioDtak2+YwOGp6Is85mgGfL0Mw17pS
	 6mxQibgR3ILNnCPr5nUOUbLc+7Oul0nM+0jSGiRe9yk8r7faqG1Q/T+AAdHAcmQgJJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MnrqEPWy;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED4C3606A31F;
	Mon, 28 Dec 2026 16:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED4C3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=MnrqEPWy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=zbavqhs/GiUYrBd0/sFRTf5J3IT8x+hTqoROAqTf4GE=;
	b=MnrqEPWyUWKcVg74Fnmhs6nNC/5SB/vPb32NmrZG0bdYskyX1iUhqF2DJIcf8d
	A5gWyPPUxaiyMxRN743ocomH7FW+A//Jx2zXXlSZbSv6rkqgn91U/USu1kfwONXC
	oyHlm6o1Gegv+iHKNX7D+/uGYHe2BhdokzUYmCLvvG2CY=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD33841jTJrXj3JRw--.27957S2;
	Tue, 29 Dec 2026 00:24:22 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: mchehab@kernel.org
Cc: j@metarealtyinc.ca,
	gregkh@linuxfoundation.org,
	hverkuil+cisco@kernel.org,
	arpith99@gmail.com,
	sakari.ailus@linux.intel.com,
	linux-arm-msm@vger.kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 0/3] [RFC PATCH 0/3] media: i2c: Y700 camera sensors and VCM (RFC)
Date: Tue, 29 Dec 2026 00:24:21 +0800
Message-ID: <river-v2-09-media-camera-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wD33841jTJrXj3JRw--.27957S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxU4rgAUUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7BbX22syjTaWWwAA3Z

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/3] media: i2c: Y700 camera sensors and VCM (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

