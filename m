Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763354;
	b=gvy2B4mLhDPNzTGTXhu4DRmeZdp/NW78Al5upmQ9dFhRw8vDjUwDnpaajFlU3t3A97/I
	 WUIqJzKdWYzA9Nw0/yK/4kHblesAI5iFcRLx5h7aalwpcdNET5Tq57PXtUZJQnZULi9Ju
	 HzWnJ0qQ+i5yso1mEAbt8lv6YB6Wd96hb6HjV82EMl5xv7V2KosoReLwpsC08xS8+nPgO
	 YRHphqAIzqoPEiK7UPxu5JOljpNY5n+k32Hfh+t0R26HMFY3M+IWRwk7uHv/9iA1HzYqO
	 pmveIUJBnttanaGMymCJIuWYQE+6DeTrrWoGJVnGgYXImvjPuWh7w+9J2ThRWJaQ++Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763354;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=4h9anekUeVX1hSWiooHnuBIoS92GTAq+fnXINxBw6uA=;
	b=catA+jWumzx84/JfpPcLPXGupicplvw4l3T1/ZHvyeRDTni0bGK0eUopbt8sswE/+ww9
	 0Izz4tuBn07oSRhiTTof68I4yfquI+h5Y++7Ro9Dp2ZNZnT+WXvT+e2IOr40+irTRvi9T
	 TnJ+IGKKm40AHD5ZcXS5cmytPt9GVAMfk8MiqH58oMqUYOn3cjYXI2DLsu7byz8VRUzKc
	 N2jH3iq3MeFTwCZwSN3iKVs9NI4H0auUtaXgRs6Xu3IoF/CkGJO6vGj5MQ7oTcoK0XNXd
	 p88NZCKZ4s1likp70o25Nhhpfk8N69Q9AnQTIB35IBQe3r3Se8kNiJSI7EPxklwPR/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ljOWzDWR;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5572D606A6BF;
	Tue,  8 Dec 2026 20:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5572D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=ljOWzDWR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796763351;
	bh=oncEXUmz6x5CSVGXRJ3KB0Yt90Xc9mIX4XxCYtLy+Tg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=ljOWzDWRHHRwGbvqLdnD0FDvP5Zf1DFXlAuV/E5Fi0IMvqYGjOK5DB3oaGrphDJCu
	 8vxAKCzjvNr/IxtW/4fW4EuIJiMfBzqnAVOvpsJ/vKhOQqij0otMn1DZqy7tN7rXHt
	 jpt2ir9islJsLpY3BRGEI3Gtv5sp2Hj2m8hSnLE4IeS/1eHH2QVqHHO/Qpclr/VNsS
	 rym4wvtqXyeivWDEhCTmWcHjpHwX6LudwJg0qbAhaAPKkYx/riegPDyyJGYGoVrHnE
	 I3dKh8yOWQotkA66Ok/0Uy/KD/foaCHADQJQJZUsp7zk6hBUldqSA1OWXzRHHdkHTj
	 rd9awioLh9c/A==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id EE4F517E11E0;
	Tue, 08 Dec 2026 21:55:49 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 15:55:31 -0500
Subject: [PATCH v6 2/6] docs: media: add documentation for V4L2 driver
 usage metrics
X-Mailing-List: linux-media@vger.kernel.org
List-Id: <linux-media.vger.kernel.org>
List-Post: <mailto:linux-media@vger.kernel.org>
List-Help: <mailto:linux-media+help@vger.kernel.org>
List-Subscribe: <mailto:linux-media+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-media+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-media+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-fdinfo-v6-2-f73e7cd756ba@collabora.com>
References: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
In-Reply-To: <20261208-v4l2-add-fdinfo-v6-0-f73e7cd756ba@collabora.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
 Heiko Stuebner <heiko@sntech.de>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rockchip@lists.infradead.org, kernel@collabora.com, 
 Detlev Casanova <detlev.casanova@collabora.com>, 
 linux-arm-kernel@lists.infradead.org, 
 Christopher Healy <healych@amazon.com>
X-Mailer: b4 0.15.2

From: Christopher Healy <healych@amazon.com>

Document the V4L2 fdinfo interface for per-file-descriptor usage
metrics exposed by V4L2 drivers via /proc/<pid>/fdinfo/<fd>.

The interface is defined generically for V4L2 drivers, with a set of
mandatory keys ("v4l2-driver", "v4l2-driver-type") that identify the
driver and its type, and per-driver-type sections describing
additional keys. This leaves room to extend the interface to other
driver types (stateful codecs, capture devices, ISPs, ...) later
without breaking existing users.

The initial per-type section targets stateless (request API based)
codec devices, both decoders and encoders. With stateless codecs the
kernel driver explicitly submits each frame to the hardware and
receives a completion interrupt, providing a clean per-job metrics
update.

The specification defines "v4l2-" prefixed keys for per-core engine
utilization time and operating frequency, following the same
conventions as the DRM fdinfo mechanism documented in
drm-usage-stats.rst.

"v4l2-core-usage-cycles-<core_id>" is added as an optional key for HW
cycle counters, when supported.

Also provide ABI documentation, currently as testing.

Signed-off-by: Christopher Healy <healych@amazon.com>
Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 Documentation/ABI/testing/procfs-fdinfo-v4l2       | 182 +++++++++++++++++++
 .../userspace-api/media/drivers/index.rst          |   1 +
 .../media/drivers/v4l2-usage-metrics.rst           | 195 +++++++++++++++++++++
 3 files changed, 378 insertions(+)

diff --git a/Documentation/ABI/testing/procfs-fdinfo-v4l2 b/Documentation/ABI/testing/procfs-fdinfo-v4l2
new file mode 100644
index 000000000000..70118ab06f27
--- /dev/null
+++ b/Documentation/ABI/testing/procfs-fdinfo-v4l2
@@ -0,0 +1,182 @@
+What:		/proc/<pid>/fdinfo/<fd> (V4L2 device file descriptors)
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Per-file-descriptor usage metrics for V4L2 devices, exposed
+		as a set of ``"key:\tvalue\n"`` lines in the fdinfo file
+		associated with an open /dev/video<N> file descriptor.
+
+		All standardised keys are prefixed with "v4l2-". Driver
+		specific keys are prefixed with "<driver_name>-".
+
+		Counter values are cumulative since the file descriptor was
+		created and monotonically increasing.
+
+		See Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst
+		for the full specification.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-driver
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		String. Name of the V4L2 driver backing this file descriptor.
+
+		Format::
+
+		  v4l2-driver:\t<name>\n
+
+		Mandatory for every driver that implements this interface.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-driver-type
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		String. Type of V4L2 device exposed through this file
+		descriptor. Tells userspace which additional type-specific
+		keys to expect.
+
+		Format::
+
+		  v4l2-driver-type:\t<type>\n
+
+		Standard values currently defined:
+		  - "stateless-decoder"
+		  - "stateless-encoder"
+
+		Additional values will be defined as the interface is
+		extended to other driver types.
+
+		Mandatory for every driver that implements this interface.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-client-id
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer. Unique value identifying the open file
+		description this file descriptor refers to. Conceptually the
+		value maps 1:1 to the in-kernel struct v4l2_fh instance.
+
+		File descriptors sharing the same open file description (for
+		example after dup(), fork() or passing it over a UNIX socket
+		with SCM_RIGHTS) report the same value, while independent
+		open() calls report different values. The value is globally
+		unique across all V4L2 devices and is never reused.
+
+		Format::
+
+		  v4l2-client-id:\t<uint>\n
+
+		Userspace must use this key to avoid double accounting usage
+		metrics: all file descriptors reporting the same
+		v4l2-client-id refer to the same client, and their metrics
+		must only be counted once.
+
+		Always provided by the V4L2 core.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-core-usage-time-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer, in nanoseconds. Time the hardware core
+		identified by <core_id> spent busy processing work belonging
+		to this file descriptor, cumulative since the file descriptor
+		was created.
+
+		<core_id> must be a non-negative decimal integer (0, 1, 2,
+		...). Strings or other non-numeric identifiers are not
+		allowed.
+
+		Format::
+
+		  v4l2-core-usage-time-<core_id>:\t<uint> ns\n
+
+		Time is measured by the driver, typically from just before
+		the hardware is started to just after the completion
+		interrupt is handled, so it is slightly less precise than a
+		hardware cycle counter but does not require any hardware
+		support.
+
+		Optional.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-core-usage-cycles-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer. Number of hardware clock cycles the core
+		identified by <core_id> spent busy processing work belonging
+		to this file descriptor, cumulative since the file descriptor
+		was created.
+
+		<core_id> must be a non-negative decimal integer.
+
+		Format::
+
+		  v4l2-core-usage-cycles-<core_id>:\t<uint>\n
+
+		More precise than v4l2-core-usage-time-<core_id>, but
+		requires the hardware to expose a cycle counter. Cycles must
+		be counted on the main clock of the core, as reported by
+		v4l2-maxfreq-<core_id>.
+
+		Together with v4l2-maxfreq-<core_id>, userspace can derive
+		the capacity utilization of the core over an interval of
+		delta_t seconds as:
+
+		  delta_cycles / (delta_t * maxfreq)
+
+		This stays correct when the core frequency changes during
+		the interval. When this key is not available, userspace
+		should fall back to v4l2-core-usage-time-<core_id>.
+
+		Optional.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-maxfreq-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer, in Hz. Maximum operating frequency of the
+		main clock of the core identified by <core_id>.
+
+		<core_id> must be a non-negative decimal integer.
+
+		Format::
+
+		  v4l2-maxfreq-<core_id>:\t<uint> Hz\n
+
+		A core may have several clocks associated with it, but only
+		the one that actually clocks the hardware processing engine
+		of the core (its "main clock") is reported.
+
+		This is the reference capacity of the core when computing
+		utilization from v4l2-core-usage-cycles-<core_id>.
+
+		Optional.
+
+What:		/proc/<pid>/fdinfo/<fd>: v4l2-curfreq-<core_id>
+Date:		July 2026
+Contact:	Detlev Casanova <detlev.casanova@collabora.com>
+		linux-media@vger.kernel.org
+Description:
+		Unsigned integer, in Hz. Current operating frequency of the
+		main clock of the core identified by <core_id>.
+
+		<core_id> must be a non-negative decimal integer.
+
+		Format::
+
+		  v4l2-curfreq-<core_id>:\t<uint> Hz\n
+
+		This is an instantaneous value, sampled when the fdinfo file
+		is read. With dynamic frequency scaling, it may differ from
+		the frequency the core was running at while processing jobs,
+		so it must not be combined with
+		v4l2-core-usage-cycles-<core_id> or
+		v4l2-core-usage-time-<core_id> deltas to compute
+		utilization. Informational only.
diff --git a/Documentation/userspace-api/media/drivers/index.rst b/Documentation/userspace-api/media/drivers/index.rst
index 8d2c489b8453..75fc96a888de 100644
--- a/Documentation/userspace-api/media/drivers/index.rst
+++ b/Documentation/userspace-api/media/drivers/index.rst
@@ -39,4 +39,5 @@ For more details see the file COPYING in the source distribution of Linux.
 	omap3isp-uapi
 	thp7312
 	uvcvideo
+	v4l2-usage-metrics
 	vgxy61
diff --git a/Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst b/Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst
new file mode 100644
index 000000000000..1a0649396949
--- /dev/null
+++ b/Documentation/userspace-api/media/drivers/v4l2-usage-metrics.rst
@@ -0,0 +1,195 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+.. _v4l2-usage-metrics:
+
+==========================
+V4L2 client usage metrics
+==========================
+
+V4L2 drivers can optionally expose per-file-descriptor usage metrics via
+``/proc/<pid>/fdinfo/<fd>``. This is analogous to the DRM fdinfo mechanism
+documented in :ref:`drm-client-usage-stats`, but uses the ``v4l2-`` key
+prefix for V4L2 devices.
+
+The interface is generic to V4L2: any driver type (stateless or stateful
+codecs, capture devices, ISPs, converters, ...) may implement it and provide
+the metrics relevant to its hardware. This document defines a common set of
+mandatory keys that identify the driver and the kind of device, plus per
+driver-type sections describing additional keys.
+
+The initial set of type-specific keys documented here targets stateless
+(request API based) codec devices, both decoders and encoders. With
+stateless codecs, the kernel driver explicitly submits each frame to the
+hardware and receives a completion interrupt, providing a clean per-job
+boundary that can be attributed to the submitting file descriptor. Other
+device types (stateful codecs, capture devices, ISPs, ...) can be added
+later with their own set of type-specific keys.
+
+Implementation
+==============
+
+The V4L2 core provides the plumbing: drivers implement the ``show_fdinfo``
+callback in ``struct v4l2_file_operations``, and the core wires it into the
+kernel ``struct file_operations`` so that ``/proc/<pid>/fdinfo/<fd>`` output
+includes the driver-provided keys.
+
+File format specification
+=========================
+
+- File shall contain one key value pair per one line of text.
+- Each key pair shall be formatted as ``<key>:\t<value>\n``.
+- All standardised keys shall be prefixed with ``v4l2-``.
+- Driver-specific keys shall be prefixed with ``driver_name-``.
+
+All counter values reported through this interface are cumulative since the
+file descriptor was created, and are monotonically increasing.
+
+Mandatory keys
+==============
+
+The following keys must be exposed by every driver that implements this
+interface, regardless of the device type.
+The ``v4l2-driver`` and ``v4l2-client-id`` keys are always provided by the
+V4L2 core. The ``v4l2-driver-type`` key is provided by the driver.
+
+- v4l2-driver: <valstr>
+
+  String shall contain the name of the V4L2 driver.
+
+- v4l2-driver-type: <valstr>
+
+  String shall identify the type of V4L2 device exposed through this file
+  descriptor. This key tells userspace which additional type-specific keys
+  to expect. Standard values currently defined are ``stateless-decoder``
+  and ``stateless-encoder``. Additional values will be defined as this
+  interface is extended to other driver types.
+
+- v4l2-client-id: <uint>
+
+  Unique value identifying the open file description this file descriptor
+  refers to. Conceptually the value maps 1:1 to the in-kernel
+  ``struct v4l2_fh`` instance. File descriptors sharing the same open file
+  description (for example after ``dup()``, ``fork()`` or passing it over a
+  UNIX socket with ``SCM_RIGHTS``) report the same value, while independent
+  ``open()`` calls report different values.
+
+  The value is globally unique across all V4L2 devices and is never reused.
+
+  Userspace must use this key to avoid double accounting usage metrics: all
+  file descriptors reporting the same ``v4l2-client-id`` refer to the same
+  client, and their metrics must only be counted once.
+
+Stateless codec keys
+====================
+
+The keys described in this section apply to file descriptors whose
+``v4l2-driver-type`` is ``stateless-decoder`` or ``stateless-encoder``.
+
+A stateless codec may be composed of one or more independent hardware
+cores. Per-core metrics are reported using keys suffixed with a
+``<core_id>`` identifier, so a single file descriptor can report metrics
+for multiple cores.
+
+``<core_id>`` must be a non-negative decimal integer (e.g. ``0``, ``1``,
+``2``, ...). Strings or other non-numeric identifiers are not allowed, so
+that userspace can reliably parse and enumerate cores.
+
+Utilization keys
+----------------
+
+- v4l2-core-usage-time-<core_id>: <uint> ns
+
+  Optional.
+
+  Time in nanoseconds that the hardware core identified by ``<core_id>``
+  spent busy processing work belonging to this file descriptor, cumulative
+  since the file descriptor was created.
+
+  Time is measured by the driver, typically from just before the hardware
+  is started to just after the completion interrupt is handled, so it is
+  slightly less precise than a hardware cycle counter but does not require
+  any hardware support.
+
+- v4l2-core-usage-cycles-<core_id>: <uint>
+
+  Optional.
+
+  Number of hardware clock cycles that the core identified by ``<core_id>``
+  spent busy processing work belonging to this file descriptor, cumulative
+  since the file descriptor was created.
+
+  This is more precise than ``v4l2-core-usage-time-<core_id>`` but requires
+  the hardware to expose a cycle counter. Cycles must be counted on the main
+  clock of the core, as reported by ``v4l2-maxfreq-<core_id>``.
+
+  Together with ``v4l2-maxfreq-<core_id>``, this lets userspace compute the
+  capacity utilization of the core, see `Computing utilization`_. When this
+  key is not available, userspace should fall back to
+  ``v4l2-core-usage-time-<core_id>``.
+
+Frequency keys
+--------------
+
+- v4l2-maxfreq-<core_id>: <uint> Hz
+
+  Maximum operating frequency of the main clock of the core identified by
+  ``<core_id>``. This is the reference capacity of the core when computing
+  utilization from ``v4l2-core-usage-cycles-<core_id>``.
+
+- v4l2-curfreq-<core_id>: <uint> Hz
+
+  Current operating frequency of the main clock of the core identified by
+  ``<core_id>``.
+
+  This is an instantaneous value, sampled when the fdinfo file is read.
+  With dynamic frequency scaling, it may differ from the frequency the core
+  was running at while processing jobs, so it must not be combined with
+  ``v4l2-core-usage-cycles-<core_id>`` or ``v4l2-core-usage-time-<core_id>``
+  deltas to compute utilization. It is provided for informational purposes
+  only.
+
+A core may have several clocks associated with it, but only the one that
+actually clocks the hardware processing engine of the core (its "main
+clock") should be reported through these keys.
+
+Computing utilization
+---------------------
+
+As counters are cumulative, userspace samples them twice and uses the
+difference between both samples. In the formulas below, ``delta_t`` is the
+wall-clock time elapsed between the two samples, ``delta_time`` and
+``delta_cycles`` are the differences of ``v4l2-core-usage-time-<core_id>``
+and ``v4l2-core-usage-cycles-<core_id>``, and ``maxfreq`` is the value of
+``v4l2-maxfreq-<core_id>``. Times are expressed in seconds.
+
+- Busy ratio: ``delta_time / delta_t``
+
+  Fraction of the interval during which the core was processing work for
+  this file descriptor, regardless of the frequency it was running at.
+
+- Capacity utilization: ``delta_cycles / (delta_t * maxfreq)``
+
+  Fraction of the maximum processing capacity of the core used by this file
+  descriptor. As cycles measure the amount of work done, this stays correct
+  when the core frequency changes during the interval: a core busy for the
+  whole interval at half of its maximum frequency reports a busy ratio of
+  100% but a capacity utilization of 50%.
+
+- Average frequency while busy: ``delta_cycles / delta_time``
+
+  Mean frequency of the main clock while the core was processing work for
+  this file descriptor. As ``v4l2-core-usage-time-<core_id>`` includes some
+  driver overhead, this slightly underestimates the actual frequency.
+
+Example output
+==============
+
+::
+
+  v4l2-driver:                  hantro-vpu
+  v4l2-client-id:               42
+  v4l2-driver-type:             stateless-decoder
+  v4l2-core-usage-time-0:       123456789 ns
+  v4l2-core-usage-cycles-0:     74000000
+  v4l2-maxfreq-0:               600000000 Hz
+  v4l2-curfreq-0:               600000000 Hz

-- 
2.56.1

