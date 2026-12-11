Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980865;
	b=rtw964Wlsl2nALgtYr2q1YK1/6zjkVexhDQVqjCNbF//trnXp9pxbV0r4e9z3twST35F
	 OBOdKok6xUse3zj6iiHQVQ3/9imDnFcVPUu0gx+kDnGXW+gSiiSAXPGLfbQBoPsZ3ARGW
	 ggTcfXyynfbXNPECXx4f2Nd3FA9s3ZyRtwA6r60bKoLtKVB+LZ5dHoh2YM4d9bkfqyptf
	 1LJHGhNOQPIyD/M15MtZx6SHC34rTA0BPpKEtrDlaoA1z5DUkMBAgKQzBtE/pC1yqmI92
	 5GtyQj6UWqp9SdhXgCdgGvFEwSgsL75hSKPs+aWJnBv9BEmMqZ7vHqtYwgsPy+vOGRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LS/aIIob6h2AmPD6AvSoH3SDA3X2QIGe9YVJhX4F1+c=;
	b=R9AjP4yjOR1yW2XNxKCRWiCUdDgU07pYrN3B4HEGzlZh9jJn5fHLmwJSs3mxR8HvLL2e
	 cLFSX79t7vD0u1U0Fl1UFdReQd/C1T9JiwO5ju7pTI7KfXVLo3Mu39gd0lJGzyeJSzH6z
	 hD9g5sAezMG9M75cE0Lpa4anyDEw2/fsMR8X4zX1O29E0TcUKHBPi7lkDFE3l3IGXEqDY
	 htyH2LO2RioIy5iboXjrdgPVrExqZFwuHkw1OrUS6b+Iq6pj717GOPHJ5kSYfu6PEFbPU
	 /SlvG2YewWr+O5h/VP9+Ukzz1OmSQjlpXXvrVIucyMEyGsUahGNax013zVz6tBa39SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Re62uiLb;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C901606A334
	for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 09:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C901606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Re62uiLb
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1b81f073so242185e9.1
        for <linux-media@vger.kernel.org>; Fri, 11 Dec 2026 01:21:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796980864; x=1797585664; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LS/aIIob6h2AmPD6AvSoH3SDA3X2QIGe9YVJhX4F1+c=;
        b=Re62uiLbauXNjI/oRAGkE9KrD5byGQ28P1P8ZUE7/GUz3fpcQzKAogctH2Z9iuAh0R
         6qv/KfACig1cQr45x/cm3BSoX5ytP3PJLguS32qiBZ5J2+7zatIdyZ2vYOXQKC6Rrdvo
         VFwtPej/R4CQXLY+6JTA7Y1nrE8hYIrj4W4kW1/DVUft0CFuZ7dh5obtumA0Xcuq6hKH
         yM/lydH7uXZzyKTLPn6y7QYvj7WxesWfRpetHI6l9Gp3l5MkoNLXS4uQFHITZihr/JvN
         Xhi9BtWnmMFyIXxscLBYF3ctyADaBs7IjBjKoU4KJ5gWbj2KN29O2EGIwMpEpDmC1Qhc
         YFyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796980864; x=1797585664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LS/aIIob6h2AmPD6AvSoH3SDA3X2QIGe9YVJhX4F1+c=;
        b=zwJ2ul7ofJeZm4DXFNSKA2870RXwMJB527z2nZvKEjmos9oq958Vlf4Wiw/wUdqg2M
         W0CKr+VuCpoRdXXqw+ioLj/sb7l6rCV2jutpoOOMWXo3LaTIRNFVKSz+khzf4PAXuRO3
         QjcHkfP3U9xR46MgkXe4vb2LKI2QVl/HvrL0c2DHKeMo9/UEUozqN09a0CbZ5wxMsLaf
         8Qr1aAEDH3kkKLNbW6dGbvWU3FaEoyRPK5U/dM8ZfR2Qtp1xvRFnHocRP1PHY9XaeFoT
         F3WYcyGlcq+NMyrrJS7V7DWqmhN5rAqSKmSH0VEkg22qdoU10ih4J++v5qXGQ88Qqqk5
         g/WQ==
X-Gm-Message-State: APuU4Z/sQQOoB7J7BlUj1aBcGLpIFwoixYnkLMClszUdSBVabIQ3IlhH
	dFs679BXIj2xV462tdbZrFBL2V5vUHamptVo4Hwi8ziwtO1A5q9UQJeJ
X-Gm-Gg: AZFdTZfUqh0wfQcQbpDmBS0fYmGvqAxFlZC+3FOhA4hozyKlEfPOBGBCQhrr3BsXiVx
	3WbVfJ19kqwpoP4THEXWawZflErTPypl1mYcNqj9qubQ0YtEbhd7m7C/frM6/8kJr8Zi78frEgN
	78KWXdUteM10Qw0mU52kYnGJhuQ7TmdxWU0X4CMY6hzFHHUysBH7pwpXTNEFfxzwRMv7KwTRr8D
	lKCQd0YZZbcOPKA78vY9MLZ4dLflis1LvgiDwd9HI7hQwdKV1AO9F6mpZHGJ2ZxUqc48QNk7euC
	WpoXbuQyLdzMVP8dAJeerJBEhUg5wI9/Ys/YnTxhfcihlnVSlQdWQHV1mjSao44N2Q/BUIPLFj5
	sPeOLsKOdZrUFMffOqPRVZh0KlvqVt/3CvoyFX4S1yLjh5i8cY8soBt22wMn7oLMANIrASpd8sY
	XuyBB5tkPAPMP0M3qkhP2Ef+PuU5SdfSdJ1BG7ldhk+b66LUl419Ff0fWMEqJpp51w5XKrKP7s1
	paWAL3w6THkNzrfYjoovYF8Hvg2lLEq5slMZ1dPvVLBkMM05oSkh7EW1DH0l7xclyPSuEfBIHNo
	rG8fBDmf2lsI67Eco6yWr0+QSDQu5G1u+GFScQ8S0cGqjWR9ntb9Pdx52NCJDLr028K3XNH64YO
	PoQt9kUZ12b+9gtglrpm+m5XE+iAYpMQhBqa2UbzaevXEbgDo7IYIw7fgfkaqBA8uT/y2wpv4MS
	Y28/bvqAUoBGc=
X-Received: by 2002:a7b:c001:0:b0:4bb:b884:7ec6 with SMTP id 5b1f17b1804b1-4bc2e51d8camr7700915e9.0.1796980863810;
        Fri, 11 Dec 2026 01:21:03 -0800 (PST)
Received: from esteban.lan ([2001:861:8c93:c8c0:2cc8:b7b3:c821:c746])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a774a88sm39583165e9.5.2026.12.11.01.21.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 01:21:03 -0800 (PST)
From: Antoine Pichot <antoine.pichot@gmail.com>
To: Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: linux-media@vger.kernel.org,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans de Goede <hansg@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Daniel Scally <dan.scally@ideasonboard.com>,
	Daniel Scally <djrscally@gmail.com>,
	dmanresa@gmail.com,
	Dave Stevenson <dave.stevenson@raspberrypi.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] media: i2c: ov7251: fixes and infrared strobe for Surface Book 2
Date: Fri, 11 Dec 2026 18:21:01 +0900
Message-ID: <20261211092101.525651-1-antoine.pichot@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261113024059.1087031-1-antoine.pichot@gmail.com>
References: <20261113024059.1087031-1-antoine.pichot@gmail.com>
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

Hi Sakari,

Since v3, Firas Sharary (Surface Pro 7+), Tony Garcia (Surface Pro 7)
and Robert Ijtsma (Surface Pro X) have sent Tested-by tags. A Surface
Pro 7 owner also reported on GitHub that its IR sensor needs the same
rotation quirk as patch 9 (SKU Surface_Pro_7_1866).

Could you please let me know whether you'd like a v4 with these, or
prefer to review v3 as it is?

Kind regards,
Antoine
