Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.221
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177518;
	b=4Xn5LQEbEPFkoDWDLFke6hC3EN8/GLh2qaTrq48D2D7NWOTGmyS2LP/jGikQDNXpZz9I
	 clyGWBkogsOl5gZMRXQFL8ayVzSL0hPPv9syz88QMEWua+OiFZcv5uPCiyixHmc065aXO
	 kN36rxP9JKFaHTKmU8hXk74oMz9CJ3YQME05pWXe9O30c7NzUbvBYEYMj59AMiURsqqj8
	 wVYGfjEFwiN8bsdLyi7SsmL+NrC0jexpnz2qjl+OlUu5PnqATR7VQsmSrO54Rb+2gt7Xv
	 6G8djSB6Uw4f/vpeZwTMjpSJjRjqElt5qqjuauYWTJP4hJFCBOHrzVkDUvXO2cpcqSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177518;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Date:Message-Id:To:Cc:
	 Subject:From:X-Lms-Return-Path:Mime-Version:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding;
	bh=+m/QpTf5ZVmbadsW5pqk1WGpbpe97axtaysO7t6roc4=;
	b=1bG4aei+ivnYx84Cg8M6cR9PpsRonipPNaK8DZ5Z/ZoFGHmFyg96LSiH/GOVr+5vOvs9
	 jMLNtMi476JWYV7bk0n3fjS3cMD1WZJMo7nzUI1YIEAVJ2HumWZ415d/BfYVji9LYvjW9
	 ki1/fKC4FYVnGl7hKKsOYrcRtjutfOk8a3lU+jLpMgqW4IaYkp2enrFIrVb99fKDc82kJ
	 64lYZ8w4LFzmwAmR2mM+JveGS9xLlvbm729w/pQH/6a4RE56Gnt14vR/qmGoWOkcieR9a
	 0np+i6yZhGp8M0QmnXJ4mSVcyPM0gF1WMc7tpmo2xtZ+HkV/Odcsen5NtING4Pr9sHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.221
Received: from out28-221.mail.aliyun.com (out28-221.mail.aliyun.com [115.124.28.221])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B49B606A31A;
	Wed,  2 Dec 2026 02:11:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B49B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07604783|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0575374-0.00200858-0.940454;FP=7671595169019074466|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037032112;MF=wangjichen@kaihong.com;NM=1;PH=DS;RN=5;RT=5;SR=0;TI=SMTPD_---.kEbW2z0_1796177510;
Received: from localhost(mailfrom:wangjichen@kaihong.com fp:SMTPD_---.kEbW2z0_1796177510 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 02 Dec 2026 10:11:51 +0800
Date: Wed, 02 Dec 2026 10:11:47 +0800
Message-Id: <8b878c802e81b6b8dc57299e05cbda9f3dc94e50.f81f864c.078e.4693.a434.03efef27d55b@feishu.cn>
To: "Hans Verkuil" <hverkuil+cisco@kernel.org>
Cc: "Mauro Carvalho Chehab" <mchehab@kernel.org>, 
	<linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org>, 
	<syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com>
Subject: Re: [PATCH] media: em28xx: check media_device_init() before register
From: =?utf-8?q?=E7=8E=8B=E7=BB=A7=E6=99=A8?= <wangjichen@kaihong.com>
X-Lms-Return-Path: <lba+16b0f7e64+e6a252+kernel.org+wangjichen@kaihong.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <7582800a-9da1-48c1-ac14-c50327ed570b@kernel.org>
References: <20261127035024.3598938-1-wangjichen@kaihong.com>
	<7582800a-9da1-48c1-ac14-c50327ed570b@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable


> From: "Hans Verkuil"<hverkuil+cisco@kernel.org>
> Date:=C2=A0 Tue, Dec 1, 2026, 21:30
> Subject:=C2=A0 Re: [PATCH] media: em28xx: check media_device_init() befor=
e register
> To: "Wang Jichen"<wangjichen@kaihong.com>, "Mauro Carvalho Chehab"<mcheha=
b@kernel.org>, <linux-media@vger.kernel.org>, <linux-kernel@vger.kernel.org=
>
> Cc: <syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com>
> On 27/11/2026 04:50, Wang Jichen wrote:
> > em28xx_init_dev() ignored -ENOMEM from em28xx_media_device_init() while
> > em28xx_usb_probe() still called media_device_register(NULL) under
> > CONFIG_MEDIA_CONTROLLER.
> >=C2=A0
> > Reported-by: syzbot+8769efb8c3d52870334c@syzkaller.appspotmail.com
> > Closes: https://syzbot.org/bug?extid=3D8769efb8c3d52870334c
> > Signed-off-by: Wang Jichen <wangjichen@kaihong.com>
> > ---
> > =C2=A0drivers/media/usb/em28xx/em28xx-cards.c | 16 ++++++++++------
> > =C2=A01 file changed, 10 insertions(+), 6 deletions(-)
> >=C2=A0
> > diff --git a/drivers/media/usb/em28xx/em28xx-cards.c b/drivers/media/us=
b/em28xx/em28xx-cards.c
> > index 8440eafad..8618f4077 100644
> > --- a/drivers/media/usb/em28xx/em28xx-cards.c
> > +++ b/drivers/media/usb/em28xx/em28xx-cards.c
> > @@ -3944,7 +3944,9 @@ static int em28xx_init_dev(struct em28xx *dev, st=
ruct usb_device *udev,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0else
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dev_info(=
&dev->intf->dev, "chip ID is %s\n", chip_name);
> > =C2=A0
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0em28xx_media_device_init(dev, udev);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0retval =3D em28xx_media_device_init(dev, u=
dev);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0if (retval)
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return retval;
> > =C2=A0
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dev->is_audio_only) {
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0retval =
=3D em28xx_audio_setup(dev);
> > @@ -4438,11 +4440,13 @@ static int em28xx_usb_probe(struct usb_interfac=
e *intf,
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * topology will likely change after =
the load of the em28xx subdrivers.
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> > =C2=A0#ifdef CONFIG_MEDIA_CONTROLLER
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0 * No need to check the return value, the =
device will still be
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0 * usable without media controller API.
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> > - =C2=A0 =C2=A0 =C2=A0 =C2=A0retval =3D media_device_register(dev->medi=
a_dev);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0if (dev->media_dev) {
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/*
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * media_devic=
e_register() may fail; the device remains usable
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 * without the=
 media controller API in that case.
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 */
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0media_device_r=
egister(dev->media_dev);
> > + =C2=A0 =C2=A0 =C2=A0 =C2=A0}
> > =C2=A0#endif
> > =C2=A0
> > =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0return 0;
>=C2=A0
> I get this compile warning:
>=C2=A0
> In file included from ./include/media/media-request.h:20,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0from ./incl=
ude/media/videobuf2-core.h:20,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0from ./incl=
ude/media/videobuf2-v4l2.h:16,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0from driver=
s/media/usb/em28xx/em28xx.h:28,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0from driver=
s/media/usb/em28xx/em28xx-cards.c:12:
> drivers/media/usb/em28xx/em28xx-cards.c: In function =E2=80=98em28xx_usb_=
probe=E2=80=99:
> ./include/media/media-device.h:291:37: warning: ignoring return value of =
=E2=80=98__media_device_register=E2=80=99 declared with attribute =E2=80=98=
warn_unused_result=E2=80=99 [-Wunused-result]
> =C2=A0 291 | #define media_device_register(mdev) __media_device_register(=
mdev, THIS_MODULE)
> =C2=A0 =C2=A0 =C2=A0 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> drivers/media/usb/em28xx/em28xx-cards.c:4459:17: note: in expansion of ma=
cro =E2=80=98media_device_register=E2=80=99
> =C2=A04459 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 medi=
a_device_register(dev->media_dev);
> =C2=A0 =C2=A0 =C2=A0 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 ^~~~~~~~~~~~~~~~~~~~~
> ./include/media/media-device.h:291:37: warning: ignoring return value of =
=E2=80=98__media_device_register=E2=80=99 declared with attribute =E2=80=98=
warn_unused_result=E2=80=99 [-Wunused-result]
>=C2=A0
> Regards,
>=C2=A0
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 Hans
>=C2=A0
Hi
=C2=A0=C2=A0=C2=A0 Thanks for the report=EF=BC=8CThis is a known issue =E2=
=80=94 syzbot had already
flagged the unchecked media_device_register() return value before the
Media CI robot caught it on-list.=C2=A0

https://lore.kernel.org/all/8b878c802e81b6b8dc57299e05cbda9f3dc94e50.c31abf=
b7.34f2.47d2.9300.0c94396057a9@feishu.cn/

I'm preparing a v2 that properly
checks the return value and handles the error path, and I'll send it
shortly. The v2 will supersede the earlier version.

Thanks,
Jichen
