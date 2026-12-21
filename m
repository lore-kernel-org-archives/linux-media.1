Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825383;
	b=XkbnyaL9i+i7FpQ4Cq/089byOBPG9UwEKD32PDZqJw7obVXhj2HQsm70yy94MingHx2X
	 reVGl2ZhOU9eQNpE4QKjMPAf4hv6j7r7JAwKIvFlfDKtH2e+6/Atz1Y2DRuDgqZvMLS3J
	 rSkn9s1b5jRZSFM/jBC3roWRWdk/t+h4J/mL1lZDM6sypRG5f6k/Ms0clMkQuxL3XI+aN
	 uYpQZWMKETUBQZEN9SrfvOmk5s+LYJJ8Ltjy+De/aKlSob5KB5Q+8U3m87mOOahdOQP5H
	 OAVWyJGVPutsMi5Yx1cGoW+plFHv6Q/3iS7Uvy3RZdqvv8R8rpVPyRe44cm9vGBVrYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/AHYLbhBdTYP8AT9l25N/ZI+DHX04zgmFcBGkasnL98=;
	b=3WJi6G+SS6Xh+ZrkaoiuK7HLIOpbNTkjJNAxnDFkUwJ8OFcFNDn3JkBHopXY/A+ZLruG
	 sU4XyJqpfXGQl1eaMtLfjnotkpp7CJOFJTbbc216jvhIuVnUC3TYRDo/qY5MYr00aS5UG
	 4R29FNUY4APBQp2p8jPg0YU5KOVMqCQWOGDWkxr9SkZjdU9WehYhTF72XQI+crE5KU4aF
	 YBHRUSAziOax77fBDBGKq6fcvCrgX5R6ZL0fK3VdZLxIzAedOlN+5Bfuy5x2IWpEX/Tt8
	 etNhuoBh3NZCoVN2wMzP6hr8p+n6uOnqPBHji6NOZn1gSz4hq268w0yLAauT7jb0BRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpUUaInF;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C22606A332
	for <linux-media@vger.kernel.org>; Mon, 21 Dec 2026 03:56:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89C22606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BpUUaInF
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a4e434818so2261368eec.0
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 19:56:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797825382; x=1798430182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/AHYLbhBdTYP8AT9l25N/ZI+DHX04zgmFcBGkasnL98=;
        b=BpUUaInFrRWoHFeLCHZS/Fs2kByhTEKGcTh64m4NReJemuIPDgAqRGsfQoh5FOi47t
         QqQIiIiuMIO9rV4NuiLyEwNLp+f1HXKIlDxk1MU0PEQ52/CH5/ZHUeewIaH1pr+IG05K
         D2oRZNb90p1U6mBjCTyCsZ1nFRtjLR8jZKmMbmqo0zObhA2FLlfPoBYLnAsSAeCCPnCZ
         BCTOTR91/BoTfNZ3/RJRoDwTXOBzCVJ4Yt9vm1E/71/xysGZzRXNVVNkiD9A4bcmKTbK
         EVI07CI2/+LHa/+JxfhqvYRd/DWgDcg3I9eWloGppkZzzseJCFPCnV0FnqMY1tikmoEK
         j3qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825382; x=1798430182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/AHYLbhBdTYP8AT9l25N/ZI+DHX04zgmFcBGkasnL98=;
        b=tj19wh23vEWt85vGsxBFz2aM6KCDugO/y+nxpyXep+EsaFtsCpZLfBfU8AU7QRDL5f
         8DJfKK5UNZtSHxZTESa+5bqyxDNt9r6yZefbJrTpWmK3d5vDxP868I2ZZzMk516gmwjS
         kATXU6/3bEwQL2lht5Wq8z1p8GrCmskr9Zjeki48SYo+XYhVNLVFXiBDjDNA/mCELAVR
         01A8hzDlfq5kX66oty9++BzShpgZoic9L/k+fbKcc43ndX6rfTscQdxtJL5wUW2wk/Vv
         3hKfZJvGyPHUizDdRebeiLTqo+gAtR2kYE0tQBDvrBXbicJtrOKG3ntFMnl+1OpvNuuv
         TmoQ==
X-Gm-Message-State: AB4q+uHIs8iToqAJ4TG+Np8Jio79tu1MY/zkBNvzMmFiJRxS0NJCwyTv
	Ho2P9ZXbUgH1WB5+/nwJsaMc7e70EhNWPWYamhik7cpRQDofd6Sr1OzsbwEbJg==
X-Gm-Gg: AZFdTZe69wPT21uM+ohsAVf3wwc8nD99z9WF5c7Dhx13z2PrEvdeQsIo+QWivGeFyeZ
	PVrgRleFEcngUcBIo03lpOqy/H9riJtr/Xr2jW4xHinzXPqFq5PPScOOZvMXmSRxpfMlEcQFbca
	pDRhW6rduRvecZqtruOqM1n1BQfvkapEzjrP6gt+8asXyCWCdiYgTpRIbJziPBiRjRt91WAdl7R
	Y7m7iDzmJaWY9lHbpG/DEy5azSC803YEItzNfpQ7wj/bO0A6AKWGA0W0W9qvY84/cN5Z8e8N2ZA
	jN8vJuK1p10mOGuLw3aSqnHP6ouFxq/vRwvbflllRWsgESRLU5BAh6qP/tbc7GuynO8eoVGzV0F
	rINDlG9p2zfuyOmzMwWPI3rtD+h+5ClKBtRKYm9rM7kZAjh2xuVpASK4RahPZs4yR2SfG/dJ4uS
	sedrzLIcikxMiZCTgN8IyV6NRWfOtnBjf47V9zdXco/lpXx+fyDRRTXD6WyetNdA8qS73PHCapk
	cFMzlRKTTsAHTRsQ2ezCXf95UeNy3uvffEHv6PmHyJ2TIb+/2CbhHR9k8zFclV42VG5JiPnAM5Q
	ZwlX8yyLpEfMAgy2+c74QCUGgAmDJGjv56QSXUGyAxFQ3nnOziV+Ryk68qkthezJFC5dHx3c3Qj
	Hm9uqqyJTd0VsqocIKZvqKMZz1knT5sSS/fw=
X-Received: by 2002:a05:701b:458e:10b0:1b6:2ced:8c65 with SMTP id a92af1059eb24-1c14f74701bmr5426763c88.7.1797825382483;
        Sun, 20 Dec 2026 19:56:22 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm20457388c88.1.2026.12.20.19.56.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:56:22 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Hans Verkuil <hverkuil@kernel.org>
Cc: linux-media@vger.kernel.org
Subject: Re: [PATCH v4l-utils] test-media: use -Z for the expbuf device in the visl test
Date: Mon, 21 Dec 2026 12:56:12 +0900
Message-Id: <20261221035612.29850-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261218041035.293034-1-hyeonjunhong330@gmail.com>
References: <20261218041035.293034-1-hyeonjunhong330@gmail.com>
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

Hi Hans,

Sorry for the extra mail. While testing this patch I noticed something
else and wanted to ask before sending anything.

Without the patch, 'test-media visl' fails but the script still ends
with

  Final Summary: 0, Succeeded: 0, Failed: 0, Warnings: 0

As far as I can tell this is because every run is piped into tee, so
the script only sees tee's exit status, and the summary adds up the
"Total" lines. When v4l2-compliance stops before printing its totals,
nothing gets counted. I saw the same with vivid in a 4G VM with KASAN,
where the OOM killer stopped v4l2-compliance halfway through /dev/vbi0.

Would it be OK if I sent a patch that counts such a run as one
failure? I was thinking of something like this in place of the 19
"stdbuf ... | tee" lines:

run_test() {
	local out=`mktemp`

	stdbuf -oL "$@" 2>&1 | tee $out
	local ret=${PIPESTATUS[0]}
	cat $out >>$tmp
	if [ $ret -ne 0 ] && ! grep -v '^$' $out | tail -n1 | grep -q '^\(Grand \)\?Total for' ; then
		echo "FAIL: $1 exited with status $ret before reporting its totals" | tee -a $tmp
		echo "Total for aborted $1 run: 1, Succeeded: 0, Failed: 1, Warnings: 0" | tee -a $tmp
	fi
	rm -f $out
}

Runs that print their totals are left as they are.

This is what I get in QEMU (x86_64, next 95c189b26efb with KASAN,
v4l-utils 96d6eb4a):

  visl, without this patch:  Final Summary: 1, Succeeded: 0, Failed: 1
  visl, with this patch:     Final Summary: 68, Succeeded: 68, Failed: 0
  vivid, 4G of memory:       Final Summary: 1323, Succeeded: 1322, Failed: 1

I have not run vim2m, vimc, vicodec, cec or the -32 modes.

There are two things I could not decide on my own, and I would
appreciate your opinion:

- A -m run that is killed right after a per-device "Total for" line is
  still missed. I am not sure it is worth handling.
- test-media still exits with 0 when there are failures. I left that
  alone because it may matter for CI.

To be upfront, the function was written with the help of an LLM
(Claude). Finding the cause and the testing are my own.

Thank you for your time.

Best regards,
Hyeonjun
