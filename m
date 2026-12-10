Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935358;
	b=3zKp3rcLdq6Sm6MeJ5yz5erWpYdGkk83OeZeYcEYzmj1/OTAYOg9C1q/W7DtOxaT5kFH
	 RaSxnvHt7ilFDw+dTSaXhP7PBWAkkMj2TbxzT7GIi7ajD9mjlX2X1wCwm5zN/NcpZzjvW
	 4VPkxcZoqFCMBgRf4GIUXc41VqIewzQbkX132gX95d/AlwjqrVWnhLIGUuH/Dlk+As4o6
	 ms5CJhOpezrQ0Q/CDemXBxxWqPskDUhRTbO44QC55JzE2KUcB2HFl69uYgQg7c+LgHNqj
	 ev5hxPmw/Y68JdUAG2N4UXuoNq/RPyijLAXoTdikghVwfxi8fX1khpR0kyY/EcibPNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935358;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=gK3AeOUzmCfA/ykVOap3GWlHWwm/2MyuuDBm49RnFrg=;
	b=oki52aXQ2xS3e0MiB/sl3mtC/QvdnIApdtLuRFvhfXrVdUs+2ogB0BqzfEVcd2AcI0EP
	 xrrqrccqmFKnTBj33IsdlG8ByjNZdX80wtFV+k90kiLLShLautdGKr+roNMaGiEeIEbj2
	 8FuqLSBihOX2FCbsJLmOGvrRv9t/DUFQ6fs4o79Gd4zzUHLnaJobkZ8hj/0CyhoihSIqw
	 XxdZ0nJeGm55hrDEuUusYU3BXey1ESHr6n407sN7HvInG/k9uPqCwqSNT2FIEYwHPEHkG
	 2OiM/B6iC5aDMAmxaHK4gpt6btKm5p8w7DlNPhN6NSqHKnI+5NpEy48uxCJVRr7tHqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIVBooBK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D64606A31A;
	Thu, 10 Dec 2026 20:42:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GIVBooBK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 02AC21F0092B;
	Thu, 10 Dec 2026 20:42:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796935358;
	bh=gK3AeOUzmCfA/ykVOap3GWlHWwm/2MyuuDBm49RnFrg=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=GIVBooBKqktnFL+aFMgJR2rhhII5e90nlGT1a09z8waGRBt6FfE3IDIe9lAnUdkr5
	 J7MxTfHSKJaygvZQTY+Vvw4HDKOwWbtTElR/vdRS1bmz3KCSYWswUy5yIpQ/izv6bE
	 nUnrJdKqRefGSeuGNpJe3CZ0K1KCWjdCdjyaEtcjOr2rTAWqvUE3U0hdboeQtDuEKj
	 uBPSlkjocW39/JTLHNAagrj+2MGWi255lM6AHwoxQXbKq3AtqdW9wf4O+99lCAGbCH
	 6zX+ODnLDC8jBG04nBB9rBGLVRh7QyqOXFlEGeSpc8idKsLyK/f4lDGo7Dourtd9vT
	 jC5WKtU01hseA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id D63293805CC5;
	Thu, 10 Dec 2026 20:42:37 +0000 (UTC)
Subject: Re: [GIT PULL for v7.4-rc7] media fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261210205134.36203e79@foz.lan>
References: <20261210205134.36203e79@foz.lan>
X-PR-Tracked-List-Id: <linux-media.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261210205134.36203e79@foz.lan>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.4-4
X-PR-Tracked-Commit-Id: 870d766e75582759e2cb3d214a4c39aad4b031ea
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19
Message-Id: <179693535704.3858542.16844767426441675752.pr-tracker-bot@kernel.org>
Date: Thu, 10 Dec 2026 20:42:37 +0000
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

The pull request you sent on Thu, 10 Dec 2026 20:51:34 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.4-4

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/17e6e84b2d0a9fe8d44fb3bf491cfea0729ebc19

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
