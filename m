Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.68.63.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798841447;
	b=nSUSdU1YaR+t3K13OmXnvFg9Pn96s+y9Uls/MMZUqvQfo7qwIThA3NU8lxApK3qcAkxC
	 xHfiViJR7n5mZBBLu7rlUuEZZGSeke/lVOTV1twHgfwynZykpgN5e/aN+ha9Tqopldwab
	 0sCriH5hIYwht8Sld+zTX2qefX7myoMF/F//zDN/T8zRVw06mRt8bpi6mcQ1Gl2KgZ25+
	 e/xT+hBNMHShas4s5dVeMw/5ELs0B9zsttG4MtNrruzPPVBft4tmBVi+OAhN/nQUru1bL
	 Af3DroBfLIIj2J1hi1uTrnUIKZYp8KByPUpNrdg0cuAfwm2X4HQb9VQF+jtodqA6lRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798841447;
	h=DMARC-Filter:Received:Received:Received:Received:Received-SPF:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:Cc:From:
	 Subject:Autocrypt:Organization:Content-Type:Content-Transfer-Encoding:
	 X-PPP-Message-ID:X-Rspamd-Queue-Id:X-Rspamd-Server:X-Rspamd-Action:
	 X-NC-CID;
	bh=Y090CcxlB5avwd9sIOVe3ochF6J7jl/GM7jBMYTnKJk=;
	b=hLTpshlhLSThJKirNzB1atX2VLjCmGPDNenKWzL3GV06GqQjJCJ9XZbShzcuTW75dvIZ
	 zVeVAdeJHTl0Yb4hr9mepJzikt4L9MbnYoiW4lb1XjaYyp1d0Uq3QMWXexv3AJE+moKXk
	 E/+/r1uUesALgGUiZOH8/Xg3xq33SiXFn1euEdXoTu6lRPazj64I8df/cgUtngY6lDYOy
	 vDACrVbc4ahrarNbeIp6X6vpaShsTHM/Ns+csCChen6zrh1L4uiVmlnuS+waSCTC4qXr/
	 GYQ5caWXoRJzoTH7cbisV8wMDz4YKNvXDMjMgGc9ld8XAmultoHzMwe6kE/U6zsS4mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=alexanderwallau.de;
	spf=fail smtp.mailfrom=alexanderwallau.de;
	arc=none smtp.remote-ip=188.68.63.98
Received: from relay.yourmailgateway.de (relay.yourmailgateway.de [188.68.63.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E4B606A31F
	for <linux-media@vger.kernel.org>; Fri,  1 Jan 2027 22:10:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E4B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=alexanderwallau.de
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=alexanderwallau.de
Authentication-Results: mors-relay-2501.netcup.net; dkim=permerror (bad message/signature format)
Received: from mors-relay-2501.netcup.net (localhost [127.0.0.1])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4k1HzB4FrTz6R5Z;
	Fri, 01 Jan 2027 23:09:26 +0100 (CET)
Received: from policy02-mors.netcup.net (unknown [46.38.225.35])
	by mors-relay-2501.netcup.net (Postfix) with ESMTPS id 4k1HzB3Qjzz4wxW;
	Fri, 01 Jan 2027 23:09:26 +0100 (CET)
Received: from mxe830.netcup.net (unknown [10.243.12.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by policy02-mors.netcup.net (Postfix) with ESMTPS id 4k1J0Z3rVzz8sYF;
	Fri, 01 Jan 2027 23:10:38 +0100 (CET)
Received: from [IPV6:2003:e0:a70c:b800:5609:9190:17e9:a891] (p200300e0a70cb8005609919017e9a891.dip0.t-ipconnect.de [IPv6:2003:e0:a70c:b800:5609:9190:17e9:a891])
	by mxe830.netcup.net (Postfix) with ESMTPSA id 9112C1C005A;
	Fri,  1 Jan 2027 23:10:33 +0100 (CET)
Authentication-Results: mxe830;
        spf=pass (sender IP is 2003:e0:a70c:b800:5609:9190:17e9:a891) smtp.mailfrom=kontakt@alexanderwallau.de smtp.helo=[IPV6:2003:e0:a70c:b800:5609:9190:17e9:a891]
Received-SPF: pass (mxe830: connection is authenticated)
Message-ID: <38771f16-8d63-4b67-9920-de15174055b9@alexanderwallau.de>
Date: Fri, 1 Jan 2027 23:10:32 +0100
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: linux-media@vger.kernel.org
Cc: sakari.ailus@linux.intel.com, lixu.zhang@intel.com
From: Alexander Wallau <kontakt@alexanderwallau.de>
Subject: [BUG] ov2740: LJCA I2C START fails at boot on ThinkPad X1 Yoga Gen 7
 (21CE)
Autocrypt: addr=kontakt@alexanderwallau.de; keydata=
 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 aNk=
Organization: alexanderwallau.de
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-PPP-Message-ID: <179884143385.776898.15896865030035779230@mxe830.netcup.net>
X-Rspamd-Queue-Id: 9112C1C005A
X-Rspamd-Server: rspamd-worker-8403
X-Rspamd-Action: no action
X-NC-CID: 7wNhpggJwWMJECbQNTR+suIFMw0fkdpfDsmkyMWINB3e5bxNSYnRhekp

Hello,

The built-in camera IPU6 Camera  on my  and I suspect any ThinkPad X1 
Yoga Gen 7 fails to read OV2740 chip ID
on a fresh boot, before suspend, on Kernel  6.18.71 and 7.4.0 and 
presumably also previous versions.

  The failure reproduces with in-tree camera drivers, without Intel's 
userspace relay.

Hardware
- Lenovo 21CES00100, BIOS N3AET88W (1.53), with enabled camera and the 
hardware shutter open
- Intel IPU6 8086:465d, subsystem 17aa:22e6
- MCHP USB bridge 8086:0b63, bcdDevice 10.03
- INT3474:01 (LNK1), INT3472:06 (DSC1), reset on LJCA GPIO 17
- usb_ljca.ljca-i2c.1 (VIC1), sensor at 0x36, sole client on this bus
- NixOS 27.05.20261224.cdaea04, x86_64, libcamera 0.8.0

To reproduce, boot Linux 7.4.0 with i2c_ljca.dyndbg=+p, then run cam -l.
No camera is listed. There is no OV2740 in the media graph. Relevant
boot log with the stock camera drivers, before any manual tests

   intel-ipu6 0000:00:05.0: Found supported sensor INT3474:01 
(\_SB.PC00.LNK1)
   intel-ipu6 0000:00:05.0: Connected 1 cameras
   intel-ipu6 0000:00:05.0: CSE authenticate_run done
   ov2740 i2c-INT3474:01: supply AVDD not found, using dummy regulator
   ov2740 i2c-INT3474:01: supply DOVDD not found, using dummy regulator
   ov2740 i2c-INT3474:01: supply DVDD not found, using dummy regulator
   i2c i2c-19: i2c start failed len: -1 id: 1 1
   ov2740 i2c-INT3474:01: error -EIO: failed to find sensor
   ov2740 i2c-INT3474:01: probe with driver ov2740 failed with error -5

On 6.18.71, tracing the probe showed GPIO 17 driven low, the INT3472:06
clock enabled, reset driven high and then this transfer requested

   i2c_write: i2c-16 #0 a=036 f=0000 l=2 [30-0a]
   i2c_read: i2c-16 #1 a=036 f=0001 l=3
   i2c_result: i2c-16 n=2 ret=-5

The Linux bus number changes between boots. The LJCA controller is 1.
The bridge already uses the 10 ms autosuspend delay from 2481af79671a.
Keeping it awake and varying that delay did not help. The privacy LED
can be controlled and was visibly confirmed.

The camera failure above predates any experimental camera modules. Later 
tests with longer reset and startup delays, and a request for 100 kHz 
instead of 400 kHz on controller 1, reproduced the same error, the  bus 
speed was not measured electrically.

Is there a trace or bridge status that would help distinguish these
causes, particularly the meaning of the negative START response length
with both controller IDs equal to 1?

Thanks

Alexander Wallau

