Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697160;
	b=s2z+OgaxWhtDi5vCs9vq7V1pFfcxs9Xk35RVK0ZTkNLL1g+8UkTkzAVwwpA/rvBt22yg
	 Asev3jS2w8A24+ZFnGZG2brbBvRDQvBCdHf2b/RibiJ38Pb0BQ6QzkvPS1FWU7GZ8r3Qy
	 +d9HUGmRvdzda60x3e2Dgt5cbDuSLnbKVN3IEzXSC6sYKGjT/EJL2COgiwN6CB/XxbFJf
	 4upYCBJhX31IpqzZ7HfJ3U34pwC/Tob25O0kDrI6nNy6qOW55R+9Dz3KhrhnUfY+vWv5L
	 tvPSHPlKtXLoJ7bC2t1BcGEhMm3QgKiTDq3v2dfDCke+9Yk+2NfN8pCVdfnXtj3zDXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697160;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=+awLnGfRIxiV0b9L/zNMgqcC+ENXpyF/AhwHxlgxR2o=;
	b=jNjm2toXSmAs9HXdLps5m5F1u92Y8caq3kG+ZIft/dWfGWAWHjMXGRFy7QZCTEbm0iZD
	 /fWLhqWer10844n08fPajfHWb8KyKz98AKiBPkZUIVj1FU/M/AVMCw4/sIQ/vMxgT2cWj
	 KbPlnecpmLsuiTxmnmtbHL8QNTXMz3jNf1QdA8MskSDfD/1KwZK+JHPhtmXkGU3d0pEuR
	 0BZbO49uuN8HiNxJq1IEoSsK5CPaC0+2Tq8NJHgHeIRucm3BUXt/6oXPfIaYgmpOgjyhl
	 QppiE3/ywCHFdPcALp2MVyCxa0yNnAbuCY6F1XmMlHmMH/UHBLcYSfOPf9BDi/jLX4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYacasG6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17240606A32F
	for <linux-media@vger.kernel.org>; Sat, 19 Dec 2026 16:19:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FYacasG6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69B271F000D9;
	Sat, 19 Dec 2026 16:19:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797697159;
	bh=+awLnGfRIxiV0b9L/zNMgqcC+ENXpyF/AhwHxlgxR2o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FYacasG6TKMldBf72fPaFnUm4pZ7YXaESX5MwuxD6hh/p8XoAqsuFxsfLvhubi4hZ
	 0fchSAok+fdNT/57aoEAsTjJdE/ulqc43RVsaqUsmvz6oSBR01itj5bfexK41I124e
	 5Ema4RpAFUSEVpWHbCPTodDAgSptJjtMUxsJc16Yl9lY/vQhg2KXld2YtB95XgOLsU
	 Ag/jaYRAdkVdB5lLjaZ8LEWn8EeVGikd9XdX1HoJTFjGHrKRM5s+xMOTJ1IFo++y9B
	 th6RkfGnmyLbuFKLdR39sGOtN8fwIWmxmb4VMcpGk03r6U7+pAgycmk010wWMu7WlC
	 zM1Lvw24Hk94A==
Message-ID: <e37b8782-ddb9-41b6-a686-92f9830e9641@kernel.org>
Date: Sat, 19 Dec 2026 17:19:11 +0100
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
Subject: Re: [PATCH v14 02/67] media: v4l2-subdev: Prevent accessing internal
 pads without STREAMS cap
To: Sakari Ailus <sakari.ailus@linux.intel.com>, linux-media@vger.kernel.org
Cc: hans@jjverkuil.nl, laurent.pinchart@ideasonboard.com,
 Prabhakar <prabhakar.csengg@gmail.com>, Kate Hsuan <hpa@redhat.com>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Tommaso Merciai <tomm.merciai@gmail.com>,
 Benjamin Mugnier <benjamin.mugnier@foss.st.com>,
 Sylvain Petinot <sylvain.petinot@foss.st.com>,
 Christophe JAILLET <christophe.jaillet@wanadoo.fr>,
 Julien Massot <julien.massot@collabora.com>,
 Naushir Patuck <naush@raspberrypi.com>,
 "Yan, Dongcheng" <dongcheng.yan@intel.com>,
 Stefan Klug <stefan.klug@ideasonboard.com>,
 Mirela Rabulea <mirela.rabulea@nxp.com>, =?UTF-8?Q?Andr=C3=A9_Apitzsch?=
 <git@apitzsch.eu>, Heimir Thor Sverrisson <heimir.sverrisson@gmail.com>,
 Kieran Bingham <kieran.bingham@ideasonboard.com>,
 Mehdi Djait <mehdi.djait@linux.intel.com>,
 Ricardo Ribalda Delgado <ribalda@kernel.org>,
 Jacopo Mondi <jacopo.mondi@ideasonboard.com>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 David Plowman <david.plowman@raspberrypi.com>,
 "Yu, Ong Hock" <ong.hock.yu@intel.com>, "Ng, Khai Wen"
 <khai.wen.ng@intel.com>, Jai Luthra <jai.luthra@ideasonboard.com>,
 Rishikesh Donadkar <r-donadkar@ti.com>,
 Mattijs Korpershoek <mkorpershoek@kernel.org>,
 Antti Laakso <antti.laakso@linux.intel.com>,
 "Bajpai, Manik" <manik.bajpai@intel.com>,
 Divyamani Tripathi <divyamani.tripathi@intel.com>
References: <20261207124606.304453-1-sakari.ailus@linux.intel.com>
 <20261207124606.304453-3-sakari.ailus@linux.intel.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207124606.304453-3-sakari.ailus@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 7-Dec-26 13:45, Sakari Ailus wrote:
> The internal pads are expected to be accessed by users that are aware of
> streams. Require the V4L2_SUBDEV_CLIENT_CAP_STREAMS client capability to
> be set before allowing accessing internal pads from the user space.
> 
> Signed-off-by: Sakari Ailus <sakari.ailus@linux.intel.com>
> ---
>  drivers/media/v4l2-core/v4l2-subdev.c | 39 ++++++++++++++++++++++++---
>  1 file changed, 36 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/media/v4l2-core/v4l2-subdev.c b/drivers/media/v4l2-core/v4l2-subdev.c
> index cf1119169a72..10bca706047d 100644
> --- a/drivers/media/v4l2-core/v4l2-subdev.c
> +++ b/drivers/media/v4l2-core/v4l2-subdev.c
> @@ -233,6 +233,18 @@ static int check_state(struct v4l2_subdev *sd, struct v4l2_subdev_state *state,
>  	return 0;
>  }
>  
> +static inline int check_caps(struct v4l2_subdev *sd,
> +			     struct v4l2_subdev_state *state,
> +			     const struct v4l2_subdev_client_info *ci,
> +			     u32 pad)
> +{
> +	if (ci && sd->entity.pads[pad].flags & MEDIA_PAD_FL_INTERNAL)
> +		return ci->caps & V4L2_SUBDEV_CLIENT_CAP_STREAMS ?
> +			0 : -EINVAL;
> +
> +	return 0;
> +}
> +
>  static inline int check_format(struct v4l2_subdev *sd,
>  			       struct v4l2_subdev_state *state,
>  			       struct v4l2_subdev_format *format)
> @@ -244,6 +256,15 @@ static inline int check_format(struct v4l2_subdev *sd,
>  	       check_state(sd, state, format->which, format->pad, format->stream);
>  }
>  
> +static inline int check_format_caps(struct v4l2_subdev *sd,
> +				    const struct v4l2_subdev_client_info *ci,
> +				    struct v4l2_subdev_state *state,
> +				    struct v4l2_subdev_format *format)
> +{
> +	return check_format(sd, state, format) ?:
> +		check_caps(sd, state, ci, format->pad);
> +}
> +
>  #define do_subdev_call(sd, check, o, f, args...)	\
>  	(!(sd)->ops->o->f ? -ENOIOCTLCMD : (check) ? :	\
>  	 (sd)->ops->o->f(sd, ##args))
> @@ -266,7 +287,7 @@ static int call_set_fmt(struct v4l2_subdev *sd,
>  	if (!sd->ops->pad->set_fmt && !sd->ops->pad->get_fmt)
>  		return -ENOIOCTLCMD;
>  
> -	ret = check_format(sd, state, format);
> +	ret = check_format_caps(sd, ci, state, format);
>  	if (ret)
>  		return ret;
>  
> @@ -331,12 +352,24 @@ static inline int check_selection(struct v4l2_subdev *sd,
>  	       check_state(sd, state, sel->which, sel->pad, sel->stream);
>  }
>  
> +static inline int check_selection_caps(struct v4l2_subdev *sd,
> +				       const struct v4l2_subdev_client_info *ci,
> +				       struct v4l2_subdev_state *state,
> +				       struct v4l2_subdev_selection *sel)
> +{
> +	if (!sel)
> +		return -EINVAL;

Is this really necessary? check_selection() already returns -EINVAL
for !sel and I assume that the second/else statement of the : does not
get executed if the condition returns true, so sel is never dereferenced ?

Otherwise this looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans






> +
> +	return check_selection(sd, state, sel) ? :
> +		check_caps(sd, state, ci, sel->pad);
> +}
> +
>  static int call_get_selection(struct v4l2_subdev *sd,
>  			      const struct v4l2_subdev_client_info *ci,
>  			      struct v4l2_subdev_state *state,
>  			      struct v4l2_subdev_selection *sel)
>  {
> -	return do_subdev_call(sd, check_selection(sd, state, sel),
> +	return do_subdev_call(sd, check_selection_caps(sd, ci, state, sel),
>  			      pad, get_selection, ci, state, sel);
>  }
>  
> @@ -345,7 +378,7 @@ static int call_set_selection(struct v4l2_subdev *sd,
>  			      struct v4l2_subdev_state *state,
>  			      struct v4l2_subdev_selection *sel)
>  {
> -	return do_subdev_call(sd, check_selection(sd, state, sel),
> +	return do_subdev_call(sd, check_selection_caps(sd, ci, state, sel),
>  			      pad, set_selection, ci, state, sel);
>  }
>  

