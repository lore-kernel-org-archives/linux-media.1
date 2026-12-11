Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014118;
	b=m78sSycZlBMuSLfx/02cAkrIYee6y0XKNtqwnvLvxkH48T8CEp8PoucTmZTRgJXSDGer
	 FuaHRNE7q72sKOeXC1DN45zwrYIpmAOkR7gbSVygeYfrMI9LyzxB55iXzh1QNCrAVkSY8
	 tGgAt2mRl8GlJFF6Vqu3fqIuzzELLN45/Hk52m1BW4dahHD+jKAym6pseF9IhLHip15tw
	 tKFPsqLhnbw/7RNnrP7M4ch++4z/kNhpWfjCe59SGm2bqPJTGAWWYdd3SYdkD+Vqqtejl
	 9P//ubtrTQ7g2kk4VOUZCcqjSb0/7uOM4mQst5YTNPPa5ygl2+WjUWkvGoRzNbVRbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014118;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=Q3Axam2YRZr+LanxBE+ZN9M0Jfgwy/XzJKDOPnf0w7s=;
	b=C5pWDL4L5zVM51rzjdxhl9vZjIHTt1GouJNy3ZbkncL1KNaknwMX1VbiBjCnpafqXK9X
	 AJ0ZFGzpXf7yp1V1tVIcg89dsQy2DKJ3VhpV3EBHfnUH4Hzdw2haUaWQ4RY06eqYYe9OO
	 OZoYBfFBdU/cZp5zm0L5myvrVhl9H1BVzmbon9KZnf5IXPYXZ3EL4p9Z64jL7uNZSqhbO
	 fiXxkJcQlElm5aTvp+z8Wk9NL3Wc4q31KHvU0mDRQ7P/5K2+lb2Khe/VAX5sdrio5AqUK
	 7vCyasXDhiBY6gvgdcuyyChM84nx8k+saEBI0DT8E67AGbDCIS5ZgJA6GWmpLcu2p2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="otfHV/Tu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21CB606A327;
	Fri, 11 Dec 2026 18:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=otfHV/Tu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BEF1F01568;
	Fri, 11 Dec 2026 18:35:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014118;
	bh=Q3Axam2YRZr+LanxBE+ZN9M0Jfgwy/XzJKDOPnf0w7s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=otfHV/Tu3U8hlJsnfzay/c0Ojpcd3lBcVssLwPayI5ctcoj21EuOM8GH47YgFTgBn
	 8oV+kXq86omlUwMNsOFzHCZvMrp0VR6XU4pz0N9CM+zzcCHyd8oxy9Kr9SH2208uQj
	 gsQOSdTPGLVERNcu2uuZoFjR5NEdAqaca2AefPpu27PyIhDRmxSrvg4rsznUQQ6y0l
	 p1Uqv9VYNN2b5S8U3LDngiSLicLOqMOQKVM7QjgwYlNm1L6VcdV+ZGUr+kgKccMdGT
	 Ut42Xpokcr+sWplWUdbkciyvD6bB9aIO+ywZr/LNdcafKYVh3/QSjWQyyIOsaSldhx
	 84T5ZNJhAlCOA==
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 2/7] dma-buf: Add some cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261210234218.19900-3-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-3-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:50 -0300
Message-Id: <179701409080.429129.15749728670212926895.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:09 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>

I know this patch is a single line, but perhaps it should have a commit
message regardless?

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>

-- 
Best,
Daniel

