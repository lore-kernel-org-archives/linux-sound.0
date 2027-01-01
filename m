Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.70.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798833515;
	b=lOG6DrbLWTEhxi+RlpuKwO/2xWxpZnKe1f01E5TDlOAC59MzZuCBEbR1FvVt0ts8QzGM
	 dCX0EZpt6uwII09m6/snROW4hgrWU9Bib3KLVvd8K9bDNGPclLihIUIta7trFSLt10YvZ
	 1e8lfO0QQ5+2W5FSGXm/Lj1T+jDJFyUr2/aNhxCnTNyjbAotVL8zuAJeKdtdeX9pYuCWN
	 j7JPwzIBVRMcm79cVB8qDQeuXGKT7X0KG4cFQJBZjT6sPERkKGPSjjdc9wjj2ykLFPhK1
	 2nCcEdTa9JWl1BrAYRUr0cJ+hOViJ6n9JHbiEbilL1mRlfcII1bVjrO7xwV+b5roHNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798833515;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=BYaE4EDZ221l4H6iimPAY198Nu3m84Ccz5v8/g5Wofc=;
	b=JwENknPkqNFIOCTveYMLScQuDQvm6CUnebPiAGXwWBV1dtdiZnxU/Zw8ueUTLKgSZZz0
	 GYilXuARlN/xtAts9XkM8DYe0DbRDrikuInMCZs8SYmFAPd06TIbD4RILTBLyhKEhSRWJ
	 G6GyDae+Q6O7yh2+Zyu2XGdruS2b2zOx/Ey261I1mMK3d7L/smybE2buy02PgaVyJtFru
	 j61kO8BwPB3Ip5R939V4fnrK1dRhH4c31qucO5F3o7cdNzXuNiM6dyAIhefc3BiG48GCt
	 qdH5mOhnIUHCJVvWn0+u775/LTJyQ8c3ggyD1PpmSaW5XjBsQ2lNjcMVK7940XqbTcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=shawnmetheny.ca;
	spf=pass smtp.mailfrom=shawnmetheny.ca;
	dkim=pass header.d=shawnmetheny.ca header.i=@shawnmetheny.ca header.a=rsa-sha256 header.s=default header.b=WdLoJF56;
	arc=none smtp.remote-ip=66.70.160.225
Received: from sohsu2.dns77.com (sohsu2.dns77.com [66.70.160.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0DC9606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 19:58:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0DC9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=shawnmetheny.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shawnmetheny.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=shawnmetheny.ca header.i=@shawnmetheny.ca header.a=rsa-sha256 header.s=default header.b=WdLoJF56
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=shawnmetheny.ca; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=BYaE4EDZ221l4H6iimPAY198Nu3m84Ccz5v8/g5Wofc=; b=WdLoJF56DCa2ohHmriamQPmfQg
	IFSGQCjdj04x6oFgToCMvNlDIZQONGC5LPUkbqJvYl3IqTHZm+iOR8g0qbR91jYkX6O+OWIymKUl1
	JYwg9rwOcJVSLnkpGbwGBH9cjIEuQDYgNT8TpmlwHtBaIAx+/jEyW89KIfYeFdfqxdX3zTQQLmuoF
	wAUyRqiyFZSe/rtsR3CT3tJ+kB4aFk2sLqQmVQg6envfZtUOnHN0EN2TWpS3VT/p58mXM4inZqzwJ
	ceElJqUge1XUfZrt0wQHR9Bf3yhrDbwW427LfwSj1hr/Ev5hugvhoMF5snFb647hJ8O5xeYaUtfI+
	n0BB8JTQ==;
Received: from [172.219.89.177] (port=38657 helo=mike.hideout.internal)
	by su10.dns77.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <shawn@shawnmetheny.ca>)
	id 1xjilm-00000005UVB-3gzQ;
	Fri, 01 Jan 2027 19:58:32 +0000
From: Shawn Metheny <shawn@shawnmetheny.ca>
To: linux-sound@vger.kernel.org
Cc: piotr@golonka.fr, tiwai@suse.de
Subject: Re: [PATCH] ALSA: usb-audio: Fix MIDI ports for Roland FANTOM-6/7/8
Date: Fri, 01 Jan 2027 13:58:30 -0600
Message-ID: <AFfg6UDTTGK_wyV4u7ueQQ@shawnmetheny.ca>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPartqyzSnx-KRKi0II5L4hiiiQ"
Content-Transfer-Encoding: 7Bit
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - su10.dns77.com
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - shawnmetheny.ca
X-Get-Message-Sender-Via: su10.dns77.com: authenticated_id: shawn@shawnmetheny.ca
X-Authenticated-Sender: su10.dns77.com: shawn@shawnmetheny.ca
X-Source: 
X-Source-Args: 
X-Source-Dir: 

This is a multi-part message in MIME format.

--nextPartqyzSnx-KRKi0II5L4hiiiQ
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Piotr, Takashi,

The FANTOM MIDI port fix (168de6151ffa) is gated on 0582:0220, but the
FANTOM-06/07/08 enumerates as 0582:0283 with the identical broken vendor
descriptor (06 24 F1 02 01 01) and the identical 4-out/3-in cable tree,
so it still only gets cable 0 and DAW CTRL (cable 1) is dropped.

This small follow-up extends both the cable-mask override and the
port_info entries to 0582:0283. Applies cleanly on top of master.

Tested-by: Shawn Metheny <shawn@shawnmetheny.ca>
Tested on a FANTOM-06 (0582:0283, VENDOR USB Driver mode) with the
patched snd-usb-audio/snd-usbmidi-lib modules loaded: the device now
exposes all 4 USB-MIDI ports (Synth, DAW CTRL, MIDI 1, MIDI 2), clock
sync and controller transmissions verified over the DAW CTRL port.
Per the device's own product string ("FANTOM-06 07 08") this ID covers
the FANTOM-06/07/08 family, but only the 06 has been tested by the
sender.

Full descriptor capture (lsusb -v, VENDOR mode) available on request.

Thanks,
Shawn Metheny

--nextPartqyzSnx-KRKi0II5L4hiiiQ
Content-Disposition: attachment;
 filename="0001-ALSA-usb-audio-Extend-Roland-FANTOM-MIDI-port-fix-to-FANTOM-06-07-08.patch"
Content-Transfer-Encoding: quoted-printable
Content-Type: text/x-patch; charset="UTF-8";
 name="0001-ALSA-usb-audio-Extend-Roland-FANTOM-MIDI-port-fix-to-FANTOM-06-07-08.patch"

=46rom: [YOUR NAME] <[YOUR EMAIL]>
Date: Mon, 28 Dec 2026 00:00:00 +0000
Subject: [PATCH] ALSA: usb-audio: Extend Roland FANTOM MIDI port fix to
 FANTOM-06/07/08
To: alsa-devel@alsa-project.org
Cc: Piotr Golonka <piotr@golonka.fr>, takashi.iwai@suse.de,
 linux-usb@vger.kernel.org

The Roland FANTOM-06/07/08 (USB ID 0582:0283, VENDOR mode) reports the
same broken vendor-specific class descriptor (06 24 F1 02 01 01) as the
=46ANTOM-6/7/8 (0582:0220) fixed by commit 168de6151ffa ("ALSA: usb-audio:
=46ix MIDI ports for Roland FANTOM-6/7/8"), but that fix gates the cable
bitmask override on 0582:0220 only.

On 0582:0283 only cable 0 (Synth) is created; the DAW CTRL cable (cable
1) and the DIN MIDI cables (2, 3) are silently dropped, so DAW-control
traffic never reaches the host. The device tree is identical to the
=46ANTOM-6/7/8: four output / three input MIDI cables over Roland
framing (verified from a full lsusb -v descriptor capture).

Extend the cable-mask override and the snd_usbmidi_port_info[] entries
to 0582:0283.

=2D--
Notes for the sender (delete before sending):
=2D Do NOT send until tested on real hardware (see README.md =C2=A73).
  Upstream expects "Tested-by" evidence for quirks.
=2D Set your real name/email in the From: line.
=2D--

 sound/usb/midi.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/usb/midi.c b/sound/usb/midi.c
=2D-- a/sound/usb/midi.c
+++ b/sound/usb/midi.c
@@ -1768,6 +1768,15 @@ static struct port_info {
 	CONTROL_PORT(0x0582, 0x0220, 1, "%s DAW CTRL"),
 	EXTERNAL_PORT(0x0582, 0x0220, 2, "%s MIDI 1"),
 	EXTERNAL_PORT(0x0582, 0x0220, 3, "%s MIDI 2"),
+	/* Roland FANTOM-06/07/08 */
+	PORT_INFO(0x0582, 0x0283, 0, "%s Synth", 0,
+		  SNDRV_SEQ_PORT_TYPE_MIDI_GENERIC |
+		  SNDRV_SEQ_PORT_TYPE_MIDI_GM2 |
+		  SNDRV_SEQ_PORT_TYPE_HARDWARE |
+		  SNDRV_SEQ_PORT_TYPE_SYNTHESIZER),
+	CONTROL_PORT(0x0582, 0x0283, 1, "%s DAW CTRL"),
+	EXTERNAL_PORT(0x0582, 0x0283, 2, "%s MIDI 1"),
+	EXTERNAL_PORT(0x0582, 0x0283, 3, "%s MIDI 2"),
 	/* M-Audio MidiSport 8x8 */
 	CONTROL_PORT(0x0763, 0x1031, 8, "%s Control"),
 	CONTROL_PORT(0x0763, 0x1033, 8, "%s Control"),
@@ -2293,11 +2302,12 @@ static int snd_usbmidi_detect_roland(struct snd_usb=
_midi *umidi,
 			if (cs_desc[4] > 0x10 || cs_desc[5] > 0x10)
 				continue;
 			/*
=2D			 * Roland FANTOM-6/7/8 reports only 1 in / 1 out in its
=2D			 * vendor descriptor, while actually providing 3 in and
=2D			 * 4 out MIDI cables.
+			 * Roland FANTOM-6/7/8 and FANTOM-06/07/08 report only
+			 * 1 in / 1 out in their vendor descriptors, while
+			 * actually providing 3 in and 4 out MIDI cables.
 			 */
=2D			if (umidi->usb_id =3D=3D USB_ID(0x0582, 0x0220) &&
+			if ((umidi->usb_id =3D=3D USB_ID(0x0582, 0x0220) ||
+			     umidi->usb_id =3D=3D USB_ID(0x0582, 0x0283)) &&
 			    cs_desc[4] =3D=3D 1 && cs_desc[5] =3D=3D 1) {
 				endpoint->in_cables  =3D 0x0007;
 				endpoint->out_cables =3D 0x000f;

--nextPartqyzSnx-KRKi0II5L4hiiiQ--



