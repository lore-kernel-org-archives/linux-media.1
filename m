Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797567045;
	b=FbcDyhWqydzUQXx2yBgG+5AkZXHZtcYOWhhT5pUVdf4G/QtG9ytdFcHbOAva4lMBug9e
	 dRCDvocyM0pJVPHLa1tOjbNkVGLKYhtSqWGtiToUJcgYX4iCekRnq4B0v53IfSIOg0S8e
	 zCmbRSfwc40GPuwT3apZmft2dRbOWWy0cLQqTwUySKrKJFMOl8YDxgh/Ky/4aT+thGP0c
	 sLJX3/zHYY0DBmwpuh5LLi7ZoEDcx91NfB4tMdHKuQ/jttyDEQ9VZqrrkgUjv4GvlBA71
	 uRjZJk06MpXHviUw9r+FX1/Fm2O5d3PiN8UJxJRaM0t778N/PLUHyJ88gQa6U8N6UEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797567045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=a2SYusTNq/SI78CDKPXt+9Ury9yWTPsDpzbEF8aEiSI=;
	b=g942HLlaBSFrcuBOEsLHjn9EhZ7eyDGM7e1GTW/KsuiH3nsByMg/CqifsT5WAtqry9Fy
	 5RWqEQ53I5CN9OUTALOn4ksktyG0TGw8QS9qcL83GCsvglsIT4kHo+pHFiq5r3jGo1MV+
	 UdmOrX1H5PRKymakFSGSBHOHb76QQklmf4+QBpgKS0a4GKY2Fx0qy5WnpfLDPwunfEgC0
	 ozeClwcFwnE7nnNacLvVuoV3DNca5jZErVp1GGfEf7lbRn4hF0GrwZdufCxsregfXuIwV
	 7hZg0QhJfkwBi1T5BP7ioIOD0ZpQKbiI7ebuUC6eHr4GKyjeeYpuEfRL1Jn/OoTsmcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kuO/n2mt";
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E059606A31D
	for <linux-media@vger.kernel.org>; Fri, 18 Dec 2026 04:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E059606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kuO/n2mt
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf160dso1334694c88.1
        for <linux-media@vger.kernel.org>; Thu, 17 Dec 2026 20:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797567045; x=1798171845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a2SYusTNq/SI78CDKPXt+9Ury9yWTPsDpzbEF8aEiSI=;
        b=kuO/n2mtntbIZSxkl7kKl8JBwsD1wSfBA3SCgCmLvIogQNZEc4QaFyGOak0EzU0SJR
         wH+FYPc9MpU+jfYWpyQHA0j4hQ4KAPUMnQ0D2nO9iQ1iHby3BppAUPmwogTIwlNMMTv3
         iI5c3ab6L6jISP16gG5uovenuDV0xg06DApMQXNBqdiezeggqCFH3V0nwT5AeZKt2nIN
         oEGm1QHXQU94v6qsOtP9CkGYFFCCv5UgPu8Nrxh7bnfvXmIS9bMx6R0jzCkxpRERG361
         CZyZHAE1B1JYzxUFCdxyNZvmV+/DIHLtxhJoXnTBPIqKVOp/xASFUY1Kz71BgXZzFtDQ
         EkAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797567045; x=1798171845;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a2SYusTNq/SI78CDKPXt+9Ury9yWTPsDpzbEF8aEiSI=;
        b=aoL1gamktLZCq0yeVWSQmIG+8hevg8LdnYKyNZfE2va+9IZM5XYBSiPvwtaHpulvyW
         q9wPSt/5+X+Hlqx4v8smrvGZJpnG7aXaBJxR/fUpz6Kt4i5ZRTZ8foYeev0e4fm8STCt
         feoiufkezaqW5+8uCoPTF+vhxy+vNlkhXR7OWXKFxWud44jOK7urHCwNwomkEXvc6hX4
         2LCe0RUhUqfIFNUDKNM2yL1RPqD2EODTw55XNyrJ1HeFFXjERIiN5Zu+Mu9g6FDgMjGA
         OBFpktkCRgHCY3srV5dk6BMxph2YcyQ0jV++PhxnRPzLl2dHhvL9AI6x7z4SjUiP/eUh
         L/Sw==
X-Gm-Message-State: AB4q+uEQ0ufHRFj3z6uwT2UCZwhBOKttR7KNOvSDu7ZyTaQARHjQuCYF
	3GG8SmdgywqaMul7DE2CRFKPzviGWIKWADPZko+C8kCmn0iROtzW3blg
X-Gm-Gg: AZFdTZfvXPpVjChXiBRHnM74MhdNFM1T+pHkbQ42atNmX1T+SB+XEECk6g8kXV7S0pH
	m00BhlB9+xEK+25eck9l48cqg9jXB5ygvGYloRZizYYZTVd6dJkKrVXz6LP6WLH54lWhJR5hJwE
	Q/cqHHo5Ar5H0ozuB01wVNZDAyUWhAGlenyEYxtHWw1zyAbk9nVfGxY5vz/qDo+ziw9sfJlR0Ar
	5YBYFV59e50W5kCxK6Q8fayA8WdP3dQMI0NLQNvda8bASX9kxnSk70i6dlAioFUYbRzpstFyH2I
	5vs1hDWYQX+oENPEcWMLxmGBMnB2htT4/AGPZT33EzNgSKsuZ+R82Aztv0sNMR8TmCPRzl6qTZB
	M0oWLOuxGkrbZOPmNKcgEiCEi3Tq/fXcUDqAeIlMkxjXGDGRZ0wdRpLbE13IR7E45SPOtK9dPWl
	tFY8WYCW+hnCFQDPHqZPSCFfeJohND5ySQASHua37j9RtZpEEe2EENP7V+mZS+fUOQJ24qAepgb
	hSwgWAb44SfgJcZy1Ga8tIZQsp35micf9WxqjHsD1e4sEEw5SnLkAOctsnJqjjy+fksIEgTuorG
	+o7G+sWTPDkFS5mYoqdugM437Kk/TK6zga7Sc2ILquddeLJe0GjKpAZGDZgSP1A9kWnQfEvpO2z
	IXx7ZepQabvIlNJe2MfVesHQlrpb/+1Zf9QNV
X-Received: by 2002:a05:701a:cc44:20b0:185:b157:f271 with SMTP id a92af1059eb24-1bc0b0ac461mr3807861c88.23.1797567044443;
        Thu, 17 Dec 2026 20:10:44 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b784187b93sm22449390c88.5.2026.12.17.20.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:10:43 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: [PATCH v4l-utils] test-media: use -Z for the expbuf device in the visl test
Date: Fri, 18 Dec 2026 13:10:35 +0900
Message-Id: <20261218041035.293034-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Since the -Z option was added to v4l2-compliance, the device given with
-e is looked up in the media device selected with -Z and no longer in
the one selected with -z. The other tests in this script were converted
to -Z at the same time, the visl test was not.

As a result v4l2-compliance can not find the expbuf device and exits
before running any test:

  Failed to open vivid-002-vid-cap: No such file or directory

No totals are printed in that case, so the script ends with

  Final Summary: 0, Succeeded: 0, Failed: 0, Warnings: 0

and the visl test looks like it passed.

Use -Z here as well.

Fixes: 078c602a2593 ("v4l2-compliance/test-media: add new -Z option for expbuf bus_info")
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
Tested with 'test-media visl' in QEMU (x86_64), media-committers next
95c189b26efb (7.4.0-rc1) with KASAN, v4l-utils 96d6eb4a:

  before: Failed to open vivid-002-vid-cap: No such file or directory
          Final Summary: 0, Succeeded: 0, Failed: 0, Warnings: 0
  after:  Grand Total for visl device /dev/media3: 68, Succeeded: 68, Failed: 0, Warnings: 0
          Final Summary: 68, Succeeded: 68, Failed: 0, Warnings: 0

The DMABUF streaming tests and VIDIOC_EXPBUF now run and report OK.
Not tested: the -32 and -32-time64 modes.

Found and fixed with the help of an LLM (Claude). I verified the cause
against commits dc780855 and 078c602a and ran the test before and after.

 contrib/test/test-media | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/contrib/test/test-media b/contrib/test/test-media
index e68d8ff9..4eba5675 100755
--- a/contrib/test/test-media
+++ b/contrib/test/test-media
@@ -845,7 +845,7 @@ if [ $visl -eq 1 -a $setup -eq 0 ]; then
 	echo visl compliance tests | tee /dev/kmsg
 	echo
 	date
-	stdbuf -oL $v4l2_compliance -m platform:visl -z platform:vivid-002 -e vivid-002-vid-cap -P -s10 -a 2>&1 | tee -a $tmp
+	stdbuf -oL $v4l2_compliance -m platform:visl -Z platform:vivid-002 -e vivid-002-vid-cap -P -s10 -a 2>&1 | tee -a $tmp
 	echo
 	echo unbind visl | tee /dev/kmsg
 	echo

base-commit: 96d6eb4acc5c74c21fd7aa34530a8a6b1eb8a91f
-- 
2.34.1

