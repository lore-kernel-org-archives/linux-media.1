Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796504838;
	b=ra5QqK01L7B4A89mBhY5gGTPISebQmc/7lpzMa4qwnQqKY2lAVkQF6IcqgriBTlsGRsT
	 fVjnDWs9qchyi7WGWVt25tnbHwJ3AvM1HtDqJyIF6e3TSZgISQytcQGELB3rq3j6vfudr
	 ppUPVDmYs195TdOmr0pepAx2z06+Y/deAYM00Fpk9ZD/2BKpTo1uYAIvVZGqCeaTSdkK3
	 0CiTviO+Yt6rkWCVdOhTQsf1D75l3Lwr/FyyY1PX6sP2115kJM97pP+Bl5hKXAt+i/QWX
	 axq9SL7O5PN9gPyMdSL+LHHUJD4lnP5gTQsO+8m6cQeXkpV6rtDSbP70XGhWjqpqRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796504838;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5nM054kYQda5GHmhGs3f2bY00yKHuBA7C6Cd0pL7Ng0=;
	b=njNusyClY82LPBdq2LsCYk0gRjMeQ+bG+CmG3HiCmx9OdjGESr/uKj7mZJvm06Okbi0g
	 MkEsqUHwMaWKSivAL2dzzBH1dDihIapgeppxCxyA9djHYuLlvlsxUphZ0U5+4ndEMRSFX
	 yx1L2ZjSkeGNYuCMN0bMglShH1LMp0ZXNpqVTFXwFUDG7e4YVgDUoh1VXOb+aIuvCcBvg
	 sKPlDYgtKbvHZ1d9VK8ekWrjWWDGhq3Ah2389EHiEpmplC7igOc6KYnyO3tXAfUV638rg
	 n9Id0sHB25mQZ3I/rJbH2BxWHitTzbduEqZ7U7O72h9ZO1ZGPoIJRjQgn+ApD9+AsYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=j-ernberg.se;
	spf=none smtp.mailfrom=j-ernberg.se;
	dkim=pass header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JGa6oiBR;
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A19B6606A322
	for <linux-media@vger.kernel.org>; Sat,  5 Dec 2026 21:07:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A19B6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=j-ernberg.se
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=j-ernberg-se.20260707.gappssmtp.com header.i=@j-ernberg-se.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=JGa6oiBR
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3ace304021eso21589641fa.2
        for <linux-media@vger.kernel.org>; Sat, 05 Dec 2026 13:07:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=j-ernberg-se.20260707.gappssmtp.com; s=20260707; t=1796504833; x=1797109633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5nM054kYQda5GHmhGs3f2bY00yKHuBA7C6Cd0pL7Ng0=;
        b=JGa6oiBRErZX2fPw+JVfkZMjfepTp35O/WPykzOy5ioEZid2b/CHmW85D1VkjRZ3BU
         COA/FO/9h17RPT8MazOlCYqGJ62RN6cDckr3GINKWtEmnrslCFdWHwMjxe0NlIppi76G
         TxvmqbeQF4YlFsC3XJHraikhv7S16uvRjTAkhoUb7G1bRwnuD+Bvyx+JXLwNEFeiPz0F
         HD2MIjtUPqsimbqptngI9lDhl6n3J++Mk6fZKA5PHgIvl6G49wpsH8rLYOdyjxRofJkH
         UYwuJMIpqKfKD7b0oB8YN45xpGKP0Q3YIlPoz/6lhO09lszr2Wgm1pxiLgC/ABW5gqWd
         klRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796504833; x=1797109633;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5nM054kYQda5GHmhGs3f2bY00yKHuBA7C6Cd0pL7Ng0=;
        b=x7HOnqonDW1Tmra4YUC/ftAR3ho1oEaKEzI36X76zUnYOj+SLKJDXziQDrK8dma7pz
         yiLBa72R0FeN9ejXo4y3YB8WvCM/x3hhtiCgodfhv8rCWZkBXl7wD/YvJfrgf8GRsqmR
         PrtlLxGwQZyEiZixslbu78u7Va+Nj2cFys68gvjsbgYvfkbkx/nhJEYoDNeHL50ppINX
         XxQAUy2zT5oHDnYhCbLupUUB6YitSh2HImH0zLN7ZjHGg/vvS8+GwsqnXbuSvZJHOokI
         Im+9BxFzP3lKl0UhAkCOpZJqb+ui5e3PJdiFFoqLoRtgs9XjZxp6cwsN2KnXl9qG+IZ0
         u9xg==
X-Gm-Message-State: AB4q+uGeQZx3sdX3xL+/SKZOwN8rJwN8Q5bbj5JTPX+8fr1bL1rINfKQ
	NRBZJ0F0Fki74czl0HZ2kCUu63sQ4Lv7FRB+wGyyIbGvztXjM87XEG1zCye5zKvxNLgHCFKQylo
	ovT91l7c=
X-Gm-Gg: AZFdTZePmHU8W/R3hYGfkhVVFksoqovyRXwO25OgMUK87pgQ+Vm9TKqUshl6DWAHxjm
	gjxdYUZC5Dfa+hf48bR4L6Zt6WXj3prNuDqvJaZ3ufEQNc0clO4i9YJVbij5K8myQSBna8IQIxf
	nzxvKJ6ppTZYvnYd7YAdw7hMC21x+NPw/0AqJEuQvU0vujkr6P4gl+0JGleTGVSbBccaHSHwUY8
	D9ujPbcCryORYEnP5yKjItLOALQJKNP9AoIMifWP1FrCIFEiG8r5Ogp9pGNOQmWhl0htY8KeMoI
	cq8k4ekdu3uAw4QrOcxD0f2BsjqwWc7SgVweWSid64UiZISI/tCyT4N9vkZEgHSePno/WYqa4iH
	B9CtpWf/D7WKmFCF7MDabCKi2OHzPeQLxlToR/OJtndBgi7dkymhljIE8yBdlGphYM9R4evk4uH
	gx/yCrVIsAT1N1RyV6hXAnRA9DgJ2zIpqIx6nPzMzTS3cezFf1HqSrLSEDTnoVtbxNVLeipizFW
	ebFXumESDyc8pmXwmjd3Dg+DqhdMfOpcsKKy23sLsvQhzWtW/vbBYMErpySY94wC0+rVli+9689
	2U2P95hZemsIDmzjMLsof4+tRbFyoRnWxAPWGS6S+lYKZMYtWioKi8wzrKIHOCicDt3/thssMnr
	ImYkAMiH4Wx3S5vIj7NlNFLO2YyBj/3kMnhptYlBv4k8=
X-Received: by 2002:a05:651c:2541:20b0:3ac:429f:6d93 with SMTP id 38308e7fff4ca-3b0044fdb5cmr11115021fa.29.1796504833337;
        Sat, 05 Dec 2026 13:07:13 -0800 (PST)
Received: from localhost (78-68-185-168-no2360.tbcn.telia.com. [78.68.185.168])
        by smtp.gmail.com with UTF8SMTPSA id 38308e7fff4ca-3b0036cb9f9sm22653461fa.5.2026.12.05.13.07.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 13:07:11 -0800 (PST)
From: John Ernberg <j@j-ernberg.se>
To: linux-media@vger.kernel.org
Cc: Hans Verkuil <hverkuil+cisco@kernel.org>,
	John Ernberg <j@j-ernberg.se>
Subject: [PATCH v4l-utils] contrib: gconv: Don't clobber gconv-modules on install
Date: Sat,  5 Dec 2026 22:07:02 +0100
Message-ID: <20261205210702.2982146-1-j@j-ernberg.se>
X-Mailer: git-send-email 2.56.0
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

glibc already provides a file gconv-modules, that meson will happily
overwrite given the chance.

Since glibc 2.34 the gconv-modules can be installed in a subdirectory
called gconv-modules.d to make it easier for 3rd party projects to add
their own definitions.

Utilize this to avoide clobbering the glibc file.

Keep the gconv-modules filename as is in the repository to keep the
structure self-documenting.

Signed-off-by: John Ernberg <j@j-ernberg.se>

---

glibc 2.34 was released in 2021
meson 0.46.0 (added rename directive in install_data()) was released in 2018

v2:
 - Expand commit message to clarify the actual issue. (Hans Verkuil)

v1: https://lore.kernel.org/linux-media/20260918164751.3617371-1-j@j-ernberg.se/

--- libv4l-1.28.1/contrib/gconv/meson.build.old	2026-05-03 21:06:00.999985109 +0200
+++ libv4l-1.28.1/contrib/gconv/meson.build	2026-05-03 21:08:56.235020477 +0200
@@ -41,4 +41,4 @@
 
 dep_en300_468_tab00 = declare_dependency(link_with : en300_468_tab00)
 
-install_data('gconv-modules', install_dir : gconv_install_dir)
+install_data('gconv-modules', install_dir : gconv_install_dir, rename : [ 'gconv-modules.d/v4l.conf' ])
