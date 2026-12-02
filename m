Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796214040;
	b=Ap5WxQHNmLu4M20oDx0X739TlUx7QS3hX9LYzCMt8kbWDSSDOAyJPiotYoySDjEEnnQC
	 Pk+JPrWOIHaKlVzu7RohNBsR8MmdJwPnn8+JB9B1OuE65UbxxdoGIPr/CUbM4PY6etj8Z
	 xAyE5UCm+6Fj9vZd4FCBL0XdRPII7IPbj0KH5nz3BkQqbjeARz3pEI1eMATHkjVTv/o2t
	 4LhzCZUtVsya3A9VNL5LRlcDH78R9ttRiP5fhxdD8bHA2ukof6b+inkK6xgfLSS4ehwMl
	 R1RGV6p8GwnZgT1JDPsArMuE0U7IBGFQwjUHtWWORt7/iMVMog73isMAHX/7yIata2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796214040;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=rDk0/GxZOsAYnDyUd0xZ+UKuRUIri2XDqGHkosclIyI=;
	b=SR/0Ji1fycawZYi8jmgF4HAy8Gnm2lztRUcwvI27ps1/38akK4oYaV6SYSVWoMT1PF05
	 JawdSJh/CE4OuCnAIHwI5FHV6tduiMmxBlMr76E/qdbX8seH8jQ6TPyK+aNQucxjcYB45
	 qiyIZE5WYkFMINZ0vlfB3CAmY1RwR5IoJ4fmUYbv1+dZLyqJB9QEFVlciwvjPSy3ABv+3
	 ewZBVQHjIaI6Tlmc3ieKlcSu8+ELt2hd9xMXyOUSE/NRNE+g9BOQfMSVcAI4dZCtjnB1Y
	 lmAvcr6NR78XlBveCj0+SBw/O+snSC3qDXj0wLgqtBYPhL76DwsMIuSYaFBSmRFCkXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kRZU7XCO;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A5A606A31A;
	Wed,  2 Dec 2026 12:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A5A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kRZU7XCO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796214038;
	bh=rDk0/GxZOsAYnDyUd0xZ+UKuRUIri2XDqGHkosclIyI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=kRZU7XCOig5mwSUM85+daV+iz252JBMiJNAUv0oYuZ4Hc/GU16LKFcxEIooqNZhCT
	 i+qy2aao/vcgi+2VOUn6M89AE3qpyiyhUE4wDSH8zZIPuxPUTMwQRutuEhX+8+pEPg
	 46fPUpCuisl1toScOooJxwTsjeYYaMdZy+58dRGEiCmBgRm24muo1moI3TVljJIuqU
	 wBEekqLL1X5zG0By7+bidh+LW1LxvhrtmM5ZJdd3/Jt7Ef5SOOEBRkSTo/Bie2osxQ
	 xxTReKNd8vmLhHeD/yL3GN9sQn1NwmvJ/xuOSlop6l7G7OM3W2q3fh9XQM87fVGA23
	 bU2GEK62MZGwg==
Received: from fedora1.home (unknown [100.64.0.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange secp256r1 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: bbrezillon)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 2265917E03F1;
	Wed, 02 Dec 2026 13:20:37 +0100 (CET)
Date: Wed, 2 Dec 2026 13:20:33 +0100
From: Boris Brezillon <boris.brezillon@collabora.com>
To: Philipp Stanner <phasta@mailbox.org>
Cc: phasta@kernel.org, Steven Price	 <steven.price@arm.com>, Liviu Dudau
 <liviu.dudau@arm.com>, Akash Goel	 <akash.goel@arm.com>, Karunika Choo
 <karunika.choo@arm.com>, Lukas Zapolskas	 <lukas.zapolskas@arm.com>, Chris
 Diamand <chris.diamand@arm.com>, Maarten Lankhorst
 <maarten.lankhorst@linux.intel.com>, Maxime Ripard	 <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie  <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sumit Semwal	 <sumit.semwal@linaro.org>,
 Christian =?UTF-8?B?S8O2bmln?=	 <christian.koenig@amd.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, Xianzhong Li	
 <xianzhong.li@nxp.com>
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
Message-ID: <20261202132033.4203d9cf@fedora1.home>
In-Reply-To: <ea7b2b10879f2337f34541b8608261b52b8c4cc6.camel@mailbox.org>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
	<20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
	<ea7b2b10879f2337f34541b8608261b52b8c4cc6.camel@mailbox.org>
Organization: Collabora
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Philipp,

On Wed, 02 Dec 2026 12:44:39 +0100
Philipp Stanner <phasta@mailbox.org> wrote:

> I don't want to appear overly nitty, but could we follow the "wait 24
> hours before submitting new revisions" rule?

Duly noted. I guess I'll go back to my other stuff and forget about
this, again. Xianzhong, if this is blocker for you, can you or someone
in your team push this forward?

Thanks,

Boris
