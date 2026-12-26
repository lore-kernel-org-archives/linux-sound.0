Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798322622;
	b=jvGCoVL6KNNdvpkbG9B1Xn+serh9Ruhve1Udy3qArGeTrdT1tU2IDz3iaSogA2xDM8dd
	 ivUkvzz326UM/WanT+Mgp0dQLmTK/Q/DbsKVomwKyHuXtriXyBJPwXR4VMW3rMdOiubkm
	 FXFTlAV5RUi4+q+vhV5rwFVKyo1anHimCV02dE3SEo8fB+lYXdUFU06DAJ1zseVuCgSp2
	 KcP5jZioEUf1G2XfLbnAAl85LI4ZVLpKsP5Uy9CJq+YojVqhEnn17IeCcZXEDZc30Rh6B
	 6qfLuj8fGaKsHBPwgZZCIwv/MdYo72fIFMbsEeDL/pQTaxxgmu+JmwfRwOafz2g60eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322622;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=nsdYL33O7tNTnsFkzbbbfHGZw7wvFAJMXTd/hbR7Awg=;
	b=KUpeDLs8Svfceit6pugyqWUvkVtTnZW5oWgZ7Aohk0KEcSSGMv5+ji9bkSj6JMlN1iVz
	 5IMQuEomSvhV8RFkL3RVswvZHgK59sa7It6GvliF9pYliKcMTzOdjmxho4WVEAk+pPHSN
	 VmKcnbaImIZMyuFFL7jFD0iMF0G/4lcm9cbWO7t2Nfj5VW7sK5nN0ANe5YkuH2+b1/4sI
	 0+PfSHqjEC32/iR/KGrjxmfTvXEDjmsGry8NDfl3x7LOJwkrThQzyMKSUXnOA/l1a4CSm
	 q5ps0L4xsboZErp0N4gl6M+rwtr7dGSTjFDkI5VqggyftfSw7xHQqSSxb2csV2X+n9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b="PEOMv/tj";
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F54606A329
	for <linux-sound@vger.kernel.org>; Sat, 26 Dec 2026 22:03:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3F54606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=PEOMv/tj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798322619; x=1798581819;
	bh=nsdYL33O7tNTnsFkzbbbfHGZw7wvFAJMXTd/hbR7Awg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=PEOMv/tjOmmip5R7SH/mgys0cev9nyvebS9ZWS70DOB5IHMb/r521xZXwd49XgB5T
	 wBQUvQGgYV5S9RTa0SUkg8MVyMpMwCIKbDgd7UBcICBtOqidAWmC9XP2HeoZ8jv8Gl
	 yZhWMZZUikOVyKuMvldgZA0viJPvfKe69Ux74FqKqVOExBnvmoPWNKqjBhX6RlV1H0
	 fsZ4f7+5SNZxD+JyStCTbWa3ukptRJnDKVSjd/IYvHMXM/axkbgO9k6habH/ZKZEwT
	 ZH36Tii96XvsX5VCFyIZnYU/HXbmK3dnnGYZsv4uzXNQTIf00fsfrVsS/V33cA0ZAZ
	 wlUINamMBntZQ==
Date: Sat, 26 Dec 2026 22:03:34 +0000
To: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
From: Harry Austen <hpausten@protonmail.com>
Cc: Mark Brown <broonie@kernel.org>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, Harry Austen <hpausten@protonmail.com>
Subject: [PATCH] ALSA: usb-audio: skip C922 capture mute control
Message-ID: <20261226220309.6858-1-hpausten@protonmail.com>
Feedback-ID: 53116287:user:proton
X-Pm-Message-ID: 791dab3cb33f468dae32d324d477a95643c0c757
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

The Logitech C922 (046d:085c, bcdDevice 0.16) wedges its USB audio
capture stream when the mute control of Feature Unit 5 is toggled while
capture is active: muting before opening the stream and unmuting
mid-stream leaves all captured samples zero until the camera is
physically power-cycled. Desktop audio servers that manage the hardware
capture switch (e.g. WirePlumber without soft-mixer) hit this at boot or
when the microphone is muted during a stream.

Skip creating the mute kcontrol for this device using the existing
usbmix_name_map ignore mechanism, so mute is handled in software while
hardware capture volume remains available and adjustable.

Signed-off-by: Harry Austen <hpausten@protonmail.com>
---
Testing (Logitech C922 046d:085c bcdDevice 0.16, card 4 / hw:4,0,
PipeWire stopped, arecord -D hw:4,0 -f S16_LE -r 16000 -c 2, fresh
physical replug and unmuted 3s baseline before each case):

Case A - amixer set Mic nocap; arecord -d 10 & sleep 3;
         amixer set Mic cap; wait; then arecord -d 3:
  baseline:          peak 2348, rms 180.63, 95015/96000 nonzero
  first 3s (muted):  peak 0,    rms 0.00,  0/96000 nonzero
  last 3s (unmuted): peak 0,    rms 0.00,  0/96000 nonzero
  fresh recording:   peak 0,    rms 0.00,  0/96000 nonzero

Case B - amixer set Mic nocap; sleep 1; amixer set Mic cap;
         then arecord -d 3:
  baseline:          peak 2386, rms 244.98, 95101/96000 nonzero
  fresh recording:   peak 1429, rms 119.80, 94966/96000 nonzero

Without the quirk, muting before opening the capture stream and unmuting
mid-stream wedges the microphone into exact zeros until power-cycled;
toggling mute while idle is harmless. With the quirk applied, capture
mute is software-only and hardware volume (Capture 8 [53%] [36.00dB])
remains adjustable.

 sound/usb/mixer_maps.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
index a34ed97d0f15d..67c3d6af56005 100644
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -573,6 +573,18 @@ static const struct usbmix_name_map sony_ps_eye_map[] =
=3D {
 =09{}
 };
=20
+/*
+ * The C922 returns all-zero samples after the mute control of Feature
+ * Unit 5 is toggled while capture is active (e.g. muted before opening
+ * the stream and unmuted mid-stream), even after unmuting, until the
+ * camera is power-cycled. Skip the mute control so mute is handled in
+ * software; hardware capture volume remains usable.
+ */
+static const struct usbmix_name_map logitech_c922_map[] =3D {
+=09{ 5, NULL, UAC_FU_MUTE },
+=09{}
+};
+
 /*
  * Control map entries
  */
@@ -606,6 +618,10 @@ static const struct usbmix_ctl_map usbmix_ctl_maps[] =
=3D {
 =09=09.map =3D audigy2nx_map,
 =09=09.selector_map =3D audigy2nx_selectors,
 =09},
+=09{
+=09=09.id =3D USB_ID(0x046d, 0x085c),
+=09=09.map =3D logitech_c922_map,
+=09},
 =09{=09/* Plantronics GameCom 780 */
 =09=09.id =3D USB_ID(0x047f, 0xc010),
 =09=09.map =3D gamecom780_map,

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
--=20
2.98.0


