Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796795056;
	b=nox+alwk0ZG841bvdAhjMZ6fSKY+U+VTsa1rVTPQk+m+HKD2RhM+dOwk4dphN2kKAazU
	 8fDtXsuCA8sxP//3v3RBJ2gATc+Etn07OkXoaBJJyOhlSs1CvXhx3uFlW/J7nmhMRgKyR
	 7Qh/V+ULI8Fd81aZgZJaKE5M/7JHK10FTpnIV+C8bok3PCRdKv3BcmoteMW1Eo9G1J4rc
	 o0AGmKT64IP8FkUnfG2Ihig7FEY99XKXjpEgUfdSmKuPele+hwDuQZVOc27wEYn3US05a
	 WVKdCHc9Zj0F3QswXD2UIKsN89p/Pr+7VP4SFofjF2O2bwIoWXvh2dbWup4dWDzI/Pg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
	b=uNHRtuhaBdH2BU9BqeoD9iZBg3PMVfZyu/HWZV84Fi99tDdFBppW4Sq86VVltlhlGBbw
	 AyQQNf8T/3iCuGz1LDZmKWdEzXwWRLnIrvDMgNqbDt7nD7qwCeXhXzIc545jUIoNuTbly
	 gCOto5SeadbHdla2UqkbUlai9T8ABKVbe7DVMzN6XKxxGrX4uIcmL0i1f4dVBlcQSr+Gg
	 86+JMP9RG/b30ju954cmbDkejaMxkb4Ve3vFVh37Ewqf+odW/o9azXOjV1X3Sp+o6DHZk
	 wg4sbF3ouV2AvmKpycHX+R8ehgTQANRVPbg75YhfbuKthnqetlJ6h3D13nE7pc5VXOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=Z0tI+62N;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5187606A32D
	for <linux-media@vger.kernel.org>; Wed,  9 Dec 2026 05:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5187606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=Z0tI+62N
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8e23e2f6fb2so295982b3a.1
        for <linux-media@vger.kernel.org>; Tue, 08 Dec 2026 21:44:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796795055; cv=none;
        d=google.com; s=arc-20260327;
        b=QuA/oHvd9WYriMF26PkkZHrtapRhQ2iB4Z0aNsE+aqb7Pc5rFoV3TqoXAfd4R8w6mK
         2Tyywy4rRcCCyG95u1zgRas6EOdDEADu8orWFc4iHhJxV0yp+AbkHfn5qcCcTXG3sljm
         ni/7iBfG/gc1nxuX6CNsTw5CLMssXA46hoo9qQ3WBE76V8sK7yxH3DKDQrnzqTppnUVo
         44cB5LG1GWvFo2lxPOndEy1fk5Zf4gsjNoMoPwAEGbt46CPZjBpVKzpH0ycUECg5It7k
         neMWVPY1xUyegLahLyd8V4+GCgHkNx2frHuQAgGfLvvpY1BytriN1t9fbHdhMrCaOTfq
         /ElA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
        fh=bGMZr7fiqH3sHtRNpgg5T9HhKeUBm53ZCV3g/f5BXOM=;
        b=i08G5QbFh1p3yjE53yl6Lxp4iAEzYXm5ogJG612I4dL5hZ47OF9d3bfx595UJKMu2h
         k3epLof630PxHtmV7dlx3DmqdRdlc+xsKD098c3aQotTU/Ex2AUY/jxPHnR87oiLMDdG
         f6O0+gAI38/vs2dBysQkYZUFmrXw5NRbElvoJL0XWzfe+akisbRJza3v546w25kSKvLe
         FwEixOiR5ikOLza+pw94fbi2/48I1raL154Cl4MMedt2IAi4tgp+prHUhb9FNiu6LOqs
         +iFapYJZ9koadJ8IKra6b460KXVwXKprTamAlCp2AlnalpmYTRR99ZoCXfyZ+kHvtX+3
         ZM3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1796795055; x=1797399855; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
        b=Z0tI+62NEm+LmK1KGQ2JnFJ9P6r1oLZjz+Lml6SqxiogxnjoQPzDt7KP2eYptFqu1E
         H2hmrr26ig5rum2qiqYhZAnBvJnRRwb7XrPa4UCnR5U9TtU0l4ggg8d7YHgUPKWrqZAI
         VVnJa/jcQLYewecXPRaYSyJ0/PTKNLX7BQdP4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795055; x=1797399855;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fHSHdaHFQ4CYTit6LZ8hUkFSdDt0xhu8Yah8Jv2QvEc=;
        b=DXxl8WVJYt+sC1xGvY2yCrJppNk6PPXKnWQB13ml3U8w1OIb6h6el21ERHiXZKlWdl
         647A96CocK9k9PDF2ugYY/gF9z921VL15YCzsEkocf+++1cmC9kN36ujN83QU7qgpkiR
         xCNJiqp8e3c2qmHTagVem2JH52G3VLwBljDCFwntBIPE5IFT3uB5wKpFRD3Owvc3yaCa
         rp1OfT8QffGXdjJWn6jKWzUuXJ+Cqo94IZ7E7a/vvCfk30NNhBD5w+fJVqMGAsL0baHC
         f5rwIbrALUgddRZwrIKWoW2+8MP3keeMPyfZeau3A45okqh6RiwQuD5iZPCKiP2Jx/gX
         ITbg==
X-Forwarded-Encrypted: i=1; AL+hErFymOGsS3oDEEu/p2Cf5wu6ZSmNMsXdgdIF9p7XzL1i79SYFLKu3UiVInea3h/3+jrbeu3zHcp2gUvcfQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFXZACJIoRQKwtnEXTFfvmVLlTUrLCokumjXOHJH7CwGpl+bp7B
	d8DHpKvJRaBMgM6mvOw//aZGSXoJzH2LGEKh9rXS6ZGW/e51fOUYS3zm+IegJkpdvdO2vfLiJsY
	y1dTMwROgCragn3aapZJPCbu3ezdGEQsgMY/+G35F
X-Gm-Gg: AZFdTZf57w3RsqO1gA/BB2NkTt8pYTy7L9vXH55+p8/SdguevfdWNgXFCA++htYAF8z
	Zuqb/zLJypF2cwQkW8Q/zxMr97MvkuTuIydqJ52gS4FhZo4lX3FSuUGHoxsYwJ85Ibf0rYrMVQX
	98UaxxDWVVEI3VCp9DzXQjYjKtAtLScNyq2m9CbdtjSVbOd8WWxK3UK++X+UsDLO1vxRMhUN3+M
	Hftyfl7qUN7+mtkFaTVltkP7w75I+qDMRDMdNryAa/3r20wOhj+jbeRhjC10fPQKg2qtLgandtn
	Uk8T8qg65X1KCkStXls02jqcJyWyQ7yKU8sPbsivRobOntmqIvEIP34GhBpkRIRrPe3QOr4d16W
	xBjDt/uTEOdDygs+Cj8hqxEwD/sqRmbV92pb+BB9ydfcBlhvxPkRGSVyQAvcXbmgOmrWqKQpk+w
	XjgBLPTLo/jVu5IjTO8iZDqN0y8SdL0xOcg19s+rT8qOj/rfwOWtRH7hCPE1QLL/aWjNJdQYoZ8
	KnyqtkmEHCBUSkJ
X-Received: by 2002:a17:90b:4410:b0:3ab:5832:72af with SMTP id
 98e67ed59e1d1-3b86f6badc6mr1845394a91.32.1796795054634; Tue, 08 Dec 2026
 21:44:14 -0800 (PST)
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAPwbRue29D4z2R4bC9HxYM-NXWAuuH9QwGYDpEhS51j8GvoQHw@mail.gmail.com>
In-Reply-To: <CAPwbRue29D4z2R4bC9HxYM-NXWAuuH9QwGYDpEhS51j8GvoQHw@mail.gmail.com>
From: Brian Helba <brian.helba@kitware.com>
Date: Wed, 9 Dec 2026 00:43:36 -0500
X-Gm-Features: Aa3M54rkhJjoEGKEafI43u1W7k5f89sV-iS2goHg_b8w6B2MmTVsWDPpCHk-4mY
Message-ID: <CAPwbRufPfXvUzy9qzrf52Jj2gnA3X_MWesDGu0nnh9CZexFQng@mail.gmail.com>
Subject: usb-ljca: camera behind LJCA bridge gone after resume from hibernation
To: Lixu Zhang <lixu.zhang@intel.com>, Sakari Ailus <sakari.ailus@linux.intel.com>
Cc: Dan Scally <dan.scally@ideasonboard.com>, Hans de Goede <hansg@kernel.org>, 
	linux-media@vger.kernel.org, linux-usb@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

[Resent as plain text, sorry for the duplicate. The list servers
rejected the first copy and I'd to get it on the record.]

Hello,

The built-in camera on my Dell XPS 13 Plus 9320 (Alder Lake, BIOS
2.30.0) is gone after every resume from hibernation. The sensor is an
ov01a10 on IPU6 with IVSC; its I2C, GPIO and SPI go through the Intel
LJCA USB bridge (8086:0b63, "MCHP" / "USB Bridge", bcdDevice 10.01).
The kernel is 7.3.8-1-cachyos, a CachyOS distribution build
(Arch-based, clang). I saw the same on 7.2.x and have not tried a
vanilla build.

Every S4 resume for which I have logs has done this. A recent incident
followed a plain hibernate from a running desktop with about two
minutes in S4. Dozens of suspend-to-idle cycles never show a problem.
I did not check hibernate resumes before August, so I cannot say
whether this is a regression. A reboot brings the camera back, and I
have not tried anything short of that (no unbind/rebind, no module
reload).

To reproduce: hibernate from a desktop with a working camera and
resume. libcamera then reports "No sensor found for /dev/media1".

Here's a journal from a recent resume, with relevant lines only
(hostname removed; I think the identical timestamps are journald
catching up after the thaw):

  2026-10-29T02:07:33-04:00 kernel: usb 3-8: WARN: invalid context
state for evaluate context command.
  2026-10-29T02:07:33-04:00 kernel: usb 3-8: reset full-speed USB
device number 3 using xhci_hcd
  2026-10-29T02:07:33-04:00 kernel: usb 3-9: WARN: invalid context
state for evaluate context command.
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 1 val: 0 ret: -19
  2026-10-29T02:07:33-04:00 kernel: usb 3-9: reset full-speed USB
device number 5 using xhci_hcd
  2026-10-29T02:07:33-04:00 kernel: usb 3-10: WARN: invalid context
state for evaluate context command.
  2026-10-29T02:07:33-04:00 kernel: usb 3-10: reset full-speed USB
device number 8 using xhci_hcd
  2026-10-29T02:07:33-04:00 kernel: vsc-tp spi-INTC1094:00: wakeup
firmware failed ret: -110
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 1 val: 1 ret: -19
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 0 val: 0 ret: -19
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 0 val: 1 ret: -19
  2026-10-29T02:07:33-04:00 kernel: gpio_ljca usb_ljca.ljca-gpio.0:
set value failed offset: 1 val: 1 ret: -19
  2026-10-29T02:07:34-04:00 kernel: intel_vsc intel_vsc: silicon
stepping version is 0:2
  2026-10-29T02:07:44-04:00 kernel: ivsc_csi
intel_vsc-92335fcf-3203-4472-af93-7b4453ac29da: mei-csi probed without
device fwnode!

Devices usb 3-9 and 3-10 are other internal devices; they got the same
warning and reset at that resume.

In sysfs afterwards, usb 3-8 is present and bound, and
usb_ljca.ljca-gpio.0, ljca-i2c.0, ljca-i2c.1 and ljca-spi.0 are
present and bound to gpio_ljca, i2c_ljca and spi_ljca. spi-INTC1094:00
is bound to vsc-tp. All five intel_vsc-<uuid> mei client devices have
no driver, i2c-OVTI01A0:00 has no driver, and /dev/media1 (intel-ipu6)
lists only the "Intel IPU6 ISYS Capture N" entities.

What I can see in the source (v7.3, unchanged in mainline as of
2026-12-08): usb-ljca has .suspend and .resume but no .reset_resume,
and ljca_disconnect() deletes the auxiliary devices. vsc-tp registers
the intel_vsc platform device in probe and unregisters it in remove.
mei_csi_probe() calls ipu_bridge_init() and then fails with -ENXIO and
the message above if the client device has no fwnode.
ipu_bridge_init() returns 0 at once when
ipu_bridge_check_fwnode_graph() already passes; when it does run, it
attaches the IVSC software node to the mei_csi client device present
at that time. Commit 9b5e045029d8 ("mei: vsc: Don't stop/restart mei
device during system suspend/resume") describes a re-created mei csi
client losing its software node, for the suspend case. Whether
usb-ljca really gets unbound and rebound here I have not confirmed;
the log and the sysfs state fit it.

I'm happy to test patches on the machine in question.

Regards,
Brian
