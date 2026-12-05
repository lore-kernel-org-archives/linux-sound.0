Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=158.120.86.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496151;
	b=TDl8MQc0PejN6zewdqMSHJx4Fc5nj2KExK0U/UL5y6dYhyAd5DOGq8NiiFkCSHyEQqYS
	 z8O/jMugvVEjJZC9DijJxh6JutVCrfQG6OQLubBrVs4DMQMQv9ZGwjnvwZl12gwuXEUUu
	 LOZ0BEnWRDiT+8ZDty12k4T930sgca8if41pSNDAFHxilCpb0dr87NvwUQrE8XcSFouP8
	 +FhPJNfP7oSBEO3ZICDxTL+mN3zZdibE2hYPRlVOdeWNTEcUBVGnoLAyBB7v88qOT9/Wv
	 0Gw0coRklnXmkfG5PMaFFoOAO7j5Wc72gvqMhzHGNwAuZQY2nm0q67uaPGoT7XCeyWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496151;
	h=DMARC-Filter:DKIM-Signature:Received:Received:DKIM-Signature:
	 X-Mailer:X-Last-TLS-Session-Version:X-Report-Abuse:Feedback-ID:
	 X-smtpcorp-track:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Rcq16M/ljHZ56xLk73qpLoWnjNVgYh8Qy247WdCTvxk=;
	b=J12fKv/yfQb6keG05r4o+8yIxbOFCU0k9So3ku80GKywGXvNZZWE2ybmDB1o6HK00s5P
	 CO/sMf36N0UfSYf2cfNMfWyK2cjQAvhR//kHDugIfnguCQNUoDo/d9RrKIfphEq/Vh/QJ
	 4LXu7j6hAutMG8XREb9wm4AZrQKQOxoHop2OJwkKce7wCW/gIYia99ld7zQKmoLA3SmOR
	 RjI3eeYkO95zZW4BgY/fCf+8l6t/oz6Ey5YbsOOWM5Vct0LPpitCc88S1TkAKMiMhTFuV
	 sx4ESeTgdDy1Ljx59hEdr559ZYsDxZkGELWUj5zdgZPBxK0kLaCCYQKKwVc/74nVWYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=salihefee.com.tr;
	spf=pass smtp.mailfrom=em1089209.salihefee.com.tr;
	dkim=pass header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=s1089209 header.b=G1iYLgyd;
	dkim=pass header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=dkim header.b=DqIpaq+c;
	arc=none smtp.remote-ip=158.120.86.15
Received: from e3i527.smtp2go.com (e3i527.smtp2go.com [158.120.86.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38915606A335
	for <linux-sound@vger.kernel.org>; Sat,  5 Dec 2026 18:42:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38915606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=salihefee.com.tr
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=em1089209.salihefee.com.tr
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=s1089209 header.b=G1iYLgyd;
	dkim=pass (2048-bit key, unprotected) header.d=salihefee.com.tr header.i=@salihefee.com.tr header.a=rsa-sha256 header.s=dkim header.b=DqIpaq+c
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salihefee.com.tr;
 i=@salihefee.com.tr; q=dns/txt; s=s1089209; t=1796496147; h=from :
 subject : to : message-id : date : list-unsubscribe :
 list-unsubscribe-post;
 bh=Rcq16M/ljHZ56xLk73qpLoWnjNVgYh8Qy247WdCTvxk=;
 b=G1iYLgydn/r/Nj+l5Y8c7kVdIoj8Ymv5Kv1dNlB1W0eGaIvw7reBbVzcUvXfbaX1gsPlX
 lKwoKmJ4dVzOeLwbp2ZSS3f5wgdljKKkCIIqsuPGN2wTNCnztAnTgLqaSfBSLL40ymi8KN8
 325nnMba65xM9ae5v5HuWWCzf4Itj2VMJsIA2hIpah9gv4zmmb5txsyYAsuzS3tZwCctJfR
 0aQ4dOmeZcDl1WCQafPL3YGlLCLM6C2pyVcgv/WtiXK6eIOR2U8G7Rqd04HQ1761Np3OKYp
 k9BvBeb4ByAeLaosdX1heNb5/U2euwteVGMCbBWTiD6tmxjuM6HNGukv1vag==
Received: from [10.4.248.177] (helo=mail.salihefee.com.tr)
	by smtpcorp.com with esmtpsa (TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256:X25519)
	(Exim 4.100.1)
	(envelope-from <mail@salihefee.com.tr>)
	id 1xZuiH-FnQW0hPltqO-ngDA;
	Sat, 05 Dec 2026 18:42:26 +0000
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8B0EC11E8E2;
	Sat, 05 Dec 2026 19:42:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=salihefee.com.tr;
	s=dkim; t=1796496144;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Rcq16M/ljHZ56xLk73qpLoWnjNVgYh8Qy247WdCTvxk=;
	b=DqIpaq+ccSNsY1GVnMKria1kr/zzzQEsHl3FlAbNnGX+G6F1IJ5bh4Ni4WrL9Gt17LPMzF
	wcujw7UzttfuPVo1z4tccU958zuerG0udhxyCC7e4tMlvQZvyKZAu6BOucE7fsu7uVS3vL
	uEYkYpwOYCz7oK6IZ4ZFAfN84gv33MEZFnqOWycOCJAEmSP265L2vcV1/7Y7tiCxLmgSxi
	loItlrZpn9u9oei/qtapZOxHKm4Ob1BszosYRZVFnHCcStEb7Zj9OY4dx4RaUKB0NL7V51
	v7Rxf+fG5B0DAFi1uPdXY3s0h3MdFo6XIBE4BDPN/MSmof40McxdAFS/wZRU+Q==
X-Mailer: git-send-email 2.56.1
X-Last-TLS-Session-Version: TLSv1.3
X-Report-Abuse: Please forward a copy of this message, including all headers, to <abuse-report@smtp2go.com>
Feedback-ID: 1089209m:1089209aGlEsXh:1089209sVKfkmlxZs
X-smtpcorp-track: z7sJ5w9I7Sew.GCz50JMVsu85.rI9yjgVKCAe
From: =?UTF-8?q?Salih=20Efe=20Erg=C3=BCr?= <mail@salihefee.com.tr>
To: tiwai@suse.com
Cc: =?UTF-8?q?Salih=20Efe=20Erg=C3=BCr?= <mail@salihefee.com.tr>,
	Jaroslav Kysela <perex@perex.cz>,
	linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: hda/realtek: Fix headset microphone on ASUS UM5606WA
Date: Sat,  5 Dec 2026 21:41:02 +0300
Message-ID: <20261205184201.7530-1-mail@salihefee.com.tr>
In-Reply-To: <20261205160945.89431-1-mail@salihefee.com.tr>
References: <20261205160945.89431-1-mail@salihefee.com.tr>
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

Configure pin 0x19 as a headset microphone and enable the existing full
headset-mode handling. Chain the existing bass speaker fixup to preserve
speaker routing, and restrict the new fixup to the UM5606WA subsystem ID.

Apply only the pin configuration before probing. Reusing
alc2xx_fixup_headset_mic() would also rewrite COEF 0x45 and restart jack
detection during initialization. Avoid those extra operations, which
can conflict with the cached state used by the full headset-mode helper
on runtime resume.

Signed-off-by: Salih Efe Ergür <mail@salihefee.com.tr>
---
Changes in v2:
- Apply the pin 0x19 configuration only during PRE_PROBE instead of
  calling alc2xx_fixup_headset_mic(). Retain the full headset-mode helper
  and existing bass-speaker chain. This avoids the additional INIT-time
  COEF 0x45 write and jack-detection restart identified by Sashiko.
- Drop the Fixes tag: the cited bass-speaker commit did not establish
  a headset-microphone regression.

v1: https://lore.kernel.org/linux-sound/20261205160945.89431-1-mail@salihefee.com.tr/
Review: https://lore.kernel.org/linux-sound/sashiko-outbox-251743@kernel.org/

Built and boot-tested on the ASUS UM5606WA against Takashi Iwai's sound
tree at f5417a46bc07f961e5cf4be6d10c464ef4282b1f (Linux 7.4-rc5).
The v2 kernel records headset speech. With power-saving disabled,
a 20-second baseline recording was continuous and had no sustained
constant-value sample intervals. The submitter also repeated headphone
playback, automatic microphone switching and system suspend/resume
(s2idle) checks on this upstream v2 build and reports that they passed.

Runtime-PM testing used power_save=2, verified actual codec suspend and
then started capture without replugging or changing input ports. Speech
recovered without replugging, but recording had a startup disturbance:
full-scale constant samples lasting about two seconds. This is not a
clean audio pass. The same test on the original upstream v1/mode2 build
also showed a startup disturbance, including about one second of
full-scale constant samples, in two recordings. The persistent failure
until replug predicted by the review was not observed. These results do
not establish the cause of the startup disturbance or equal severity
between revisions.

As a separate control, the internal microphone was tested on an
unmodified build of the same upstream 7.4-rc5 base and configuration
(apart from the local version suffix), with CHU II DSP USB playback.
Both runtime-resume recordings had about 0.19 seconds of full-scale
samples at the start and no later sustained constant-value intervals.
Baseline recordings had no sustained constant-value intervals. This
shorter internal-microphone transient does not explain the longer
headset interruption.

AI assistance: OpenAI Codex assisted with source review, the fixup
wrapper, rebasing, build/test tooling and preparation of this message.
Hardware tests and listening assessments were performed by the submitter.

 sound/hda/codecs/realtek/alc269.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index f874eb782295..1efc67e09a2c 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -3987,6 +3987,22 @@ static void alc2xx_fixup_headset_mic(struct hda_codec *codec,
 	}
 }
 
+/* Enable headset mode while preserving UM5606WA speaker routing. */
+static void alc294_fixup_um5606wa_headset_mode(struct hda_codec *codec,
+					       const struct hda_fixup *fix,
+					       int action)
+{
+	static const struct hda_pintbl pincfgs[] = {
+		{ 0x19, 0x03a1103c },
+		{ }
+	};
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE)
+		snd_hda_apply_pincfgs(codec, pincfgs);
+
+	alc_fixup_headset_mode_no_hp_mic(codec, fix, action);
+}
+
 static void alc245_fixup_hp_spectre_x360_eu0xxx(struct hda_codec *codec,
 					  const struct hda_fixup *fix, int action)
 {
@@ -4622,6 +4638,7 @@ enum {
 	ALC233_FIXUP_MEDION_MTL_SPK,
 	ALC233_FIXUP_STARLABS_STARFIGHTER,
 	ALC294_FIXUP_BASS_SPEAKER_15,
+	ALC294_FIXUP_ASUS_UM5606WA_HEADSET_MIC,
 	ALC283_FIXUP_DELL_HP_RESUME,
 	ALC294_FIXUP_ASUS_CS35L41_SPI_2,
 	ALC274_FIXUP_HP_AIO_BIND_DACS,
@@ -7393,6 +7410,12 @@ static const struct hda_fixup alc269_fixups[] = {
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
@@ -8369,7 +8392,7 @@ static const struct hda_quirk alc269_fixup_tbl[] = {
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

