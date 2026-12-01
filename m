Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113602;
	b=ZX2qf9s7sBcv/SGph9jKfNIVmsMzwAPXA+glnAum8L+A24mHuFNnKreD4O/MQQv+23rh
	 MkV+0Q1kdqC0bF3/8jIy75/BXxXvrcp2waweBDju1CGMxbbpO5DVZbzJZ7XTcib8k/LPk
	 6x+EmMevFhgg7syT+4PLV5DJMivbl2iDtHH62T1208SjtomPTbRYAi+iOZkoA7IiMjBAp
	 41iNK3XRnJp8ee70g+CxZIsBGVvVqWUgfFoTR3w8D6HTTrn2Gg9wsNbEmu7pUBfjgAtwO
	 N4hrW034E6kvx+oIZKMaRpiEBxgkWLgLcpXUoUQLdnZpKAO6DqIEHvQ5RsDAqaOtYGQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113602;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:From:In-Reply-To:References:MIME-Version:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
	b=bZA7VpGVaZYHrzysLUCLVfZ8X9QYjkxDRipoGtnEGv3KIy2RoGPpdW4DRjQxJfIZl+kp
	 yWAJpz7dFPPcGRyCdyYVvxfGn0VyAw2hCai7k8pLFGkhvxjiXp0D8TlV4zXTkE/w3oAhg
	 49uN4eYy3kyn1afkbhBZ15DbpLzN5/b6YRWPJSkPlwaFi+xyS6+yRHlzmCWBrXtITOpz2
	 HHIYiYqTy9ES2cQo/hUM3/OcgBBGuZMAY8IrdzmbNIoNU3umaOkANKZfwUXShKY0lPCA5
	 bpv+iJ3J13A32FfHttXsSHns/MtbrbxshqXM4zMFconef95RjtNZBRRlEd5XdiAYdcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2GKPUen;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E735F606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 08:26:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E735F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P2GKPUen
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6ba12b00c76so11666205a12.0
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 00:26:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796113600; cv=none;
        d=google.com; s=arc-20260327;
        b=qCpUiIzSSMuGKCjoWArMk6kKqN0cmDEWpyzfU6z8bFPhXPaRCSB1DWAUlUB2HscoE8
         CinmiUviPkPN0wLZwqC5V/ljV2BrcO5dE+XBVpPzS0/BNpE3nRNiCE8kZPZMhxOTbuue
         ZFce8tS6RDdExaN2fGM9Vjd47NHmlL9H7I84v/W4rASAe4sZB47B3VOQV2CkOUXvNLwS
         oY8UF36sT6rZEbMZ6Itc63oj51KswGAE8NQzooCXyODI1XrEWy8OB1gdNp2JWK0x1gcw
         dkr9UvQhnA66a8wOuRXAA9mlzqhDyfnvN2+51uF4RS05RYtfL2XO+As16mmjIXxQ3Pry
         90CQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:references:in-reply-to
         :from:dkim-signature;
        bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
        fh=rPpJnNK5TFbPH/jiI9HWYu1ibZQS5gn+D7wMsTD3688=;
        b=Eh5/rH8I+/eWMGK6zxIVfgQBc5J69ZNDzAPxJsXNIb3wn0ZIARWcQcygLLpv5dvG5S
         xFNjnTsdwtyvUZDIYzhDmwfdWpSbzkq7vXz1yzlHVJ413qYBP9A27CqKl56VVufgH+Id
         H8c+UEIRnGMmvGpJ8sSFymcIQ9IiHnx2GTMfl0FAt1G1YIj84e3S9/Q2cem2XGITOV/+
         DK8IS2caQY4S70d6PThW2LQE8T60z/lHG7BcgcD0VFrxdubqsEZjsNhqW9+G7mggvYq3
         anHNYkXnVcX7fjC0PRq5bTAUISS5KOlrXVfCMN4CIbzB5jMI+Rp3Yk37fKb5sq1IZMpO
         AalQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796113600; x=1796718400; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
        b=P2GKPUen0/aTQ9eIJjxZT3uVqqk5gv4iInNF3hIID3JBMD9Z5ZkWpZKSUqvxrJXCoE
         4tIjGWuU89vs2uFtIJ8FuiCfnZrUyTZl+6+sm0FBZJFN/jzZ9a3F5aGjtTGmvnx+9k5s
         OIxThUbgNPHCgqUoiA76ElDUfU60/udHkcrjuuNvfdWNvOi21/wL/arwwmvFldWsiZAo
         vf57AGcIbeXIWPODeDuS4aQ/UnmVkpbqtGD9qoEyj8ig7qV/6QzzZhv0SkvSa/cBGtp0
         U5WrIpGWzVD8Mi6guS7gOjiVnU13JyEYlv0WO7jdf/FReYX4KxW4n6wXQFd0UnluenDY
         vnCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796113600; x=1796718400;
        h=content-type:cc:to:subject:message-id:date:mime-version:references
         :in-reply-to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bMtt1uIkqRuCApeEpS348RKIo2DgrUoCQfcM8Vhljf4=;
        b=gj+T/Ar1gZ7+DuWN8z7qn8/pflqLVSgWUkHXI0DcguOxvk5HaGECxHbsDONIiLbHCy
         KdE7OD1k+VV+AwhRHnDxdq/i7LH6ym67ZPZlPX00HFG3cefXN+9YY9jYf8s0sTxn2qkD
         1R2DvfTWy2sdW5sNkOY05Gysgz7pnKmI2VkfmTNLPXXIoYpYmmB67p3viSEmhFuUJrFh
         3+GSUa7XI2K4/oQnHqRdmaUKcYuDh877kzCIQ/yV5C0h00cYR7TlYD6VQFGz0YKE3I6s
         IutOxJHVC2aXT1u3fZo9yHonEEOQ9jDK5voXogYEdQ1V+8W5pFNp8vcxljL1T/Oj3R4s
         CKYg==
X-Forwarded-Encrypted: i=1; AL+hErGnuFsaSY/SS0jxzxj9TNNV9Z7KT765JP/spWz9PovSVYSQlUApnRlj4IWQ3nss/tgvcpfSisxTnZxEmg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9wS+uYErv6J0gjXKBas/ynHS6BePCqw6F34mKtJGLEfrSky5I9
	53qNFQVR0TKRBzGU3BYMwK3JMxLOsZqK6zyfzNox2I1/chMFMD4sdTZx1HHtxm5ykKZKDyrUWtq
	nzKMJTeWS3p4BC1u4OHRh3tSsPEUzb14=
X-Gm-Gg: AZFdTZedq7SHkzFBiuUNbWiBAo0X4PBdBzGP+ETFwBnhCsvxh0x+chk8ERdTtMWzcAZ
	cRatg8vq9YffFHo5eq+Bc71D7faZ3FwDg1E26ZY+Sr7fFHS3H8wjLgGC2Lxe7w3ugnxmaduCpsi
	IebSJoI0t87M/5Z5bEjPrDM0rkpsHWBFaQe+2hgVo/9uhUgdcyK0W/nJOTdJtIjTyE/w1wyQiBX
	sPcQqp7eKpalFe5XYNGcSUnhdMZsDYLC4tcgbD0Vd+7SVybmBfAbvtjUfj2ZohKBLO8XFQUk+Aj
	wlQ8Fss1b5lXYSHcigxZzFWJo8S6RaTFf0mvIp5s7ZeMtomuMFzrDvwNff4UYZmIvjEfa3WiQXy
	tweVO2g7fTb2A5fH1s4MY6jTrExQ6HkLPbZz09CAe/3FGfZpETrOWJJ43wP7uk3eV7YCAiKA2qG
	mxQ7vYd05blydGWUJb7yy4rFifdh5b8iZd5QyFA9hsfvOiRytQL8877w3I4Q==
X-Received: by 2002:a05:6402:501c:b0:6b8:afbd:64e6 with SMTP id
 4fb4d7f45d1cf-6ba37edaf1cmr26324790a12.42.1796113600072; Tue, 01 Dec 2026
 00:26:40 -0800 (PST)
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:26:39 -0800
Received: from 889391355065 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 1 Dec 2026 00:24:00 -0800
From: Mateo Amado Ares <mateoamadoares@gmail.com>
In-Reply-To: <97a0a9ae-454d-4aa1-b78b-6bfc7e549c72@amd.com>
References: <20261130-isp4-start-stream-deadlock-v1-0-9bf5a6647ef9@gmail.com>
 <20261130-isp4-start-stream-deadlock-v1-1-9bf5a6647ef9@gmail.com> <97a0a9ae-454d-4aa1-b78b-6bfc7e549c72@amd.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 1 Dec 2026 00:26:39 -0800
X-Gm-Features: Aa3M54rgl2TEuWCE01hJ2QipdHUTZ4_fFaf_FbrnWUGozNqjFrTHyo3w68p02nM
Message-ID: <CAKpj6=i0S555MSfVRyLMGuFWOh+RNFyqkun5S6+52H0CaAvhgQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] media: amd: isp4: fix self-deadlock in
 isp4sd_start_stream() error path
To: Bin Du <Bin.Du@amd.com>
Cc: Nirujogi Pratap <pratap.nirujogi@amd.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Sakari Ailus <sakari.ailus@linux.intel.com>, Mario Limonciello <superm1@kernel.org>, 
	"Li, King" <King.Li@amd.com>, "Chan, Benjamin (Koon Pan)" <Benjamin.Chan@amd.com>, 
	Caspar Adriani <caspar.adriani@proton.me>, linux-media@vger.kernel.org, 
	stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 12/1/26 04:06, Bin Du wrote:
> Caspar Adriani submitted the same fix on October 28:
> https://lore.kernel.org/all/20261028-isp4-start-stream-deadlock-v1-1-babd80273148@proton.me/

Thanks, I missed it. Please drop this one.

Mateo
