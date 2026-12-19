Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797696120;
	b=p75+OVs8o5oUcTWMXEaXfTEJVmsX8tXzkkMDDVOfNJksuFvi5q/lbkF8VrDjjwNk6Liz
	 siW2m439bS0hF2dCPdhLjW7G563Vxj9ekyT0+/p1FhHREhk5SubcQerhlzWcp8G909WR1
	 GtZcdqL8btWPJxem1yEBaZR3YuFrN56j1L06CYipGak62HL+7ywUamarxLGTidBddjxAm
	 TsmFaMdTLU5E3cRjJYNcl0WtMSXOtXxmxbqn0u8joq19xcxAP8epqucpJ0/+ZBHYSvqS+
	 XRdYwt4gHIuLFOR8cF+xv5CKfSzCathnqGjl9kCBB5WqSDAGQjaJ/Jt9/mO+scXRj4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797696120;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	b=3163QuLrN5JrhkfgvtsSwAFHxOnDQAffIm0cPxO+OqrRbzdgbtB32ISGfHWbtOooGvqg
	 wT+GBcREsU506YSgpxr6eJCG42iczbgMHvR77qPdDkGUdgTBg4O3hx/NSZxgVAUW3vIhh
	 Ym5GDXNp2ssvrVgDtTWbGhUCP/O8yoFhTnV3OzgDyJuv7C6758zTmNwD96xgFJCcT0fjG
	 2QaKV2oE+Xngc2s3hxnP0Z9kJgMvPuUDW9VR03YnLcbtXH/Ae67x372tsaBMBSRGA5mTM
	 +L/jJFc6lB4I2MlgfIioXrjpbUQ5yF2YA+iQojhDIzyrPQrZZ1bVnbet/AJPs1CYgwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWmMHuDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08997606A334;
	Sat, 19 Dec 2026 16:01:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HWmMHuDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05FFE1F000DA;
	Sat, 19 Dec 2026 16:01:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797696118;
	bh=kJtXp249ZZA82lslunS0oABssh7/r5Ct6+WPBqoYpWU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HWmMHuDHr1e3LfmmyyCFHboLn40Cv0dIbH6brhGLxxDyGTJXsWOqoFLMJOLD7p2+z
	 MVsu4SAe2ErVpbQ/VDTNBkE2zE2VRiHyUwjukJfWV/KTIKF2e1g5HAtKDeddTcWrkK
	 nxtkZLxuWrYyDEQZip8Gf5qyclzdbMvnf7nUp0Ss2GapnMSm/83cFizKtX0vE0z5R/
	 kFr65DHkR12iwZUt685p+8kO6AjPi7JzC7BC25f3aRPsxUGLnYpf7qNnTRmO4/apK4
	 eztnM7gFSJsD5isSmwfl400YZeX+4AFTEPhSW6mYMGooUB+V7ksTv1WFBcO0MKD4K5
	 wzDPkkM79RCKQ==
From: Sasha Levin <sashal@kernel.org>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>,
	Atanas Filipov <atanas.filipov@oss.qualcomm.com>,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: qcom: camss: depend on COMMON_CLK
Date: Sat, 19 Dec 2026 11:01:56 -0500
Message-ID: <20261219160157.4153481-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207002900.2387449-1-sashal@kernel.org>
References: <20261207002900.2387449-1-sashal@kernel.org>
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

Ping?

-- 
Thanks,
Sasha
