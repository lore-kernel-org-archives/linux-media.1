Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209306;
	b=ROdPCUPty+V9qexjxJXKVn740prc7/m4PAPwsYwQQAtBhO36p5eOUS3nNiKwJj/5X8KU
	 OhQ+VUBYlmCAUtni3a7IJ3W1wy4KzwgS8mKmf+u8nm9DW42hS1pxklJfk5St3nXJ7Rr5W
	 2CTiSBuNUc96FFs+QWQf9w3tW///S2BPKpM2clQOw1/SpHjct+31gFfGe+5u7GNJV1VFZ
	 DgzwKDWdOGFgNF2xWMm+DYJuNb5DRO0QVxkfKaHsD+KAHpdjpN0naceqGIqXnGvqzSBum
	 kRJj/ArWcEwSftpsaDPSvjQfI9Pk/ApDyj3kropPIbl9gu4E9HsnVLohAu1mwP0qmiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209306;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:From:
	 Subject:To:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nKf/Y6m5V5pVbbap1K6abSfwTahFtSQmjDX/Iz327p0=;
	b=THEH+QUpq8cXQjgXrlLKBKzjbmLyQbXdzs73lY7bSSJae2mQD48GVjFM906brG6ZuP1A
	 1ZtvTkC23HQ+sMeCUoO8myYp/VQNP3nZsDbKM01N6KpUkzF7tJlcnRE0wZl6IKyE2K32b
	 bHedPx6+hQJPZow6vVEs0j6mY9EQmHNTTUbs+jx3/U/EE3MKx1OXNzsH6UGi6Rw77EkNd
	 2GypyA2t1EYUgYbvLLHuhxxnbChVuTmn5Lzi+nOLbZTO6UPbvdvdbpKsSj8tyS1qfbzfu
	 4y87RjcC7x1yHvEJ482pxv77FG1QE2AmXxkMX2swriTp+ZNuW/LPn2LDTqi9wvxNKSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PomtvkB3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E475606A31A
	for <linux-media@vger.kernel.org>; Wed,  2 Dec 2026 11:01:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PomtvkB3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F405D1F00923;
	Wed,  2 Dec 2026 11:01:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796209305;
	bh=nKf/Y6m5V5pVbbap1K6abSfwTahFtSQmjDX/Iz327p0=;
	h=Date:From:Subject:To:References:In-Reply-To;
	b=PomtvkB3JeNomSCYaa2nC3d+/ylZXks2ekIGOG63toHIOA+lzujrRO/GmkIwfpvCV
	 iOVOMx/Bw9bOg5hh+b6uJkTZSjmP3+h7i6oM81ANI8NANnRypT6QfOm+JWjPPZiVcf
	 FWNW11qhuAK/tNMYIdDk/fpUz1UYoZ1Ah+dPhpGwpaYKBPEWlMUc3IUPIcv8z7EbY/
	 NB2vxvH0+xj04VwiluqqSUg+2UPQGejUJLAtyCBm6vZhHYWKKEzAYPeN8N3tK2ViOC
	 97vuZE4ciX5rbiVp1/0OC6yCGRWgvmQlQQELNIZMPSruBQELHpzGYP0kFEWQL/zxfx
	 X6dP65+nRQi6w==
Message-ID: <68a9ff99-4d8f-472d-9833-f14e825a80cc@kernel.org>
Date: Wed, 2 Dec 2026 12:01:43 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Subject: Re: [PATCH v4l-utils] contrib: gconv: Don't clobber gconv-modules on
 install
To: John Ernberg <j@j-ernberg.se>, linux-media@vger.kernel.org
References: <20260918164751.3617371-1-j@j-ernberg.se>
Content-Language: en-US, nl
In-Reply-To: <20260918164751.3617371-1-j@j-ernberg.se>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi John,

On 18/09/2026 18:47, John Ernberg wrote:
> Since glibc 2.34 the gconv-modules can be installed in a subdirectory
> called gconv-modules.d to make it easier for 3rd party projects to add
> their own definitions.
> 
> Keep the gconv-modules filename as is in the repository to keep the
> structure self-documenting.
> 
> Signed-off-by: John Ernberg <j@j-ernberg.se>
> 
> ---
> 
> glibc 2.34 was released in 2021
> meson 0.46.0 (added rename directive in install_data()) was released in 2018
> 
> --- libv4l-1.28.1/contrib/gconv/meson.build.old	2026-05-03 21:06:00.999985109 +0200
> +++ libv4l-1.28.1/contrib/gconv/meson.build	2026-05-03 21:08:56.235020477 +0200
> @@ -41,4 +41,4 @@
>  
>  dep_en300_468_tab00 = declare_dependency(link_with : en300_468_tab00)
>  
> -install_data('gconv-modules', install_dir : gconv_install_dir)
> +install_data('gconv-modules', install_dir : gconv_install_dir, rename : [ 'gconv-modules.d/v4l.conf' ])
> 

I'm a bit concerned about two things:

If gconv-modules was installed before, after installing v4l-utils with this change
you end up with a gconv-modules file (from the old install) and a gconv-modules.d/v4l.conf
file (from the new install): can that cause problems?

I'm no expert on gconv, so I'd like to have a confirmation that this is OK.

Secondly, v4l-utils can be installed on old systems (often embedded) as well with an older
glibc version. I wonder how easy it is to check the glibc version and keep the old behavior
if it is older than 2.34.

For now I'll skip this patch.

Regards,

	Hans
