Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798891052;
	b=zeBtbfvsluP9vqz/xCG4eF78l7mIdnjX0GCqZ1pGHYaAANUWPQYb67jEZ5F7yCT8RM29
	 gwQJ5cJa4/DkKogC6RLiQYfU9bk13wYYM+9gki6007NWgBc5V60pVQk1nEa4tvuXSPuw0
	 vCzXjy2ZmUth6bhPP9aMtttCA8YiaHmejUO7PyLraK292/cBDLy9NZYZMRhxA5C8KGzm9
	 cjuv3Xl5VTN6oUit+pygiueMhvFVH7PJH23vtDfgrIeWwQLlt5F2h4WiSvA7zmG1KjUf7
	 V79CQAf2H4AIa1UOjaMQvYZs1FlCFJ8DQ23lxCE7gWC+mNSaTe1IC8oDjKr3BmrEZoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798891052;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qeHRloIkPhUnoZ+EiAoTGg8FrZ2tuq3OgCLBTgwuyO0=;
	b=2VmbS+4oeNpbsSbVOi41mV9QTWHf5T0lrGjhNGITBrazIgQp79Smr5+UkHVNtZaC2UJU
	 jyBMXg3EwcziGjlO7IdpEQ1Svx2CHWUSvAwYoXA3zLKgFMHQU/eYBQdntiF/T3ZBPWMnu
	 6xv6MRuW7qkvg2lTmZAsp88YODSVQr9df4vhnkPcPY4YSVKkH7vyOi710QkRUrodgxpbY
	 uZp4LMeg+xFb8Bys2fNuyunvnokf2Xuzl6YQhkFc7qcRq6xNTPpfKWop+0OnJ6KujQqEK
	 Gy9T64rufOILDXgkGpxrkHiBwpPjQQCsU9Jpb5RUBAuCWq4wCvEOHqkZt1koNPPHNyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcL2hZe;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F2B606A68F
	for <linux-media@vger.kernel.org>; Sat,  2 Jan 2027 11:57:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61F2B606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQcL2hZe
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8e1a4dbdabfso6095090b3a.2
        for <linux-media@vger.kernel.org>; Sat, 02 Jan 2027 03:57:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798891052; x=1799495852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qeHRloIkPhUnoZ+EiAoTGg8FrZ2tuq3OgCLBTgwuyO0=;
        b=EQcL2hZe1YrhGc1oXVmH8jVJetsdNr85wY+fOfWW4AgBAMBT2OoXWtsBtwood9E0XH
         +aR+z5prlE4XmBThNMWSIQQsnA8zGaGI+vFxtH9270kLI0QSoTRaMMuljGppiHYj2olc
         9S+TFKrgc3gBZaVcYuDcW0ajW1pbzHGjSCWvc7qg0lLps3/RisILfaH4k5GtuFlS9OxP
         J2xMi5QOMY5J4GNGkS0vdUzuwHOegyGBo/IhRnz9m7cHu2Ng+KpNNAm97ID0pCYVFpgQ
         OwyXPbVR+X279qjdscNjsWI7l49hU9ZJPLgGsY6zJztQYRMQZBHkgoAViEAydXI43ZcR
         G59Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798891052; x=1799495852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qeHRloIkPhUnoZ+EiAoTGg8FrZ2tuq3OgCLBTgwuyO0=;
        b=WVisv04C+w+mHWLVrw0yYJK50o4GMdzd+1CLchVbqadKMInQHBMCRwTZv8Tr0regTL
         6cyJvPFrciqpWRLLDHFMwmuK6AWOF287aIxjhP2HIEB9Aqv9T5QW+ipiYi+Am2ib4MIQ
         Iu+RrMNdXJTtSBG3Q0z1CHo1nbCahYwfNhqj7dfAzffUst+z9xi2HGa9tiHMbadD4ub9
         z3mXRd/ALaqyTjvqIn8FYKzjBcFidCWCmMVi+bKA6oEjUzKiZPY5DaXelIuCGGbJ32vn
         yeTLxbRn4E6PlB4/XfWoaBicrlo5bLnyPt+IXJt+iUTTkPmH5zIgRrl8Ll892Fujyymq
         gWLg==
X-Forwarded-Encrypted: i=1; AL+hErFpN6jK2NrlVjGqR/hVZTX3Vtf09edyn01xTprlVWrQZZIzwXCGbQHOQWWHGeQPddMATblKWL5yw8tiuA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHy8xTZYxqLqnw3XjV6wrYRIbM+HQjFhAMUTUH2Zvsl9v4/Gg5f
	AAtm14tvGKltjAEq8XkHbbiEKN6nduZcicwrw7YB2Od8QiPaSs4lLCYp
X-Gm-Gg: AZFdTZdVcTKVN+EdTOSkrh/sdchcU9PX1XMYb2dWE0fO+++85NRlJIlUwSctrsBZ/Qv
	Sb0BtijSJAtvA6UsrXYsINRwNqsqZE6qxnFJfLwblPled9jrUvi7y+nQuKD5uNVsEvp3PgQ1uir
	Sk6HQHAscrybyy+m42hmVlJxFO82h83g4VvzzPK2TTAn42rBBHjH+Mp11yRAUFmd+l/fXbOOQ+5
	26MuUU2NzeddY1ZyWDQWO5DPmQTb/79FkAvWCM/CqTRE4TdQ81qNTXZ9w6woD6K97mh4mP1kOqM
	Anx6lhwyZQO6OI7IbLWjJhlChPJTqPm1ff2kkmIumFMixHNS0V/861k96uzl7mKWTyYoyq/ESnD
	9RdeYNWWUQHGfkH3RHGKpqx1dBselRUdLvTdyM4uZbrPWES0IGGQgCPm3AM6DyaH9p1t4/b0eEd
	o+PqWG/KhZ9/N2KEJJAnCmauPVJD+9xYPX2Vo67T2rpyy+HP6yMvmmcUmtxGiMnh8my9PVg22kz
	bO8AMcqiDil9oXwf1M7PDu2NU6+PgiBqLJjEeF4EtyZE/AoaeqyzqZsvziXW71jhaqu8muQAJFg
	AnLtBXofc+ztuNju5q41UGlWMtqMjeZ6M3OhuM5s2W+eJvSUxPg/Y/1qjl7aHQv8QaiVAwLQklD
	0pMD+JEJZ7uWVKlCbz+3yMLDqjtBSd3MVZS6KOLIbzCJAIEYS
X-Received: by 2002:a17:90b:384e:b0:3bb:c2b3:2f7 with SMTP id 98e67ed59e1d1-3bbc2b30314mr28573022a91.3.1798891051575;
        Sat, 02 Jan 2027 03:57:31 -0800 (PST)
Received: from iris.localdomain (sangam.nsit.ac.in. [14.139.226.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc3cbbeca6sm43118275a91.0.2027.01.02.03.57.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 03:57:31 -0800 (PST)
From: Vansh Kasera <kaseravanshnsut@gmail.com>
To: sean@mess.org
Cc: mchehab@kernel.org,
	linux-media@vger.kernel.org,
	Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>,
	stable@vger.kernel.org
Subject: [PATCH v2] media: rc: ir-xmp-decoder: fix divider left in nanoseconds
Date: Sat,  2 Jan 2027 11:56:58 +0000
Message-ID: <20270102115658.588-1-kaseravanshnsut@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>

The XMP decoder rejects every frame, so no key is ever reported. Infrared
durations were changed from nanoseconds to microseconds, but the 2000 that
is subtracted from the divider was not converted. This makes the divider
negative, and the decoder drops any frame with a divider below 50.

Subtract 2 instead, which is the same 2 us as before. Tested with
rc-loopback on the Raspberry Pi 6.18.71 kernel: 0 of 30 XMP signals were
decoded before this change and 30 of 30 after it. It has not been tested
with a real XMP remote.

Fixes: 528222d853f9 ("media: rc: harmonize infrared durations to microseconds")
Cc: stable@vger.kernel.org
Signed-off-by: Vansh Kasera <vansh.kasera.ug24@nsut.ac.in>
---
v2: wrap the commit message at 75 characters, no code change
v1: https://lore.kernel.org/linux-media/20270102110851.1436-1-kaseravanshnsut@gmail.com/

 drivers/media/rc/ir-xmp-decoder.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/media/rc/ir-xmp-decoder.c b/drivers/media/rc/ir-xmp-decoder.c
index dc36b68..69ab688 100644
--- a/drivers/media/rc/ir-xmp-decoder.c
+++ b/drivers/media/rc/ir-xmp-decoder.c
@@ -87,10 +87,10 @@ static int ir_xmp_decode(struct rc_dev *dev, struct ir_raw_event ev)
 			n = data->durations;
 			/*
 			 * the 4th nibble should be 15 so base the divider on this
-			 * to transform durations into nibbles. Subtract 2000 from
+			 * to transform durations into nibbles. Subtract 2 from
 			 * the divider to compensate for fluctuations in the signal
 			 */
-			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2000;
+			divider = (n[3] - XMP_NIBBLE_PREFIX) / 15 - 2;
 			if (divider < 50) {
 				dev_dbg(&dev->dev, "divider to small %d.\n",
 					divider);
-- 
2.53.0

