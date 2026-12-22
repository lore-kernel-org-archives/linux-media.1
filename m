Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969401;
	b=SzWXgYxJ0MxrhULmFkT/4ED+Uyfr7Ql4GfQ9sYG/Cy4+Gw7Vl98NBudyZv/DuDWKV6d5
	 DoL9LjhecQcjfmidFq8u6Lwymoa3KZQjyLM/CNENoIXc8ogQtm7V3PhSQoQCMsJ9REyA/
	 VkOp8KnBIznB7zA1gBnUkceq63kOHbCEmCO7K30sj9A8xVNyHlZWfII3ADmdtgjanhBKh
	 T6yQNQpOJ0IqP/7RkcHXe13xAXl9RC9giYloEiBMl9GL516bQOo8STEq+37RGDH7tYCFW
	 TbDrQu95rBUaUPMAILWO9BqMmFqkEnDBOxBrT435pBgz1nTYJe7xPeCMEdDFnhsLQ9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969401;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=3D4PRWz3gz3KllLBPVEUkAbEFI8Aw6GwRXffPNg7oW8=;
	b=WBZ5+n/VvSAJPUyjLLLbOO5U6mE+rkUsJ/PmsyQE2xQQ1/58upOU4rkcuejMdFGQJb00
	 3ss8gCmaJcK3d/1RuAz12J/29DZUyJ5NzxlFMUrYR0CWPJS8A4tfUZLI3f90dPmD+PKls
	 qB3pErDXTRn1qZyPyGubknNW6TWp81BujSCwfb1YKXlhtfW0tjBLDbyje8PCG9okfT62F
	 JNbOncSgBj5hyoF5ipnjzdHZm0cFofZaLUEKqRkp11yaq/8VyPIUP/if/yfc580ffwlBh
	 lZnC3xhJK21otsSZf32zWRrLjkc3yBIFS9pCKZEDk/iOWMxkTiq+hlVT9y4LCrQ3zvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+hRqbZH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41DB6606A337;
	Tue, 22 Dec 2026 19:56:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m+hRqbZH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F10B1F000DB;
	Tue, 22 Dec 2026 19:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969401;
	bh=3D4PRWz3gz3KllLBPVEUkAbEFI8Aw6GwRXffPNg7oW8=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=m+hRqbZHaPJHLtg7ZDXFsXJxeIJL7+Erk+1DvUYfrayVIIsQrGl/z2YJjozmdsjkF
	 6C7ZffH2bCcWUqW5VVlxwoz6yroJdDKcX3ir4yJObOax+OxvZh7SoaE3cos8Yuk/UM
	 vC8riL/WN/reZhRwsO68jMFL2WVHk45RxzJQfAPZSoyYLHtN5zdJSbgqduI28UmUYV
	 jqPeCMNCn126v4EK4xmvq2gjQmZiI6vvkw+WIBX2TG3K/RhyRdCItFE8M4SsO4izEB
	 6RCNzU9G3oO17S/7M9dEfz1aoOVnR1/naN/IWR0nCpmrYuEzSihdVe+Au8DXAZOJyc
	 ieRD3igfQsPjA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 15C08380823D;
	Tue, 22 Dec 2026 19:56:41 +0000 (UTC)
Subject: Re: [GIT PULL for v7.5] media updates
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261219165855.4e4afaee@foz.lan>
References: <20261219165855.4e4afaee@foz.lan>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261219165855.4e4afaee@foz.lan>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.5-1
X-PR-Tracked-Commit-Id: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 36a892d0dc65d9e8720dba821643dd267079a54e
Message-Id: <179796939976.1166485.17175783388324281626.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 19:56:39 +0000
To: Mauro Carvalho Chehab <mchehab+huawei@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Andrew Morton <akpm@linux-foundation.org>, Linux Media Mailing List <linux-media@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 16:58:55 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.5-1

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/36a892d0dc65d9e8720dba821643dd267079a54e

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
