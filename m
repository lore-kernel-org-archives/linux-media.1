Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798331657;
	b=tyn34tZVfYljJ+sN/GKT1Yd7/tAqSDQMgEShnK46JEAAP31EpzGMJppIVB0FzhMJuP3G
	 17TAy974jk5MPwuBAulktXRtV4u0FrCxRUGRNstGd+eeTQibfuxptQi01m/ipJ/Pj76eT
	 KP8/+B+ZxyH9jFJZ+aTNUxbfPc1Udt7BZa1iFj11h7ufqN5Dx6G3qxvauRHP/QYSsmWD9
	 sTFfTdyRTt3DPv1510OQ6l5WOW5ZA2gjxfKFBODOJsO6gGVDpOx2HkTN2dZgT8/2J1jc+
	 a5qCNM7iHXKe7FppnYii91lfx1cWGkCSj1Eq+RcYLH02eoUBUCtMScJNiuioO0OsOiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798331657;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Message-ID:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=Sg1J30CvQKyFM70GU1uNTGmzi3M5Zhy0bUh5OFV7Qiw=;
	b=xZtj+7zJJP7EkAsUTFgJHGJqlJ2EeRAVz1Qt2wpWOOT4SIJMeBHdpEzXU9MPYKc8GK0E
	 DC7DzjhPYPgXNu74WWHk6fLgpNs04hueSNunIL29TsbwS4KTWwik5xpgyAnkHscl8XF3o
	 H3+WkLGYkBUap8EtxPKLZznJhRqUwEpz0FflZKmtLw8c/MFSSnd6wxefap6w1ruZbzoQf
	 UfufAdTvlbZ1vtu52hh16k+lBMVWctTXzWPKBKx5Q9/H6NYRar1ka95nvZjYBssi7zKgn
	 xhkO1hJ5tyMSOm/YeDnVqSIYy+Nz1zIDIo2KFi3Abf8RAfV+8bwyPv3vy5tWlRg2IEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HYDU5j16;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE6C606A31A
	for <linux-media@vger.kernel.org>; Sun, 27 Dec 2026 00:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFE6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HYDU5j16
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Date:From:To:Message-ID:Subject:MIME-Version:
	Content-Type; bh=Sg1J30CvQKyFM70GU1uNTGmzi3M5Zhy0bUh5OFV7Qiw=;
	b=HYDU5j16Mn3Y7/OxnrOrmmUZeLd4clnA6cvC90LJ7aEUyeb7wMdSRGvXVLXGBS
	SWh9U6rW7yQH31Ykec2QPn8nQhSBaR02IY2ICuem6u8fLeSNinK9icJO8xTY4jtl
	yB3qOj99XgfKu7gLsE0kKqeHUeITonGAKeFFYvCnm7jGU=
Received: from f3a653e1a15d (unknown [])
	by gzga-smtp-mtada-g0-0 (Coremail) with SMTP id _____wD3F1YCXTBrBIXjSg--.4481S2;
	Sun, 27 Dec 2026 08:34:11 +0800 (CST)
Date: Sun, 27 Dec 2026 08:34:10 +0800 (CST)
From: qingtian84262026@163.com
To: linux-media@vger.kernel.org
Message-ID: <413673887.8295.1798331650727@f3a653e1a15d>
Subject: Discussion on multi-language support for Tvheadend official website
 and documentation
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
Content-Transfer-Encoding: quoted-printable
X-CM-TRANSID:_____wD3F1YCXTBrBIXjSg--.4481S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uw18JrW3Jw4xKFy3uF4rXwb_yoW8GF4DpF
	WrW3W7CF1UXFy8AF1fC3WIyw4fKrWrtF43JFy3G3s3Aw45CFyvqryUtFyfCayrCrsak3WY
	qr4qvFyUAa4Yv3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UceOXUUUUU=
X-CM-SenderInfo: ptlqw3hldqmkaswsijqw6rljoofrz/xtbCzQQ-lGswXQQYxgAA3+

Hello Tvheadend.

 I noticed that this open source TV streaming server for Linux platform mai=
ntained by you on GitHub widely serves all kinds of TV streaming enthusiast=
s and technical users. Recently I have been optimizing translate.js , a lig=
htweight front-end multi-language support tool, which can realize fully aut=
omatic multi-language switching of web page content through only two lines =
of JS code without changing the existing HTML structure. It currently suppo=
rts more than 100 languages =E2=80=8B=E2=80=8Band can translate HTML source=
 code through the API interface. It is suitable for the international displ=
ay of static content such as official websites and documents.

 If you consider adding multi-language support to Tvheadend=E2=80=99s offic=
ial website or documentation page in the future, translate.js It can achiev=
e zero-intrusive access and is fully compatible with the MIT open source pr=
otocol. The entire process does not require rebuilding the system or replac=
ing the existing architecture. It is completely free, and you can directly =
search for xnx3/translate in GitHub to find the project homepage.

 If you are interested in learning how to quickly translate.js Connect to t=
he front-end display layer of Tvheadend. Welcome to reply and confirm. I ca=
n provide you with a concise integration guide.


----------
Email management powered by https://github.com/xnx3/bizbot

