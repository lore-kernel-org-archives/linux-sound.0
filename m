Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.86.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796569031;
	b=PWBLQBxh5NagbuoEQcK4WJdzFKK8yaDxjy26lO/1C/KLOkPBoiACcDZopOUXRDH7GYTv
	 /GDNsBd2ncTKqCIRk+7B0VxN4bUPNoh3Edu+tTRJXymkgsL1lU7i/D+VsXHdJaixkwBEn
	 Wk7DAkLmRonkC8VtM5INoL+hHKS8EUXbE/ehW/yh0adGCmreBHemGEBepaQ8M8lNOngpO
	 aOMQJGYsSldZpk65BydZmYaXwMyTNhrvGQI6k03rihXKGluDVZ36ErN4Xny377bxb2xXu
	 t2aMlJc/gzue3aRGXzr2Bo08oYHWQhv8zamZvr8GBp4oV41zmI5JdHDAQk2ZR88YsGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796569031;
	h=DMARC-Filter:DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Mailer:X-Last-TLS-Session-Version:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=nSq5+MUTYs6cBSuUEXOzOTUfUXRX7crroDxdMP9B6P4=;
	b=ZcWAY1qUzubLLUNAw796y1PWHuOI8u6tpWyVLBGj8XVtt2AGmsi4b+st3GgeC8HTtO2P
	 aSIxjoO1yqThsLidCuZMZ509EkrJrV3fMKTowKPeoX8iFydY2cPsCuw8e/ddULRI7U/tl
	 GUsDMS09l67i56Y9QW8Oqxl+Iimpv5v3M1EhU03KH/cnAX6knNQ7UxxxsWOA21rxFl+OG
	 sA5/gy0maU2iOR0Gs+L8kAqAbTkwwGF5xeDPvrcX8Q2PKrAAxl59X4bSwxienmwsh9ATW
	 YKKa0qUC7h6Jk1BBvIHbpCiyCzFL6fLKNi65koYl5CZ8UlcSr7zvSO9eGrpKiJpMHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salihefee.com.tr;
	spf=pass smtp.mailfrom=em1089209.salihefee.com.tr;
	dkim=pass header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=s1089209 header.b=MsFUUG9R;
	dkim=pass header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=dkim header.b=VPOBbCH2;
	arc=none smtp.remote-ip=158.120.86.15
Received: from e3i527.smtp2go.com (e3i527.smtp2go.com [158.120.86.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D256606A321
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 14:57:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D256606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salihefee.com.tr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1089209.salihefee.com.tr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=s1089209 header.b=MsFUUG9R;
	dkim=pass (2048-bit key, unprotected) header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=dkim header.b=VPOBbCH2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salihefee.com.tr;
 i=@salihefee.com.tr; q=dns/txt; s=s1089209; t=1796569027; h=from :
 subject : to : message-id : date : list-unsubscribe :
 list-unsubscribe-post;
 bh=nSq5+MUTYs6cBSuUEXOzOTUfUXRX7crroDxdMP9B6P4=;
 b=MsFUUG9RHTj13tdQqGiA3I4oPsiESxwHZPFah1gLt5GTSIRbFaHE4P6NgQWqimayiSRCQ
 LeTvfoi7FuKwS5VbeDy+fqcWE1b7YU7KCtXmpUa+epIb21Hu33Oht6c/rGS8SegEe35Np3m
 0DvdfXsrT6GFGpTomIUckdgx0cuV9/7HqM3nHCtoP57IgdgvSmSg3Tg8gJ8IblkpEbM7nuA
 7FJH71q/3yXaN/hn93GdOOgan+fHpCtygX8bhmg0gN4Lv8/0SacfIz3ZFiIXuDuq9NBcBzn
 vx07A1xDAkjAuVLRDJyPRsjg9fdzlRNuAqlbuQh4AqOI7TfeezSWcuIBM0bw==
Received: from [10.4.248.177] (helo=mail.salihefee.com.tr)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <mail@salihefee.com.tr>)
	id 1xaDfl-4o5NDgrfVE8-qk85;
	Sun, 06 Dec 2026 14:57:05 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9CDA511E8E2;
	Sun, 06 Dec 2026 15:57:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salihefee.com.tr;
	s=dkim; t=1796569024;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=nSq5+MUTYs6cBSuUEXOzOTUfUXRX7crroDxdMP9B6P4=;
	b=VPOBbCH2ifNOVgSNZJCKNJMZp8ADunrjFjXDjZPk55qyApMQtWb3a6UtjPkt/QxHuOT15c
	PCWg19Qgmjj5aknp2NK/d8oNjNfx/SbtdOwzMLwckfIiO9O+hNKfq7HLrqLWhHuf6z/tQH
	YQGYRpgPjRlcmiPtro4ZtwpiMMfeLV2YrnFpqVMOjysbymXSQVEkHx8wt0PhhwmpTqrB47
	m0dIBlV8tDpT9Xa0+3nsd/qB2t8D/n9eRhm1ZD+Nn2oVMNBBdRoHKHvtRgYuOVYo7Pz0s3
	FFBxZ14Ceh8lb8kRUCfU+39LJyPg8nnLGQOz7dOwCXoOTc9Nmq4PxWwPYmlB5g==
X-Mailer: git-send-email 2.56.1
X-Last-TLS-Session-Version: TLSv1.3
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1089209m:1089209aGlEsXh:1089209sXwS77O0k3
X-smtpcorp-track: tUyqjQuTsXkS.V6us9X3-3kma.BvQfLQDDzZF
From: =?UTF-8?q?Salih=20Efe=20Erg=C3=BCr?= <mail@salihefee.com.tr>
To: tiwai@suse.com
Cc: =?UTF-8?q?Salih=20Efe=20Erg=C3=BCr?= <mail@salihefee.com.tr>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Limit microphone gain on ASUS UM5606WA
Date: Sun,  6 Dec 2026 17:56:51 +0300
Message-ID: <20261206145651.21005-1-mail@salihefee.com.tr>
X-Mailing-List: linux-sound@vger.kernel.org
List-Id: <linux-sound.vger.kernel.org>
List-Post: <mailto:linux-sound@vger.kernel.org>
List-Help: <mailto:linux-sound+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sound+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sound+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sound+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ASUS Zenbook S 16 UM5606WA (1043:1df3) exposes internal microphone
boost settings up to +30 dB alongside ADC Capture gain up to +30 dB.
Using both at their maximum produces excessive gain and distorted speech.

Limit the internal microphone boost to 0/+10 dB, preserving the native
10 dB step size, and cap ADC Capture gain at +24 dB. Apply the same
Capture limit to all three ADCs to keep the shared capture control
consistent. Preserve the remaining amplifier capabilities and the
existing headset and speaker fixups.

Multiple combinations of Capture volume and microphone boost were tested
on the target laptop. Capture +24 dB with internal microphone boost
+10 dB provided the best compromise between speech audibility and
clipping in those tests. Higher settings caused more clipping, while
lower settings made normal speech too quiet.

Capture gain is shared with the headset input. Headset recording remains
clear and sufficiently loud with Capture +24 dB and Headset Mic Boost
+30 dB. Automatic switching between the internal and headset microphones
was also tested and works correctly.

Signed-off-by: Salih Efe Ergür <mail@salihefee.com.tr>
---
This is a separate gain-limit change on top of the UM5606WA headset fix
accepted into for-next:
https://lore.kernel.org/linux-sound/20261205184201.7530-1-mail@salihefee.com.tr/

Built and boot-tested on an ASUS UM5606WA with the combined gain limits
on Linux 7.4-rc5. The kernel reports a Capture maximum of +24 dB and
internal-microphone boost settings of 0/+10 dB. Internal-mic recording
was tested with the local ALSA profile override temporarily removed,
confirming that the limits are supplied by the kernel.

The submitter compared multiple Capture/Boost combinations, including
Capture +30, +24, +22.5 and +21 dB, and selected +24 dB Capture with
+10 dB internal boost as the best compromise between normal-speech
audibility and clipping. This does not eliminate clipping for every
speaking level: the final 20-second internal-mic take still reached full
scale, with approximately 0.0092% of samples meeting the analyzer's
near-full-scale threshold (absolute normalized value >= 0.999).

Two ten-second headset recordings compared Capture +30 and +24 dB,
keeping Headset Mic Boost at +30 dB. The +24 dB recording had no clipped
samples and a peak of -1.41 dBFS; the submitter confirmed it was clear
and loud enough. Automatic internal/headset microphone switching was
also tested on the combined kernel and works correctly.

These are recordings from separate spoken takes, not calibrated acoustic
tests. The selected gain limits reflect testing on this laptop.

One point I would appreciate guidance on is the shared Capture cap. I am
not an audio engineer, and these limits are based on testing my laptop
and headset rather than calibrated measurements or multiple units.
Although +24 dB Capture worked well with my headset, reducing the shared
maximum by 6 dB could leave less gain available for quieter microphones
or less sensitive headsets. Would you consider this Capture cap
appropriate as a model-specific kernel quirk, or would you prefer only
the internal-mic Boost limit, leaving Capture adjustment to userspace?

AI assistance: OpenAI Codex assisted with source review, implementation,
build/test tooling, recording analysis and preparation of this message.
Hardware tests and listening assessments were performed by the submitter.

 sound/hda/codecs/realtek/alc269.c | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 1efc67e09a2c..ed6c8fa92b29 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -4001,6 +4001,28 @@ static void alc294_fixup_um5606wa_headset_mode(struct hda_codec *codec,
 		snd_hda_apply_pincfgs(codec, pincfgs);
 
 	alc_fixup_headset_mode_no_hp_mic(codec, fix, action);
+
+	if (action == HDA_FIXUP_ACT_PROBE) {
+		hda_nid_t nid;
+
+		/* Keep the native 10 dB step, but exclude the noisy higher boosts. */
+		for (nid = 0x12; nid <= 0x13; nid++) {
+			unsigned int caps = query_amp_caps(codec, nid, HDA_INPUT);
+
+			caps &= ~AC_AMPCAP_NUM_STEPS;
+			caps |= 1 << AC_AMPCAP_NUM_STEPS_SHIFT;
+			snd_hda_override_amp_caps(codec, nid, HDA_INPUT, caps);
+		}
+
+		/* ADCs have 0.75 dB steps and 0 dB at step 23: step 55 is +24 dB. */
+		for (nid = 0x07; nid <= 0x09; nid++) {
+			unsigned int caps = query_amp_caps(codec, nid, HDA_INPUT);
+
+			caps &= ~AC_AMPCAP_NUM_STEPS;
+			caps |= 55 << AC_AMPCAP_NUM_STEPS_SHIFT;
+			snd_hda_override_amp_caps(codec, nid, HDA_INPUT, caps);
+		}
+	}
 }
 
 static void alc245_fixup_hp_spectre_x360_eu0xxx(struct hda_codec *codec,
-- 
2.56.1

