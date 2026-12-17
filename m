Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.118
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499718;
	b=l3CpIYTYINftVSqaKBmm7Jh8S/37StMTwyhRYNpBIjxy2yfYmq2lvi0uWni2a+P05uDd
	 x9yavNjq5H6cFy8Al0Rik3F0iY7IkKYlyaAmdXxWpbnQcp8+xXOLZdZfngY/Ae05vEAsH
	 HFlM7ygXfIVFCTAgGXf6E2YvcuGoB7bHA4YhSMbIbCCCCeO5mXpkSmQAh2ZPrnHOm/WG2
	 14/wQxEkwrizVJDsZ2vk++sJiZqmdI/rbh3cHstaYUUUKXmT5R9Mo7Y7deVvYLafP2WQA
	 FziMjR0d9PBZGqIQgbA/RD1sqGABsi96l7EMfv7twpDlXx48ch8l5Lpa2TVxw6wVsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499718;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=TsvDAu6vl9qzEodqpK2X97B0KYDzwCM8GQ+dYBz4l+8=;
	b=er/iadWv0xbQt2TQ0yZmcpo7niSBAwvhRP983hdYNitZ9+CSlfXB0sMhS2Zag3aYo/Ow
	 1yiTUqHYwTp1d0Vp57L7ooxS3/v8jDtY6GbvkXym6WOfsG22064IAVV5r6E5dCV53OGoI
	 KTb/n9Q3KpeZFIUKWP3s76c1VSH7xclPWpHzYm1ZpR/ldXEIvziEiPRyNQsa8u9pQNPRH
	 80mW/mZouBRT4j8GhhJ+khTMc7l0uKstrEUyE68ZN/WcjgQdJtlZVd96ymO6dr/NGzo+j
	 mWn9qOrT9+ypd3lWIOHhYCVJ6mY42EOghX13KaRrrk0hklrKwbD/apEgyR1Tk7xWuog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=innora.ai;
	spf=pass smtp.mailfrom=innora.ai;
	dkim=pass header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=LMmAZVKb;
	arc=none smtp.remote-ip=109.224.244.118
Received: from mail-244118.protonmail.ch (mail-244118.protonmail.ch [109.224.244.118])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7169B606A31D
	for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 09:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7169B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=innora.ai
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=innora.ai
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=innora.ai header.i=@innora.ai header.a=rsa-sha256 header.s=protonmail3 header.b=LMmAZVKb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=innora.ai;
	s=protonmail3; t=1797499714; x=1797758914;
	bh=TsvDAu6vl9qzEodqpK2X97B0KYDzwCM8GQ+dYBz4l+8=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LMmAZVKb5ZXYi4Dir+yb215hwgg9mlP6TsrvRGd1OkBVYObfBT1tbLcBqlVQeMEup
	 9IYxoj2rwGsOuuJPaXrGGIa06aQ2mGoJgilp2SiM0XZEs777ywkYrDVQZQgRV+URYg
	 QkIiP5xryWjXVcxs5KMJRRbalmXvq9FfbJ/9CHXRE175CQVTlfMisfBBjI58ycP7N1
	 b+jzudIIv7aF1dCK0R1xikqxy+PnuG2PEGTqYKYmZ23BwVSoz0EeedvX5kweylh72g
	 nAFXXaKbiDYXiq8TOpq0/HoQfBakYqWfsHwFjqq28ZWiSo0Wzi6lWdZW3gGSX51ytQ
	 2PPDliF5syb4Q==
Date: Thu, 17 Dec 2026 09:28:31 +0000
To: linux-media@vger.kernel.org
From: Feng Ning <feng@innora.ai>
Cc: Linux Media CI <media-ci@linuxtv.org>
Subject: Re: [v5,0/3] staging: media: atomisp: use kvmalloc_objs() and drop redundant OOM messages
Message-ID: <20261217172820.v5-mediaci-reply.feng@innora.ai>
In-Reply-To: <6b23436c.29ad0bcc.1299d4.c588@mx.google.com>
References: <20261216231438.58998-1-feng@innora.ai> <6b23436c.29ad0bcc.1299d4.c588@mx.google.com>
Feedback-ID: 140578448:user:proton
X-Pm-Message-ID: 0ec676828e3484e60368d05670e568ba0c6b7878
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
Content-Transfer-Encoding: quoted-printable

Hi,

On Wed, 16 Dec 2026 18:05:32 -0800, Patchwork Integration wrote:
> WARNING: Duplicate signature
> #28:
> Signed-off-by: Feng Ning <feng@innora.ai>

I believe this one is a false positive. I wrote 2/3, Rodrigo then
reworked it (see the [rodrigo: ...] note), and I am now submitting it,
so the sign-off chain records that route and ends with mine, as
Documentation/process/submitting-patches.rst asks ("the last
Signed-off-by: must always be that of the developer submitting the
patch"). The cover letter mentions this as well.

If the maintainers would rather have a single sign-off there, I am
happy to drop the second one and resend.

Thanks,
Feng Ning

