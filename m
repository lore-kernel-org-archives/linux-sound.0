Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272547;
	b=cGvX01YUKlK5Jl+HIEV8jetlEP4xNzXZTJCGW5u8DwSC3E4FYLfKEnvD6yj4cy4OImWz
	 pxBEr+UD2K2ks/eBkS2Stlz4V0CpaxVcE6+mQQnb/GXQYSmC7fWC4bCnwzrVEalnYTx3f
	 WcnA9rDYiVkVPOa/bGrdFcZrIpWEGrRqZhEG5104m5+26tmc+bsiSNVpl7gMLf2v3SI3N
	 JmHpsKpZXEYiAkzZFu6sgyoCacPdhRnTmpJRMTuWkaGApTQX11O1R6cLBWZnZ9f1NsfX9
	 yd7vaxGmE0qGvB3GUrD8QXdeq3dqJm1BQDwd+FfZLOtv46y7VNO1eH2YNC/siTxoPvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272547;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wIxDL6hbagHF7yQwa682qfMmNoVpbxdkFlNLS8jbZFA=;
	b=scKjdFBeq3hto+9I5NU2FN9O3daFuImNBy5tX9KLCC7OuefIsCp1xY+s4K1mcTUFJxJu
	 cqgGtZcD2RZyK2v7HMbZ54zmg/+3jRUGGUuNsX7uT1Ol4FYRyYwMpKHzmXex5SgeVwFYx
	 LSoGd+tjA1++s0LDYLST85WiXjqK8rTehGmAy5xOmSkeL3jUn45jkQSZOiwLXH1cMz2d0
	 ZcTyI46ug1udsuAGEC9Sag6hormzu4WdFiM72aicns0TFMFtp3r7mpEAZv2v1/noS/FrD
	 UqCAV0MC6tJHlbUvaEvymlF0HwHuNbWiA74bQQ9P4pFHf7uZVmSNmliFxaJoQdIKOAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyBninVq;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BD3E606A687
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 18:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BD3E606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SyBninVq
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-6806c12999fso1688993d50.1
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 10:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797272546; x=1797877346; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wIxDL6hbagHF7yQwa682qfMmNoVpbxdkFlNLS8jbZFA=;
        b=SyBninVqk+8La5NS8tRkcdI4n0qV/vnoTtnkyeE1LvN0ys3ejqLkXxP1FLlLkxwlF3
         Qxo2C1Sa6ZsKIlzAzmiIr+0eR+kH1TrsZySRgqXzg0bnBuDCe5KgI1bLFz80QaEybxSM
         CQOeGwpR8S2KMqy9WUtCyD41J18ciXSmwEgixgmoowAxfc6DWCuY9bDvoSF/evGuv6Ee
         aO0nEa8tYoFCqfDFq2J4RZ2VLxQIDao9Z7EUBMaqX42iz8jef+uMIe+PMmOzA5NIBJ/a
         SXG1vZZOGtR2pZ/Gb7/BnlzSuOt5S7sOoMFnKTroZIa5A5IpCIL0NXtP7KyZX5eTnF5S
         o71w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272546; x=1797877346;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wIxDL6hbagHF7yQwa682qfMmNoVpbxdkFlNLS8jbZFA=;
        b=kw15ItyiV+g27b63/9wu59UPdx1Wch7J8+DIMc/R85QNIewM1u3ETmM4xZrYNCoibp
         hGOPB6PeK1xMCqOCKcVGlS0XKet00R1SYJv5Cg5z6y2wSQ8uavCRapRN73+NXoZsV4Jn
         Td+1mFB9nTYdKEz7BncAd0XoXznSZsZlnEvNwuNTv2nnEyn7LkTNPKmHtJtWbib9hj1o
         Tg+52qht1E2+uo+w14gwwWLS4H4ODEmZ4MBzCNHEzLuY3p1xUNvO3sKyKAIZp2KF/uul
         X/5sN/8CT3J8Z2nolswUuj8ZKTjCctDW39MO0md44GwnZNaFrOHrwb8WU1VpewLFt0aM
         lu/w==
X-Forwarded-Encrypted: i=1; AL+hErHC4xLfjrRDp7SfiNgqd1r8tBo8RHJJ16Iu50ilvkW+E5QDyPIQwn4c8WO1TJdjiA+maJAGEByks+prJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQJgY2EQIlcNwAq/ILho/N1oSUEW5Q+AunOr7hxSbw7CI0l/z0
	tcGTPhmi5z+ryE9waIBwSeEnVTxTzXZpHKtZQe2x01pIUeSFundyGTMb
X-Gm-Gg: AZFdTZenf3F44p2T+frPTQcXH3YBZl968XafB6aPZZuLzfgmk/lCIKj4A5jKdsQfP22
	J5/qFJksYoIJgUeFAMBIcs9JABPuGpgo30OHGvJfUucBDwJyxD7dDtsHv1UDTSjON70+trt6fap
	3qnoKVvFXb0AmzHUuvbgxM3tynGSbG5ukiqVZh4NCp0wdDrcC1FB/kbjmb6Ax4PazByafvGf97G
	sm/6xbMZpO81SVrvnWre7XidrBlVUmWfdm6Kqh6misJeB0MBYc+lEMU6rJk2VeodmQiXjlwcg4q
	vWVHYL21ZJpg9lfxhJ289+1DRAnrCfz1/sd0E4temtQnJUeYKtL+hwTSf7EH7wQE8WyJiYaDBTQ
	3mAuTmPQktoftre/1A52BOQOLdOEFeycsYvemibxbGo5b1iMQWa7WP6QDoKjatSLIE1MkxhQbx0
	9k8xy4NBK7gyoAK2F3ToVuZyoq/UDW63uYY2AcXitfwnHSrOYwktJJyC9bviJpvdrWKO9qW5XMI
	hat76fi0oQqq9MCtmoTM6WaUImLZVeq1S81D4SBYI1kCc+zQqooEGPN1+Osx+gSa+ZRhmXytoBR
	uuqYjvtFG1g7GDogppLU3EaimbpudU1QWtiO8nrGERENlKEtRVM4jIIAbzppyCZ5uDG0F22hMzs
	gQ4Bm6uy7WZDlhEoB8WrcdTVxGfiQmza66XV5vMa0SOlzCuNEwNtrqP5m0CkwNQ==
X-Received: by 2002:a05:690e:150a:b0:67c:1557:7b48 with SMTP id 956f58d0204a3-680644e955fmr2850307d50.64.1797272545462;
        Mon, 14 Dec 2026 10:22:25 -0800 (PST)
Received: from alsa-dev.int.suenodeluz.com.do ([74.244.193.145])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68069642f5fsm3361725d50.8.2026.12.14.10.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:22:25 -0800 (PST)
From: Frank van de Pol <fvdpol@gmail.com>
To: tiwai@suse.de,
	perex@perex.cz
Cc: corbet@lwn.net,
	khan@linuxfoundation.org,
	rdunlap@infradead.org,
	fvdpol@gmail.com,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 13/13] ALSA: jockey3: Add driver documentation
Date: Mon, 14 Dec 2026 14:20:59 -0400
Message-ID: <20261214182100.412414-14-fvdpol@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261214182100.412414-1-fvdpol@gmail.com>
References: <20261214182100.412414-1-fvdpol@gmail.com>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add Documentation/sound/cards/jockey3.rst and link it from the card
index and from the MAINTAINERS entry.

The document describes the supported devices, the audio channel layout,
the MIDI device, how the driver detects a stalled stream, the module
parameters and Kconfig options, and how the driver is tested.

The channel map comment in jockey3.c now points at it.

Assisted-by: LLM
Signed-off-by: Frank van de Pol <fvdpol@gmail.com>
---
 Documentation/sound/cards/index.rst   |   1 +
 Documentation/sound/cards/jockey3.rst | 211 ++++++++++++++++++++++++++
 MAINTAINERS                           |   1 +
 sound/usb/jockey3/jockey3.c           |   2 +-
 4 files changed, 214 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/sound/cards/jockey3.rst

diff --git a/Documentation/sound/cards/index.rst b/Documentation/sound/cards/index.rst
index e68bbb13c384b..7afea6fa88bff 100644
--- a/Documentation/sound/cards/index.rst
+++ b/Documentation/sound/cards/index.rst
@@ -18,4 +18,5 @@ Card-Specific Information
    hdspm
    serial-u16550
    img-spdif-in
+   jockey3
    pcmtest
diff --git a/Documentation/sound/cards/jockey3.rst b/Documentation/sound/cards/jockey3.rst
new file mode 100644
index 0000000000000..6c04196c5290b
--- /dev/null
+++ b/Documentation/sound/cards/jockey3.rst
@@ -0,0 +1,211 @@
+.. SPDX-License-Identifier: GPL-2.0
+
+=========================================
+Reloop Jockey 3 DJ Controller Driver
+=========================================
+
+The ``snd-reloop-jockey3`` driver supports the Reloop Jockey 3 family of USB DJ
+controllers. These devices do not implement USB Audio Class; they use a
+proprietary protocol from Ploytec GmbH, which this driver implements from
+reverse engineering.
+
+Supported devices
+=================
+
+=================================  ===========  =========
+Device                             VID:PID      Status
+=================================  ===========  =========
+Reloop Jockey 3 Remix              200c:1037    Tested
+Reloop Jockey 3 Master Edition     200c:1019    Tested
+=================================  ===========  =========
+
+The Master Edition is confirmed to be protocol-compatible. The driver author
+does not own one, but user feedback on the Master Edition has been received
+confirming the device is fully functional with this driver.
+
+Audio
+=====
+
+The device provides 4 playback and 6 capture channels, all S24_3LE, at 44.1,
+48, 88.2 or 96 kHz. The sample rate is a device-wide property: if one stream is
+already running, a second stream opening is constrained to the rate in use.
+
+Channel layout
+--------------
+
+Playback:
+
+=======  ==========================
+Channel  Signal
+=======  ==========================
+1-2      Master Out L/R
+3-4      Headphone (cue) L/R
+=======  ==========================
+
+Capture:
+
+=======  ==========================
+Channel  Signal
+=======  ==========================
+1-2      Input 1 L/R
+3-4      Input 2 L/R
+5-6      Microphone
+=======  ==========================
+
+The line inputs are only routed to the ADC when the input selector on the unit
+is in the ``SW`` (software) position.
+
+The microphone is **mono**. Its balanced input stage feeds the same analog
+signal to both converters, so channels 5 and 6 carry identical content -- though
+not bit-identical, since each has its own ADC and picks up independent
+converter noise. Applications may treat the pair as a stereo stream with mono
+content, or simply use one of the two channels.
+
+The channel map advertised to userspace marks only the playback Master pair as
+``FL``/``FR``, so that audio servers can identify the primary output. The
+remaining pairs are reported as ``UNKNOWN``: they are discrete inputs and
+outputs rather than a speaker arrangement, and giving them surround positions
+would invite applications to route, for example, the headphone cue output to
+rear speakers.
+
+Microphone level
+----------------
+
+The microphone level appears to be quieter than when using the vendor
+software. The ADC is a PCM1803A with fixed gain, and the only gain control in
+the signal path is analog, so any additional gain must be applied digitally
+somewhere in the vendor stack; whether that happens in the driver or in the
+application has not been established. This driver applies no digital gain of
+its own, so apply it in userspace if required.
+
+MIDI
+====
+
+The control surface is exposed as a standard ALSA rawmidi device, with input
+and output ports.
+
+MIDI output is multiplexed into the audio playback stream: every outgoing
+packet reserves one byte for MIDI. As a result the playback URBs run
+continuously whether or not any PCM stream is open, and MIDI output throughput
+is bounded by the packet rate. The driver rate-limits MIDI output to roughly
+2500 bytes/sec, as the device otherwise overruns its internal buffers,
+truncates messages, and/or the control surface becomes unresponsive.
+
+The device does not accept MIDI Running Status, so the driver expands the
+outgoing stream to give every message an explicit status byte.
+
+Sample rate
+===========
+
+Changing the sample rate requires stopping the URBs, reprogramming the device
+over the control endpoint, and restarting them. The device has one rate for
+both directions: while one direction has a rate set, the other can only be
+opened at that rate.
+
+Stall detection
+===============
+
+The URBs run for as long as the device is bound, not only while a PCM stream
+is open, because MIDI output is carried in every playback packet. There is
+therefore no state in which a direction legitimately completes no URBs.
+
+Every other error path in the driver hangs off a URB completion, so a device
+that simply stops completing them would go unnoticed. A playback stream in
+that state does not even report an underrun, since the hardware pointer stops
+advancing. During testing and validation such stalls have been observed,
+rarely: the control transfers reported success, but an endpoint delivered no
+data.
+
+A periodic work item checks once a second that each direction has completed
+at least one URB with data. When one has not:
+
+* a single ``dev_err()`` reports the stalled direction;
+* a running stream on it gets an xrun;
+* preparing a stream on it fails with ``EIO`` for as long as the stall lasts.
+
+The driver reports the stall and does not try to recover from it. Changing the
+sample rate, a suspend and resume cycle, or replugging the device restarts the
+streams; a device that stays stalled after that needs a power cycle. A
+``dev_info()`` line is logged if the direction starts completing URBs again.
+
+Module parameters
+=================
+
+The driver takes the standard ALSA ``index``, ``id`` and ``enable`` parameters.
+
+Kconfig
+=======
+
+``CONFIG_SND_USB_JOCKEY3``
+    Build the driver.
+
+``CONFIG_SND_USB_JOCKEY3_REFERENCE_CODEC``
+    Use the portable reference implementation of the sample codec instead of
+    the architecture-optimized one. The optimized codec is the default and is
+    what should normally be used; the reference implementation is much slower,
+    and exists as a readable definition of the wire format and as a fallback.
+    This option depends on ``CONFIG_EXPERT``.
+
+``CONFIG_SND_USB_JOCKEY3_CODEC_KUNIT_TEST``
+    Build the KUnit tests for the sample codec. Because the codec functions
+    are internal to the driver, the tests are linked into the driver module
+    rather than built as a separate one. See `Testing`_ below.
+
+Testing
+=======
+
+The sample codec has KUnit coverage. It is worth running after any change to
+``ploytec_codec.c``, and on any architecture the optimized codec has not been
+exercised on before::
+
+    tools/testing/kunit/kunit.py run --kunitconfig=sound/usb/jockey3 \
+        --arch=x86_64
+
+Running under UML needs three extra options::
+
+    tools/testing/kunit/kunit.py run --kunitconfig=sound/usb/jockey3 \
+        --kconfig_add CONFIG_VIRTIO=y \
+        --kconfig_add CONFIG_VIRTIO_UML=y \
+        --kconfig_add CONFIG_UML_PCI_OVER_VIRTIO=y
+
+UML disables IOMEM by default, which puts ``CONFIG_USB`` - and with it the
+whole of ``sound/usb`` - out of reach. ``UML_PCI_OVER_VIRTIO`` selects
+``UML_PCI``, which brings in the IOMEM emulation that makes it selectable
+again. These are passed on the command line rather than placed in
+``.kunitconfig`` because they only exist under ``arch/um``, and kunit.py
+treats a requested option it cannot satisfy as an error - so putting them in
+the shared fragment would break configuration on every other architecture.
+
+Other architectures run under QEMU, which is the point of the exercise: the
+codec assumes a little-endian sample format and reaches for 32- and 64-bit
+words through the unaligned accessors, so word size, alignment strictness and
+byte order all matter::
+
+    tools/testing/kunit/kunit.py run --kunitconfig=sound/usb/jockey3 \
+        --arch=arm --cross_compile=arm-linux-gnueabihf-
+
+s390 is worth a run as the only readily available big-endian target, and needs
+``--kconfig_add CONFIG_PCI=y``: on s390 ``HAS_IOMEM`` is ``def_bool PCI``, so
+without it there is no sound subsystem to build against.
+
+The suite has been run on um, i386, arm, arm64, riscv and s390.
+
+Only one of the three codec variants is compiled into any given build, so the
+portable reference deserves a run of its own::
+
+    tools/testing/kunit/kunit.py run --kunitconfig=sound/usb/jockey3 \
+        --kconfig_add CONFIG_EXPERT=y \
+        --kconfig_add CONFIG_SND_USB_JOCKEY3_REFERENCE_CODEC=y
+
+The tests check the compiled-in variant against a declarative description of
+the wire format rather than against a second copy of the same loops. They also
+exploit the fact that the codec is a bit permutation, and therefore linear over
+GF(2): one case enumerates the mapping's action on every input bit, another
+establishes linearity, and a linear map is fully determined by its action on
+the basis vectors.
+
+Further information
+===================
+
+Protocol notes, USB captures and ongoing reverse-engineering work are kept at
+https://github.com/fvdpol/alsa-jockey3.
diff --git a/MAINTAINERS b/MAINTAINERS
index 7e746de948e27..3df3bdcc29c56 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -23703,6 +23703,7 @@ M:	Frank van de Pol <fvdpol@gmail.com>
 L:	linux-sound@vger.kernel.org
 S:	Maintained
 W:	https://github.com/fvdpol/alsa-jockey3
+F:	Documentation/sound/cards/jockey3.rst
 F:	sound/usb/jockey3/
 
 REGISTER MAP ABSTRACTION
diff --git a/sound/usb/jockey3/jockey3.c b/sound/usb/jockey3/jockey3.c
index 6fa7e73a0c9ac..b74b2bc1706ac 100644
--- a/sound/usb/jockey3/jockey3.c
+++ b/sound/usb/jockey3/jockey3.c
@@ -2354,7 +2354,7 @@ static int jockey3_validate_endpoints(struct usb_interface *intf0, struct usb_in
  * There is no equivalent notion for the inputs, so capture is left entirely
  * unpositioned.
  *
- * Physical layout:
+ * Physical layout (see Documentation/sound/cards/jockey3.rst):
  *   Playback: 1-2 Master Out L/R, 3-4 Headphone L/R
  *   Capture:  1-2 Input 1 L/R, 3-4 Input 2 L/R, 5-6 Microphone
  *
-- 
2.47.3

