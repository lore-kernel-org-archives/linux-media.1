Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.245
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797773411;
	b=t2dZJA4FMJ0MUINTthVjPXxPAUPYeAMhmYzjBWkG0gySbjy/EKej4mQRiTMhSopsH+rD
	 8ILABazfs7/FwBg5LEnzkOpa5vaTXq5GGxJM+TXZqcYYKjffK06gdzFd9dXX/a8HPTGoH
	 ib2jRbERuGejtYr5tkzb8fFdokqhSHMiDo3zMCaX4uDZ6iaCNRyryjBhc4mVFxsquH6X8
	 ItBYjqi/CDC1exoo18T+9P2Jo5Toiy+TQdAeAUzPnqZtxWYSaNkXOTwk4rAVYN438ErS5
	 tk26llubZDuZaZQminfu22UdSSpaYC/6y/difg4lpwCVV+aPxhqcnhBV+8KMj3MWYCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797773411;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gPWQMwp7l5W163bRES3obTwTD6L/hJJ3ldHD8eVC7A4=;
	b=Bkak4YRXUOmUhA4vjNYkoVs8xBjRuxew9Ulyu8S6++n8ge+Yyr6w80kfvEJ9z7GAhGtd
	 GyCKjkSHq/yKhSkRq47bXGcssOEvzO0skSeREh88SsTs2CvESqFBA+SFGg2NqCOJ4yej2
	 zZDaFfxWLl8ccKc+SgKyxoRMTYruq6mEMBMv7TyOY+Lpb/918XIb+5luuCiTdcBfXTsDk
	 ESKCWlAWhN+Fm+joUGRNi9RKaW/tB6AU97IteWQnDglPGSMAxJNxs1NWSpjzt+i6vMNDU
	 PlC4jRq4WZQYRzNjYOsXC+gAsydUbt6w4QvQIYzwrEv3w7YSWImv4NtZVQOcoZkbP7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=foxmail.com;
	spf=pass smtp.mailfrom=foxmail.com;
	dkim=pass header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=DdHkuyTZ;
	arc=none smtp.remote-ip=203.205.221.245
Received: from out203-205-221-245.mail.qq.com (out203-205-221-245.mail.qq.com [203.205.221.245])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9AE5606A333;
	Sun, 20 Dec 2026 13:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9AE5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=foxmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=foxmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=foxmail.com header.i=@foxmail.com header.a=rsa-sha256 header.s=s201512 header.b=DdHkuyTZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=foxmail.com;
	s=s201512; t=1797773401;
	bh=gPWQMwp7l5W163bRES3obTwTD6L/hJJ3ldHD8eVC7A4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DdHkuyTZc+1KIpx07dxATbfEsPaF+gsA43M//gImTaptj41TlCOoB8kWnmZ6pApPi
	 r6JSL8vHd9i+2f/f/IomP/V6AMU+07si/igbQJ4ds0CWjCugZeKhJ+ydFDq0jQM81g
	 hDI9kJZHaI1rZUX45mgcrI3fYHrd6y08ok/nidEw=
Received: from lab420-MS-7D42 ([240e:604:761::646:697f])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 77A3BAF2; Sun, 20 Dec 2026 21:29:58 +0800
X-QQ-mid: xmsmtpt1797773398tx49mm624
Message-ID: <tencent_4DA3FEEA10565BA62B613260B6B525252F07@qq.com>
X-QQ-XMAILINFO: M9IkCq5LT1vIWkJo54zIvQCAwbaHLvLMjR1s5X+oztF+NuXwA1+ajf06+HqQ6M
	 sK1muusje9CUXNZplQODueppqqm5G3zyN++oS4YQorFpPlsZLhgXY3g0h4qxO1mMW+9IynirVXWj
	 BEMKhcY6mCe3r6nsIrig6WzjNg1iiQAITKHFfNsByN2HecXJ+xxtr7F0C2xL94wso8teLXoYlRb9
	 yw2Nkdpm+e5pT9Hwf2kA1zkn46AuV53tcbHrd8hO4pWkZgbncEor0U480vw12GGuLkUTHogeIXfw
	 wLybqRJ3mUkw8bnFwlMbmV1n0E8xaOQMQ26x6XOnMbIQluThHXWDcQaExpWs/tCfT5VkaJtiNdWq
	 7keTi5ehcGBJEDQLSFbu+5UyqSoqptqLLlwj9lzSZYiOxi1XHx8sTGUZ7xOkbAq8em+bJwUU8A9Z
	 sOS4UeGnCAS8CsWwuT6S6X4khSWOq8EpaBR1egylDImhpR16EzEC8zjsaVggq0QO3h6iei1FNFkW
	 vamzTCv8ff30+mfl/yeV73pfCUiKPu+lZ03QHrHJc/4uAlfasAV6GA6kLPHCXspSzwpgG/MhQHYk
	 RzakR/iOR6jki4bvJAzoT4qzJJprzTPCkz/0iH1M8KZwKW9VT6MpDayneEZemFTGN6dsFEXF/xG0
	 YxgkxSbvwlRID4GN6OctHoucaNVYZDorMpQr0llOYmhGoJ4hU6rp+TYdW+aqKBYR7U76UUxK4GvB
	 m2UvM76Q5S1G9QHnBJ9Xqqeuv5SBlqzIwh2S1Zjs9zACJciEq/FqwyaYs2c4s4GftAyWJiwxZOE7
	 +cSuyUM9Up5uDvROL2KRYrOiJ/Y9qDhyhwvfVL7tW7m++F5Z4KsgQntFtkB7LTl788AGHZRsrZKV
	 9F/TCJY9k846FqTXTqEtlx4S+nEdvKZjM6aVIAWYOk/S/gl78N285TcgIXALXSPusoEzBwSlkYGm
	 5CumCx7LX8DBhmFKx8G+9WQj4zd883ygL+fnsJhCCxSSD+z83ys1VdsHN/fAKV48xVeElYLS5RCm
	 YW45Kf7LqJiZqxW0X+UTjpJHVTWnbVS1hmQaZmTsqNM0y2eq8D1P4FNFdoHY5xP8E8bwE6Iz7d7y
	 uTRrZWhjih/0YTI0GlYZ5LxSlQTT6BTC7/vlA7xEGmUgdl0coMEMHrS9raieC84Cl+cJBdHfEIjQ
	 rVdN1+2Exi9+L8+MU9MUoYGNRc
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: Wencong Xu <xuwencong2003@foxmail.com>
To: 25031212351@stu.xidian.edu.cn,
	mchehab@kernel.org
Cc: mchehab+huawei@kernel.org,
	hverkuil+cisco@kernel.org,
	tiwai@suse.com,
	perex@perex.cz,
	byu@xidian.edu.cn,
	wencheng@xidian.edu.cn,
	linux-media@vger.kernel.org,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: usbtv: fix use-after-free on device disconnect
Date: Sun, 20 Dec 2026 21:29:58 +0800
X-OQ-MSGID: <20261220132958.705205-1-xuwencong2003@foxmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261101083032.14459-1-25031212351@stu.xidian.edu.cn>
References: <20261101083032.14459-1-25031212351@stu.xidian.edu.cn>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi,

I independently reproduced the same slab-use-after-free on Linux 6.18.55
(KASAN) and confirmed the vulnerable code is still present in v6.18.68, so
this patch looks correct and still needed. In my case the UAF fires even
with no ALSA PCM file open: on USB disconnect usbtv_disconnect() ->
usbtv_audio_free() -> snd_card_free_when_closed() releases the card
immediately, and snd_card_do_free() does put_device(card->dev) on
&intf->dev (because snd_card_set_dev() overwrote the parent passed to
snd_card_new() without taking a reference). The interface's last
reference then drops inside usbtv_video_free() ->
v4l2_device_disconnect() -> put_device(), and usb_unbind_interface()
dereferences intf->cur_altsetting after driver->disconnect() returns:

  BUG: KASAN: slab-use-after-free in usb_unbind_interface+0x203/0x560
  Read of size 8 at addr ffff88801e779008 by task kworker/1:1/82
  Call Trace:
   usb_unbind_interface+0x203/0x560 drivers/usb/core/driver.c:464
   device_release_driver_internal+0x32b/0x530
   bus_remove_device+0x2fa/0x3a0
   device_del+0x3c2/0x5f0
   usb_disable_device+0x26e/0x500
   usb_disconnect+0x1e7/0x5d0
   hub_event+0x17a6/0x3420

  Allocated by task 82:
   usb_set_configuration+0x2c5/0x1470
   ...

  Freed by task 82:
   device_release+0x7f/0x150
   kobject_put+0x195/0x300
   v4l2_device_disconnect+0x65/0x80
   usbtv_video_free+0x25/0x30
   usbtv_disconnect+0x54/0xa0
   usb_unbind_interface+0x1f5/0x560

This triggers reliably with a minimal USBTV007 emulation on dummy_hcd
followed by disconnect after probe, without opening any ALSA/V4L2 device
nodes or racing with ioctls.

Two small notes on the patch:

1. The commit that exposes the refcount imbalance is fd95e68df6fe
   ("ALSA: core: Fix potential UAF after asynchronous card release"), which
   changed snd_card_init() to card->dev = get_device(parent) and added
   put_device(card->dev) in snd_card_do_free(). Before that commit the plain
   pointer overwrite in snd_card_set_dev() did not drop a reference. So the
   Fixes tag may be better pointed at fd95e68df6fe (backported to 6.18.y as
   2dec4642589a); 63ddf68de52e predates the actual regression and kernels
   without fd95e68df6fe do not hit this UAF.

2. snd_card_init() also sets card->card_dev.parent = parent, so passing
   usbtv->dev to snd_card_new() moves the card's sysfs directory from the
   USB device (e.g. .../1-1/sound/cardN) to the interface directory
   (.../1-1:1.0/sound/cardN). That matches what snd-usb-audio does, so it
   is probably fine, but the commit message's claim that "the sysfs
   location of the card ... stay the same" looks inaccurate.

-- 
Wencong Xu <xuwencong2003@foxmail.com>

