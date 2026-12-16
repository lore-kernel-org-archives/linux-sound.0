Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421610;
	b=M7oQC3CYBc0q4kqIgHIpw3mUIVpw4RxXekR2aPAAA2g5/snB1DROn6RfiZhrKKhWSnzT
	 PJDUhTSAopahZ30zcDEFgGO/2qMhftqQVt7wV6EgFsWBe4TaAyLKzMZbz3aaC0Q9khowy
	 MSpAuoiE9853xv4MV+1q6PLVkvXf7sFCSM8Q/KBrCS2Qtud45XeD1u097tymXQ4EGRMdq
	 8ZHqonta/LrHk8tn/O4PUOfnceHof58AXbn3R7InQV7Us813aXC8WMWNqJM3zEpow1YDg
	 sAiMRkcqKOV4UBpYvrv2fSlILtbbiysiht5IGYlFj6RTWbpBgFL4NJqNFPAdTL+YpeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421610;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ykc5AtpHD8By9u0BqWFdKlvHEkWJG4BlerY/ANA1Rvk=;
	b=PgbQL32IaF55GXiZlYrbKi6/aaEyQZ+7jy8++KbtaqsaDikJF/Yh7R8H30x+YGen7ef6
	 80YOtDdEd5cEwYzZrjvSS2+IDkb3QMMgWWJnLLLsgeL0f8QdH3KXe5us7cUQ/bzXIcen/
	 KEy35jkk4M+E0To2USWhfJ/sOH7AM7yi0IkeDDtMqsbZXeQeNsPUOLMXJj6NBiRtsCyb+
	 8WWunmIAuf9Z3nic6KTSpLDF2T5oqcvc6QrGeLzXFBQRN8UsTnsgshylGfTZTMBNJ2CKe
	 2taXiQd8rvIMb3hEBBogIiFm4Y5N7PLRelrzpHRQlJZMmlgGOl5faSTNZBP77ia5qMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AwSw2k/g";
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B71606A31D
	for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 11:46:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53B71606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AwSw2k/g
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03b687cbcso17944701fa.2
        for <linux-sound@vger.kernel.org>; Wed, 16 Dec 2026 03:46:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797421608; x=1798026408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ykc5AtpHD8By9u0BqWFdKlvHEkWJG4BlerY/ANA1Rvk=;
        b=AwSw2k/gEh2Beno5G3f2UrPQ2j8uuez3e3Voz3E1pRb3SWY6xJH621dpxMFv2bF+oA
         WM2me0yWSPr80dbYSHXTuIoZeqlZWZwTpSOeRYPytmORlwMlwKBEULyH5vyrLXYtJ/xV
         FW7fHMuikh83DkUjoQdWCkL0xIE1f5u0RbtvTMmRC+RWPzXB4m83T/JLuT6Py1EaHfri
         6qk6TP2Vp6MBw1CGMUQ0BXy0V0BdpdBrjseMAQT4MHxnguHHNFtNS/LsW5rOi4p/Rq1/
         g10MZdWC2t96eq31AaJttfzVgB0ofYqQVMwmN4dA5TEf04QyW27rYxazWApDtwVLcIEB
         ozTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421608; x=1798026408;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ykc5AtpHD8By9u0BqWFdKlvHEkWJG4BlerY/ANA1Rvk=;
        b=EqYHOlMCUL2EdxA0sEpkYRq8+6e5IdimoceW0oTvUnPQEtEzWW9bpXbBir7Pe+uWjF
         zmKbinH6giDPd5v3h/r27MBZFRRV0+kXEsqcsTuMVRwgU50XUsUHOFx7WZaO2Qy3VX9M
         EUqSB9fNZSJlsvMo9jxiyZyrRqzxzlSACQu9g1HA+qOReCDVQYVKF//9D7CIf3nV+d8W
         2aWQE4PyDQC7w2A1hGCrz7v7X6v8DPT2dzX7tPmOjvS2y7s3RvNlVB1Su3ZRq8Vs3GEp
         1nzWZN3pkqgXtghS46B9VbzOjN625wC48jo/Akw01qUfa19L8Nx2wjDEj5hW+dPfzHzT
         9cEA==
X-Gm-Message-State: AB4q+uEswC3ExA0Bdkxw9nWrtSe+p5N9orpoylBXkTWPLv0EpxQAInsD
	rYuJmcODFPtPybk6s/O4h/VG1pXamkYYB5iAzsHD8+Fw2/i76SUx2CXH3WjgGJijdA7PcQ==
X-Gm-Gg: AZFdTZfDwGniHoXBedOiO7ZuOY+8MeRFJmA5eRPM1u+fsYIayYPYK3DULHTc/Mzo5pf
	YJgqyeOU5+hOsle+UCZq0fLOeCLmp7TTL1aPTfKDUXh0VBAIQ6W2w2flz41nNT+UTWUMukrSPSg
	1WFxJ7gFsygQHvxFFRNg1/OkraAd+JPb9S7PEMIMI6S7SJsPEtGk6ytMe6e6Fyf1hEu/hG8Syys
	UvaSbT6f5RKndg4h5e4nBPxPmt0Fgf9Pt/XUgC3JtpGR/RE/tMKvStGAkfhr/TgXdxzUyA/jdVH
	VPBoqwbWl0VeAqL5ikuf9DpNDx4ZO3xsp6xzk5yD+NM8sDJ7AD8gm0/bAj5NbS02iiDCIFLPUlA
	w0CBIOPH0Q2FRGk0z+IJM82zb0lq+mMZodUeTAzxu26Q9hom8XOP3XS2CnT6ANrsFuZqlPQWMTH
	Xg9HA4UB9ET4atvnLGxPxVxDHKkhRh/A7BoIagZXcXUpcQxYS9kYM7s1oP4E+fa9Pq114cGePyJ
	a79gJ+2aUajru3oQciTiiaow6olU3qrFI6stMAMfNlJKjvm0ESqgZeJIz5r8mxEJ5y8gWH3SZfd
	M2/JM8Ikll6EbsHZzWbILu7OGvcZ6tvGcvrg/WiJfwjpZ4E+k6upryG+OpP/rO3eVrlsqTvT11V
	2pb4D4crjqPKKb5h7Lr0+8qoSVwYGCLIfnWsjKliio0hYwMioeQ==
X-Received: by 2002:ac2:4e06:0:b0:5c3:ae86:839d with SMTP id 2adb3069b0e04-5c54dd1f5demr592955e87.30.1797421608173;
        Wed, 16 Dec 2026 03:46:48 -0800 (PST)
Received: from alexey-workstation (95-27-178-99.broadband.corbina.ru. [95.27.178.99])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f262csm1176525e87.19.2026.12.16.03.46.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:46:47 -0800 (PST)
From: Aleksei Arsenev <alesharik4@gmail.com>
To: linux-sound@vger.kernel.org
Cc: tiwai@suse.de,
	neil@androos.io
Subject: [PATCH] ALSA: usb-audio: Skip the broken monitor mix control on Audient iD14 MkII
Date: Wed, 16 Dec 2026 14:46:37 +0300
Message-ID: <20261216114637.1166222-1-alesharik4@gmail.com>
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

On the Audient iD14 MkII (2708:0008), GET_CUR on feature unit 12 does
not report the real gain. The "Monitor Mix Playback Volume" control
reads as 0 (-127 dB) on all four channels, also when the main outputs
play at full level.

alsactl stores this value at shutdown and writes it back when the
device is probed again. SET_CUR on FU 12 is effective, so the restore
mutes the right channel of the main stereo pair. Only the left channel
reaches the outputs and the headphones. The first connection of a new
device works, because no saved state exists yet. All later connections
play only the left channel. Windows is not affected, because the
Audient control software writes its own mixer state.

Reproduce on a device that plays in stereo:

  amixer -c iD14 cset name='Monitor Mix Playback Volume' 0,0,0,0
    -> the right channel goes silent
  amixer -c iD14 cset name='Monitor Mix Playback Volume' 127,127,127,127
    -> stereo comes back

Commit 9c0564fcc21a ("ALSA: usb-audio: Rename the Audient iD14 monitor
mix volume control") renamed this control so that userspace does not use
it as the master volume. The control stays writable with a wrong value,
so a saved state can still mute the right channel.

Give the MkII its own map that skips FU 12. The MkI keeps the current
map, because this was tested only on the MkII.

Tested on kernel 7.3.4 with firmware bcdDevice 1.12.

Closes: https://bugzilla.kernel.org/show_bug.cgi?id=222437
Signed-off-by: Aleksei Arsenev <alesharik4@gmail.com>
---
 sound/usb/mixer_maps.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/sound/usb/mixer_maps.c b/sound/usb/mixer_maps.c
--- a/sound/usb/mixer_maps.c
+++ b/sound/usb/mixer_maps.c
@@ -527,6 +527,18 @@
 };
 
 /*
+ * Audient iD14 MkII: GET_CUR on FU 12 does not report the real gain, so
+ * the control reads as -127 dB while the hardware is at 0 dB.  alsactl
+ * then stores -127 dB and writes it back on the next probe, which mutes
+ * the right channel of the main stereo pair and leaves only the left.
+ * Skip the control so that no saved state can be written to it.
+ */
+static const struct usbmix_name_map audient_id14_mk2_map[] = {
+	{ 12, NULL },	/* FU, broken GET_CUR, mutes R at min */
+	{}
+};
+
+/*
  * Audient iD24: feature unit 12 ("Speaker Playback Volume") sits in the
  * monitor-mixer branch and does not apply volume to all of its channels;
  * when userspace adopts it as the master playback volume, the left main
@@ -648,7 +660,7 @@
 	{
 		/* Audient iD14 MkII */
 		.id = USB_ID(0x2708, 0x0008),
-		.map = audient_id14_map,
+		.map = audient_id14_mk2_map,
 	},
 	{
 		/* Audient iD24 */
-- 
2.x
