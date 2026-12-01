Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131559;
	b=g/Je0aYCkDAZ/PSz1JtFBEkYbiFVa05yH+h/49sR3HMaCl49hip26JsMq+hyE0mLA7Zd
	 lO/uyef9A5mmycdqXlVUVlE/0q9n0ScrdvbnjIZqY7+2LHMx2T/c4HOAXW+I79hJiXh/g
	 gbO7GMFhDyvcMpsXcNjNkQjwtapsMYOjja520vz56QKWnnK1enzDi/i3p+rEKhB/+6jsw
	 2eseMKrro8Egx2tOKwmyP294jg8NLE784CtAwfu7Dg2XEN4M/xy/KBdrdtTzkWHghyghf
	 65mVvTSzGCIvV/F6uOEc/S/wdSdRHP+HjcmsCyxIsPhQCZC6enXTAr+s+oIj1YH8Dpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131559;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:From:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=rJlHLqJ0c+86kby69q0u6La4ONSqh2Frlyb0clh4hGo=;
	b=JGMz3QbcabKPLGKoTjtJGdFSmMOSAPt95CDdlWIRzT1aXarEmfl73V43ie9LRMEhjveZ
	 JOI40OtfFBSoQAa03gSPgh/N44EwXJi1qqZJ6QTxCNsJaPW5z8AipsWvwJC8y8NTFQN+t
	 BVJ8PjlLBiwpVMt01Ruk927aaYWFOnKN4XTsKEy+1wt3xXCjLk/nJNO6znAuAjQV9fqzu
	 ovjdwgTr7xRL/QUxfxW/dATtugfpIoPA5MyxfxCySyc+IQAOJ74z0246g4i66vFPLPNgh
	 zKnWLZN78b8sbM55yo+IjpHkd4P0aczH4HXclw/U99rgCPXFzmah/OOoJBdMmVJPvQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNeircbd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D23606A329
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 13:25:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nNeircbd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5B7B1F0089B;
	Tue,  1 Dec 2026 13:25:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796131559;
	bh=rJlHLqJ0c+86kby69q0u6La4ONSqh2Frlyb0clh4hGo=;
	h=Date:Subject:To:References:From:In-Reply-To;
	b=nNeircbdTaySqnwzNuZPRH/hPdN1JRd85EsF2jYBMG0f+KQvdFzyxrA6gv/wu2vS2
	 1gPP62+5g9TvCf+YTT0dilOmEE6FIbOJ708NfvSMGmXKOgMk5C3iJ/06neYoIvve/Z
	 ylW1mgBksPH+ifiA5z2Tdhy6JB+O4l+vetw1mMA8Z8aFRQJ2MmN6WvFtGq3KeQjkY8
	 Zb9+bgCOhng/DDhPhPtR9nbijkF5OdRwJKim3zQMyl9aefbvDCp7qsGK7jHDyZtaBm
	 vCrEAKNAmrgtMlqHL9vW/4bhWRnZ87JCeIa4vo59PaxzXZqBhHvqCMYdSwpul3JjKQ
	 fTj/Yl7ltygIw==
Message-ID: <c9aab952-6763-405e-95fc-167dc5c0a8a0@kernel.org>
Date: Tue, 1 Dec 2026 14:25:57 +0100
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
Subject: Re: [PATCH 1/1] media: v4l2-ctrl: Improve v4l2_ctrl_g_ctrl{,int64}
 documentation
To: Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org
References: <20261201101906.3255-1-sakari.ailus@linux.intel.com>
From: Hans Verkuil <hverkuil+cisco@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261201101906.3255-1-sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 01/12/2026 11:19, Sakari Ailus wrote:
> Improve documentation of v4l2_ctrl_g_ctrl() and v4l2_ctrl_g_ctrl_int64()
> by documenting what the function returns on error (i.e. 0).
> 
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>

Reviewed-by: Hans Verkuil <hverkuil+cisco@kernel.org>

Regards,

	Hans

> ---
>  include/media/v4l2-ctrls.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/include/media/v4l2-ctrls.h b/include/media/v4l2-ctrls.h
> index cec9217d97ac..ac94bca52a3d 100644
> --- a/include/media/v4l2-ctrls.h
> +++ b/include/media/v4l2-ctrls.h
> @@ -1111,6 +1111,8 @@ const s64 *v4l2_ctrl_get_int_menu(u32 id, u32 *len);
>   * used from within the &v4l2_ctrl_ops functions.
>   *
>   * This function is for integer type controls only.
> + *
> + * Returns: the value of the control or 0 on error.
>   */
>  s32 v4l2_ctrl_g_ctrl(struct v4l2_ctrl *ctrl);
>  
> @@ -1162,6 +1164,8 @@ static inline int v4l2_ctrl_s_ctrl(struct v4l2_ctrl *ctrl, s32 val)
>   * used from within the &v4l2_ctrl_ops functions.
>   *
>   * This function is for 64-bit integer type controls only.
> + *
> + * Returns: the value of the control or 0 on error.
>   */
>  s64 v4l2_ctrl_g_ctrl_int64(struct v4l2_ctrl *ctrl);
>  

