Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117914;
	b=I4HfD8jQYnocUBsW+bQmdcjdmTk7xPav38xHMQWeINt5QYTlKNP3dZcqhXEoHBtHIhFC
	 JtylgphZHKakAC0PAKk31mFv/Ktq4Y9CvYOYVjN0UaSHiHhQ8Xahb3h9823kA5DyuPVoE
	 8lxrmrpi8+BYZL9DiJnJIfwmEWBJCWNEIidYJFVGIU6lxtMDivrH+dXUDQ9ug4fPK37jd
	 LCdkLVnPthgpNrxoeIxvbkTUo3VCz+3quy5SQ6JvZKxSaQK71iiSywuwMpQVrurKsaJKv
	 LZh7aUXzJT8UNlWW4hykoRBvxJaD3UxJwjuq3fufDDRDeFfke737CFhl79GdyQl9r1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117914;
	h=DMARC-Filter:Date:To:From:Cc:Subject:Message-ID:In-Reply-To:
	 References:Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+tOFVEfI/uFW4xxwguZQUsxiQQsXcuO9epfF3YhsqF8=;
	b=lFJA926cvJ/IBzrozH42YqfpicbDnoNUnUWCNjROR/ZM3rs9IE81NmDXj3JZMkAvx0LX
	 jvj/rrYLhwvTXB9dBUxDiKEVDt9O7iT4nji5M7JNj0B8J7DTo2CbdxG/S4U3alvbY/Fpm
	 9ze30DmlG4+YQCTIKbogB/4LJFvFJY66nJIQzZweafveLe75mgHko47XU7o0uWJ9cBytu
	 W1C3A3pnU2J7CMMzG/Bgzy/1BC1edeprHui8PQgaF2zwgR+IEwvABeePJZlkuDNbnEjhl
	 YRQZwFpWK5MOlVg0z9DKsQwWZmpcAAr9jvFv8Y5gASLZ37ZRvDzLpF2ecuYX71sexyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=loafecho.com;
	spf=pass smtp.mailfrom=loafecho.com;
	arc=none smtp.remote-ip=185.70.43.17
Received: from mail-4317.protonmail.ch (mail-4317.protonmail.ch [185.70.43.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEF77606A325
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 09:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEF77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=loafecho.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loafecho.com
Date: Tue, 01 Dec 2026 09:38:25 +0000
To: Antoine Pichot <antoine.pichot@gmail.com>
From: Tony Garcia <tony@loafecho.com>
Cc: linux-media@vger.kernel.org, sakari.ailus@linux.intel.com, mchehab@kernel.org, hansg@kernel.org, andriy.shevchenko@linux.intel.com, dan.scally@ideasonboard.com, djrscally@gmail.com, dmanresa@gmail.com, dave.stevenson@raspberrypi.com, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] media: i2c: ov7251: fixes and infrared strobe for Surface Book 2
Message-ID: <listreply-54add1dd7a4c348da7bd@loafecho.com>
In-Reply-To: <listreply-e807c0bae167d0ba7e4b@loafecho.com>
References: <20261113024059.1087031-1-antoine.pichot@gmail.com> <listreply-e807c0bae167d0ba7e4b@loafecho.com>
Feedback-ID: 118140192:user:proton
X-Pm-Message-ID: c56aeec79288686e4afe5118f319455e10466787
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Antoine,

A follow-up to my Tested-by above, which listed Howdy end to end as
not tested yet. It works now on the Surface Pro 7.

Same build as before: patches 1-8 from surface-ir-camera commit
83b3ca1 plus the local "avdd" fallback, on linux-surface 7.3.0-rc7 with
ruslanbay's IPU4P series. Howdy 3.0.1 reads the IR camera through a
small userspace relay into v4l2loopback. With your driver loaded, the
GNOME lock screen accepted my face 3 s after the camera turned on, with
the emitter on the lit frames (medians 33.9 lit, 8.3 unlit). The same
test also passes with the ov7251 driver from my own tree, though there
the first try after a cold boot failed and the second one worked.

One thing I saw on this boot with both drivers, so I don't think it
comes from your series: "csi2-1 error: DPHY non-recoverable
synchronization error" at stream start, two per test run of about a
dozen streams and one at each lock-screen try. None on 27 Nov. I'm still
looking into it on my side.

The tests were run on my Surface by an AI coding assistant (Claude) at
my direction, and it drafted this note.

Tony

