Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.86.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796487015;
	b=mj4Qpc+qCu9007AegGojqU4KbONNiaeDaBNp3V6dK7TQiIDvSR1XjXuMHHMelLBtamsa
	 fxz+lLhhFGJbCDXpgaH7BWtYPxJrluf5AvhnxIl7F0+I/IgYd4yFkN82/5WFumkYOGwjS
	 xAcRYTDNKDqpo+cC1AStbVN0RSKFPG55x9nd+CAdJQg7O0gfdFMR+P8iciFTSy/nIvTZL
	 g6wpbWZfpBbvvPZFzsLimsXmF92GW+r219954TXd6yk2/u3W4gy5oywt9/qRokV1xBYvi
	 K626bslsgm7QvwzzkP9O3cHPcFByq3pxZ3FzaIY1hmG0NWqVnSALFPEKdV3cI9iXjEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796487015;
	h=DMARC-Filter:DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Mailer:X-Last-TLS-Session-Version:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track:From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=NXD8Zs40dI4ZS6z9ETtvoZmawYSYrROnAuRgXsnh7ms=;
	b=EIA3FgATgrqBw50D5M4m+CceUtm2DkNvHOH2/7B8FPA6aVkvWpRtS5w5gJTnD6Lklm+b
	 IkF67kni5ZEnk+NKTRIo0Tj5OopDcKnD6DBCFnvjwlxFsvpl3aKBBTXGKLUQjvLaTBirm
	 gdlUm6eAO3W54nmcR4U5PgkGIzSYWvTS330LLumCPEe49eGCg9Xb+VYNN6RUYq014z2Pg
	 Nc3NuowcoZPCNbLiskGzmCmOWf4qNcDX+v6pBvmLAeU9w6cph69R91dgSLMWDQpqmLxsx
	 C/sR2lzdJTXodtbReafi66CrU9dcIU31xJjDEzqD/DzLsi+tTZHU41yCudyoNRMdixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salihefee.com.tr;
	spf=pass smtp.mailfrom=em1089209.salihefee.com.tr;
	dkim=pass header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=s1089209 header.b=K8q2cQuP;
	dkim=pass header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=dkim header.b=PYF2dPhf;
	arc=none smtp.remote-ip=158.120.86.15
Received: from e3i527.smtp2go.com (e3i527.smtp2go.com [158.120.86.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D90CB606A686
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 16:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D90CB606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salihefee.com.tr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1089209.salihefee.com.tr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=s1089209 header.b=K8q2cQuP;
	dkim=pass (2048-bit key, unprotected) header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=dkim header.b=PYF2dPhf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salihefee.com.tr;
 i=@salihefee.com.tr; q=dns/txt; s=s1089209; t=1796487007; h=from :
 subject : to : message-id : date : list-unsubscribe :
 list-unsubscribe-post;
 bh=NXD8Zs40dI4ZS6z9ETtvoZmawYSYrROnAuRgXsnh7ms=;
 b=K8q2cQuPgECUNvHM6QxvPM/RSKQEB5wGEzIPmdg1H9GQj9dQNJt0+yq0+ojPRhHDNMrKW
 pRxFVjN6NTxbLZFNNDe+3X7jPq0RiVwQfEdsaagnlhfN8KBKy4E5+VmXMm0tSCwImXkOaHn
 wpkUFF9hDr3zy1FOh1F5j6DBLokkk9LF9F19ucefH8jfvQj84WY3uOGXq3GPvjynKh0GpCE
 qphA6h3bbQ46GD3vm9EM84nKlkZMxxEAhMwTidVGQwkXL4AzJKVfUEVOdVXCRnqhrQlukb9
 rjaiB67xnjGElw6qt1I5tSydDM8JqLcXqmiVLvX5sK3iinpFlcYd3Ha92v/Q==
Received: from [10.4.248.177] (helo=mail.salihefee.com.tr)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <mail@salihefee.com.tr>)
	id 1xZsKp-AIkwcC8nmcT-bXYe;
	Sat, 05 Dec 2026 16:10:04 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 07D3711E8E2;
	Sat, 05 Dec 2026 17:10:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salihefee.com.tr;
	s=dkim; t=1796487002;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=NXD8Zs40dI4ZS6z9ETtvoZmawYSYrROnAuRgXsnh7ms=;
	b=PYF2dPhfOFPMDdqH6qiLLMNSeeGVGl6FIcfXKhks65IEwQCWZoGftMXFmB+IKcCJ1hZrrq
	5LijuYpcDtzzIBodgX3tjkDntMDpyiTG1SSg1OWnp4Rkt8eHAZVUyYvTe5+fE8jCm+pWIf
	93V+Fw/ywEQegywHrFWISqPBdd2Md7Cf404zhP+A0+zzoQhD54bfbwi3b4mOsg7ZLmoSud
	wAIdc+D5dwh3UAeIGlQkYJbwZhIUIFcMxeTr3ASPrMbeiSr/u8Xp4KaAOU7mWsFhRC//Hp
	mU5Oo2i75y1YueIYOHu9y8Y84LbJXPJeeXAQ4nkhE3Ko45WSZ6gTYOyK3HQVgw==
X-Mailer: git-send-email 2.56.1
X-Last-TLS-Session-Version: TLSv1.3
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1089209m:1089209aGlEsXh:1089209sLIEKLrKAU
X-smtpcorp-track: w-d-b0QAIhs1.LQ5UkOe123KU.Jf1s_gW6F5W
From: =?UTF-8?q?Salih=20Efe=20Erg=C3=BCr?= <mail@salihefee.com.tr>
To: tiwai@suse.com
Cc: =?UTF-8?q?Salih=20Efe=20Erg=C3=BCr?= <mail@salihefee.com.tr>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: hda/realtek: Fix headset microphone on ASUS UM5606WA
Date: Sat,  5 Dec 2026 19:09:34 +0300
Message-ID: <20261205160945.89431-1-mail@salihefee.com.tr>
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

The ASUS Zenbook S 16 UM5606WA (1043:1df3) uses an ALC294 codec, but
its existing fixup only handles speaker routing. The headset microphone
does not work with the default configuration. Retasking the microphone
pin alone exposes an input but produces only static.

Add a board-specific fixup that combines the existing headset microphone
initialization with full headset-mode handling. Chain the existing bass
speaker fixup to preserve speaker routing, and restrict the new fixup to
the UM5606WA subsystem ID.

Tested on an ASUS UM5606WA with Linux 7.4-rc5: headset recording and
automatic switching between headset and internal microphones work.

Fixes: a7df7f909cec ("ALSA: hda: improve bass speaker support for ASUS Zenbook UM5606WA")
Signed-off-by: Salih Efe Ergür <mail@salihefee.com.tr>
---
Built and boot-tested against Takashi Iwai's sound tree at
f5417a46bc07f961e5cf4be6d10c464ef4282b1f (Linux 7.4-rc5).
Headset microphone recording and automatic internal/headset microphone
switching were tested using KDE. All four CS35L56 amplifiers report
successful calibration, with no calibration-write errors found.

Headphone playback was also verified on this upstream build.
Suspend/resume (s2idle) checks passed with the headset left connected,
left disconnected, unplugged during sleep and plugged in during sleep.
Microphone capture, playback and automatic input/output switching worked
after waking without restarting audio services. Kernel logs confirm
three completed suspend/resume cycles, with no matching HDA codec or
CS35L56 amplifier errors found.

AI assistance: OpenAI Codex assisted with source review, the fixup
wrapper, rebasing, build/test tooling and preparation of this message.
The work was guided by the headset failure observed on this UM5606WA
and comparison with existing Realtek fixups. Hardware tests were
performed by the submitter.

 sound/hda/codecs/realtek/alc269.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index f874eb782295..d40578053070 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3987,6 +3987,15 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 	}
 }
 
+/* Enable headset mode while preserving UM5606WA speaker routing. */
+static void alc294_fixup_um5606wa_headset_mode(struct hda_codec *codec,
+					       const struct hda_fixup *fix,
+					       int action)
+{
+	alc2xx_fixup_headset_mic(codec, fix, action);
+	alc_fixup_headset_mode_no_hp_mic(codec, fix, action);
+}
+
 static void alc245_fixup_hp_spectre_x360_eu0xxx(struct hda_codec *codec,
 					  const struct hda_fixup *fix, int action)
 {
@@ -4622,6 +4631,7 @@ enum {
 	ALC233_FIXUP_MEDION_MTL_SPK,
 	ALC233_FIXUP_STARLABS_STARFIGHTER,
 	ALC294_FIXUP_BASS_SPEAKER_15,
+	ALC294_FIXUP_ASUS_UM5606WA_HEADSET_MIC,
 	ALC283_FIXUP_DELL_HP_RESUME,
 	ALC294_FIXUP_ASUS_CS35L41_SPI_2,
 	ALC274_FIXUP_HP_AIO_BIND_DACS,
@@ -7393,6 +7403,12 @@ static const struct hda_fixup alc269_fixups[] = {
 		.chained = true,
 		.chain_id = ALC269_FIXUP_LIMIT_INT_MIC_BOOST,
 	},
+	[ALC294_FIXUP_ASUS_UM5606WA_HEADSET_MIC] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = alc294_fixup_um5606wa_headset_mode,
+		.chained = true,
+		.chain_id = ALC294_FIXUP_BASS_SPEAKER_15,
+	},
 	[ALC294_FIXUP_BASS_SPEAKER_15] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = alc294_fixup_bass_speaker_15,
@@ -8369,7 +8385,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
 	SND_PCI_QUIRK(0x1043, 0x1d42, "ASUS Zephyrus G14 2022", ALC289_FIXUP_ASUS_GA401),
 	SND_PCI_QUIRK(0x1043, 0x1d4e, "ASUS TM420", ALC256_FIXUP_ASUS_HPE),
 	SND_PCI_QUIRK(0x1043, 0x1da2, "ASUS UP6502ZA/ZD", ALC245_FIXUP_CS35L41_SPI_2),
-	SND_PCI_QUIRK(0x1043, 0x1df3, "ASUS UM5606WA", ALC294_FIXUP_BASS_SPEAKER_15),
+	SND_PCI_QUIRK(0x1043, 0x1df3, "ASUS UM5606WA", ALC294_FIXUP_ASUS_UM5606WA_HEADSET_MIC),
 	SND_PCI_QUIRK(0x1043, 0x1264, "ASUS UM5606KA", ALC294_FIXUP_BASS_SPEAKER_15),
 	SND_PCI_QUIRK(0x1043, 0x1e02, "ASUS UX3402ZA", ALC245_FIXUP_CS35L41_SPI_2),
 	SND_PCI_QUIRK(0x1043, 0x1e03, "ASUS ExpertBook B3402FVA", ALC256_FIXUP_ASUS_HPE),

base-commit: f5417a46bc07f961e5cf4be6d10c464ef4282b1f
-- 
2.56.1

