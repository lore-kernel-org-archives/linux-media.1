Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.240.8.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809964;
	b=n19Is9md6XvsgSO1eGNZDH2AHZLMOvUc3gYVrP+DCEMDBz1lc0iNADQFTlrUuQqx5bqk
	 T0LO3xDbCAYLDvHZUjE8r+94OuDuZedUL8B9yGIYxGzX8Nq2UhCrO7Iy7uFmwNA/9fe/p
	 GEvQ2V6mdiOX8BKcLHhHm0oG3/dkI/pLaEwN4NAl6VrqBTF7mNE9CRyGs3KnAw5pB+muf
	 3itPJhi4QJJPY1zAVo3GzHs7m17E2e3or4v92X2ze3/wu1uIbsY+TPYGcP9SkUa+VuQx3
	 ijj5/OHd79mXO85lPCN725Gk5ouuB6KlXVM8tQXOrNTrz3b2aK7Bb4zHddwFLiGbBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809964;
	h=DMARC-Filter:DKIM-Signature:From:To:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID:
	 X-SES-Outgoing;
	bh=BSQf5Mm/9WOjxq8L02JbW5kcZLleMBhqbQb9IHnFbU4=;
	b=yX8JFmPxcSDtRLhS75VbZgfhujl7oOKCDe5o0wBHysSG8+VV7/UDwrmpkwbkrLydzCjr
	 agQY6wiL6Cysskb6D1i5jV6F2IQ/GUy+xtS6+xGLTA2CQhejwuXiGeE/LYrw/s6dc/ACp
	 UG0c3Ft9ydZPJrt9gS0gQbu7YJBwNQzOcgE7tWJKEfE6QaPJF1lrtuYZPQQpL9y3r32gJ
	 7VxsgOG6uIOMGb0INBoepMZhdOIb6LfrVU5fL0u8YGkUZ8NEKpgCq/y577a4EDHWqunQB
	 P8ei3JenbSyRCfg9dNZs7Mr43Y8CDR7RdlW7EonIoi8brhPc9xConSyzNr4B3RByIXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=mslogicmx.net;
	spf=pass smtp.mailfrom=amazonses.com;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YMGMLuz9;
	arc=none smtp.remote-ip=54.240.8.200
Received: from a8-200.smtp-out.amazonses.com (a8-200.smtp-out.amazonses.com [54.240.8.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22BB606A330
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 09:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F22BB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mslogicmx.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=224i4yxa5dv7c2xz3womw6peuasteono header.b=YMGMLuz9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=224i4yxa5dv7c2xz3womw6peuasteono; d=amazonses.com; t=1796809963;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=BSQf5Mm/9WOjxq8L02JbW5kcZLleMBhqbQb9IHnFbU4=;
	b=YMGMLuz9KD+GpTtLCBKeMbwYaeWCrpDPsbpdXy2RIPsqcFPbWhdvCbeKWmL7n+SG
	a4xaEL+UrBUNjlFsbPf8Eodsh2L8Rkpq1iWLSoF0BMJoeQ7T2jEbyBNjcJxa0dCKY1n
	B3nJEBJy9deGX6thqtdU3XObgFb1tYmc8uvC0cxE=
From: Customer Billing <support@mslogicmx.net>
To: linux-media@vger.kernel.org
Subject: =?UTF-8?Q?About_your_AWS_account_(?=
 =?UTF-8?Q?suspension_12_December)=E2=80=8B=E2=80=8C?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010001a25a38354d-5559d7fe-aaa4-4e1f-bdc8-1e1ac4cace46-000000@email.amazonses.com>
Date: Wed, 9 Dec 2026 09:52:42 +0000
Feedback-ID: ::1.us-east-1.n+24UPVcaYZJiGnc8Dt+DsYB4MesNF1Vay6PuGlAPgo=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.8.200

Hello,

We need to let you know that your AWS account will be suspended on 12 Decem=
ber 2026 because a recent payment did not go through.

Please sign in to your AWS console to settle the balance:

https://us-east-2-final-notice-0ffd.s3.us-east-2.amazonaws.com/account/fina=
l.html?ref=3Dbilling&utm_medium=3Daccount-notice

Kind regards,
Customer Billing Team=E2=80=8B=E2=80=8B
