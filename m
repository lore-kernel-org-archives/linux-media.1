Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798842648;
	b=lFIdFAaLY6S/smiGHhGnzDkbf7YJlEF6Eheu5QaTMn9FEy59APuxh3yxGgxkl7WjZ/aU
	 GYWt06+9gOaJa5l2joOZZbWpEtSC11VwlXRYHjvn/9XiSzGldQ9asfQZJ1K6Xd9ZusqyT
	 wlPR3v1rJBr82TgFBfNLZbiXlQAhUpl4jYdZDZ784j5Od0F5x/9j3sfMD5jrA0dq3HsNY
	 M2HVh5do767PnF3Gz1Z72cILiw7cUi98J5Fwpgiu8bh3gjAso196IrUez7IdUyLz5gb86
	 SMOpAXZq+CfxRe+ISv/vfg0UvXHYL8ni8wnspEUrlZFTQiJR/hBigVtfZc0KNnERghg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798842648;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kyJHROTGXCYtGvoUYMm/pdixLcgNWxSTqTYJQXmiJ80=;
	b=lvUDQniP3WXvZ4xIb6YOadXNyRlKwBAbd/HNppjNy56OAuISZwrEQ+O2CyqD2ild5eom
	 C01k7L8fCTtG2FNP68ZVHgLrHgdPdO9hlUBicJtYRNK2Zz907YOgyASwvFOPtZgoAnCfH
	 GU1C1T9uQlnPwYcRB6LO4Pc8+PZdxKl3nPJmnp2r+Ks09svbuhFdXYG/yHfjaeYQ+WjVr
	 qKIDzgx8ncERGxd4mx9EFydTqZXOKEBJEnL30E45Ih8aDto1Dy6RJfag+C+ynR0FMa3rY
	 yaSdhxkQFwjzTenHucRlKtB3ZM9G+O40jTL7Ugj2ZxpbzlYVwlf5LXxcmH4S8Y4OYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nYCJA+pz;
	arc=none smtp.remote-ip=79.135.106.102
Received: from mail-106102.protonmail.ch (mail-106102.protonmail.ch [79.135.106.102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C9D1606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 22:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C9D1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=nYCJA+pz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798842645; x=1799101845;
	bh=kyJHROTGXCYtGvoUYMm/pdixLcgNWxSTqTYJQXmiJ80=;
	h=Date:To:From:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=nYCJA+pzQGXkohgTxaPd1lZEVY9b2/YGcSpZjyMfEeD8Gg93nKkQO36tQe7IZnrMm
	 cmSGkWzChwQ9TnChww8gU5qGLyFuAz41f2dZKeFy3Hy8bhxJ7uU0xgJYCKL4F7Rw0X
	 UlEO5hRfPP6rgtD6eNliTneRPOXiXcnCVD9vC5wrKjgf8A4pevSeY508iSsZMGvanl
	 v6L5Gs4oMs9r/8t3ZtniCjwB/yIW83Me04FqV1Wo8Eiu3pn9IPIcgkvawlSH7W3St2
	 s2ucZeJeqJmF9cprKUg45Pa5UALBaIqrzJbTeclRbKfYqMofC61SMR8QRs/zNSlSEc
	 97eYY4nM9ToNg==
Date: Fri, 01 Jan 2027 22:30:40 +0000
To: "linux-media@vger.kernel.org" <linux-media@vger.kernel.org>
From: goldenpatch <goldenpatch@protonmail.com>
Subject: =?utf-8?Q?USB3HDCAP_(1164:f533)_=E2=80=94_merged_driver_may_still_starve_HDMI_frames=3D0;_two_fixes_from_field_testing?=
Message-ID: <OBfj9eC_dJutJ14_y97ssZ599rD-GZQhFhniTLCYJBA986aXHYURdBFfhyAoIxP4TVGIrY9oUorudqMAjx-k34jj_2Xy9TK6RRIX6D3dvUU=@protonmail.com>
Feedback-ID: 17067571:user:proton
X-Pm-Message-ID: d6a2eeb890172e67489b023a45f2e5774a2735cd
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

Hi Matthew, and list,

Resending in plain text =E2=80=94 my note of January 1 reached Matthew dire=
ctly, but majordomo rejected the list copy for containing an HTML part. Sam=
e report, now
updated with our hardware test of the merged build.

I run a StarTech USB3HDCAP (USB id 1164:f533, a genuine Micomsoft XCapture-=
1 clone) on Linux Mint with a RetroTINK 6X feeding its HDMI input. I built =
your
v4 series out-of-tree, fixed two issues on real hardware, and read your mer=
ged driver (commit 95c189b26efb). Today I verified the merged build on the =
same
hardware (built out-of-tree against kernel 7.0.0-56):

1. HDMI starvation: the merged driver streams true 1920x1080 YUYV frames (4=
,147,200 bytes) at full rate on our card =E2=80=94 the CPLD reg 0x00 =3D 0x=
02 bridge route
   at the end of usb3hdcap_component_init() runs at probe and carries it. B=
ut the HDMI init path itself still never routes: cpld_init stamps 0x00 =3D =
0x01
   (mux_val only reaches reg 0x3b) and usb3hdcap_hdmi_init adds no route, s=
o any board not taken through the component path should still starve to fra=
mes=3D0
   exactly as our v4-based build did. Our repair was u3hc_i2c_rmw(hdcap, AD=
DR_CPLD, 0x00, 0xff, 0x02) plus CSC setup after signal lock.

2. Isochronous pacing: with NUM_ISO_PKTS=3D64 the merged build shows phanto=
m skips =E2=80=94 in a 600-frame v4l2-ctl run, normal intervals ~16.0 ms bu=
t 49 intervals
   inflated to ~23.5 ms, spaced exactly every 12th frame (stdev 2.0 ms, 0 s=
equence gaps, 60.14 fps). Buffer timestamps are ktime at completion-callbac=
k
   arrival, so 64-packet slabs fabricate the skips. With our module at pack=
ets-per-iso 8 the same harness and source give 0 anomalies (stdev 0.47 ms);=
 at 2,
   stdev 0.124 ms across 3000 frames with zero gaps, clean in all RetroTINK=
 output modes. MIN_ISO_PKTS=3D8 halving only fires on allocation failure, s=
o it does
   not cover this.

Happy to test candidate patches on real hardware and send a Tested-by. Envi=
ronment: Mint 22.3, kernel 7.0.0-56, merged driver built out-of-tree, Retro=
TINK
6X, OBS verified.

Thanks for giving this card a Linux driver at last =E2=80=94 it works beaut=
ifully.

Patch

