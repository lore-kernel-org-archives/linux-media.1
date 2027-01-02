Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798907423;
	b=wQXhCTSeBrZeRaR+f+LyMIIs/B8T2s+JnoQqiXPVct/3uXcIRvSQ+VOn3mPKev7nGCV7
	 eSASiFRsjtU1japtA07Sn4Q51srvw1Q3M7nTHbfSq832aUoH9XSFI+eEOWOkcbFa477u9
	 UChYahoPytGx8WCQ8yL4T7k9pq2mGwP+i9Rv7zSNGatjb+nT6MTWx0CV43znksm/5v1o4
	 iNG7f/6+5t4rZieXbPsTFQuqunkwWfCwUy9PfSWxZ0aeLuCj3fvZimvfHCpXuCyqrKlGf
	 Lz4UkVk3FKKfGLRtrDCypysrwDJupOhPzAPvjwlraFmyDE+yaHGYDlchI+Cuu94jGxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798907423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=eo1n1SBTsSecziCkqoDh0bMEIgtx45Pbx0R+kar3Jts=;
	b=bHmFkzzFXHvFX3by0CwTCJj5fvu5tCL596aWjtvsV4iuGYOw3IPEYSr8picOkmKFTYfA
	 0ZNE3Bu13flrbvxGr6Vmv/MMe40JO70nbjCrL9NtdllPzPJpJ0vwWEZ8X41S++A1HNc2n
	 SkBu7etUjKzdF/6CUf6GVKtXao1tuDaSqN62xheKQ7AlJ5LLNUhHZzlTri3i7vZASVqxh
	 DAolABUDxFF5R6bQEeNt3kUS1NMybH7DbX6YiHhYTaC5RcWGgb6SF6HymYVoKJtwxHMs0
	 IbFmelimKZmW6koZX0N/PALM95mK5ZKWIz8m0P0/nQOoAZ6lawka2AViKNH0C5j0ZMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ1GtBdJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B029B606A689;
	Sat,  2 Jan 2027 16:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQ1GtBdJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7161F000D3;
	Sat,  2 Jan 2027 16:30:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798907423;
	bh=eo1n1SBTsSecziCkqoDh0bMEIgtx45Pbx0R+kar3Jts=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CQ1GtBdJmiyDNbzzQmKPTL9RKMB/FaTClXme7V47TEgWfSJo9ueoEFdKDJF04OmYb
	 RHTDy1nNuBHS6846MEZaOiY96jGsSqCFJIIH/K8wGmxlqOUL1o/LHRsowCyj8e5nzD
	 pc67n+jK+zdOi/5wqnx3/UWFCqYd/EhYRUgHeCzC7QHkJ9xTiCFdRw8/M5dJIjN3tR
	 WsOE/wDCBgpRTzn6xV7KXMmB5zyXmUasg9CGl5QPr4X1oir/Khxk7N0aLBKXQOalGa
	 8xupB4MibaAbYB6VP4DxEHTyNeEYnJElDZkgircYYCLa8AwQ5kGSIxwZ8xf+Okddto
	 3JjDyIli2vOwg==
From: Sasha Levin <sashal@kernel.org>
To: Jiawen Liu <liu1298662399@gmail.com>,
	stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	hverkuil@kernel.org,
	birenpandya@gmail.com,
	dickson.wu@certik.com,
	linux-media@vger.kernel.org
Subject: Re: [PATCH 6.1.y v2] media: cec: disable delayed work before freeing an interrupted transmit
Date: Sat,  2 Jan 2027 11:30:01 -0500
Message-ID: <2027-01-01-1-daily-reply-0010@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101074558.592-1-liu1298662399@gmail.com>
References: <20270101074558.592-1-liu1298662399@gmail.com>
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

On Fri, Jan 01, 2027 at 11:45:58AM +0400, Jiawen Liu wrote:
> [ Upstream commit 0fbd5c2327020858c45b2d1c65775d64cdeca523 ]

Queued for 6.1, thanks.

-- 
Thanks,
Sasha
