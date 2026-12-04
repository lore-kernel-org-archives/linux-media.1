Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391120;
	b=BTuc+oMbaxnqOGvSbKi3zVemefRoIq9krCM0ymAGcbGJSwyoBLVq5MEnqaXAzS4INiYZ
	 hDBgjrnSV7j5VoGtUH+h0W5UjFcF3DlcYerHkYs8UXfzvp7iLdITvFHjK5kScvFDTT9Px
	 6ZSWoEy98XBVHCU24v0uwI2y91ggjQSxgX3vV2ZPR0P8dB+BkRSDtNx3vf6mkymwMhYDr
	 tiBvN7lZNTNdN6o/jsS07IqSzoN2f8Ppd9f/GNNtp6DuSDQnAHrmYAVsz6+HNq9MU3Q+W
	 1kEQhAS/TlCeNCn5ljK+jz4hyyDY8AG98Xt3IIPikWUYZk4VbSCJc4IKHctxhJKgmVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391120;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=eaohXc+k5MG8h9SmE6+O4T3GtjMGnQCoxWN/D34HjdA=;
	b=vo5rZxwRpBRms19YBnhUvpe5EO+hDTy3Xo6TWLYc0kSNk3ZXuSp8h4u3ufeCMZDgC/d+
	 ZJCLa/wvhZdVfp7+gNdQTLrU4y1k44AFxo5u+RuOXNkllpN2hFPUBJGoreBR3LB5L1Z2E
	 OXJdQWKI15NuOTj0nbjP197RLwC4RZcnOvrfPqtCjjroRZMREKh7ABBoR/m4y6OskQriB
	 uBNUS4AsBdjvObdogQ1A/UOPNBllVKYS8UYlNhzHbHnMuVnE+6OqefXx4UcjWPxsJMoya
	 bm/1M5lyRS+rNFLKx7qtm4X/ihS5oVSDk9iK2lDcctkZfGaIauCNidiMcYzMH3r9dAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=er6f9VbJ;
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEB2B606A333;
	Fri,  4 Dec 2026 13:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEB2B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=er6f9VbJ
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 6fc2e7555;
	Fri, 4 Dec 2026 21:31:54 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: hverkuil@kernel.org
Cc: mchehab@kernel.org,
	hansg@kernel.org,
	linux-media@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] media: radio-shark: Unwind partial LED registration
Date: Fri,  4 Dec 2026 21:31:50 +0800
Message-Id: <20261204133152.1956324-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa24141167d03a2kunmbe8a9722448dd
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSk9KVh8YTRoaQk9PTE5LSVYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=er6f9VbJoHEd8HAo0kMwEUbgebBfod/5pt/N/ffN90jh2hHfWupZyv2p9sg1uHvKxRht7dBFjoQkCIoNEzn5Vks5StueqecNpSo4fO/jW90krr3pkG77I6AHo8KPSFMftUzRKs6PBObRVdHBy6v6CwWF9duO/SugfvSn0JZ/q4s=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=eaohXc+k5MG8h9SmE6+O4T3GtjMGnQCoxWN/D34HjdA=;
	h=date:mime-version:subject:message-id:from;

Both radioSHARK drivers register their LEDs in a loop. Unwind the
registered LEDs and drain their work when a later registration fails.

Compile-tested both drivers on x86_64 with LED support enabled.

Tian Xuechen (2):
  media: radio-shark: Unwind partial LED registration
  media: radio-shark2: Unwind partial LED registration

 drivers/media/radio/radio-shark.c  | 5 ++++-
 drivers/media/radio/radio-shark2.c | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)


base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
-- 
2.43.0

