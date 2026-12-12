Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797070810;
	b=4GQjXZamZXqzsZXDor9EOD8DmqcrL1eX/QKlx6senbL2QPvl3jPlLg1ZePLOa7ceFnqK
	 ghJ6/i5kk188E10z6eoca8mn/UHFA6l3eWhYzyLpiVfRd9yijPQrl3cvpsvcB3YiZf2kZ
	 /0pzMdqSK2oUgBf9PLFqPCcWRAZArUAyERJp6vfZ8ySpQC2ehYtDw7O2NAI6uL/hlMvfD
	 Q6+rzitiAxQi4x2wQ65UmvLv1ptkos/br1opaN0zO+ylDR3spyx3IPiTSNcNhCt4gxJBq
	 feFu3TCVraEu3oxqkUY2nRpe92HlT3I0LAOS6J/JmqdCJZ0fjByHNXGdeYM9DOtPMnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070810;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
	b=pSrkePFgNbvObsrWcWTqdxwGbzzH53Br4AkRKSdbhaQdoNjAtEA4BwkwZaRJFLNEuWWA
	 QNCuruU6H0BIbCqx/o2aXsJlKB//IU5h0QPMgW2ld7CwsVzj4m+lbOYQzs6EqdndRk0qc
	 ZTk2wCIpHTRgYM2H6lfw48wxvM17Vs6t6rnzI8gwPUhFbzyyLwL59UsOc7HjL7IwfBWa1
	 1yePAczzHMOJhVu1tBiFHViDZf4WqvQvA0hoFPRTf1g+0orMH3ID4DWE8ouJ34q21hF6W
	 puXGoLuoRcGwhs+jzL3NfNhg6cn4P4jJvHFFQmdrzPoxCbMTamGvDSYApK1veVA9fOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tCqdKrP;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD1F606A31A
	for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 10:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD1F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0tCqdKrP
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f1a4443407so7806075ad.3
        for <linux-media@vger.kernel.org>; Sat, 12 Dec 2026 02:20:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070809; x=1797675609; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
        b=0tCqdKrPph9Nv4opBR35PeHAclfO+2rMrXxHCuv1mHeQllQ6epvTSE7+chmcUTXOhM
         zvMf+oH6Z5b1EGy4IS8j5uhJdK9h0Ydz52mcxWlx78U0CpU9bLkHgjK/8oDyjmqfP8/c
         CAQEGnZVhUuThgUC3SF0n3vBCnT/6yuwSIAMujkLZ2oFwsHVd7N7AEIS51mCwBI2XGup
         eV8nzB1SAq+H9o9AFcX48Nx4ekS2quWZFnwhOTWyArlYMmb54QEf1h3bq5OOOx+lRfbQ
         Lh5LSnVbyU87qu7iIti1Fzk25a8tS94ESJy9hPt9skhbLt8Qmt8Cj7TOMWi8j/ANhA4i
         KEcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070809; x=1797675609;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IftQX3ZhcKEUPN5btFAGHce9QOEgA8dclWrouMNnALI=;
        b=Uka45U/oy2hhCraecWHjsEE1n/vy8VdMBS8YoqkkI0W5UuVws1xRq9o6JtfnrkvZua
         SqgeJ+Or9LiiJ19StkiMnjmVWNY1ro58BR0cg+3WkwOaTZzhH1u7OApe6Y+usq4ng2Jb
         wQ6RvmOLu9FIU6DEmSpP6VSMqVl3DlFi1C+g0nUtYEaw7hdk4N/S+9kymvdyRiycOYTh
         dRqydtu0kQxAlneb+gkvo0TFJKT8Jq2EPQZQzaRD1gSc3OIXJZd7XT5gHGhS3wkWkGzg
         8HtEwNkbKZ7YtyO504lG4q4CbMvwfC9cO0IBVzXegTVfaUKZlkHrkhMfVqFowwwFf+Tc
         RnpQ==
X-Forwarded-Encrypted: i=1; AL+hErGuRGD3QBuEoe1WMn/R8mOLvyTp9ULUMU9yFPQTCFQNHHSkCygm8y6VbxI3TkAvsiRy6ScLKWlpdkudcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHRrPoCt2NFoa6zhJa1oN1TeLcwoo6J1ghbY7kdp4mijp4rGFu7
	sb722EyqBQBjGfkUjvAQiIb30J4R7JT+R441YV3w53tcCdnTOtOXi0QD
X-Gm-Gg: AZFdTZdCfThfKMdPxL09GijTnC4se8aKHrsMJCjiLOHEzu0NaGEDdfc+n/zS+5H8OPJ
	jD6lsi3P3ke+0H1/+RUVgEIWJZGSq8WkJKdIo0TDjEsnPCsotE+Sx6cCA0ZKmq/obYXcWnNVfXS
	nB22+/CSPOCzhirEfIxqklm0SfZegz7XU+Yg/SZp2vkQiACxTCMB3jXHwG8AwlV9L/ZIFD/TQZU
	Pc9Z15NiFuykpq1IZN9bTnM38mNjp3K0CLVNAN2eS7E079dvZjOtVpme5yzDL0z4+DSK6sH9s9m
	khjm+4is0CCa+ED5lOHMfwt7Z7lG89wejMWuG//XJPu5xULA0vACt4q8+CL8y19HFq9G2ZjIm4x
	usV67G5DXbKbQc5ayGJukyNYTKPr9o9kTxWqP23aaUEIJ4mNma4cqR9qezlo4SWhSeuhmyHfnND
	aQOoVlWg8XaO7d7/I194WhriWjet0RcFDECAUU5dt1yrBF1ku8PMideAc7zp6SHJPJjjIUH7prC
	XBCfDJTOpimbaZS2lBdhLM/E829Dg/N2B6EmDaLV3cmyFxhOOgQ+fc8NhQoVvImGoejAimdvT1R
	zfvk+HCk2cQwzbG0In/Ll1LKC118zdTJNmWUmZBWv9T6fD0AuVYVwIVgf8cCD8vpWdW3L6ys/p2
	N+MyOLg==
X-Received: by 2002:a17:903:1b46:b0:2f1:6bb:55e3 with SMTP id d9443c01a7336-2f4a94f0e7bmr4664315ad.46.1797070809276;
        Sat, 12 Dec 2026 02:20:09 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3b71718sm180195ad.49.2026.12.12.02.20.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:20:08 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: dmitry.baryshkov@oss.qualcomm.com
Cc: piotr.oniszczuk@gmail.com,
	vikash.garodia@oss.qualcomm.com,
	dikshita.agarwal@oss.qualcomm.com,
	bod@kernel.org,
	mchehab@kernel.org,
	mchehab+samsung@kernel.org,
	stanimir.k.varbanov@gmail.com,
	linux-media@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: venus: allow interlaced video streams
Date: Sat, 12 Dec 2026 19:19:53 +0900
Message-ID: <20261212101953.3589069-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <pmt7y732eidnjlzuolisfyk5xqfdsfkhvrke2rlkjczqqbwvu3@ru5mmhurfa6w>
References: <pmt7y732eidnjlzuolisfyk5xqfdsfkhvrke2rlkjczqqbwvu3@ru5mmhurfa6w>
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

I am running LibreELEC on a Radxa Dragon Q6A (QCS6490). I have managed to
reproduce the issue reported by Piotr using a specific file, and I would
like to provide some additional information.

When decoding interlaced H.264 (MBAFF) content in Kodi (using the
h264_v4l2m2m FFmpeg decoder) on the Venus driver (running kernel 7.4-rc6
without the patch in question), the firmware crashes with an 
Err_Fatal error. It takes three attempts to recover. The video can't 
start and Kodi stays on its menu.

I have included 6 lines from dmesg below (spanning from "no valid instance" to "recovered").
[   65.598688] qcom-venus aa00000.video-codec: no valid instance(pkt session_id:ff, pkt:21001)
[   65.598724] qcom-venus-decoder aa00000.video-codec:video-decoder: dec: event session error 0
[   65.598744] qcom-venus aa00000.video-codec: SFR message from FW: QC_IMAGE_VERSION_STRING=video-firmware.1.0-ed457c183307eff1737608763ca0f23656c95b53 Err_Fatal - C:/sagar/codebase/video_firmware.1.0/video-fw/venus_proc/venus/decoders/h264/src/vfw_h264_hw_if.c:1227:3e928
[   66.910641] qcom-venus aa00000.video-codec: System error has occurred, recovery failed to init HFI
[   68.158628] qcom-venus aa00000.video-codec: System error has occurred, recovery failed to init HFI
[   68.219334] qcom-venus aa00000.video-codec: system error has occurred (recovered)

How to reproduce:
1) Generate interlaced video using following FFmpeg command
ffmpeg -f lavfi -i testsrc2=size=1920x1080:rate=50 -t 20 \
  -vf interlace=scan=tff \
  -c:v libx264 -profile:v high -pix_fmt yuv420p \
  -flags +ildct+ilme -x264-params tff=1 -field_order tt \
  -an mbaff-1080i25.mkv
2) Play the generated interlaced video via Kodi

The linux-firmware version is 20261124 (the specific firmware version 
string is included in the logs).

Regarding "iris" (in response to Dmitry's suggestion):
On the Q6A, the current "iris" implementation is problematic;
- The video_mem is limited to 5 MB, which is insufficient to load the
"gen2" firmware (see https://lore.kernel.org/all/20261212074524.3544285-1-asai.6265@gmail.com/).
- When using the "gen1" firmware, playback freezes during seeking.
I have not yet tested whether interlaced content works with "iris."

The problem was investigated with the help of Claude (AI).
