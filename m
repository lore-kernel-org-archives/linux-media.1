Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798214321;
	b=wcRshUN5gHCue4HMnae2JdDTQESIVuqMLxHHHNO97rmKvh3Bgs558yfqIB1PE8wR7R9O
	 ZFdsawG1K5q48WuKduEy1r1ubApnMxJHcbuiEeNM4RHcRVic/tzen29TmWWcLUDT9t/MW
	 KvNCQRXOGerI+4IdjA2NEzSAiu5qoIpZvRtVinfmMfpmYqqRk83BpUd1RRR9HjVR1Vk1A
	 uqPBOHfnGGolzA/e+2nLPvNSx74LyQb6vaN2Y35gcIAz7XXBonLlK2DmIC+wiFYsEqOdI
	 mZILqtatGXQqT636qWEdeoQTPeuSBYC1UWtjeDIqrH8/sK1FokLWV9yQnQIriyf8oeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798214321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type;
	bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
	b=Om4I+InDsZSZ4+TfXBWkJtPLorzkkw3Cx8iMGwt+QWhAYk51aQiywYK1iI7ctdymVQ10
	 aoJBwjO1Ox2vvtIe6a/JtH0wHtDeCGfIW92O7UI3ioOw9YoHk5eYMzLN05Bb52/f30fi6
	 iqdEur/5eE+CglbM70J9MFGBAfU6LN8hfKEttOEwCAnY4aOwEZkYXI5b93RIbCGRCGcsh
	 4dzDVRCxoS4Itsp0zfHouEdiA8dh3+w7hpv6vWiqY4crpbiPCoB1kOrs1ZTCuFrGl/9qS
	 MQWTBDrgnSz6QivXwdCx9m7KS2Fxuy+iMhF9IYYLM00QQjkIyFp2MKo9pwV5BNHt1IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpgCOa21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C35D1606A321
	for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 15:58:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C35D1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpgCOa21
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6820cdfc952so3277853d50.0
        for <linux-media@vger.kernel.org>; Fri, 25 Dec 2026 07:58:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798214320; cv=none;
        d=google.com; s=arc-20260327;
        b=n5/R/6R2rkq2tWclg8ZlNx49UuwzBNb7PVuHm6QAKh0/oysZTaF+0Q1j7pmwSlZ7A2
         ZeaYhznJgl6CDfhGikMFZ/tlAqPGSuiErhE0IZ5FqhfWOjmghhPdlT9vbQewdYOrh8Yq
         AT7tdXEw7MLlHJACY96DqryolTZ11DU7yNEd1yzyUOTPBjXPSAnUx7RWNtECJQmhGaLJ
         R06OEKfU5dWObMkSuQgH/hWgKyiFAEowpPROkIlfDxsPZ1HMtJyXpn3+8KYLJBp5FpFU
         tCg/M/busOENC3mOnYxhM60VYY1AodG+JAI3R0E0XaOaIHLr4QdPZbg2cvLOPwvnEjuv
         Inxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        fh=YV6VhRzpHRoCPR/RiatllTrKKpURjtKBB5nZmPX1M2M=;
        b=VxEscKTl30PkUZNCEBOEvrmi9sJWfBXwlqNPnvH081cNxT6I14Wrch+Tn2qO14hbdF
         CgtmBYStfoJ3HFVYZobxmz57NsB0UOM1DcK+Z2UjLUzLx7LYyk4QV6fifZrcV0Y7QuBp
         C2WFb+rhnu3MriJVbv9YDKxZHJGx01v4eQV6LdvYi1WBLfb9+QmEa3xufnA1yqp/uZzQ
         CHv06uiO4hk7wQ4KWIjezherwakW1Vp2es+kmLuh/dsXSkKlT1cdf7uUTctKnyMwqF/a
         A1gkWC7GpWl3LiXF8dAphiEdWaQ7CGldke658zElophBKuuyKa/pHkf+4fiyfw6dqww7
         g/9A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798214320; x=1798819120; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        b=IpgCOa21KfBph6M4tYbrmlMYlOFu7i3xOF4ZPqkZWL3K1gpekNOY53UgBG0HoWJnLC
         oAPx8abxQKmtzDe9zEv9evCt9a3Q+woDXq9XFlEIDW/4YKUNf1WFxWJztVFbx9lSXQa/
         JKInn/VRXNIvOvKFk681K7GGCexrYaFymZdx17+NBbP7vcUxOYvxT0pnqdjiUwqGOmq+
         dORv0NZkZTcrll1KDfXLHbqPA0LWlpFnnqSroL5Fyb52WqPdA9RVsS6HYUDRcm19s27F
         meR97UjEKspuOS5OTPfDxJzzcL8G+3sVKdYBHM905sQzS8D3K+KI39CWq78qDBPa3b/M
         fxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798214320; x=1798819120;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=df8wEfCc2qnimFIaPPe/dLghXsXRDuSeQz1SeIwA+cc=;
        b=uLKWSa3hkhk+mkQdg+b9R8yUyrO0OUvPBZicUqUM8x02xve+iPPour3acJti3jtDQN
         RM2/WGvxhqsY1xsD+4RuAkRr39izhQFqF2Yq4lYAU5ey6+9CXFbKuyHzG2Hrv/ONEatB
         ltrAGIZtJGlATilXtuB8L24lET2pNxhW2c92LmJaVenEqwNsVcfRS4l92G0Pp1wA63TS
         gWGdMOHhuB+fifLjO88EaTtiXX742l9/hvXVU85rQERspTkeVMMlKhTOetmPQSup0CFh
         o613Yerv140TzsdpAYYMOQIJaQsO4StjLxr9JnUCtWtKCPDHItJjQbM3N46DpIJ7GkIv
         Rvcw==
X-Forwarded-Encrypted: i=1; AL+hErGRjjZSnvXs+8mjWQZgifx/skWELkOLvw3AGGf5SedLByx5l8ENrCPuP69lnNx/xEG73L/Buo5XnxupPA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHOt15h//TNzqMCOzsFDUNcC7CZpefCrsWaIBWYB8g6UPR1AO+l
	unECGh5W+Mb2aX47gfBugdfC1S52YX8hIfLMzRdUd32D7Wz+uhtyCYSP58K74NeU4VTgiWvDE2U
	3ikFPvkhG0/ilmWiPfORGm7c9SgcA2SoUqgelvQM=
X-Gm-Gg: AZFdTZcRAPoA0TW9k4fLt5mGiAYwKOH/rBpSNUpcMGFpypeKmrC3OTBj645L69MA5f3
	IRBkxc+IHNXzHhw/zBFNck7wko/g/14PEtBPfHbSc7WsGTTJiIBvrezBdCjAdd5s4QdZODnhJho
	TivIT/LZZXv7LXaa1GMigoFVylL7XtKdB5ui1q27bWqJNhFUsmug5pg++jRtaGSBY+EQAGRdQOA
	VPjML4WK/DVuO6d+L4nUETBg+9oXsGjr/RJDsjvEf4cZu4uLg4Fjyllf1rC5xIqsWLG3xJ/Lz+9
	+c0f3xJ/oiP7s9QCNnWgOgnm970Xjnp1eU9VsQk+O0K9S5sQ13BLZ5cU9L7kdHH09KDTsdV4DRV
	kfNbERIoM68hKxxUjIWVI79RomtXYtNEyMHqH1QC9Ku3CYwpkpaw69XL4eCSe8uJHk1ccXA/dBs
	QmPMA=
X-Received: by 2002:a05:690e:b4c:b0:682:8de:51b9 with SMTP id
 956f58d0204a3-6820eb2f759mr3840891d50.32.1798214319789; Fri, 25 Dec 2026
 07:58:39 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Suryansh Sijwali <suryanshss1011@gmail.com>
Date: Fri, 25 Dec 2026 10:58:27 -0500
X-Gm-Features: Aa3M54qQc-EPOMBq-Y1_6Ro2GO-shBR2EoM4RV_sVa6zIFeIfkCYJ0ERBbigyk4
Message-ID: <CADM8ODaABWDSUXcu4n_=d=qGXhm6U51SB37jJZyAp4tOVnd7Lw@mail.gmail.com>
Subject: Re: [REGRESSION] media: adv7180: progressive mode no longer
 programmed in 6.1.y, 6.6.y and 6.12.y
To: stable@vger.kernel.org, regressions@lists.linux.dev, 
	linux-media@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Laurent,

Thanks for the reply, and sorry for any confusion. I only mentioned
Claude to be open about using it, not to ask for credit for it. I have
found the bug and verified the report independently and I included the
Reported-by line for myself, as I do in my other bug reports, so it's
easier for maintainers to credit me if they want to.

This is also not a bot sending out reports on its own. I'm researching
a tool that merges stable updates into vendor kernels, and I came
across this bug while testing it on the Raspberry Pi kernel. I use AI
models to assist with a lot of my work, as is common in software
engineering now, and here Claude helped with the analysis and testing.
I decided to report the bug, and I'll answer any questions about it. I
also understand if there are any reservations about using AI at any
stage.

When you have time to look at the bug itself, I'd like to know if my
explanation of the cause looks right to you. I can send the test setup
if that would help.

Best,
Suryansh
