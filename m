Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391603;
	b=tTB119GHuYXwrvCJ/eK5XA+AUOk6XII09L505TzIcu1izFtsE8iSnRxwqJ40Pz5NmRnd
	 Lf+hUOD/ZCf21mFdJ/wGykVDTTLfK3i9ltYcima/6E0ySa4k+dx2Iq0jx9c5PvLofsSh4
	 IYtkBE/CFxAqvuPh9zVhqGM779fxQRzEg3TfdlL0ptX34dZobDqvJdCqDUQjgZCJGFBXt
	 KZtWlu7BUYFGK1sH+bH1DemQ7MtVcv8BETn/uE1G9RHEwtl1HHAEyUvsrNnJELklEetBg
	 fCV8rkatMEB1JaHsI2iJxH5OcHtp/JvzOW1yuVoE40smefoSzJY7h6CaPLab3ISzuHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391603;
	h=Received:DKIM-Signature:Received:Content-Type:Mime-Version:Subject:
	 From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
	b=KiXoVKIeFJiW0JLlQGrX6LzzDj0QJfAhWXbuhVaLu1k99dH+je3YG+LttXc/vt7ED85i
	 UYsa1xooe3dM1BUqdYewhCxj8TyvBS6M6huaO82SfOmy8wIIcM2qfVHbrEXzWcGjF6wZH
	 fv6ho1k2XTGbi4QBAOjdFjtTM8eo9Cfkzt6Ickezof5MhRlthfhzZhbiq0peTWiV6yTbx
	 PeCo7AHfGdrSIyLozOwIZaMCfUFvZt09XzEbD6cop3dstEl16Hu9z9KqBO1XsdgUuFAcT
	 1GxL6IdXBMv+vIGYsh/f0g/cj/TCKEfTmxbMSeM1RN8qg2iq9U6aTYNFvxKCL6AbHig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFBVhYdg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E8B606A31D;
	Wed, 16 Dec 2026 03:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aFBVhYdg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1AE41F00936;
	Wed, 16 Dec 2026 03:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391602;
	bh=oW+ZUjV03JGvOEROxBjvDjhIy3i+r5vwnWMwReUkw1o=;
	h=Subject:From:In-Reply-To:Date:Cc:References:To;
	b=aFBVhYdgTz3AhCiYtvmpRYewYSnUtQr5wfksq3js40iyu27NBXgN/7w+2bHMGOIlr
	 qz0TaTL53v73S/AurjLwEPvuml6694UsdJPh4/eZBb/f9elzI+apYMH5disUmAfNFq
	 oRF3q1M26dD7Yne4MpWDu7hCzWSlcmlTu1mrtyrffjx0zSVMpUZuHAOT6MWg5bHBWK
	 ZSP2FmAmaGdX0vnB5O6Jywh/Gv8trrF9ZvGKs1XrYoCJwqZ/YaR6nWu2PuUbLL3547
	 pAx4MFwM00cSxoVbxyL+VXuZj511GYMyAkmP1jbzbk5m4n5VEdL30mk3B7AgeX1YJT
	 BDXp4IT5CGsfg==
Received: from smtpclient.apple (localhost [127.0.0.1])
	by Daniels-MacBook-Air-2.local (Postfix) with ESMTP id 950946A54854;
	Wed, 16 Dec 2026 00:26:39 -0300 (-03)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH v4 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
In-Reply-To: <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 00:26:27 -0300
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?utf-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	open list <linux-kernel@vger.kernel.org>,
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
	"open list:DMA BUFFER SHARING FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b <linux-media"@vger.kernel.org (ope>),
	"moderated list:DMA BUFFER SHARING  FRAMEWORK:Keyword:bdma_(?:buf|fence|resv)b <linaro-mm-sig"@lists.linaro.org (mod>)
Content-Transfer-Encoding: 7bit
Message-Id: <D7A1194D-E839-4746-83BE-9326EA18F5EE@kernel.org>
References: <20261214201546.1569466-1-robin.clark@oss.qualcomm.com>
 <20261214201546.1569466-8-robin.clark@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)

Reviewed-by: Daniel Almeida <daniel.almeida@kernel.org>
