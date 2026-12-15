Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321303;
	b=UUwTBF8kM/AFhEyNtEt38XNsqZQeu1vxGgSbkUn6vijMw13LJpTf444vNQecjabo2rYe
	 dgPp+M+azbSA1dtkDcpyAWCfaHr33mI660+QrxiQr2ipBwqFmf7hm1Y1mAJJAspJR64Oe
	 bgEVmPdtOuVCZ1VrsA9/KRXLteyaS6uVVuzcASh047bUdLFoTjYcNFWMDI1oJhsgSyidl
	 dO1ti6mRjV5d7+xqIeW+GZvwAibAolBYItuawRgVFpkbGRzR3+4ryc6iSOeQNBata34R8
	 Z9qXmXfRNoF1eW3K/Ig8wQmVrbvo7tMeYvr1aOn23dfVjDY8Ment5p79MMDbizbpKLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qtvVJWGccYFLRFH3pjPwrWXA5uHTJQRAocseiip9yWw=;
	b=ZItTaLuYXZtgoIVFeMvJ92gs99yIrRbRg4akem1BXZFJ8QF1PD6e7s46fvvnvxxbnX8d
	 qzlI/WKtfSMca/NmumilmLdvynrol+1EQ4V7/uxyhZUS+fR2wnSsCCEoHoF84YX+g4qQ2
	 X+LNO1tqhcKd8gChWE4+FsXODb2z3B42Q2EtrakqKiMLUtsUXueoxd83DsQZ2uvlx43zt
	 CJCtWZK8lLdJRstcKBx0k3Gs37DcIO3BzrYsdyj3RATEuKUKqmcPv8aO8p2yyvOT2XPY3
	 8KUXWNb7QLMvDMR1TclPVAGK5NSgcqcJImLoWHSE8q06PqZ0mWFQiAafIB6hfwGT+Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er7AgA3u;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B535E606A31F
	for <linux-media@vger.kernel.org>; Tue, 15 Dec 2026 07:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B535E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=er7AgA3u
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-48df3912dd2so30402f8f.1
        for <linux-media@vger.kernel.org>; Mon, 14 Dec 2026 23:55:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797321301; x=1797926101; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qtvVJWGccYFLRFH3pjPwrWXA5uHTJQRAocseiip9yWw=;
        b=er7AgA3uPnGidqzbWOlJLCOkn2+xJochbyid0MBkvr7YJQwOxiLIr5exa/8LiJObc4
         DuWFwjr+QPXPp/f4z16/LyJYOZi5+naCQmZotKbRFX/IHR7rIKq1IFoIPIb9eL8i6yR4
         drcYFzSFNbIa1T2BFlI5EZXEggM1GGJNGjPJ8iDp5Bc2IC1Gi4NWlke/XUjnQH0iaL2U
         Fai2/BnOzO6py/0EFftuXSk4GJTutB+19oI5CzkdRquFz8i5awHI/C5/SE0vIHYF7cd4
         Hml3MZ6HHf18QgxUYS/55iTYUFpmDbwA19PMKV8VDBRew3bOu9SMa3PvGhOT9PghHJ5Q
         HjWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321301; x=1797926101;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qtvVJWGccYFLRFH3pjPwrWXA5uHTJQRAocseiip9yWw=;
        b=akbkwpBXS9JNEVub63T/lC1VbX2SLspYN3VM2R3Ys6aYu0BClhHaZo9uZUTHpu+KM6
         glsxD0acWIbTRtFiU97mGwRa7UHQ98cJDfKQZPDe2oDlEY+T8ABpFvEVErDFCSg37H9g
         g9Yw60w1YdPOUoS//aC0NZ5Kkti/5SJgmVoQ6Uh5YgliQ64cdgTTBnbAgm41pUgAitiJ
         fa49eF77EgNXyCBE82z9CIqh6AgPGszgEy/Olf2TdquHC9WVJc0bZWF5zHgZ83uoS++P
         +1UtoVEzDWz4pWbcXBAaLC7WnQn3dUpYq6IfnmRh7bVszZeYCP8iw+y3o5Cl5j1cZuyX
         LjJg==
X-Gm-Message-State: AB4q+uElfRriJUce0hMsEAxzBw4a7mkweZh8WnG8Yo6Tsj6jAeb8NWHZ
	QUGrPavyKJtqpKoM+ZzKd6vK80Z+3wsV/vvgSgdS1nKtjeInDsz0pZzp6WyMGZwQzgs=
X-Gm-Gg: AZFdTZe7pOFwM0ycUizI18eAFKJl5d3IRA/enswhiURiKHg+H0n9+UarRM/qTfeI7Oy
	DvZpnax9kUULsvAphPk07CNfL7yZOCINra1mIIsPRYWgshQuPCF7a5hUpyJWA7xXXId0OBWBToq
	K62G6puTg+LelyqyPsOipV32sxldTugn8M30r0jeuYUgZzjsJ7CRQknqOW+vTr69xhFB0IdAr5u
	Wz0A0LJle1SHGOYqezYVzBylytEH7hD4rPkBdi3HTti0TZpdeCDGNNBkfejRKWgw4AvECjKp/Wy
	sV9lyXHrxnKnzlV3RFnldnmKh73jJqSp97C875OLRsL+9ywSbgckmb+Me/pe95Yh3KZWInH240h
	rqxQhJqWMKzWJqLmhAjZJ3gIer/yFQBk6pUJnXYA783Qt+cB/gAVYB3DgldeCs7WRlix2EnkKV4
	tcYsQWmy20uT0qJ5N370mX62LoeucYqjbb7cLosXMfSVTTjrhQ7LYX9nEZdhVI9riVhCssq98L1
	2jhNBG6DTKktAWNjg3EwLM1QMDKERWtg1bT7l6lI2iJ2UCQw+1ZiUb/iF+g/f6Q9DfBUZqw2mPQ
	d2x2AwMvxlSjxkvA85bxzmaqmBo0ap4lgTB45TWTsbUfEqAgjSR9GtwHH9CLwPQCau7dFfw5NFj
	Dnpg=
X-Received: by 2002:a05:6000:24c8:b0:4e0:37ef:334a with SMTP id ffacd0b85a97d-4e3e30bff91mr25207272f8f.3.1797321300964;
        Mon, 14 Dec 2026 23:55:00 -0800 (PST)
Received: from localhost.localdomain ([2a02:e0:5b02:1800:389a:990e:90c6:ae0e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95edc7070sm1841041f8f.42.2026.12.14.23.55.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 23:55:00 -0800 (PST)
From: =?UTF-8?q?Bilal=20Yaz=C4=B1c=C4=B1o=C4=9Flu?= <ahmetbilalyazicioglu@gmail.com>
To: linux-media@vger.kernel.org
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Hans Verkuil <hverkuil+cisco@kernel.org>,
	Valery Borovsky <vebohr@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rtl2832_sdr: power down on start_streaming() failure
Date: Tue, 15 Dec 2026 10:54:57 +0300
Message-ID: <20261215075457.35401-1-ahmetbilalyazicioglu@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
References: <20261207072810.64517-1-ahmetbilalyazicioglu@gmail.com>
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

On Mon, Dec 07, 2026 at 10:28:10AM +0300, Bilal Yazıcıoğlu wrote:
> Undo the power-up in the error path, in the same order as
> rtl2832_sdr_stop_streaming() does.

I now have the hardware and tested this patch on an RTL2832U stick
with an FC0013 tuner (0bda:2838), on 7.2.11. I built rtl2832_sdr as an
out-of-tree module, with and without the patch.

Normal path: three rounds of start, 100 buffers, stop on /dev/swradio0.
The patched and unpatched modules behave the same, with no warnings in
dmesg.

Error path: I made start_streaming() fail just before
rtl2832_sdr_submit_urbs(), using a test-only module parameter that is
not part of the patch. I added the same injection to both modules, and
enabled dynamic debug for rtl2832_sdr and rtl2832u_power_ctrl().

Without the patch, VIDIOC_STREAMON returns -EIO and power_ctrl(d, 1)
is never undone. A later VIDIOC_S_FREQUENCY on the ADC tuner still
programs the hardware, because POWER_ON stays set: rtl2832_sdr_set_adc()
gets past its POWER_ON check and prints "f_if=...".

With the patch, the error path calls power_ctrl(d, 0), and the same
VIDIOC_S_FREQUENCY stops at the POWER_ON check. In both cases a normal
start after the failure streams fine.

I used Claude Code to script and run the tests.

Thanks,
Bilal
