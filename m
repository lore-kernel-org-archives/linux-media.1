Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150457;
	b=zvRvQYEtNfUDXZ4BA2FXm7wiFAASaRe/jsDrpaZiEO/tntIJxKQOdZSS6dQUaculk7Ye
	 wfECapwXpuDp4u/fPSl0Yf/Kb7WGcsyFYDLYV1dENS7bzvxAUY/wtGLyd4HEWfTlrfnXc
	 F521hgLV0BRWireb4zuLCZd2bpQYfKlkTzGvlXfna+gN5zLCP9DYts91ffbyR+WF5DGvH
	 ZYkxTlY6q3nfkVdpyy7Wn96HLl+tkGVkhLlKGWrkuTjz7krH3p02CpVJBMQYYyprLfWNM
	 HEe460zb22rRFy77UbWp3MgxUPdVzir8Tc4cohQ4U1StTQhUk6cZsVpuJFDzDXPL9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150457;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	b=IM8MKVYW9J3ABXcvgsrvpDCB6u4XrFl2XNm75r5wEeTJR/Mz/PwX+Yr683BCNfS+cLt2
	 N6StgPBGFpn/tbMDWKFgDV8Y68XIMCL3+JMQ8kdWWkxEtx9630MmOy38mhS8yWDjCy8Fa
	 cCNXmtxSRIckwkZuaS985Vg7nVCVfm6HBhI11dsBFhV4LxzP9/xOEo+vScnmYA60XkdoE
	 iv/Z6rySaDPhkdMk4AJK/oAGh01gjOyOnhZCo+WHzfDzyIYVd2ZEQNp90yhs8jzQrOd/e
	 PGBuyy7Iu75UntYfJ5iJUM8CCadNeFBo2aNDj4cTQ+Acsfe/d8opUIXJnwAMAjW7GZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0491C606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BUcfxxmn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A5CD1F0089B
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 18:40:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150456;
	bh=x5uQ8bGIYBLx739OkBnlISPdVijwdC4yvOqtUaCI0eE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BUcfxxmnoHE+Ox9l1efcSxVtQ2BDFFKsM19f8EoAeZVKjDr76hTjNhtfnPjfle/p3
	 2RBh4ECdEJ97krW4lMrA0MZtQ7QQTXtlRT6R2BpWbr2SkO8DQSWubnuOcpglsm4l+z
	 3x5elbGDkuhRQHTnps/WMKYDHLbluU56wDXo4KwY4SDS4/hVEKZPTJmWhgf6IJsxVl
	 zrPZWiv7eLqa4DxthSOAktMIDxZrjBOFBeVIXgNWy1LzKqyLFd9/kIM9NDiHPYX/pl
	 rhNu2FPmlXwDEV7Zsqdrs8hrTgjhNrzV+rbdxl9AeAS3OQNf5GB+fcaxSjP/JJMsk1
	 fgzuZZ6g3PzwA==
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c08539c827so9603647e87.2
        for <linux-media@vger.kernel.org>; Tue, 01 Dec 2026 10:40:56 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHcRoV8F+lIHHd766XDJXcGPDvFTl1h7URlj499wb1N050lfxq7fUpdZACzPM82hN3oR36PbiK67wcQ4w==@vger.kernel.org
X-Gm-Message-State: APuU4Z+/Az32b+DYD+Ady1qii+5EYjG+oszL5w93BmUASHdPEawWpRrL
	gWYoDa5qndcj7JWQBXC/sKRjJg/fW9Cf/EKoId5Uv6gApYbdoxXqhbtpMiVjZGMLQSYp3WPFYIk
	+dZecoJIaRERzl1b4D8+CyDJoEsEBB7A=
X-Received: by 2002:a05:6512:2c06:b0:5c3:5bd9:4b70 with SMTP id
 2adb3069b0e04-5c35bd94fb4mr2261828e87.62.1796150455382; Tue, 01 Dec 2026
 10:40:55 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124-b4-initial-upstream-candidate-v1-0-0cb9bde1bd30@arm.com>
 <20261124-b4-initial-upstream-candidate-v1-13-0cb9bde1bd30@arm.com>
 <179559694752.14607.4218343265884065337.b4-reply@b4> <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
In-Reply-To: <1757ee89-1c08-49d6-9a85-e9b516c889df@arm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:40:41 +0100
X-Gmail-Original-Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
X-Gm-Features: Aa3M54pQAUKAqKhxOmFuER_3IKbB2j3GdrTs_kxYSE_kZ0reCIvua2YvAo1Ps_8
Message-ID: <CAD++jL=3P5C6e8Vrpq5M5OkXawyS8zfxVPzG0=v3KAtte0SnPQ@mail.gmail.com>
Subject: Re: [PATCH 13/24] media: mali-c720: Add Mali-C720 ISP driver
To: Anthony McGivern <anthony.mcgivern@arm.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-media@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, 
	Vincenzo Frascino <vincenzo.frascino@arm.com>, Nayden Kanchev <nayden.kanchev@arm.com>, 
	Konstantin Babin <konstantin.babin@arm.com>, jacopo.mondi@ideasonboard.com, 
	kieran.bingham@ideasonboard.com, laurent.pinchart@ideasonboard.com, 
	dan.scally@ideasonboard.com, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Rob Herring <robh@kernel.org>, Mauro Carvalho Chehab <mchehab@kernel.org>, Hans Verkuil <hverkuil@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 4:54=E2=80=AFPM Anthony McGivern
<anthony.mcgivern@arm.com> wrote:

> Although the documentation mainly discusses hotpluggable devices,
> our device is not hotpluggable, so this is primarily to handle
> the case of an explicit unbind, for example via sysfs. This was
> added for completeness, but I would welcome guidance on whether
> supporting this case is necessary or whether we should simplify.

I think you could simply set .suppress_bind_attrs on the device driver
to make the AI review tools stop complaining about this.
It's probably best since unbinding is not intended.

Yours,
Linus Walleij
