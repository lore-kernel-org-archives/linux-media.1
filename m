Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014122;
	b=XLTOVuLEkbLYHK+GXQw46XbkbYuRRe1nscfHaMuiKK25zpxZebDvB+rEqvy6aG3UYFbD
	 r8SDu1rJJ3xIXG9inb/ZXKIYMJ7OnT/7S0d9XOPzy2/3ZcaAirckd3M4J7dSakb+eXJTH
	 b/vm5CZOOX80t9OmUiD2/bMyLZBWm0iPkIauGCSrvzIQSEyRRESYcMZnA0vxhDqbhCzTr
	 6FnAXIbJGM+7bMQ6CXElFK+dnHR6s7lze/KRq1w+xHwpaG+YMRPWwxmRNoPr9i93jDiB0
	 xFyRrhRraIRPFCpgTcgzbP3TWlg2QWVFsZexEcC1UsaMfaLW6tGQ7ZEUUVDrGeaCA9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014122;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=b7Ko78eOeQ6tP3Y9x/libMkywpul5nPsoQ2geT5Oi58=;
	b=SS3dMyiAlMvSs1P02ROzOjqLsj19g/npwBao0syCNKMu5MNNPnKN09y4gG8Xgk64cCRg
	 wzjahXccU/43PnxHzi4YDBQnAAibA/U3KUPZtT2wTYRANf2nZn3XKzfgmX94CgGwLBCae
	 C+yOLs0taVFpccQzQym23aAzrO9vkSpV7rpfMPZPcvVILzDYEyuj5r77zBWTIzYZfXt0C
	 e8I7sL0yUX0dy+pH1/ectBSlwN18K5b3HRYQ08vQCEdKtoS8RisDedTrvjGeRhsDQX8oJ
	 cWjF2+AhEeOvzxTk1KHBwA+elzYUzC3aDF6tlRJcb0XxMtjJgQwskY6R+fg5X3XkmPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7K47LSj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98D34606A33E;
	Fri, 11 Dec 2026 18:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B7K47LSj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE0941F01564;
	Fri, 11 Dec 2026 18:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797014122;
	bh=b7Ko78eOeQ6tP3Y9x/libMkywpul5nPsoQ2geT5Oi58=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=B7K47LSjR/WoPHbyMAsSXykULrn9oKNDQGwEKVIHbzMdBVc4sRI5CWZpHCxMcD1I3
	 9EoeuACi7598EzOxlLKtqYaVzxOakf1irwrAEgStbeV6672WeGnjL2BdJg77rQE6pm
	 myOqK7wu6Mxceb+oa73+yxjhEhcQtES/eP5o5zpCoSAwTflF6SeieeTfTwmI1OUojZ
	 wmDr8cTfU0QbwMsyKh5ylQzMApDs2A6ZUFLTNkTsq4szhz8wAU20KpkG5RixFZWaWa
	 oJchI5kDgnqkLw1EvaK2f+kr60i0txZvukm+T/FpjFp/BqFDvETG6JnsPyQipCTQqB
	 lRWIz3iVFjd4w==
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
Subject: Re: [PATCH v3 7/7] drm/prime: drm_gem_prime_fd_to_handle() cleanup
From: Daniel Almeida <daniel.almeida@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-arm-msm@vger.kernel.org, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sumit Semwal <sumit.semwal@linaro.org>, Philipp Stanner <phasta@kernel.org>, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linaro-mm-sig@lists.linaro.org
In-Reply-To: <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
References: <20261210234218.19900-1-robin.clark@oss.qualcomm.com>
 <20261210234218.19900-8-robin.clark@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:34:50 -0300
Message-Id: <179701409081.429129.9574095716960453780.b4-review@b4>
X-Mailer: b4 0.15.2

On Thu, 10 Dec 2026 15:42:14 -0800, Rob Clark <robin.clark@oss.qualcomm.com> wrote:
> diff --git a/drivers/gpu/drm/drm_prime.c b/drivers/gpu/drm/drm_prime.c
> index 30b0c7a5f7279..aed0b3cfdb63f 100644
> --- a/drivers/gpu/drm/drm_prime.c
> +++ b/drivers/gpu/drm/drm_prime.c
> @@ -347,14 +343,10 @@ int drm_gem_prime_fd_to_handle(struct drm_device *dev,
>  	 * to detach.. which seems ok..
>  	 */
>  	drm_gem_handle_delete(file_priv, *handle);

The bot seems to be correct here.

-- 
Best,
Daniel

