Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797281490;
	b=jjgcmB1XHBtP0FCZ0/E1T3C6GOEeLUeeKxrtrOJRFddlrp+d/X+2Vuu0Er6F+j62ejF4
	 QrookQxycJ4v1Yj9mUGFzT4PKniIz8SEPD+0kfPmfWZkbCuaaHgtnus6dTIbhu0FbmO6e
	 AUhibdFgvC+gTfqkGv4UWRejXjjAXX2luJDA0lQz+v/L7i6P0HPg1/uBCT30DEK63ByCL
	 E7Q9Qavgyw5tolERmpV3FJ7qPgFlUOKmUWwCErnphdjOJsV7oYQ95EF9fmrR1ewy0MSJ9
	 wKQQAw/CPAFd1Pdh+Yb4guxB0zlMe1BEndg4kueAtzyTIVeeRwcIJsHrBHCs6UR3Vtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797281490;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:
	 X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SYuZREPQrUuhUOmV/N6gmuOzkswaY7F8D+sQsTIBHn8=;
	b=iQObTzroVrugHU5DBGBgJd+n6zbhrBJk+3ZJj4jjhV+2upqCsa4j+4WUplRxRSlhQzRH
	 YPK+VCVRgNWgvDZt3xB5h+9h3Pc3Yby9aP+M54tNT1kk9bLFl998I45KcPKXYpcGtqzpV
	 nKBVoRNYt2sc3dZv0rBQJdf/Gc4G+K5ge7G2/LZZGYN84wzxVARZKWuv4ADn5S1+F8ykB
	 6nppEA/IkrnE2Q9F4xNRpG6PYKII3S6v+cNG7pAPwOawY+xOnWNT6XN0TFdgxvlcpiQ6k
	 +Yqskhtl6DldjoOm4gHZ6xfjTipp4si/3pyvYoIvLQKoW7FVsl5GCqcqws0Vu7uRGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=Golonka.fr;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sB9MZiFY;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59C4D606A31D
	for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 20:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59C4D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=Golonka.fr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sB9MZiFY
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso23787f8f.0
        for <linux-sound@vger.kernel.org>; Mon, 14 Dec 2026 12:51:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797281489; x=1797886289; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SYuZREPQrUuhUOmV/N6gmuOzkswaY7F8D+sQsTIBHn8=;
        b=sB9MZiFYdVgP/0Y6Z/SngbjhcuPevKRZ6NXlpcZvJPG92HXuWfKkMCvveqFptkNOra
         j5O47DqiDi3QdnAiyAGByfLBpKHxcr+A571lT/XE0Mur1r5nyXWeSk0c+cBnpN64Aont
         zeQa34qPpzGuWKt1zgA8mhfk+ZDdMCRtFQgZAPFOg7Js5aq5mJ7Z2JefU5QnpB8AdREH
         rUZfQ2UZjxiKHYhfhuusG1PkBD8HFf7QyI59qZRLcLw/PyGdLgEyzi6mSYzkoHYhCauy
         3ZOFPO067yUnYEUbfv8Xc1Glxi24epatUZ+z+3Es7rppOFuL/U0pOdBwB0HADWoJdEiL
         qFEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797281489; x=1797886289;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:sender:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SYuZREPQrUuhUOmV/N6gmuOzkswaY7F8D+sQsTIBHn8=;
        b=Swf7Tw2T/7SNFD8Z2eh5xQlCUIGvUOpAvHG0hD3J9wIE/Ua4Ur4OyrRjP9hmAZbKX8
         GMK2Y5/6+UYsz61SVB5K+ZNtHGk3FxC/yuvJLIkt7Z2apdf63IG6jaNOV2rKeFlOs62F
         txu26S6hTlqMtRGHYXdEvyL9SFvYSv4D8dXPyf5zWB8ZRZHqlNDd6UjYOhm9rMupzkMQ
         avmRjKc2YpJ+vcfElQII+6QspnLlaQa3Zy5m3QPVb1kMWVY/8XTUj7HM7A9xK/r0dg6h
         x2ZgOirSTNE9CzJr+ge97SNweT9D9aBPzY7pRtZFjNlepa4Zlga2nQzCgiGeONJWzCAB
         pTqA==
X-Gm-Message-State: AB4q+uHUvoPy47fp6sQ6QZUmTBXDIuUfy2XhOkqe5CKY7V+bT+YADf8S
	owpQohgU8N9XvPO22UraBsUYJpIZSnJ2B6m7XN3qT41Kxc1YImcRx4QU
X-Gm-Gg: AZFdTZeTVeQhB3P3mRJkK5Ov57uBwXjFI3+If28tvEOmGGEKbgRX2WwetgKy4xS9eEF
	y20LXIugCtOkmx9Asn/ACT5cSVQy26fHUF61r5K3ihXkZpf+iiwjXFuSx9Tm+SvTK3N/kUQArEx
	I5zr7PTirwacwREtI/WoSYytdd6IhTxw1deLNkwXdPrPwJriaHVKbn95wCLS5M/6+jtVEwVkcmV
	hZtsgmf9MLcatq1aHBqoUeCW70tUSi1s3vmt8MZpzO7Q8P4kIoQn/ZzdT6hbbCOA0MEtIRG/1U8
	bdfe1E6x4i43x3BA53GVPOz/twccnGMWbFoLnzMJBSvovuma29Dt0NVw+IP4GMAhJ5mQvuS7F78
	INg9isoy7flp/vUOEZcCoeoIdGeFyEgfvyfz24I7FRawK9tPRkbv+t9uUwjH2hrLseVzX3/BnPl
	cNCVvBBtZrxjfqd5aJZXJyWBHKex9+pTXT3J73T384INyDUGQwl94YlTLbWE+SKwFMZ1IZrd/IQ
	3up2naQPpvm83Ja6/YNs1XkN2utuF5qAdvIAiGrtHUX4ov6XPKQ/5ckvsfaP/41v2iLSk/7hlKM
	MxMyY6/EXCxOluTUYN2heyQ5RaCjmTvm+AomcW6Wr9SUeZw8IeobSdh/1B/zTwOiP5TrCGmfpVv
	W9zzWR/NvgTEq0wHxDZpd4Mc7ty9EuixhK9Gc30tOfidr8hsO+xAhn50zYQBrw51ZiBxAgf/I85
	eKwB0aMeLKIrAUqnWN9/tXCT68FLPS2Qh+pXDFVTr4FlDcdnqIXAFh1pLAdxt8eWlladR2L21xN
	5ucuC56OBHavuLKc/8QYVzgVNMWQ6+D4pEEMA==
X-Received: by 2002:a05:6000:22c6:b0:4aa:842f:5f78 with SMTP id ffacd0b85a97d-4e55b91c56amr12534962f8f.46.1797281488607;
        Mon, 14 Dec 2026 12:51:28 -0800 (PST)
Received: from everest.golonka (lfbn-ann-1-236-149.w86-200.abo.wanadoo.fr. [86.200.195.149])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e90487e2b8sm351944f8f.54.2026.12.14.12.51.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 12:51:28 -0800 (PST)
Sender: Piotr Golonka <golonka.piotr@gmail.com>
From: Piotr Golonka <Piotr@Golonka.fr>
X-Google-Original-From: Piotr Golonka <piotr@golonka.fr>
To: piotr@golonka.fr,
	Takashi Iwai <tiwai@suse.com>,
	Jaroslav Kysela <perex@perex.cz>
Cc: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: usb-audio: Fix MIDI ports for Roland FANTOM-6/7/8
Date: Mon, 14 Dec 2026 21:51:22 +0100
Message-ID: <20261214205122.17203-1-piotr@golonka.fr>
X-Mailer: git-send-email 2.56.1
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

In VENDOR mode (0582:0220), the Roland FANTOM-6/7/8 advertises only 1 in
and 1 out MIDI cable in its vendor-specific class descriptor
(06 24 F1 02 01 01) on interface 3. Because snd_usbmidi_detect_roland()
trusts those counts literally, only cable 0 is created and traffic on the
remaining cables is silently dropped.

The hardware actually provides 3 input and 4 output USB-MIDI cables on
interface 3:
  - Cable 0 (in/out): Synth (internal tone generator / keyboard)
  - Cable 1 (in/out): DAW CTRL (Logic/MainStage, Ableton, Mackie Control)
  - Cable 2 (in/out): MIDI 1 (5-pin DIN MIDI IN and MIDI OUT 1)
  - Cable 3 (out):    MIDI 2 (5-pin DIN MIDI OUT 2)

Override the cable bitmasks to 0x0007 (in) and 0x000f (out) when this
descriptor is encountered on 0582:0220, and add matching port metadata
entries in snd_usbmidi_port_info[].

Verified on a Roland FANTOM-6/7/8 across all 4 output and 3 input ports
(keyboard synth, DAW CTRL Mackie Control / SysEx, and 5-pin DIN MIDI IN,
MIDI OUT 1, and MIDI OUT 2).

Signed-off-by: Piotr Golonka <piotr@golonka.fr>
---
 sound/usb/midi.c | 24 ++++++++++++++++++++++--
 1 file changed, 22 insertions(+), 2 deletions(-)

diff --git a/sound/usb/midi.c b/sound/usb/midi.c
index 1099e5b..c93cfd2 100644
--- a/sound/usb/midi.c
+++ b/sound/usb/midi.c
@@ -1761,6 +1761,15 @@ static struct port_info {
 	/* Roland INTEGRA-7 */
 	ROLAND_SYNTH_PORT(0x0582, 0x015b, 0, "%s Synth", 128),
 	CONTROL_PORT(0x0582, 0x015b, 1, "%s Control"),
+	/* Roland FANTOM-6/7/8 */
+	PORT_INFO(0x0582, 0x0220, 0, "%s Synth", 0,
+		  SNDRV_SEQ_PORT_TYPE_MIDI_GENERIC |
+		  SNDRV_SEQ_PORT_TYPE_MIDI_GM2 |
+		  SNDRV_SEQ_PORT_TYPE_HARDWARE |
+		  SNDRV_SEQ_PORT_TYPE_SYNTHESIZER),
+	CONTROL_PORT(0x0582, 0x0220, 1, "%s DAW CTRL"),
+	EXTERNAL_PORT(0x0582, 0x0220, 2, "%s MIDI 1"),
+	EXTERNAL_PORT(0x0582, 0x0220, 3, "%s MIDI 2"),
 	/* M-Audio MidiSport 8x8 */
 	CONTROL_PORT(0x0763, 0x1031, 8, "%s Control"),
 	CONTROL_PORT(0x0763, 0x1033, 8, "%s Control"),
@@ -2285,8 +2294,19 @@ static int snd_usbmidi_detect_roland(struct snd_usb_midi *umidi,
 		    cs_desc[3] == 0x02) {
 			if (cs_desc[4] > 0x10 || cs_desc[5] > 0x10)
 				continue;
-			endpoint->in_cables  = (1 << cs_desc[4]) - 1;
-			endpoint->out_cables = (1 << cs_desc[5]) - 1;
+			/*
+			 * Roland FANTOM-6/7/8 reports only 1 in / 1 out in its
+			 * vendor descriptor, while actually providing 3 in and
+			 * 4 out MIDI cables.
+			 */
+			if (umidi->usb_id == USB_ID(0x0582, 0x0220) &&
+			    cs_desc[4] == 1 && cs_desc[5] == 1) {
+				endpoint->in_cables  = 0x0007;
+				endpoint->out_cables = 0x000f;
+			} else {
+				endpoint->in_cables  = (1 << cs_desc[4]) - 1;
+				endpoint->out_cables = (1 << cs_desc[5]) - 1;
+			}
 			return snd_usbmidi_detect_endpoints(umidi, endpoint, 1);
 		} else if (cs_desc[0] >= 7 &&
 			   cs_desc[1] == USB_DT_CS_INTERFACE &&
-- 
2.56.1

