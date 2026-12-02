Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796215061;
	b=nFUoamCpTJnFqa34rW1ayDrr0aHKPLMgQDmqBKBKl46z8X8lT/5NRen4VdvPB7gr2R1j
	 qv0F/ynExHqTaTvmuDMulDwOhoNvE6mV2rKhzVuagNY7oil6ryHdyKY6mXulArTueLPXm
	 fjD3CwM3U0EBaX7Bkjwlkjw2fyLbqHxyxUxaA35FN7nTvqMt0MLMG/enHv41p5g0RCWXx
	 XhNIug9Q256BoZT/V4X5OUlD3Z1l0Cm9fpKo97RGw/O/76oHtVJbKi2CjPYLhvBaIlc0Z
	 nVbDrmW+pOIJx+XGrC9YvWBGxgCbIWleqhy3zRyvbMy3y1KZcpYh4yP6eoBR5YhIOoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796215061;
	h=DMARC-Filter:Received:DKIM-Signature:Message-ID:Subject:From:
	 Reply-To:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:X-MBO-RS-META:
	 X-MBO-RS-ID;
	bh=Keh4kQgWF6KCXfEc2ob3sZTKlCaJlxrDImk9U3JCVHY=;
	b=BcMWOAksZ94WwujOG6BA9S+nY99dLdAC1v3U7DbynRxglkK7/+7zFDTNBHZPFAIcP4WQ
	 hJXIYQUk4abDLT0TA+6+IeuwniGRZh8ByPAWCIHu+UI76+8BzHx16f5/ojmQmhY75fk/P
	 uOciNuD8iyad2U1JF2P+rwTwowXlVUU7wGKxIHGntNiqQf/GP03t77EmnAx8n2wahkj36
	 hmqxXeM0pez+foltME93167uwuBFaQ3KnEpT1KwTOgMZG9EBCCi1k6aVTV+ymI3PE7+KD
	 BsvAWKaaa7e70DxBhBZ/nGTth0d6XABpu/T4HVPawdMD//n+4wfQAl9uq/wzZhR2JXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailbox.org;
	spf=pass smtp.mailfrom=mailbox.org;
	dkim=pass header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b="mw/9yUdU";
	arc=none smtp.remote-ip=80.241.56.151
Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C8EB606A32A;
	Wed,  2 Dec 2026 12:37:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C8EB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailbox.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailbox.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailbox.org header.i=@mailbox.org header.a=rsa-sha256 header.s=mail20150812 header.b=mw/9yUdU
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jfcjF0KpGz8spL;
	Wed, 02 Dec 2026 13:37:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1796215057; h=from:from:reply-to:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Keh4kQgWF6KCXfEc2ob3sZTKlCaJlxrDImk9U3JCVHY=;
	b=mw/9yUdU4UpTDLpPFpGC8l2bL0rr3n2PnkgAwlmKzAKYd2mHwQE3yzG1YM1eBxc+xhFfrU
	bb8ZBG6zAlR6laPoTgJvlmEMexqdihi5PINrLI3Zi3ZX3ou9IWAzuozLi5vEGFXzcahs1K
	94cihEp4lFB6oG6ffbK7wkCZd8xvvtTvY8SDMsQRWN9G55FQcV6KYjIAuV1dc/SyjHyFN0
	fVst0iUmQZ8YpfXDEYEkEtgHvTSUC4tVN2Cm2nCrvz0Oy7l07JheUaSwZr7oh9HxByV0TH
	CfFSQ9/V5Dy9JotydJNNMr2pAgxtZAEBhfJ+k13WyOQpjK1hIW8A0gH5DL65Rw==
Message-ID: <132576bb9d5bac3f5a51f739436d2d2db4106341.camel@mailbox.org>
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
Date: Wed, 02 Dec 2026 13:37:34 +0100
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
X-MBO-RS-META: mj3fceyn1irhqp4ub1ce9xbtciktbq75
X-MBO-RS-ID: 1367a62cab68618b21f

Yo Boris,

On Wed, 2026-12-02 at 12:34 +0100, Boris Brezillon wrote:
> All dependencies get added through drm_sched_job_add_dependency() or
> variants that call drm_sched_job_add_dependency() internally. At this
> point, the job is already attached an entity, and we can do the

typo, attached *to* an entity

[=E2=80=A6]

> =C2=A0	}
> diff --git a/drivers/gpu/drm/scheduler/sched_internal.h b/drivers/gpu/drm=
/scheduler/sched_internal.h
> index 32d3ddb820be..b7afed36b915 100644
> --- a/drivers/gpu/drm/scheduler/sched_internal.h
> +++ b/drivers/gpu/drm/scheduler/sched_internal.h

Personally, I'm not a huge fan of code in headers anymore since it
makes finding things more bothersome than when it'd be concentrated in
sched_entity.c; but I'm not sure whether the kernel has a policy on
that.

> @@ -122,6 +122,26 @@ drm_sched_entity_is_ready(struct drm_sched_entity *e=
ntity)
> =C2=A0	return true;
> =C2=A0}
> =C2=A0
> +/**
> + * drm_sched_entity_can_skip_dependency() - Check if a dependency can be=
 skipped.
> + * @entity: entity the dependency will be waited on

This reads confusing.

"entity for whose job the dependency will be set"?

> + * @fence: fence representing the dependency

Maybe call it dependency, or dep_fence?

> + *
> + * Returns true if the dependency can be skipped, false if it can't.

nit: Official kernel doc style says that the return statement should be
marked with "Return: "

> + */
> +static inline bool
> +drm_sched_entity_can_skip_dependency(struct drm_sched_entity *entity,
> +				=C2=A0=C2=A0=C2=A0=C2=A0 struct dma_fence *fence)
> +{
> +	/*
> +	 * Fence is a scheduled/finished fence from a job
> +	 * which belongs to the same entity, we can ignore
> +	 * fences from ourself
> +	 */

nit:
since you're already touching it, maybe wrapp the comment to 80 chars?

> +	return fence->context =3D=3D entity->fence_context ||
> +	=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 fence->context =3D=3D entity->fenc=
e_context + 1;
> +}
> +
> =C2=A0void drm_sched_entity_stats_release(struct kref *kref);
> =C2=A0
> =C2=A0/**
> diff --git a/drivers/gpu/drm/scheduler/sched_main.c b/drivers/gpu/drm/sch=
eduler/sched_main.c
> index 85a49e219837..5f123a5e39ff 100644
> --- a/drivers/gpu/drm/scheduler/sched_main.c
> +++ b/drivers/gpu/drm/scheduler/sched_main.c
> @@ -678,6 +678,11 @@ int drm_sched_job_add_dependency(struct drm_sched_jo=
b *job,
> =C2=A0	if (!fence)
> =C2=A0		return 0;
> =C2=A0
> +	if (drm_sched_entity_can_skip_dependency(job->entity, fence)) {
> +		dma_fence_put(fence);
> +		return 0;
> +	}


But otherwise cool patch. Just the other day I had been wondering why
we do that check so late currently.


Philipp
