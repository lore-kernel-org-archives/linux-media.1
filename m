Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797787246;
	b=3zb+xZgzoRM7+nZlp8K084KRRmZ4Zm7vXaOdCFby5Zx/zPl3h/xNfurI9xO/x3GQ5G6u
	 Ud7YNPzPe2Rj91ElHd4n8QoVXBG2ey/IFmXHmW1DHkMmKcHoslWYbr0Xz0Y4RFUfr7R9H
	 HFQj1ayrTxSHRwD1L9JnEh+iGypAExXZUxszaea55OpynJXosFLKBd+vcFW2qEGqAqxVS
	 IUl5ut4ZwkGVGVWryA02toLnbHfXJfPG6VLqGvp0BTMhVLi8JKgeWrZV0PMnAtBBQGfFf
	 DSVVAxAO6/1r840qs+kFbrdICqHtDGgXxXlUdeKa5uWzQ0hjrnWXPUkGF8Rs32XREnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=1JVGnt+rnpBTK59dc1dRV8SVys/vTBxLcUoGq+tkK+4=;
	b=gJovQQdQOAnKqgBmRL1vsyIiGWiTWiHSRDMI/POGFqnz48v4QxXZYcRU5N8DNRsbMjZR
	 KU8L/NZ7F3Afr4wVS1HAujN4QcPAzdzjHlP1HIkZhxZpIa4w1LV+lIqsxFXaXpgQ6px5G
	 E0nLIoJr4+dt/JFHh22vyfafU3L3UHXzQESR916zvy4ZTEMXQW6dUC9d8HAlV8ZWKbMmB
	 5P+jWrgR17Vw8LRcJffmA/9gr2e6EdAN/tNwGdpy1AkowDmalJaP7I5Adyd0UGNQUiai+
	 zfIZPL6Porvgc5nyPctaFbhMfHzllaFKDZ3sENv37YrkKBs251xhAfxk12vD/lyjitw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0BxoMpH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA069606A332
	for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 17:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA069606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g0BxoMpH
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so4410743a12.2
        for <linux-media@vger.kernel.org>; Sun, 20 Dec 2026 09:20:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797787244; cv=none;
        d=google.com; s=arc-20260327;
        b=dVvJsqSFGj/y+INyO06rPHgOVhzZJFOtqzfox27fvHiB1MksN/krTIY5UTCSxc2tjv
         dPB25S9zGFJKcZ/6HLbVH+y5oTdJ7HwKuKNhCbBh5tsPivWntmX1ib673YnzJROIXd31
         ziDBT7+xWMAPA5MpbpDYPfJJ6WPycg85Xv7ZbDvtjbQn8j4g+EzZ3jJLhxlG9HDqX3Yd
         CaHJF5tALoMd4/b4FW5TA0kX7oLLUteM1maIHMVcxCVaPt6IAHhYthED7SZF2cWkXFW/
         ZOY/doV+e1VTsARDab0mZk77WE29Yg4uC157/aLQxf1wKsJw8l/haoSkCOnVfg3Wn5Pf
         ADkA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=1JVGnt+rnpBTK59dc1dRV8SVys/vTBxLcUoGq+tkK+4=;
        fh=2rQQ0rUdJIR/iJEiMDquuVWhT3qMmE0zoUVLHfbH0Yc=;
        b=AAi5UNQ9hRY/2bCGGJZbduOy65bF/4ISoXazU3Zwbx653+qGC/0tJ8akpQZfW5uTC9
         BdwMZAjAq8YeaOckdaWoWC5M6Ygs0mSGS3kDOwJHRd/SbpcE+gWlXWkLD8Yiw4fGJyXs
         0AAntJVBAdyHMR4PLqlkAFchLHiwyo50aJgJnToFWbRb/VjWTmPNJORO2Q3ynpYMT3+s
         pqo8w2d514YaGX2hN91+Q0dAuI3sWKqA3kTLl/NtoY/5RaA/hOkV8B+9VOAMKl1dD0L4
         RuKQq0T5Oz3IxuzAqB8vopmH2AhfpWv0jxW3KO/y+QQoHS2E4V0YTFqGkQe1PXEYyhvc
         A7Mg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797787244; x=1798392044; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1JVGnt+rnpBTK59dc1dRV8SVys/vTBxLcUoGq+tkK+4=;
        b=g0BxoMpH40S6qID6wrw3asqKxyTl5S+pR28IZB2H6dWsD42w/+ZaXC2fY7QgR3Zfhz
         amdZ9uyN+Ta4F8rU/A7LuYYu76RPapMn81JtfAJAwBU7l4gc7iE+5iRRMhrxCjOKq/st
         lFFNuxSH8ECHFatuXpAfefPd2LGECuSvskAVHD072Yj5BWrs3BPJkBKMfmdeU3Gmu6/n
         ZtVvXPXCftKoPltub55EM33OLFaRQeGb2nKuZa6obb49/kzQ7y167Q8ZzlCsMFZIIu+v
         4WnBNGnv2EXESw2I7N8XfGl+EfkMnO8U+5J3qwzwaac8esiwU53YnOb+FdclLdPnkezK
         CNOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787244; x=1798392044;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JVGnt+rnpBTK59dc1dRV8SVys/vTBxLcUoGq+tkK+4=;
        b=NJkegJvG8FfaDUdxw3KiTeLtTy0vR2f1RIXxioYuJVXvOw4RO7wG2e69F7/4lueASR
         DlufvY3y4dquJmzD7MNgvd4McO2B9ECISfoIZ4tufsnHnJ83DSKP//CNHcrsyu7kWyDp
         EsxGWVZg+H+D3WB8X2pbGjpg5FIdZbOVNF77TjT4ad0wW5TeN6q9M49/s7GWvfYO7457
         Q+nMEsKmJpHR7xqrnxCJVq+qKwTjMiiQdy/Rtkwz/dJahY1Mq4fLcnPSaDkKMXGwxZPD
         E23f+lCsRZvFuwmNPSvFfi04/fRk9HtY6TXaCrwp4JX9gxM0jevgN8VVPjWs70JOlB1z
         qpyg==
X-Gm-Message-State: AB4q+uFKXvo7e4u/m+UqZOQzpfOoxTiNV7oBjcn9aINxBweM3ZIgkC2l
	ddmRf5DOvhEKMKw6OEt49sdSl+mVZr+Shv7MVBwqhpJsJEm4TFVW2zRgy6VjKGyeCPnXqb82VoQ
	mvo7ZeiIQ7NKn51VhEqMti+FfCUToOzH+rA==
X-Gm-Gg: AZFdTZfa5q45r4+Z8Fl4VcZF5C9Pq8OPaERRVfUtPinj/A7oEHC+SS98mYOusgRf5fr
	oBsmYXZ/rhVeGGLzuSKcYo7716OytTh71zG/JfAee1IbaK5vLR8Z55FR70tNJ3TYbZmVX/DLHuP
	CgUZf9dmByp89NlYh5MISIkhKLQrGeQ4vnsIvCL2J1sn3FJaP24Aa1kSpAMyFXHe/UM3WdIIcVV
	EqImbV6uCzY/3RX7lmADdWsFClsKlG8vOcdZY8PiSxzVjZqfnacIMtNyesrbw+lQDcNwl/bb2lp
	TO1yCOqDpMlnnXFhBxHeKm0JuymFjgSoNN0xeH8t5s9r0zUbbI5+DlQiwPccedAFKSSOqgniVZG
	//KZ1lkt3/kJhSYlXQFalT2dcEusW7u63kjI5s4dQ3W6dg4he8HuyVRl0
X-Received: by 2002:a05:6402:1f44:b0:6d0:1dec:91a1 with SMTP id
 4fb4d7f45d1cf-6d01dec9557mr965314a12.17.1797787243972; Sun, 20 Dec 2026
 09:20:43 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 20 Dec 2026 09:20:43 -0800
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Leandro <noskoski@gmail.com>
Date: Sun, 20 Dec 2026 09:20:43 -0800
X-Gm-Features: Aa3M54qFWkhmOcazg0EHVv368BQbJFVSGAO6TCXmjgSL2iRraAjujydzlKf9T-c
Message-ID: <CAJoRnD2edTfjsVX==RBZmB9rX+G=S0M=npUmEJDjH9mQOQrYtg@mail.gmail.com>
Subject: Re: ivsc_ace: "switch camera to host failed: -110" on Dell XPS 9320,
 OVTI01A0 never enumerated
To: linux-media@vger.kernel.org
Cc: Sakari Ailus <sakari.ailus@linux.intel.com>, Lixu Zhang <lixu.zhang@intel.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

I'm following up on this report from Aaron Blasko:
https://lore.kernel.org/linux-media/bf3226bd-cf95-40c1-8440-47c8d622df16@gmail.com/

I can reproduce the timeout on another Dell XPS 9320. I traced both
waits in mei_ace_send() using temporary kprobes on the stock Arch
modules. The first host ownership command gets a matching ACK with
status 0. The second wait expires.

System

  Dell XPS 9320, SKU 0AF3, board 01WVPN, i7-1260P, BIOS 2.34.0
  Camera enabled in BIOS, IVSC silicon stepping 0:2
  Arch Linux 7.3.6-arch1-2, linux-firmware-intel 20261124-1
  IPU6 8086:465d, IVSC SPI via Intel LJCA 8086:0b63
  Stock ipu_bridge and ivsc_ace, libcamera 0.7.2

I booted with modprobe.blacklist=ivsc_ace, waited for ivsc_csi to
bind, armed the probes and loaded the stock ACE module explicitly
about 66 seconds into boot. IPU6 had already reported OVTI01A0 at
14 seconds. Normal automatic loading also produces -110.

First load, trace clock in seconds, command IDs in decimal

  66.339233  mei_cldev_send returned 24
  66.343941  ACK ID 26
  66.344052  ACK status 0
  66.356904  mei_cldev_send returned 8
  66.361184  ACK ID 19 (switch camera to host)
  66.361288  first wait returned 4996
  66.361292  ACK status 0
  71.447642  second wait returned 0
  71.447648  ace_set_camera_owner returned -110

No command response was observed at the ACE receive probes through
the end of the roughly 12-second capture. Both sensors report ACPI
status 15. Only OVTI01AB appears on I2C. The media graph shows Intel
IVSC CSI with no sensor, and cam -l lists no cameras.

On a previous boot, after repeated retries, unbinding and rebinding
only the ACE client produced a different failure. ACKs for ID 20 had
status 6, ID 26 had status 0, and ID 19 had status 6. The host switch
then returned -EIO without entering the second wait.

On the same boot as the first-load trace, I also rebound the ACE
client while holding the LJCA usbfs device open read-only. Suspended
time did not increase. I counted 22 SPI messages, 22 IVSC interrupts
and zero SPI errors or timeouts. This time both ID 20 commands and
the ID 19 command got status 0, then timed out in the second wait.

  760.672599  mei_cldev_send returned 8
  760.676700  mei_cldev_recv returned 8 in mei_ace_rx
  760.676702  ACK ID 19
  760.676711  ACK status 0
  760.680596  last observed IVSC interrupt
  760.680735  vsc_tp_xfer read
  760.684538  mei_vsc_read_slots requested 8 bytes
  765.739781  second wait returned 0
  765.739790  ace_set_camera_owner returned -110

The extra 8-byte read also followed the ACK-only firmware ID query.
No further ACE receive callback was observed after the host ACK.
This capture did not include MEI addresses.

In a later rebind on the same boot I recorded the IVSC MEI receive
header at mei_vsc_read_slots. The four ACKs used ME address 4 and
host address 2. All seven other reads were HBM (0/0). Both ID 20
ACKs had status 0, followed by an 8-byte HBM read and no further
client packet before each second wait expired. ID 26 succeeded.
This time ID 19 returned status 6 rather than timing out.

  11512.320861  ME=4 host=2 length=8 complete=1
  11512.320868  mei_cldev_recv returned 8 in mei_ace_rx
  11512.320870  ACK ID 19
  11512.320881  ACK status 6
  11512.320883  ace_set_camera_owner returned -5
  11512.328992  ME=0 host=0 length=8 complete=1

The last packet was HBM and arrived after the error return. I did
not capture payloads. The earlier ID 19 timeout still lacks a MEI
header trace. USB suspended time and SPI errors again stayed at zero.

After the above failures I separately tested GET_CAMERA_STATUS using
the command format in Intel's older ivsc-driver. I temporarily unbound
only ivsc_ace and connected to its UUID via the IVSC MEI character
device. GET_FW_ID (0x1a) got ACK status 0. GET_CAMERA_STATUS (0x15)
got ACK status 6. No owner or privacy data was obtained. After closing
the channel and rebinding the stock ACE driver, the kernel reported
another -EIO on the host switch. The earlier -EIO predated this test.
The stock driver's remove path requests IVSC ownership, so this query
does not measure the state at the original timeout.

For comparison, on a separate 6.18.65-1-lts boot, the same host
timeout was recorded with the three A1 production files from Dell
D69JD A06 substituted for the corresponding Linux IVSC files.
That override was disabled before the stock 7.3.6 tests above.
The decompressed 7.3.6 system files match Intel's public ivsc-firmware
repository for ivsc_fw, ivsc_pkg_ovti01a0_0 and ivsc_skucfg_ovti01a0_0_1.

Is there a documented meaning for ACK status 6 on this firmware?
Is GET_CAMERA_STATUS still supported on this SKU, and can status 6
indicate that the previous ownership request is still pending?
Are there known prerequisites for the ownership change on this SKU
that might explain a successful ACK followed by no ACE response?

Thanks.
