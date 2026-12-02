Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231231;
	b=rQP6fYM2IJHBXMibsViMFi0CHxVsZV6YU5GKOd8CNBivZwPh3Xe+2c/eT86BRDw+PTEF
	 KnAjCxjpJvznCMizZZNdShXi1a5pO/GfdPTkDlGgbGkf/QlwPvjgPvS8yHFpBOhT7PKmJ
	 Nz1Y6POtwKmbfQ6ASCenKJqxSjPL9ys/sPryamnrDRKvaLVBDoNVF/q4hF/xXFA5hu0eK
	 SImt745fFqrArtvDt1NYiXcdlREQYqFqxIdFjEVYMwRAqlumLiukkAeqcgKq63QYJ0AgV
	 750/sr+88D2IX+IX0bCH0A/4PQoIf2BoKxN/niY4ofosVL5c5gVj+YgosRO122eyJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231231;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=0Og/oVXJy6SS6FojvlcSQDnMiXOqkk9XXwiSi+S8BTI=;
	b=FjPqs5n3mWTKu5pJAOo07Fes//IOUVKEZM6ClrQ4LP0LmLKajMK6Iod+cP4R1FJiZ6Tq
	 RbKhytkXgzmg0w/FUoL0Ch9zu+xcM7PF/lhgmwISKhHw1YwpBC3F8txsjZrk+1mHaRM/9
	 dIgqjR2sYoy+gMJ1QVmW02K7su6rEmDDVikbzBzPSA51sNW0dz4QaMrTTUm5x98q5dZiB
	 zuHe2uNcHOy7TAaYozaGPHzWooVsC6QicKsIAd+SuTNJC09gxsKg398WgSfNnhZqCk2o6
	 iccJbaIScjfF7dJv0tHnSsij1QnPD6C+mldiD9nbyCxFUGF2I+B6cxpNhAqenxlKWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVO9NqcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E5A5606A327;
	Wed,  2 Dec 2026 17:07:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mVO9NqcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4377E1F000C1;
	Wed,  2 Dec 2026 17:07:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796231231;
	bh=0Og/oVXJy6SS6FojvlcSQDnMiXOqkk9XXwiSi+S8BTI=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=mVO9NqcT+lqeAxPLCa7jNoD/9+W3dE15uoYlXHbTQqhG+7q6WE0/p8DfqT7zsumHD
	 yOWB8Tn89pJBL/oAGgg1HX8mCYm3vm8AN60uzk/XVEMF0YozF1nrMuKqyWAmweIK+p
	 LQSRIySsRERoRJ7StA8emiQ1bb5Gxba5e/EtbYZFmGJXjKGkGQcHGy58yJLEprr2yu
	 QxmNBeLrh2FkeGkXG5ryTLGOpxoiHSZVCj9HssljpIN45tdItzn/ekr2DjhrBIzg0f
	 fXaqRRn5GCwZQ5B7SiWlPWFVzs1NYG7h7FWsBSTzb1d1xgoXpC/hyL4BU+s5NfE110
	 7VKB8YAp9wp2A==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 349FD3808236;
	Wed,  2 Dec 2026 17:07:11 +0000 (UTC)
Subject: Re: [GIT PULL for v7.4-rc6] media fixes
From: pr-tracker-bot@kernel.org
In-Reply-To: <20261202011349.24f97ac0@foz.lan>
References: <20261202011349.24f97ac0@foz.lan>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <20261202011349.24f97ac0@foz.lan>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.4-3
X-PR-Tracked-Commit-Id: 37760be5a04b538bbd25099000e37d3208c27efe
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 3f963696da4447986959d4a25c2ed69433ca3665
Message-Id: <179623122981.2070310.2009245409373792184.pr-tracker-bot@kernel.org>
Date: Wed, 02 Dec 2026 17:07:09 +0000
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

The pull request you sent on Wed, 2 Dec 2026 01:13:49 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/mchehab/linux-media.git media/v7.4-3

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/3f963696da4447986959d4a25c2ed69433ca3665

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
