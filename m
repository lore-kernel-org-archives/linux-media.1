Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812082;
	b=M8kNc+Tz5pJlWhKhurfvF79RsjVCyvkxLN8KZIw0kJnle8RDI+jKHrD4fd2ryBYZsQdE
	 3Bty66hlQnUwM4BzybN7W4qkevsnSiQ5JNksyZP9slkFd/cgbi/Bung8km9GhfUEDiYhd
	 KhY7WE+Qn+E+rBPS31d1RODqJfmxXEoqrdk+WiZ498+l/R//LkJlBzAaiaYZ7DupvnM5p
	 kI929LGB/ZjShNIzdD2SLEySD4Vh4KrDRj9NBCjHHjRAqcMriP7QL532bC1o3p38nNgV0
	 nYpO+f5Q9LaRV1MurmD8kCVzJd/9b1vioH9Ls4eUOFXbjmArATZ6Yx9EUGytP6mWdOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812082;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
	b=ErPyZmZJG58gQGfWlRe/IWFDeMoChlIsd6FKmiEpX2dJiKGq02tBioyj7J+wLUYQ2iMj
	 anxB6ZRzgvGFctcgmiqDwWPNhGlsPt3nuhbEYZ9P2kNOXzXWy1x40EaKOwooMsT4hubfU
	 TYm0lMJTUOQsGRrMen4Il4xrSlVlqaKDpQwwzsl7L3+j/ZhwQB6C8PNPh10B+Sc/S09aA
	 Z9AVTCvfWE6YlYLUmDrR8xsrz+pZ2Cm5L5BVoIOy9EEyuvkl32923LY8DmvCuDMALdcBA
	 WrorZZpDHS9rHDPeAYk8r+a66KlHwZ601t9Y0w1kGDKspPKzY3mhhlm5NcctJx78bHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQLz6rFV;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4744C606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 14:01:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4744C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wQLz6rFV
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16b711e33so3037324f8f.2
        for <linux-media@vger.kernel.org>; Fri, 01 Jan 2027 06:01:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812081; x=1799416881; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
        b=wQLz6rFVTCioxVVLqqNiOymr0OIb2UeN+riAeZIJ3LbATTOwieD8xJQ5dRs+fGRdPG
         nWEbGAsqfnFPNnwO45zp8jdxG7zoASm9QXuWMLnHbvx9abAGCS6mVIHXbplZvWvzVlqL
         df2ydmNPALa3srt3/KGTkM5nt1Www5wOzyLZ6zUSzZmS81nbtjRc+D9KoevRJzw8ob8Y
         fw15xtJYl414qGNhg1LtPaSwenDPeUrsDCVi0Y9hSLWw3aMuojYgsI0tbIYwD1WHEdP9
         3fjIERjWa4bj7jxVjcNXMKRNTf8bXTxNklg1XJ3zJ+PiTY1zDbH8g0mxUOBx0jV3IX7s
         4Tgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812081; x=1799416881;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qTbAFPWO8HqGNJ1XoVWdrUEIl9q0Pewh7IjA94ghf8U=;
        b=g0Gzoxr0oYKPMzB8VOj6fBm47/E+c3LT1bXemEhOimkag839V7GpvQovP6P5Wa81rd
         CKdi6i9m6Cmuw4gw1Cp9qUz3bKhoM7qmInMz8rkfg0Ak6dI+p+2nCrQdjBkpkvrY5NUd
         FhE7IhceZFXaT+pqZBp7zUQueke1Jc7Dbhdvg96enE5Qcn+27xAOtOhhO94R6/k5XTAh
         LTuCbqa4CosWYAQBLOyttjazf8AhoePYpuJ7F15i103XrPNbvFH8isUU2WN6hYpdB+4b
         RE0yvxyk9Jsdk1cQgofVG+j3Kt5cmh0vl/N8ZQu14xAjRnTkwr5L95DDh52H5HJOCx0/
         rpog==
X-Forwarded-Encrypted: i=1; AL+hErG8GM6lIsV+jzxzUU5RvNcq66+9a2e4fqpR7oj3AQxQC33cMOaNmu3hBMkm3WB6zZIRVL7ZRN/WA9VRDg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkerybG9+IO04P2cP8DDd8rQhaE4p4ReYMC07xcQVXjkPpuqho
	6vcWgDIl2lxIvAml+EZvKqDOg2KCIf+UlgQHHdLcOHQMYh8x6IAYCFsP
X-Gm-Gg: AZFdTZfDFfFEkEbpzwCxe3uwrn8Sw6J22dFkeSI7hIFJi/P5k19p4zNkc+xiGL5rYEq
	acaYHulQteG4t+OeJBGG6JuPOnc8C05Ed07Zc2gg6ED6CCFieg3/qEJZLNrFih7CLLkv0vdLO4n
	vUtkvCsleolm9jZioFQK+TPnVMwv1U6bZcqrGDhk7ly28vkhPs/fpZQu/2aqwuz6bovPJsIOoaW
	jfltUgst38485qvKAULhJJoPi5aidfWByhGULx+lK6vQ0mdzlf6pRVg9w1e0gjtrOvZraPODK22
	Phy6R6CSygLKZXv9A/uCmTWBbAAIJJxJPLzve5CQkfb+INH+YOnF9xScfWLOXBJo65CPF3meAhd
	m5/1Z0aAWy1HNYOF33cPcwG6ad9gm7WSqVdjcHLPNvfMe2sCPXQpLdGT9N+mDm/hQB0Ho3rvOV+
	Zstrn7G/XQxWphqqz4gC5p2wUdPt5TjwDpA5OsyKpPaxcCNxbGhrecD1+owtTIdKVN9emjylapb
	H64mBTaxw/bncGFFOVaKrPsU7g8CfagBFgSQeIGWsuKzwOBr8p4w8VH0Yb5usvLpFB8nvrqry/M
	foI1CL+42lj7trya6j8b2vfM/QrezmezLq6H4+j2M5s+LQLb430ARMCh3ELLoPvVRaHdvOF0/us
	LN8/bEIVminquYHNRgQs=
X-Received: by 2002:a05:6000:2404:b0:4f1:5768:141c with SMTP id ffacd0b85a97d-4f15768162dmr38881760f8f.25.1798812080635;
        Fri, 01 Jan 2027 06:01:20 -0800 (PST)
Received: from DESKTOP-OSK5VOE ([2a01:e0a:d10:7e20:e1a8:a691:7fba:7056])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef7e07b22fsm83919046f8f.44.2027.01.01.06.01.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:01:20 -0800 (PST)
From: =?UTF-8?q?St=C3=A9phane=20ANCELOT?= <sancelot88@gmail.com>
To: doruk@0sec.ai
Cc: nicolas@ndufresne.ca,
	error27@gmail.com,
	linux-media@vger.kernel.org,
	linux-amlogic@lists.infradead.org,
	linux-staging@lists.linux.dev,
	sancelot88@gmail.com
Subject: Re: [PATCH v2] media: meson: vdec: fix use-after-free of in-use frames in codec_vp9_rm_noshow_frame()
Date: Fri,  1 Jan 2027 15:01:01 +0100
Message-ID: <20270101140101.955-1-sancelot88@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.1
In-Reply-To: <20270101130328.939-1-sancelot88@gmail.com>
References: <20270101130328.939-1-sancelot88@gmail.com>
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Doruk,

A correction to my previous mail. I wrote that with my local
show_existing_frame fix, on top of v2 and the change I suggested, all 600
pictures of the clip are bit-exact. That is not true in every run: I repeated
it more often since, and about 4 runs in 10 are not exact. A picture is lost,
and the next ones are wrong up to the next key frame. Sometimes decoding
stalls.

So far I only see this on that clip, which has 279 show_existing_frame. In most
of the bad runs I recorded, the firmware never reports the header that follows
a show_existing_frame. I suspect my own fix, which is not posted, but I have
not found the cause yet.

The results about your patch do not change: it stops the bad frees, and
freeing every unused hidden frame removes the stall I saw with v2 in Kodi.

This text was written with an AI assistant (Claude Code).

Stéphane
