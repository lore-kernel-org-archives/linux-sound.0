Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.90.175.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848431;
	b=kQg2lX2w+54VPoYjOcQUh/ufIAQ2J52ZQdbN4qfaJNnuLa8BJyfWqpxJy3d/jDShheUG
	 +kmkIoWuBG/KHWDc+6TH8c1IIWHbRIn8KMtlxx8CngUFFWaFeNRbpdT3ZR1l+p14bGanI
	 G1j9iVMXZUV4SQcDmMO2G30OucvRfz7mPZY4E55gIj4CocPHln4EL5zbMM0T6qZTvraLC
	 XFwbFQEgOcG2UPEA7qfCLxlmL7X7gLNh1w57p8foJbi9btk3BhAURq3Ev91XLQwRRGpnK
	 yQghM0ehW4D6E8lcBEAblrsjYDA1WrvN+KJs9p1zx712OOg+GUBt6tonEDcGw/9dqxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848431;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EQSTVdw7lw1rlNIKGBmJ6JH0dpqcwvQ03q9kR1AijBs=;
	b=SzBZC8e1Ag7lhI0l0YST56vjsn38+HFeqWVBcZgLS3UQEkUZ2ka2OTiCpJ6TQ6mwxuUe
	 Irb0ZQkog4ieWgzWucnoIql4A14Ak039j/3YzTZKXqUwnH34P/QKU8+L5TxUGIwOpe/Dz
	 LEdjpXznz70+2rmi1q52nzhy+f/ljTUghK54s7H1hw/JAEZNa0ERoveb8vyTBa/7wVF+r
	 lVlqYt2705i4t/zjZgnJcHSWnzozXQP6VGyyAKcNexH21tkSH9n2Hdw+o4nQot95PWj0a
	 hl+ge+wTrTv8NTko+oU3VLfTo88WKRNTzdm3hrwtvgoBYwgTn16nPrnyTy0aIEA/ZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dennis.gg;
	spf=pass smtp.mailfrom=dennis.gg;
	dkim=pass header.d=dennis.gg header.i=@dennis.gg header.a=rsa-sha256 header.s=mail header.b=iZ2GKT52;
	arc=none smtp.remote-ip=157.90.175.63
Received: from mx.dennis.gg (mx.dennis.gg [157.90.175.63])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8296C606A32F
	for <linux-sound@vger.kernel.org>; Wed,  9 Dec 2026 20:33:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8296C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=dennis.gg
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dennis.gg
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dennis.gg header.i=@dennis.gg header.a=rsa-sha256 header.s=mail header.b=iZ2GKT52
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=dennis.gg; s=mail;
	t=1796848423; bh=viSOf5GAUBXK/iwueCCM6y7II7oRARRygV2kA3IwylQ=;
	h=From:To:Cc:Subject;
	b=iZ2GKT52k4wREWEwLvBweJ80jh6u1saSy+GIAtiHMtzYCT8UdC3/Kz8P6iZnA0QRq
	 +EXx+thnYpIvvn+ppTbIHbdSjChK+EyZ6zNNoagytIJhpB3HPi/rXlO37hx8njZMPp
	 62CNxOZkIHzSXkpK1lQmxvDRGKnK8h4TUwK/0Sr2vA8wvjPJMhSE/vfoAFU9xzMUMb
	 ZOEAwA5axFecGghMQhW+IvsCXf/EbDFQb95RJ/uEZoLcrH8wwc+C/5ToJUcV8LXFqY
	 g1lZIKWWqrLVIVAVxdarH1kuqY29EjkqjlvX7uDOlbqdGVGNwi5MTgc8D2z1CMSUZn
	 6XD/kTbgpMDdA==
Date: Wed, 9 Dec 2026 21:33:44 +0100
From: Dennis Rijsdijk <hello@dennis.gg>
To: Takashi Iwai <tiwai@suse.com>, Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Subject: [BUG] snd-usb-audio: Elgato Wave:3 mute/volume changes reported
 only once
Message-ID: <20261209213344.00002c08@dennis.gg>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hello,

On the Elgato Wave:3 USB microphone, changes made with the mute button
or the volume knob reach userspace only once after the device is
plugged in. After that, ALSA keeps showing the old values, although the
device itself mutes and changes volume.

The device waits for the host to acknowledge each UAC1 status interrupt
with a Get Status request before it sends the next one, and
snd-usb-audio never sends that request.

Hardware and software
---------------------
Device: Elgato Wave:3, USB ID 0fd9:0070, bcdDevice 1.24, UAC1, full
  speed. Status interrupt endpoint 0x83 on AudioControl interface 0;
  Feature Unit 5 is the headphone output, Feature Unit 6 the microphone.
Kernel: Arch Linux, v7.4-rc6 without extra patches, stock snd-usb-audio:
  Linux version 7.4.0-rc6-1-mainline (linux-mainline@archlinux) (gcc
  (GCC) 16.2.1 20260810, GNU ld (GNU Binutils) 2.47) #1 SMP
  PREEMPT_DYNAMIC Wed, 09 Dec 2026 17:45:43 +0000
  Same on 7.2.14, v7.4-rc4 and -rc5.

Reproduction
------------
1. Plug in the Wave:3 and run: alsactl monitor hw:Wave3
2. Press the mute button a few times, then turn the volume knob.

Only the first change produces events; nothing after that until the
device is replugged.

USB trace
---------
usbmon right after replugging, while pressing mute about six times and
then turning the knob. Status and control endpoints, two unrelated
SET_INTERFACE requests left out:

  C Ii:1:010:3 0:128 2 = 8006
  S Ii:1:010:3 -115:128 2 <
  S Ci:1:010:0 s a1 81 0200 0600 0002 2 <
  C Ci:1:010:0 0 2 = 0028
  S Ci:1:010:0 s a1 81 0100 0600 0001 1 <
  C Ci:1:010:0 0 1 = 01

Status word 80 06: Interrupt Pending, unit 6. The driver reads volume
and mute with GET_CUR but sends no GET_STAT, and no further status
words arrive.

Acknowledging the interrupt from userspace fixes it
---------------------------------------------------
With a pyusb script that detaches snd-usb-audio from interface 0 and
reads endpoint 0x83 itself (20 s per run, checked with usbmon):

- GET_CUR only, like the driver: 1 status word, then nothing.
- GET_CUR plus a zero-length GET_STAT (bmRequestType 0xa1, bRequest
  0xff, wValue 0, wIndex = unit << 8 | interface 0) to the originating
  unit after each status word: the device kept reporting (15 to 43
  status words per run, from units 5 and 6), every GET_STAT accepted.

Run on v7.4-rc4 through -rc6.

The device keeps the pending state across driver reloads; only a
GET_STAT or a replug brings the interrupts back. The Windows class
driver shows the same symptom, but not with Elgato's Wave Link
installed.

UAC1 1.0 section 3.7.1.2 says the Interrupt Pending bit stays set until
the interrupt is serviced, with a Get Status request as the proper
response; section 5.2.4.2 defines that request with a null data stage
for now, which matches the zero-length GET_STAT above. The spec doesn't
require a device to stop reporting meanwhile; the Wave:3 just does.

Other reports
-------------
I only found reports from Elgato Wave owners, so a per-device quirk
seems the right fit:

- Another Wave:3 owner (kernel 6.17):
  https://bugs.kde.org/show_bug.cgi?id=512963
- A Wave:1 owner (possibly a Wave XLR):
  https://discuss.cachyos.org/t/elgato-wave-1-mic-preserves-settings-from-windows-for-only-one-boot/38664

I found the problem and ran all tests on the device myself. An AI
coding assistant (Claude Code, Claude Opus 5.5) analysed the captures,
the driver and the spec, wrote the test scripts and drafted this
email; I checked the trace and counts against the raw captures.

It also wrote a proof-of-concept quirk flag that sends GET_STAT for
each status interrupt, once per unit when the mixer is created, and,
after a system resume, for any acknowledgment still pending from
before the suspend. It works here on v7.4-rc6 (and before that on
-rc4), also when loaded over a device left waiting by the stock
driver. One suspend/resume cycle on -rc4 went fine, but nothing was
pending at suspend, so that resume path has never run. I can send it
as an RFC, and I'm happy to test fixes or send full captures and
lsusb -v output.

Thanks,
Dennis Rijsdijk
