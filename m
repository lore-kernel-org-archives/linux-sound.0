Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=66.70.160.225
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836720;
	b=IPYg5podNQCBzGCLz2PvSz4iCdNfS3fiMolD65qKwW1F4vbyuTleYg88eQLXHd0ORGb2
	 rtx5Bp3VjMRlK4P3nCF/TS98C3Vsh4fgPDtEyyuzlFaY1ryl1LClDEJLs38KJKmzEv7WH
	 Yu1/jdYUU2wNzoYtEq4cN7q4PpkQt5KoHAdnQO5DaabB05mUtxnDYevRhBjMoyIuaUgDX
	 s3HDDw4oo9nYoWlDICjFdf999w85AptP/8Rb12/MbgPAp2L8U4PysEX1thbaUWX8pH17a
	 mFVGrl9Pt4ulC0cv0Y6KNeXqH0ysCMYVSdxNePAWyTnBSXq//mckNvlMS1htyIRb7Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836720;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:
	 X-Get-Message-Sender-Via:X-Authenticated-Sender:X-Source:
	 X-Source-Args:X-Source-Dir;
	bh=njZ6PvZoMZ0M1dD0oPsItwFDf4qE8RLCS6oGUjVbBDo=;
	b=fS9Krw6FCSGppH3QFtTujpYtR85ujLjaM/0B1MpTzsb4+rAGnS8fFt8IXPDDeaBwCRWe
	 FXl44b1+/hDD9XNajzm96QkM/Ld2STLUfUGRbDFxyzlUzGPziZdlmQtwEwe1j0hr0x09L
	 AOEGPCn1+81BgN5xoScP81SaTn/ILw3OmRoboY1OV/tFcUog9XnhOAX4VqVvnkVW8Mn3e
	 VzhjOg0G4zdtcdp3XOfvR1XfXnZiLJbS4McpRUYy0fnRzMsp1A8attFrb9W5gDfyrriiL
	 CrTmhnvjGZYpXKDfpEV0jiloEiNcFcJ8qt8VeWAZa6P4KOKkD6hPNzRY/0uhBKlmGIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=shawnmetheny.ca;
	spf=pass smtp.mailfrom=shawnmetheny.ca;
	dkim=pass header.d=shawnmetheny.ca header.i=@shawnmetheny.ca header.a=rsa-sha256 header.s=default header.b=XoM3vOwe;
	arc=none smtp.remote-ip=66.70.160.225
Received: from sohsu2.dns77.com (sohsu2.dns77.com [66.70.160.225])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C6A606A31F
	for <linux-sound@vger.kernel.org>; Fri,  1 Jan 2027 20:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64C6A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=shawnmetheny.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=shawnmetheny.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=shawnmetheny.ca header.i=@shawnmetheny.ca header.a=rsa-sha256 header.s=default header.b=XoM3vOwe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=shawnmetheny.ca; s=default; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=njZ6PvZoMZ0M1dD0oPsItwFDf4qE8RLCS6oGUjVbBDo=; b=XoM3vOwe1rESUGSFoCJMnN8ln/
	GdgwSjpmJW8bSlIZ/JHOQac7Qr0+9joV8JSVk1iGgUJMDo7GnQA2t1+YbZMsAghioeUQdLK+7p7Sk
	jfnhR0TipzNtERDhy2mVYM1RJllVHDrJkn3vbr6aU9WXwTLWxJVoWM+KFX65TTltVm6CmqK2kLefM
	ePTH403nufgYcGKPQIC/C7vsnCXswEgV7/QsXQNq6ssF+2TKTk41azOG+VVYxRqyRJSmJ+aepnWZa
	MO7uXVyuqqaMHiksvgyDnvOvvSIw2hDqEEs9f8mZvf0POW5sk4ZwccSOjyj+mBFQqdbJIO3E3SnM8
	LQjsQgiQ==;
Received: from [172.219.89.177] (port=36298 helo=mike.hideout.internal)
	by su10.dns77.com with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <shawn@shawnmetheny.ca>)
	id 1xjjbT-00000006Hi0-2PIq;
	Fri, 01 Jan 2027 20:51:57 +0000
From: Shawn Metheny <shawn@shawnmetheny.ca>
To: linux-sound@vger.kernel.org
Cc: piotr@golonka.fr, tiwai@suse.de
Subject: Re: [PATCH] ALSA: usb-audio: Fix MIDI ports for Roland FANTOM-6/7/8
Date: Fri, 01 Jan 2027 14:51:55 -0600
Message-ID: <XXzg5iVQRoixsH6cCpdpdA@shawnmetheny.ca>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="nextPartGE9R8Sr3TO-rmYk9V8N55A"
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

--nextPartGE9R8Sr3TO-rmYk9V8N55A
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"

Hi Piotr, Takashi,

Apologies - the patch I just sent had draft metadata left in it
(placeholder From: line, an internal notes block, and a stale
To: list address). The code diff is unchanged.

Attaching v2 with corrected metadata; please use this version.

Thanks,
Shawn

--nextPartGE9R8Sr3TO-rmYk9V8N55A
Content-Disposition: attachment;
 filename="0001-ALSA-usb-audio-Extend-Roland-FANTOM-MIDI-port-fix-to-FANTOM-06-07-08.patch"
Content-Transfer-Encoding: 7Bit
Content-Type: text/x-patch; charset="UTF-8";
 name="0001-ALSA-usb-audio-Extend-Roland-FANTOM-MIDI-port-fix-to-FANTOM-06-07-08.patch"

From: Shawn Metheny <shawn@shawnmetheny.ca>
Date: Fri, 01 Jan 2027 13:58:30 -0600
Subject: [PATCH v2] ALSA: usb-audio: Extend Roland FANTOM MIDI port fix to
 FANTOM-06/07/08
To: linux-sound@vger.kernel.org
Cc: Piotr Golonka <piotr@golonka.fr>, takashi.iwai@suse.de,
 linux-usb@vger.kernel.org

The Roland FANTOM-06/07/08 (USB ID 0582:0283, VENDOR mode) reports the
same broken vendor-specific class descriptor (06 24 F1 02 01 01) as the
FANTOM-6/7/8 (0582:0220) fixed by commit 168de6151ffa ("ALSA: usb-audio:
Fix MIDI ports for Roland FANTOM-6/7/8"), but that fix gates the cable
bitmask override on 0582:0220 only.

On 0582:0283 only cable 0 (Synth) is created; the DAW CTRL cable (cable
1) and the DIN MIDI cables (2, 3) are silently dropped, so DAW-control
traffic never reaches the host. The device tree is identical to the
FANTOM-6/7/8: four output / three input MIDI cables over Roland
framing (verified from a full lsusb -v descriptor capture).

Extend the cable-mask override and the snd_usbmidi_port_info[] entries
to 0582:0283.

v2: fixed patch metadata (From/To lines); code diff unchanged from v1.

Tested-by: Shawn Metheny <shawn@shawnmetheny.ca>
Tested on a FANTOM-06 (0582:0283, VENDOR USB Driver mode) with the
patched snd-usb-audio/snd-usbmidi-lib modules loaded: the device now
exposes all 4 USB-MIDI ports (Synth, DAW CTRL, MIDI 1, MIDI 2), clock
sync and controller transmissions verified over the DAW CTRL port.
Per the device's own product string ("FANTOM-06 07 08") this ID covers
the FANTOM-06/07/08 family, but only the 06 has been tested by the
sender.

---

 sound/usb/midi.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/sound/usb/midi.c b/sound/usb/midi.c
--- a/sound/usb/midi.c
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
@@ -2293,11 +2302,12 @@ static int snd_usbmidi_detect_roland(struct snd_usb_midi *umidi,
 			if (cs_desc[4] > 0x10 || cs_desc[5] > 0x10)
 				continue;
 			/*
-			 * Roland FANTOM-6/7/8 reports only 1 in / 1 out in its
-			 * vendor descriptor, while actually providing 3 in and
-			 * 4 out MIDI cables.
+			 * Roland FANTOM-6/7/8 and FANTOM-06/07/08 report only
+			 * 1 in / 1 out in their vendor descriptors, while
+			 * actually providing 3 in and 4 out MIDI cables.
 			 */
-			if (umidi->usb_id == USB_ID(0x0582, 0x0220) &&
+			if ((umidi->usb_id == USB_ID(0x0582, 0x0220) ||
+			     umidi->usb_id == USB_ID(0x0582, 0x0283)) &&
 			    cs_desc[4] == 1 && cs_desc[5] == 1) {
 				endpoint->in_cables  = 0x0007;
 				endpoint->out_cables = 0x000f;

--nextPartGE9R8Sr3TO-rmYk9V8N55A--



