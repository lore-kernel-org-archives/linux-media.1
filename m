Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798908869;
	b=D/+42TVX1HTpQ/jWWPlkDbOUZHeKW+0R0mhKiVRQJil74Why1HzDPWLnv6DhiCAkj0B8
	 pqUg7oBQ1z4sBA8rfjlGejzVv3i6dJ9c0PMevqZtMPodJyKfDo8t0726hkKWDB5qx8vIP
	 irgezT3eUY226ZjZt4xoSGQHNIeVIC6aKY8KyofMmyfcdiphF/0Gf24T+JvAY0BoLF+oV
	 +4eH72DvI6DQnhWgNLamCtKwofOQEcYwEiHjPPdQ5PFqF2Uf4zd+YJUt7jjVTSgd6phYV
	 NMAYksUJcSgOtLk8zp/NWJrVM9Bda+ysQSWqrQWOAQ/+o8dmW2SJtXmgCCWVStwI6bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798908869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1zou97NxUhHz2XQsf2sRnfOlDa4cGmTgbhOWZtaXXkc=;
	b=1X6Kq72BUSS5QltcgXaNQvIn7rwV8b3s/3xGMNZ1MVwTnbzX5XW5bgWsXv2ed0U15Qhx
	 n7O+Ll3Z28KPwX2BmxHbUczhjHLLuSOHEAp090GTK9gS9bspf6xQzUw/tbwt6dUD1xioI
	 Maz9lTcg68qTIUP8Z+tZ5g/fkuioRMZ+Q20acxXY/BZa5GHI6GS7mIvBa/p6sNGHyjxoC
	 1PwbTmyOXNFlHKrOjAGVXngXqIwOGbSIiruUFmJcpXBAN8827WAPdOdiMdaWOi2lOTUcn
	 R1q6xRRNEJZY0sBFtG9IEU9B2s+wdka8pkw9b0wjAf+XR7AqeVi0LtVngszZ0hXgpvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tamBnS+4;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37060606A683
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 16:54:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37060606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tamBnS+4
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b9c1371301so4349458a91.3
        for <linux-media@vger.kernel.org>; Sat, 02 Jan 2027 08:54:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798908868; x=1799513668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1zou97NxUhHz2XQsf2sRnfOlDa4cGmTgbhOWZtaXXkc=;
        b=tamBnS+4slIGD1FFBHh67eEaw34C5/01bBaEoeJRUpKTb+s1NXtIsafB4NuG/M80aY
         cWjL/euR672XrPpTeH37k/IZ0FVKwX+GnO/g2Ttcj3cresh9jgzWjhBkGx9HbarpmWEJ
         Uvl+NkX6GySucPdt6WAlMJ2glPzSRgsB9p2jkvMHWRcrRCuZgrjHbyxceXItJuRAGtOO
         5XlB4MotaYkd0AwqLBb4+TqrfkzBDml0QI6u7eUdtMh3P5XqztqaeTXB/Ar2PB264avW
         nuBj8xj+8reP82QZ2uh3YUx5/Ev38tvare7/+TAl7eN8e/JF6GAXjZIJ6GRjWfIvKBMo
         KUlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798908868; x=1799513668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1zou97NxUhHz2XQsf2sRnfOlDa4cGmTgbhOWZtaXXkc=;
        b=atXYXZRHxjt+RDn6nFfwOEqtz92yY/Pv3Lde3S/bcFxm8gK17KaC4qUWgNoeawmGot
         vgzddqy/texcdXLL6cKM1QNWQkAmYCm/Go/bW0tUFe2rSVaRirn8ypuNuK1x/al+yeBn
         W/pHNGKFPvIZItVS+oySupu8qOVJ7hOMPLKXUGPU/GFypkp/v3zyNqLz1UFiwWuXK7fv
         3qGKcjY57OA9MfwW1zlWhR1RzF3ogMu6Ym7Xfg1O5dBhW1egonvC9NGqNVbrzOYAhu8D
         9r04CFHqPMbYcQLVBxx+h05u/WAUb88l5B61p49Mg1yCqaAgZUcKO5fdTmU/mcpA6Gft
         ZtAQ==
X-Forwarded-Encrypted: i=1; AL+hErEXOEkEAWRI//JmoV5B//WQbkswTUCfhj278T5nJOhgoObvX7N1pXJC8VXcxNFFFu6NdwJfrr3JYwTfpg==@vger.kernel.org
X-Gm-Message-State: AB4q+uHdRm8dO7Vd0JmqcqaR2E7CE2tmwE6OcQW7R6G0c+bn+1hEDLI7
	M67lANmqA2854nZ2nIIhmi4j5d786QT9pOQBopu0HjYoapS601EfsPIxFqZaoZLY
X-Gm-Gg: AZFdTZcygW/VVdQZciw0fvF0CyyANvkD14htzd5fsTBv99UXm5zUBxxaO5s9/jDIrHP
	Ckmk+2NHELRKoxCD3QahpcTF0dHPU67G9iWUj9QKWxHw03aN5W6/AOPaQ4m35xO5pnPJ2Okd4rV
	I4/5/kIErVMJjoJtIoHLFmtY2dBwZ+nZ0eaRsIDLJ+BY5BMFFwE7D7QtnvCmqpB6RvK3Bf+R402
	JsT3DxqnKR7oQuHhFLlkKlWF2uApn1AOo2Wx0Qx6lEdIUQaU04Jy66DSRRxlGa+go7iZ8DqfF5Q
	yv3riGdQiHOPOzeyz/2ijoZXMqkLiAPhHPDjS8vdcdSacXMFmwoYQYDWh5hANTbxBVcpZpAMCzL
	+aabh4cgzHXBB0+W+fDFQclmpguysRacWPGNikcAEmHGxeyWAEt0icSFAgvyI5iHkdX6xtXIUUA
	IjM+zoLjU9TSyOpnJY+W5CYD3HscHcnR78X4QP4ZXTs10wUunhXID4PwSNZXkUma84xd41Vyywr
	uamD8mV0YP2Zq0Oi8ueEwm8tARjKW0YzXCTZev9zYOtPOxEGS5bOrDK5NiMa6JaHbpRgS4kWd22
	/UOJxQ1be5Ul6V2JaxMzAy/Rn6NAJ9NzHrlFkCwsixmnljDeCDWkrlIZar6zCRFXMub9lUvPiAm
	Z3+eoul4xfu0zZa5h6zOOvGjnTz6t8lAwEytEXWNaD4uveisKm4CsCo8vVPUPPN+cdXB4kA==
X-Received: by 2002:a17:90b:2641:b0:3b5:a01a:2bde with SMTP id 98e67ed59e1d1-3bbbb487c6emr22827731a91.20.1798908868480;
        Sat, 02 Jan 2027 08:54:28 -0800 (PST)
Received: from iris.localdomain (sangam.nsit.ac.in. [14.139.226.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460987c5sm30104215b3a.6.2027.01.02.08.54.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 08:54:27 -0800 (PST)
From: Vansh Kasera <kaseravanshnsut@gmail.com>
To: sean@mess.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2] media: rc: ir-xmp-decoder: fix divider left in nanoseconds
Date: Sat,  2 Jan 2027 16:53:53 +0000
Message-ID: <20270102165353.529-1-kaseravanshnsut@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <azkUA85vYjZ3T4CV@extorris.mess.org>
References: <azkUA85vYjZ3T4CV@extorris.mess.org>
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

On Sat, Jan 02, 2027, Sean Young wrote:
> I am wondering whether we can simply remove the xmp decoder, noone with
> real hardware has complained about it and the issue was only found
> recently with LLMs.

I don't have a real XMP remote either. I found this with an FPGA that
sends XMP signals, so I can't say that anyone needs the decoder.

Removing the decoder is fine with me, and I can send a patch for that if
you like. If you'd rather keep it, v2 fixes the divider.

Vansh
