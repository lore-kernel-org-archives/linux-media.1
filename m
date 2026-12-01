Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089664;
	b=bdLUzeU/pf1Cci04EhlTCXqxfDmLPY+Q7Y3udmkUf111AZlPlnUwAIKBWj6zoULBhP2q
	 8bUxMAxtL1U06stJqEs63WIiHmtJQPPI3+L/Wf8o6Mt3RALAEZk4PTh9N6b/iUUmmjfD3
	 DNucDRBWSy8dKXtDKgOtumofPjgGNqT/QkSAK9cFj2tnKFRDWaZiyQ/EgVP2xtMbSSFkP
	 9vtptZ3xX9MPinew6mI405RTEI/DX1RBjDmnqOsW1LppOtyOcQBTdWjPcof78C+Ff7Tlv
	 wZNWND59ovwZyzqrqn2pdMjoYxGsS0+8EW9tAebfgXd1Y02B4n/+iEj2RL2BPfO3cmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089664;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:To:Cc:Subject:From:
	 Mime-Version:References:Content-Type:Message-Id:
	 Content-Transfer-Encoding:X-Lms-Return-Path:In-Reply-To:Date;
	bh=tXc4mH9Cvm9S0XtOtG2MGvQYCTX+p6blOM7TKap/nOk=;
	b=0gQ1QiJp6gScuglXLKulGrCmL01yDfKTsxlgWu8Sz4nYo+5rgIX4x541/D7QLoAYW+04
	 QQ2iZE5ogd7oRGFqAt2pWsUDrQQl6mEYeUyDHxbhWEZYypuhXNkj2DwAgOY9Tf/45vnqA
	 ySM1M8bQM4nblvGPhNHTIeK5vsd3ZHIqdLApkuhvVbOYbN09MwrZ9V16iKrscZtVEemp/
	 4DMbLqwwlS+4f+U0edoLE5WZppAszLXxXT55sSYbNyahVk6klCeSi0U0FydjUR/AKGuBL
	 TLRiWVA5cD7AR4xLBUaHKfoskAaXFYCFcpCyHJJQO+RBD3QmBDCvq5qKreOmN4fSO/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kaihong.com;
	spf=pass smtp.mailfrom=kaihong.com;
	arc=none smtp.remote-ip=115.124.28.50
Received: from out28-50.mail.aliyun.com (out28-50.mail.aliyun.com [115.124.28.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6BED606A31A
	for <linux-media@vger.kernel.org>; Tue,  1 Dec 2026 01:47:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6BED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kaihong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kaihong.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.139707|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.00645758-0.00364895-0.989893;FP=7528042653735982882|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033068002237;MF=wangjichen@kaihong.com;NM=1;PH=DS;RN=2;RT=2;SR=0;TI=SMTPD_---.kDmTXNT_1796089650;
Received: from localhost(mailfrom:wangjichen@kaihong.com fp:SMTPD_---.kDmTXNT_1796089650 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 01 Dec 2026 09:47:31 +0800
To: <linux-media@vger.kernel.org>
Cc: "Linux Media CI" <media-ci@linuxtv.org>
Subject: Re: media: em28xx: check media_device_init() before register
From: =?utf-8?q?=E7=8E=8B=E7=BB=A7=E6=99=A8?= <wangjichen@kaihong.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <6b090a59.d47d8cbc.4c082.ff0d@mx.google.com>
Content-Type: text/plain; charset=UTF-8
Message-Id: <8b878c802e81b6b8dc57299e05cbda9f3dc94e50.c31abfb7.34f2.47d2.9300.0c94396057a9@feishu.cn>
Content-Transfer-Encoding: quoted-printable
X-Lms-Return-Path: <lba+16b0e2730+fc4133+vger.kernel.org+wangjichen@kaihong.com>
In-Reply-To: <6b090a59.d47d8cbc.4c082.ff0d@mx.google.com>
Date: Tue, 01 Dec 2026 09:47:27 +0800


> From: "Patchwork Integration"<patchwork@media-ci.org>
> Date:=C2=A0 Fri, Nov 27, 2026, 12:50
> Subject:=C2=A0 Re: media: em28xx: check media_device_init() before regist=
er
> To: "Wang Jichen"<wangjichen@kaihong.com>
> Cc: "Linux Media CI"<media-ci@linuxtv.org>
> Dear Wang Jichen:
>=C2=A0
> Thanks for your patches! Unfortunately the Media CI robot detected some
> issues:
>=C2=A0
> # Test build-basic:x86_64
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
> drivers/media/usb/em28xx/em28xx-cards.c:4451:17: note: in expansion of ma=
cro =E2=80=98media_device_register=E2=80=99
> =C2=A04451 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 medi=
a_device_register(dev->media_dev);
> =C2=A0 =C2=A0 =C2=A0 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 ^~~~~~~~~~~~~~~~~~~~~
> ./include/media/media-device.h:291:37: warning: ignoring return value of =
=E2=80=98__media_device_register=E2=80=99 declared with attribute =E2=80=98=
warn_unused_result=E2=80=99 [-Wunused-result]
>=C2=A0
> # Test build-basic:x86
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
> drivers/media/usb/em28xx/em28xx-cards.c:4451:17: note: in expansion of ma=
cro =E2=80=98media_device_register=E2=80=99
> =C2=A04451 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 medi=
a_device_register(dev->media_dev);
> =C2=A0 =C2=A0 =C2=A0 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 ^~~~~~~~~~~~~~~~~~~~~
> ./include/media/media-device.h:291:37: warning: ignoring return value of =
=E2=80=98__media_device_register=E2=80=99 declared with attribute =E2=80=98=
warn_unused_result=E2=80=99 [-Wunused-result]
>=C2=A0
> # Test static:test-smatch
> ./include/media/media-device.h:291:37: warning: ignoring return value of =
=E2=80=98__media_device_register=E2=80=99 declared with attribute =E2=80=98=
warn_unused_result=E2=80=99 [-Wunused-result]
>=C2=A0
> # Test static:test-sparse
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
> drivers/media/usb/em28xx/em28xx-cards.c:4451:17: note: in expansion of ma=
cro =E2=80=98media_device_register=E2=80=99
> =C2=A04451 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 medi=
a_device_register(dev->media_dev);
> =C2=A0 =C2=A0 =C2=A0 | =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 ^~~~~~~~~~~~~~~~~~~~~
>=C2=A0
>=C2=A0
>=C2=A0
> Please fix your series, and upload a new version. If you have a patchwork
> account, do not forget to mark the current series as Superseded.
>=C2=A0
> For more details, check the full report at:
> https://linux-media.pages.freedesktop.org/-/users/patchwork/-/jobs/117410=
694/artifacts/report.htm .
>=C2=A0
>=C2=A0
I will fix it.

Thanks=C2=A0
Ji Chen


>=C2=A0
> Best regards, and Happy Hacking!
> Media CI robot on behalf of the linux-media community.
>=C2=A0
> ---
> Check the latest rules for contributing your patches at:
> https://docs.kernel.org/driver-api/media/maintainer-entry-profile.html
>=C2=A0
> If you believe that the CI is wrong, kindly open an issue at
> https://gitlab.freedesktop.org/linux-media/media-ci/-/issues or reply-all
> to this message.
>=C2=A0
