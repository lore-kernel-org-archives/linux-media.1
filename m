Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796211885;
	b=MW4DHUbD7ngdCa38RrDbNPb5OXR/qMUn+JZj6MN/f/gDsRYyShnqsJEcZxZmr17ZUPwb
	 wrfdp8dkrm41KO9FhVNk2TEgY5dEuEE9nikApuI72GpWJ0OvotGDp8YkPE/8ytuV+qhl9
	 +vqUWMAJTEqHB/+KjEyJRpsCOf7xflCGd1HA/YwYAV+GLgA4JAtwGv5si8pvpARDsUMqj
	 2KBeDnjhIxyuTaBuGHAvc5y7g2xa1+/Qgqg/6a6Gzm0o2dKOmIvodPQSKsryglqJ/DO0W
	 NONL8XR73m2Up3fhOwviEJYx/bdYNv0UXZR8ho7qODAByP3lo7BiKA7zXK0jOVwzgQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796211885;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-META:
	 X-MBO-RS-ID;
	bh=3Yox/wWcZMjm9suJt/RViVVYBJE946lsRPSgCD0E6fY=;
	b=XiswVg29WTWQefT87cEkpMSO0JdTDJaZuc2WoF00bMqT+8BuDPKWDF2hjfcqn+AbXsDO
	 brGC3pKHzOCTH6sCvPJoPNBw9EhXnFEU7pS3Fz4md+HoCJlKU7V8In/iiyydJIzDau7xK
	 y1mpuTif6lRp+L4IE/r317pGv/2ZZEo4hAXAOYwMvL833jMd72Xe6HadOEvetZ4KilGFm
	 3PmaMn6YrXs51SaKAcca69mkk3h/8iU5HzO2JlD46z0MXGdDlS7D/CfFWrdBFvIScIlpi
	 hGnGFhbzkmL8bxEu/AL+AbXxBinHJT0Kug+bUF5mQJHeUrFw1KvP7ZBDqLnWZ13sJmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TFsIda3S;
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E41606A31A;
	Wed,  2 Dec 2026 11:44:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=TFsIda3S
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfbX94t9rz8v6V;
	Wed, 02 Dec 2026 12:44:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796211881; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=3Yox/wWcZMjm9suJt/RViVVYBJE946lsRPSgCD0E6fY=;
	b=TFsIda3SHRbkYJezleEha731LOzpeLgV5+YejRts2nUy9QviWTGy9RMFzvoGJnLOfbv/Xw
	uDtBNeX4jnW4b6ec0BAmBbSWJua/xmPTBILkjFBjIhTF3k8sSGiLzV/5mJdhiyFn1pI0FW
	49VRbo+FubdWfoqmL28V/dWSVnqAEoQ94IxSk8uBkxLgeKdnbOCqBIQlFHQBTT861i1tYJ
	3RTiNnUJP7itWr2mhoxT3EQ7zhYTnEhYqxmKAYa5eLKCrswST+ACf82ChsbyVnGlfoMrfX
	O8GZr2PfWi0QVDctgGs4WhzJFEAdNV6GNSa9PyiKIgSVLmUNqfkrFoWgQsc32w==
Message-ID: <ea7b2b10879f2337f34541b8608261b52b8c4cc6.camel@mailbox.org>
Subject: Re: [PATCH v4 1/3] drm/sched: Eliminate NOP dependencies at
 insertion time
From: Philipp Stanner <phasta@mailbox.org>
Reply-To: phasta@kernel.org
To: Boris Brezillon <boris.brezillon@collabora.com>, Steven Price	
 <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, Akash Goel	
 <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, Lukas
 Zapolskas	 <lukas.zapolskas@arm.com>, Chris Diamand <chris.diamand@arm.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard	
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie
	 <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Sumit Semwal	
 <sumit.semwal@linaro.org>, Christian =?ISO-8859-1?Q?K=F6nig?=	
 <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, Xianzhong Li	
 <xianzhong.li@nxp.com>
Date: Wed, 02 Dec 2026 12:44:39 +0100
In-Reply-To: <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
References: <20261202-panhtor-dep-skip-v4-0-f84482d7a49c@collabora.com>
	 <20261202-panhtor-dep-skip-v4-1-f84482d7a49c@collabora.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MBO-RS-META: isfd4fdizmiti53s38xzk7cn1jg6fhb7
X-MBO-RS-ID: 36636836e42e197a39b

I don't want to appear overly nitty, but could we follow the "wait 24
hours before submitting new revisions" rule?
Our inboxes aren't getting smaller these days=E2=80=A6

Thanks
Philipp

On Wed, 2026-12-02 at 12:34 +0100, Boris Brezillon wrote:
> All dependencies get added through drm_sched_job_add_dependency() or
> variants that call drm_sched_job_add_dependency() internally. At this
> point, the job is already attached an entity, and we can do the
> same-entity check there, so we don't insert the fence in the XArray in
> the first place.
>=20
> Note that we keep the elimination logic in
> drm_sched_entity_add_dependency_cb() too, because dependencies returned
> by ::prepare_job() could also potentially be coming from the same
> entity.
>=20
> Signed-off-by: Boris Brezillon <boris.brezillon@collabora.com>
