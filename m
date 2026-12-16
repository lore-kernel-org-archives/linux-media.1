Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399917;
	b=zr7vB2tX6Vf3chof3SpcTO5EYikX43YPIAMOGvW0XTBuRQJam8IbeOmEeJPYNB2KsmTW
	 F2YiiZpRrrCLLGiG71W+VY2W1g9KEwawUO5lligSjC/9FSB+3L80Q1lsUew5irMYzuZBy
	 EUTba3qLN+MVlau47ao1hqpKFAFFdmkaoomNdIGlyZrIKPzdEyqbTrOBS46ImkJ7Hn6OZ
	 0+Gc1k10NB2xSMABobTvgtt6C0bV4kwNsL/LSwNZhpVzxEVFSSwoxb8bVAtXzowwhTLe+
	 db216owDS3UDd6JlOyz0SyKC9RdZhAl5gJH3WN61yReUv3ZKFN0kGZLWaH3Awjqh0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399917;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:X-HM-Spam-Status:
	 DKIM-Signature;
	bh=QfVUAX23d2C5almoyT/dK5xAUkrTmRlwps9Bv8tqKUg=;
	b=Kd/Rf7uMOqXhnTL5JjSvOk/Of59bAaVnrEt/ETSW5falREf0C9ZqRKqtp00EBX+iM9fz
	 UtlNiSiBwS2MNPE0FCDm0a4BQZpxRB2H5SjJIbKFwP61MHfomb7NAtZVjo5qv/vM9AWvC
	 Sqp5NDakbeDBDZcAy68/rjFMrxdlyyT1/lKvhTt7rHzjeGz/lwL6HcrGGHdxMNtHMU9+k
	 06HYktwUYdKUeTMjIZ3iivBxIfxXGrqQPcg9O6K564CwFmWYSKQI8qx+Vb1rY3kGxfb1J
	 UTzgyVVrGTKIrb0BHPg+ATh6FvmptKs8bBVU/eadatIb9E2hK2LSsKv5/a1hWMFn9xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bTZSb9Wd;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2056D606A329;
	Wed, 16 Dec 2026 05:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2056D606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=bTZSb9Wd
Received: from LSSP.. (unknown [IPV6:2001:da8:7001:22:2404:16aa:5fc7:5f39])
	by smtp.qiye.163.com (Hmail) with ESMTP id 711adccf5;
	Wed, 16 Dec 2026 13:45:09 +0800 (GMT+08:00)
From: Guanxin Li <202635561@mail.sdu.edu.cn>
To: andriy.shevchenko@intel.com
Cc: Guanxin Li <202635561@mail.sdu.edu.cn>,
	Dawei Feng <dawei.feng@seu.edu.cn>,
	Hans de Goede <hansg@kernel.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Sakari Ailus <sakari.ailus@linux.intel.com>,
	Andy Shevchenko <andy@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-staging@lists.linux.dev
Subject: Re: [PATCH] media: atomisp: Fix scaler descriptor leaks on setup failure
Date: Wed, 16 Dec 2026 13:43:15 +0800
Message-ID: <20261216054506.328504-1-202635561@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <ax6kHUr8x8tZf4Be@ashevche-desk.local>
References: <20261213082129.1503588-1-202635561@mail.sdu.edu.cn> <ax6kHUr8x8tZf4Be@ashevche-desk.local>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-HM-Tid: 0aa27d6213c103a1kunmc44d8b98218024
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTEsZVkJDQx1CS0pJT0NJHlYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJS0tKQR8aQ0FMS0tKQUlJQUlPS09BSk0aGkFOHRhMQU4dSE
	JZV1kWGg8SFR0UWUFZT0tIVUJCSU5LVUpLS1VKQktCWQY+
DKIM-Signature: a=rsa-sha256;
	b=bTZSb9WdDyPiBiG2lfNn5BCzqxCMBfQzJ6YfN35ue7IRgi+NnUvKxPAKrQsDzxrQtSUNDDZZMjlKuC3MHKztWtOjfwOSHZZ47ALw50TiY7qtfkaK0o2y8SJfP/J1lfzP+7TpjVSD1WH2Fc9rPQzfW24SVX+xExoYrHdVP2ItQRQ=; s=default; c=relaxed/relaxed; d=mail.sdu.edu.cn; v=1;
	bh=QfVUAX23d2C5almoyT/dK5xAUkrTmRlwps9Bv8tqKUg=;
	h=date:mime-version:subject:message-id:from;

Hi Andy,

> How did you found this?

This bug was found by an experimental static analyzer, followed by
manual code review. It checks whether callers and callees have
consistent cleanup responsibilities on error paths, ensuring allocated
resources are neither left unreleased by both sides nor freed twice.

> Have you read the title of it? Doesn't sound right?

I rechecked the history and found that the Fixes tag in v1 was
incorrect. The affected code was introduced by a49d25364dfb
("staging/atomisp: Add support for the Intel IPU v2"), rather than the
later driver-revert commit.

> Can you fix the rest of the cases using a common goto label (say ERR for the
> consistency) and add free-kind calls there?

Agreed. In v2 I routed the post-construction error paths in both
loaders to a common ERR label and placed the cleanup calls there.

I will send v2 shortly.

Thanks,
Guanxin
