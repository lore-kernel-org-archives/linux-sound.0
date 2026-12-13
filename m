Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170566;
	b=NVXa7A+DWR6r3a+lJIW7NYVbjtTR40QOFDt4ebSYrfT5KZHH4lpS+0+AHTA/oG87zEdK
	 FmrarSQi1WNJ/md6NQy0JWHMscJYqwl9D39uyhQ8uNvf6SC+Mki/ffRzfG1tJ49GlsaNv
	 4uYRIRdVr0wS84cmadG+j3n1t6ZWurx/FZvZm8FuuI0oC7a8M2r4cBKCahwOAbIgX5AAJ
	 /oBIsk+vpUuEnDSbk+DQUgyQpByFGivoHGuGAGl5Q9gwHqk3CKsAORr/Y+fQDk9QeCkI+
	 yH8A+UkiMHtccUebOBVO1R8qb0Qb+EDQBarYkP6BO3lztHsv7xPXkvq++zY84E7LhgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170566;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wxKAa/E4vB2zNfLURNudGb+Hskr+u5GyFHGEwTmH9rU=;
	b=J2NHe+fvpCfjNj+h8D5mMYv4S8D4GLZVpz8FrDlwWgAb3UyUNIa0AiPQFfzEojJIMkZm
	 QI75/keFDrow9H3FJfYbp9sOtIlbgZkUt2JdIk+jMEA7zhBmPIoa1q4inh1o/nhFhbJQ3
	 btwJLxCHK0beDJuT1snx1mr751MK7xDK6g8VN4WKWeuL5RZAz50pKD9SEk4oWyK7ORkoS
	 NNttUvSSqiEBZa+XEqaRcXn7lDCb1VHnU33n+OuxlXWRBZxIoNL5lZe7dY/yMUif2CPaD
	 3HbYtKQPA9dgMRkUq1j8i12orSfGGLm78W3ivBawHaxKhEuY4tA4fxmYCZ4AhkeF/hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8XSEpDX;
	arc=none smtp.remote-ip=209.85.208.182
Received: from mail-lj1-f182.google.com (mail-lj1-f182.google.com [209.85.208.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23741606A32C
	for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 14:02:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23741606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8XSEpDX
Received: by mail-lj1-f182.google.com with SMTP id 38308e7fff4ca-3b03fc6c85aso14048891fa.3
        for <linux-sound@vger.kernel.org>; Sun, 13 Dec 2026 06:02:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797170564; x=1797775364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wxKAa/E4vB2zNfLURNudGb+Hskr+u5GyFHGEwTmH9rU=;
        b=b8XSEpDXZ6KPA4csjFkzEzIHKmKJgW48f8XHN+v+FtO5f0xRp9Pa8J4RPCi1o9zOBn
         fCu9YG6QtMEPtEHUpkagO0j6dUCwvNnqwrtN+mQcEQFvdfb7MV+9l6rP+JZmd7RfcR9c
         lf8SAnFcmtQt2IsxJSNT8Bix6PJbsNqAfCTFejsqaV8cUl4E4bBqmXChL6E2rSGYyIq7
         mL1VLGy+yG73TtPMRtYs1F49MuZ8w/4MwWhbrCqogsbULPZSmkIP3QTdrRn2GJgJ2mBj
         pMwp1PmjUWekN4dS+Ud7kFkUN1YPUveqodB5BmWCpfjNJXdsNf6dLdAcMuJI86kut8Js
         G8VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797170564; x=1797775364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxKAa/E4vB2zNfLURNudGb+Hskr+u5GyFHGEwTmH9rU=;
        b=TfRgGpBGOpVCFGrx6738++nqQS41AvNt2KDlic9Otao4BvgRo+9YIM1Zki+aK+C1I6
         zU3/WYCbYW8IzoHKwejwcvt3LZvl0bNLsdwJOVCopH8A7CE86GDJvlOurGSgdgPlaOHC
         dJYtKe9KAVxmx2Nc6aFfyZcXzVqlF9hoA0417roxkPb2xRrZO4Lj5P3FNDV7a553t2PV
         ZcVqwxuD+qbsZagNw/nIGVceB5tms02wdzmmiyR2hG5N1qviJwnYNzTCuUyULQd6sPQc
         ugBM8XEKPDFAt5nFirQ7LwCciGEeCChnotIWVBKOjhNIu7C0kkKejj7ggHc7a0sG0pjy
         bpAA==
X-Gm-Message-State: AB4q+uErSOqQ/lpGilCqbxJmjOBlBjU6Em3uUyzwm37OZcNEdiAQgdxg
	KEEheRzmzzgIAkHhTQxwM0K6KoEISq4AMlJ8tUU0qkU63uqoeWHzNw8N
X-Gm-Gg: AZFdTZfqWaWRdA3g6jP0Q8vjc67yfqu39KuIjC8uu288ighYLyPcGf8guo1B9CZeUQP
	wPamopfkCEVcXsA5IwhY4gC8Hj6oASoz0bzO8fvanyZaYhYtWhrzp2vE2mcL760Br56ZAs9aY2R
	PgVQvowHunJ2Pjk1SMzp2ViwxxsHuD2nGtC2Mksf9noMvOprOWRzl5gl5vbhiNC6h8hT4gXMAQ2
	m3JR5zu8NL9Gp0g0m6YqV05ywwtBVlPAhctglS4rVmrSI64ooImc/PtZyzFycJ6lyqHWYxOxvS1
	cyHyN6MMA8LEytRdix6ioFkb+QHcsp3uizKS7uJqrawg48p5YniZ8nwnde7WgwKis0bt3D3aSsm
	HhF716+ixLZ1iC5Edo4ILrB+NmTURJFp9mJ1diQxJvR43yIUOuGykdo/a5PciIEsREo6JiBYZBi
	txG35Clpn41Qv4HehNEeBGeEZ2aYD8xnNn+HmBt6tJPFv5gzPRClbN7iedfSrC8KVSaKDtdo+Po
	HhbZnZqw4J5pMM6kn1/3Y+e7wLIPl5EG88ry/kRE3Xk6ni69DuccenxQiO7jtSGH2huUplztX+T
	W7C9DW/dbU5duUJ0RdL83Q==
X-Received: by 2002:a05:6512:31c3:b0:5c3:8fd0:4b1d with SMTP id 2adb3069b0e04-5c518921e67mr851866e87.31.1797170564000;
        Sun, 13 Dec 2026 06:02:44 -0800 (PST)
Received: from DESKTOP-P5NNE2F.localdomain ([195.19.255.27])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51ae13cbdsm664110e87.12.2026.12.13.06.02.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:02:42 -0800 (PST)
From: Dmitriy Barabanov <qbarabanov@gmail.com>
To: perex@perex.cz,
	tiwai@suse.com
Cc: linux-sound@vger.kernel.org,
	Dmitriy Barabanov <qbarabanov@gmail.com>
Subject: [PATCH] ALSA: hda/conexant: Add quirk for Huawei MateBook 16s
Date: Sun, 13 Dec 2026 17:02:20 +0300
Message-ID: <20261213140220.40362-1-qbarabanov@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Switch the speaker and headphone routing on the MateBook 16s (SN6140, PCI SSID 19e5:3e5f) according to the headphone jack state.

Signed-off-by: Dmitriy Barabanov <qbarabanov@gmail.com>
---
 sound/hda/codecs/conexant.c | 35 +++++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/sound/hda/codecs/conexant.c b/sound/hda/codecs/conexant.c
index 5f2b0b55a..42de2e16b 100644
--- a/sound/hda/codecs/conexant.c
+++ b/sound/hda/codecs/conexant.c
@@ -315,6 +315,7 @@ enum {
 	CXT_FIXUP_ACER_SWIFT_HP,
 	CXT_FIXUP_HUAWEI_MATEBOOK_HP,
 	CXT_FIXUP_MATEBOOK14_SN6140,
+	CXT_FIXUP_HUAWEI_MB16S,
 };
 
 /* for hda_fixup_thinkpad_acpi() */
@@ -888,6 +889,35 @@ static void cxt_fixup_matebook14_sn6140(struct hda_codec *codec,
 	cxt_mb14_route_unmute(codec);
 }
 
+/* Huawei MateBook 16s (SN6140): switch the headphone pin routing, the
+ * speaker EAPD and GPIO1 according to the headphone jack state.
+ */
+static void cxt_mb16s_automute(struct hda_codec *codec)
+{
+	struct conexant_spec *spec = codec->spec;
+	bool hp;
+
+	snd_hda_gen_update_outputs(codec);
+	hp = spec->gen.hp_jack_present;
+
+	snd_hda_codec_write(codec, 0x16, 0, AC_VERB_SET_CONNECT_SEL, hp ? 0 : 1);
+	snd_hda_codec_write(codec, 0x17, 0, AC_VERB_SET_EAPD_BTLENABLE,
+			    hp ? 0 : 0x02);
+	snd_hda_codec_write(codec, 0x01, 0, AC_VERB_SET_GPIO_MASK, 0x02);
+	snd_hda_codec_write(codec, 0x01, 0, AC_VERB_SET_GPIO_DIRECTION, 0x02);
+	snd_hda_codec_write(codec, 0x01, 0, AC_VERB_SET_GPIO_DATA,
+			    hp ? 0 : 0x02);
+}
+
+static void cxt_fixup_huawei_mb16s(struct hda_codec *codec,
+				   const struct hda_fixup *fix, int action)
+{
+	struct conexant_spec *spec = codec->spec;
+
+	if (action == HDA_FIXUP_ACT_PRE_PROBE)
+		spec->gen.automute_hook = cxt_mb16s_automute;
+}
+
 /* ThinkPad X200 & co with cxt5051 */
 static const struct hda_pintbl cxt_pincfg_lenovo_x200[] = {
 	{ 0x16, 0x042140ff }, /* HP (seq# overridden) */
@@ -1150,6 +1180,10 @@ static const struct hda_fixup cxt_fixups[] = {
 		.type = HDA_FIXUP_FUNC,
 		.v.func = cxt_fixup_matebook14_sn6140,
 	},
+	[CXT_FIXUP_HUAWEI_MB16S] = {
+		.type = HDA_FIXUP_FUNC,
+		.v.func = cxt_fixup_huawei_mb16s,
+	},
 };
 
 static const struct hda_quirk cxt5045_fixups[] = {
@@ -1257,6 +1291,7 @@ static const struct hda_quirk cxt5066_fixups[] = {
 	SND_PCI_QUIRK_VENDOR(0x17aa, "Thinkpad/Ideapad", CXT_FIXUP_LENOVO_XPAD_ACPI),
 	SND_PCI_QUIRK(0x19e5, 0x3289, "Huawei Matebook", CXT_FIXUP_HUAWEI_MATEBOOK_HP),
 	SND_PCI_QUIRK(0x19e5, 0x329e, "Huawei MateBook 14", CXT_FIXUP_MATEBOOK14_SN6140),
+	SND_PCI_QUIRK(0x19e5, 0x3e5f, "Huawei MateBook 16s", CXT_FIXUP_HUAWEI_MB16S),
 	SND_PCI_QUIRK(0x1c06, 0x2011, "Lemote A1004", CXT_PINCFG_LEMOTE_A1004),
 	SND_PCI_QUIRK(0x1c06, 0x2012, "Lemote A1205", CXT_PINCFG_LEMOTE_A1205),
 	SND_PCI_QUIRK(0x1d05, 0x3012, "MECHREVO Wujie 15X Pro", CXT_FIXUP_HEADSET_MIC),
-- 
2.53.0

