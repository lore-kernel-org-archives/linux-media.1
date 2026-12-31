Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798693690;
	b=wQj474B0BJkNJZRqoUUkBxj7goG2yXIQ+864A5FBLBb3JXtZsnO0AR5Um2+YPmPpBh28
	 QEytvecGBdz3T2fWCAIUJN0oJZgsl7AZ0/LcMdjPJ2F0T68Eq95/arXqv9XP/rM+zOpSE
	 +zFgBTNDn/i+/DjKs/qiTkVpRaUxO4hBwSDTJImLsF0wWZCG86suzyC8kUwZPCPk3cOvs
	 Stg7A7rofULBHmLzhPjZkGcb5Qb6J/oXHdjXOU+hMJVVT6ivJq8HxDNrZp7fSgLovdXQE
	 sK8ZctbVlYPx0KBd/3Bs+auWsQSpHJDDYNWMiFd/Q/MBp5SxwBnwSFUSBMvfDjzVhqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
	b=Cby+kcgORgL93Slxs7nk0SYudRPSjhP4WWCUvR1pWzj1ZIK7zqmf0/UT9yJdALFonrMs
	 GuJ/xDRW22cs5nYWNNJr7QAe+s0D967BN7szOiOduNU2CHuQTrUD3Lt9WNS9Zy25qBsm3
	 fNkxba/sPrPsjF87f57ahgfvhhmr/qAWGDk5wc9ivJ5+hyT8L02aFa2YLBASPEe4oPgeT
	 CYW2N+dwSf7RmjT5Hoi36DbAxHHStAS6ZXFAdcRtLfwmLghVxcMNiDpMHTd03OG9Nu6UR
	 b/YQ/1JWT8tRa/OfT0JqNB4TG0KIuuOvmKgZwESWiI0VGhMcTUr2EmD0mZvKdR6XZNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=null-ptr.net;
	spf=pass smtp.mailfrom=null-ptr.net;
	dkim=pass header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=oaVIMHiy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.171
Received: from mail-vk1-f171.google.com (mail-vk1-f171.google.com [209.85.221.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23668606A683
	for <linux-media@vger.kernel.org>; Thu, 31 Dec 2026 05:08:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23668606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=null-ptr.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=null-ptr.net header.i=@null-ptr.net header.a=rsa-sha256 header.s=google header.b=oaVIMHiy
Received: by mail-vk1-f171.google.com with SMTP id 71dfb90a1353d-5f19b8bba8fso5728237e0c.1
        for <linux-media@vger.kernel.org>; Wed, 30 Dec 2026 21:08:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798693689; cv=none;
        d=google.com; s=arc-20260327;
        b=ib6zi+chHyjByfps9gv8FEMN3GKrIOLaSVBSNVYQAht+UCQ4XoXQaTj6DObldQsCFG
         AdNpoWdwi9tuftbf/Ln8X0jLL+aawWJPPL9FFZXoJr5u4noRUxqUghfS+YeGgZeBrrfI
         r/2dP/k4kl1zej96nQXI2pc0GEis9YnmMlwofmrWZkBSClsRVvXIBcWSrdzeSjEa3wWQ
         SbNvXVwOWvsNbVpDdwazgauijeIdUJv3LIP6f5AaMGokvMfa5RYpjK/XzeUHJ2thw/F7
         0mnuu+2qgOHmHh1GxK6WhLzPA0UWkpt6WuULesu0iXBacloUAUHGdjxlIOceLHI7CWft
         R+ng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        fh=PvIc3WuBqV3/qxoi+WknJk51vMl6srhsg2TSVfJ78gU=;
        b=W0AC40Cv2yHMI5kdix5K99pQHfMJh0cWyZKuoJf6XVxZnKNBNId+BS2HRE9sdYYTd2
         5LCedi08HBWA42F2hmPgrFUIaA81DtPjEBhtRZdTGbP5j0A7X2tsYfnOIcaUaETU50qv
         OXLJ+KP7uGj/uhTVkchj5K/zLdI1uIsQdoLoT2izkD/83SyLQb0ChF6uMxMxaCDgv7ti
         8UyTXxc4s6TEjPO1OciAxcVNs/c+lQoOYcc+mnd3uz+j45CluimOz5tKA0NXr0EBKaFJ
         5v+i+zn+9X+4HN+1mkkcy51nB7hpO8b/5+4wviu3an7qv0fCSsgb9vWpYeTrI5mLT7p8
         rhRg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=null-ptr.net; s=google; t=1798693689; x=1799298489; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        b=oaVIMHiylIcrnwiDa9BNxNyp7M+hFpFh1e4bi1gRgBlR85HENZl0W8He2hLmSnww0k
         E9AwkeU3C4QOFfFb97K/WFkwzX6yl2t6/BufhIyAPPT5THXuazEcgCzuKv2WOfw9//H+
         HhxTE0NpijbZFA3EMQ3RFamvxqI5eKXRtnx2r9SB8gh57nvnUdqRPXyUdfsw2pEF4jjR
         dCmcZIZS1HZSt1Tx+W1Q55+MieK+4p2wvgaDWcVgZbv6w/MS3ovcYSwKqiJYz573dDHT
         KVtdd1f3UKxF0dINX86W2+VWHxo44p+C9T5jQ9SZ/hiED37YuOkO6kpVlQwTe6fIDtw0
         aS4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798693689; x=1799298489;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A4sYmNg2IM/uzercDe4+LLnZ5k+SSqFKJCYbLX6wZrA=;
        b=SkEpS+Cq0zAzsQUyo31AEUTgeV9cxeImqIQ2JtfL2PUbaaVwCeSF851SeMDbDpeAxv
         33jXSuvSwhWGhMegHMv4ZHfU5DB9omxP+9wSiXj3E3K7ed6H8KbvdtW75+Nix2+oiofl
         Uu4Vq7miu3SvU0KAef0Ar6AUPT3rNt9+CE6M6e5yDTaJI08rjBQ4DdgXggnTcAZncY6x
         b1Z+XuyfON4NhW0WqDbEiSgaUAyXhRAzM6Y2jB33sRUwzfxlUj75GclhhsajQgN9grJ8
         9A0ibkLndGPc/3rZpLWIleWWsZaNpZI9hBA6OJMT4QlgSf+16SjCilTJjgmy5vR0KzW+
         0EDw==
X-Forwarded-Encrypted: i=1; AL+hErHkj8W/uEyhzqkZnuQIw5bI1ZpLQD7q43Fpl/EBqpuD3zVij0hoJpuxYLxUSALCb25R4aaYoWN7UG2deQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGBXRmVRp1HYz5uo1puiQL1jLlBbgMWOk1JkcO2Qaw8erC3Zr09
	4P5arGv7PtL1bNOBOWLbVgkwvy5oZzht9Wj43bzRehBOrnLG5QFYulvx93kgsTO/pdfLeWHsfwm
	PULqrJB4SZSov0G5e0fs5vExXVRBoAVHRO994iUmx8w==
X-Gm-Gg: AZFdTZcX4VLvnOjtJ0Q+TstTHKEtJSgrRfvpnt6zMDaM19aoDE8KjxYlVS/fslaY4uf
	QWk+npuurz2h0zOS9T4QOsh+z91D3w75fX5azWhrN/ilkFjEZAS6JCo16mTVWCdonq1VjoBIDhM
	0Liq3RI2vNReDDN4siSjU8nmqEQlg0nUiFh1xP/26jyJWtAbYrRQZxGm+z3CmRFCZnCFBjRRAHS
	6W48YpY5H9I1GZ+SHCJPPwE0ddG7FqffbYq4Ax41/QY/425FhGEkSsZTp2JYCOY/NEjbRXyvEvx
	5zg5JDLPBlsxqgu8+3Ebb23+/ubS758DAwuRIkeXxbk6pq/o0Tkv2hDwRvpeT+fHBGPFJaI8gc5
	cDukrrmqZD3vx+Bg3X5/4BE0PjKj9wpB3jcFCG7bAUIO61bZNQaBxFwhP/PKivlfoV3UcMWP58l
	CPGwJ3CwBt8XG4
X-Received: by 2002:a05:6122:2984:b0:5f1:d88a:d905 with SMTP id
 71dfb90a1353d-5f1f2486341mr6702852e0c.19.1798693688954; Wed, 30 Dec 2026
 21:08:08 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1794666330.git.daniel@makrotopia.org> <20261230113702.1817047-1-b2rancourt@gmail.com>
In-Reply-To: <20261230113702.1817047-1-b2rancourt@gmail.com>
From: Dustin Lundquist <dustin@null-ptr.net>
Date: Wed, 30 Dec 2026 21:07:57 -0800
X-Gm-Features: Aa3M54qiFasCC7imk23rgk4bT-Pcs5xEgt886SF1L1lStKkJT_am6Xi3E3WLQWg
Message-ID: <CAM=UhHtsjbFM0Lo1AHZWs3MpGdQ9Y9oLZRziGWaJsH2Wo422WA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/5] media: rockchip: rkvenc: Fix and extend encoding
 on the RK3566
To: Benoit DE RANCOURT <b2rancourt@gmail.com>
Cc: Daniel Golle <daniel@makrotopia.org>, 
	Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Detlev Casanova <detlev.casanova@collabora.com>, Heiko Stuebner <heiko@sntech.de>, 
	linux-media@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Benoit, Daniel,

> Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets t=
he
> bit on both variants. [...] I do not have an RV1126: could you check it
> there? Patches 3 to 5 apply to it too, and are not tested on it either.

I tested the series on an RV1126 (GL.iNet Comet, GL-RM1), on top of RFC v2
from OpenWrt commit 5dfb7451eb7f, with a 6.18.71 kernel.
I needed a one-line build fix, as v4l2_m2m_buf_copy_metadata() takes a thir=
d
argument in my tree.

I encoded 10 generated frames at a fixed QP of 24, decoded them with ffmpeg
and compared the luma with the source, at 640x480, 1280x720, 1920x1080 and
2560x1440, from NV12 and UYVY, in H.264 and in HEVC.

Patch 1: the RV1126 does not seem to need it. I made the bit switchable at
run time: at all four sizes the H.264 streams from NV12 are byte-identical
with and without it. The luma PSNR is 38 to 39 dB either way (the source ha=
s
noise in it), without decoding errors. So the bit does no harm here either.

Patch 2: no change on the RV1126, as expected. Two runs on the same NV12
pictures give identical streams at all four sizes, in both codecs.

Patch 3: YUYV, UYVY, RGB24, BGR24 and XBGR32 work at 1280x720 in both
codecs. I only compared the luma, not the chroma.

Patch 4: the parameter sets are repeated before each IDR picture in H.264,
and ffprobe reports constrained baseline. I did not test the repetition in
HEVC.

Patch 5: confirmed. With 1920x1080 noise and a highest QP of 32, the first =
I
frame fails with the default buffer size. With sizeimage set to 3110400, al=
l
5 frames are encoded, in both codecs.

HEVC wider than 2048 pixels is fine on the RV1126: 2560x1440 decodes
correctly, 38 dB as at the smaller sizes.

These were short generated clips, I did not test live captures with the
series.

The tests were run with the help of an AI coding assistant (Claude Opus 5.6=
).

Dustin

On Wed, Dec 30, 2026 at 3:37=E2=80=AFAM Benoit DE RANCOURT <b2rancourt@gmai=
l.com> wrote:
>
> Hi Daniel,
>
> You wrote that you would test the vepu540 variant on an RK3568 board befo=
re
> the next version. I use your driver on an RK3566, to stream an HDMI captu=
re
> in H.264, and these are the changes it needed:
>
> - H.264 pictures are corrupted without the "cross lines" bit (patch 1);
> - the motion search uses the RAM layout of the RV1126 (patch 2);
> - packed YUV 4:2:2 and RGB input (patch 3);
> - controls that applications written for other encoders expect (patch 4);
> - the requested size of the coded buffers is ignored, so frames can still=
 be
>   lost when the application limits the QP (patch 5).
>
> Patch 1 probably matters for the RV1126 as well, as Rockchip's MPP sets t=
he
> bit on both variants. On the RK3566, streams up to 1920 pixels wide decod=
e
> without any error although they are corrupted, so the problem only shows =
when
> the pictures are compared with the source. I do not have an RV1126: could=
 you
> check it there? Patches 3 to 5 apply to it too, and are not tested on it
> either.
>
> If the driver moves to the DRM side, I expect patches 1 and 2 to remain
> relevant, as they are about the register values.
>
> The base is RFC v2 as found in OpenWrt (commit 5dfb7451eb7f, patches 183-=
03
> and 183-06 for Linux 6.18), ported to Linux 7.4. I did not find that vers=
ion
> on the list. Feel free to fold these changes into your next version, or t=
ell
> me which tree to rebase them on.
>
> Tested on a BigTreeTech CB2 (RK3566) with Linux 7.4, by comparing the dec=
oded
> streams with the source, at 640x480, 1280x720, 1920x1080 and 2560x1440 in
> H.264 and in HEVC, and with live 1920x1080p50 captures.
>
> Two problems remain on the RK3566, with or without these patches:
>
> - HEVC pictures wider than 2048 pixels are wrong, from the first frame:
>   2048x1152 is fine, 2304x1296 and 2560x1440 are not;
> - for pictures wider than 1920 pixels, two runs on the same pictures give
>   different streams. In H.264, and in HEVC up to 2048 pixels, they still
>   decode correctly.
>
> This work was done with AI coding assistants: Claude Opus 5.6 and
> GPT-6.3-Astra.
>
> Benoit
>
> Benoit DE RANCOURT (5):
>   media: rockchip: rkvenc: Encode H.264 slices of several rows correctly
>   media: rockchip: rkvenc: Size the motion search RAM of the vepu540
>   media: rockchip: rkvenc: Accept packed YUV 4:2:2 and RGB pictures
>   media: rockchip: rkvenc: Add the repeated header control and
>     constrained baseline
>   media: rockchip: rkvenc: Honour the requested size of the coded
>     buffers
>
>  .../media/platform/rockchip/rkvenc/Kconfig    |   5 +-
>  .../platform/rockchip/rkvenc/rkvenc-v4l2.c    | 120 ++++++++++++++----
>  .../rockchip/rkvenc/rkvenc-vepu541-h264.c     |  48 ++++++-
>  .../rockchip/rkvenc/rkvenc-vepu541-hevc.c     |   9 +-
>  .../rockchip/rkvenc/rkvenc-vepu541-regs.h     |  26 ++++
>  .../platform/rockchip/rkvenc/rkvenc-vepu541.c |  25 +++-
>  .../platform/rockchip/rkvenc/rkvenc-vepu541.h |  21 +++
>  .../media/platform/rockchip/rkvenc/rkvenc.h   |   5 +-
>  8 files changed, 222 insertions(+), 37 deletions(-)
>
> --
> 2.56.1
>
