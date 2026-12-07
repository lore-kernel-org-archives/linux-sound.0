Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654155;
	b=YB037nskQSG4ykeGYRIcBb3gU762zAOUZakSMpAIjOhaXUsdjIVm6ZopyqDuH1qTJFtz
	 lxLOOPs1rC44xQYoUOdHt70OQPPDR+Yw5D+mVD8Z35hjkBRi37hmkVTZlkYr8L6CLDWbj
	 Rnbp+ns9tuE4KFbrLa0LZuTo71XFnzOdmwB/idnBjtFaGX+56oLNT4Rrna70/gsW83Ggy
	 Y18mkLQRp5fLsU0BMeg5WJ7S3m7TB9TKENArE52a+yPKt4vNhfhmLkBRLE+Irx7rV5i7S
	 SLYVN7wVTdve5oprLqGjRSk8AmXWzIzKHLCz6iVqVKpB7D+O+JRj2TwMJxXQuvmLaSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ID8ma6dqOkcUVs74N678u679WSACXUOg9t/YOlhQ44E=;
	b=CZ43YUhS1I8qDOLUnxjJMBjyC57Z/kHbe1PGs7osyTAXMGJu16tdPsD2fk0za8SKwdfj
	 wVT8Ngk3bbsdv/Z6k9+wYSj6gKp1OKrNSDrVqtycc9d80sTTv63rKeuTIrnC8YJ1u8DBY
	 vH2Wk6e1PPyktYA/OaroWD6642MLPgJj3SXtRbxlSd5R+MrpiWGCnZ7/ABJQ1uBPAsPmI
	 9oR3YAexqGHqlxErHv2KoLdQ+wTP9W6PgK1EBy72xw0jlDNQbOjCB/+4iKxTwUE3IpYXj
	 WPUXnFuVZ2TJBLoJHpzWbE0FrB24tfvrDXb6sU2uqrfIIPyb3CZRMuiDgjUW+ZPPNVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl6RYuYS;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD51F606A31D
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 14:35:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD51F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xl6RYuYS
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so1837307b3a.0
        for <linux-sound@vger.kernel.org>; Mon, 07 Dec 2026 06:35:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654154; x=1797258954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ID8ma6dqOkcUVs74N678u679WSACXUOg9t/YOlhQ44E=;
        b=xl6RYuYSCED/+tGSMctAXq/RnvneIxABaJuxFi/1k0LaPmCCzjMk0WYxxSrRV6Chxp
         xRB6KXYA0Bk18+KxFAPKzzb/yMbzb+VXVmssfTrm8OOF+zMhCtqi5YJA+8EvqTp6ZVeK
         d8/spnxKpyZ49CkAkt9B9ua2rsDWj1IvJBgSLcdHRtMn1JybXn8lH2aPihQLXySWWKVI
         TF0itXWWzkAtZjGdJPZgGnNs/mI3BTKOQ2QCtLWDXRf0QACkMgljsu8XlawJu9fcBZgP
         e0R1tPOau1GHTHDl/F5pmb/814KayxRqI50+4uMmCFuCzPN8YnRPAl7yTMDAQBJTqJEn
         DVaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654154; x=1797258954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ID8ma6dqOkcUVs74N678u679WSACXUOg9t/YOlhQ44E=;
        b=G4H21iUIHGqQojkWkePiGl9b9pyl4p/RGojryZQxQjvFz/+TbJxlJ5uy6CBMX8rwbW
         CZja97bGxox4TUvueJVGDEpangC5pSYP7D1N8eOvR5cioqErPTjtIz3AAmhcjuGpM7BB
         YIQFX0zfF1vUEAKxXAzQrNxb0Z+UGkBASqXjxE/DfQcLkP4jfj1KDIrknvLCXmZJhaR6
         yYeLMXqxpxpJcubnCIS9Zsi3qTadj47y78VEhzQLvxD7d15E2Pv2CAiYMjay2UT85L3u
         mB2VGEFHdLP7dqISbZ3oYyyaMwIx9zbNah2X+cCCynLTXu1C89eEICceRrYIdyy7wFis
         Sz8A==
X-Gm-Message-State: APuU4Z+/Rf/dIShqTHO0XOZsHxET0gdCoBYdAT3b1OdelyHENW6X/3MR
	16SEwR2ydLDc1EfS1wCI8+HP6padhhqQzL+NfdunsQn42yP/uXye9GNFHYpPHf8ErVE=
X-Gm-Gg: AZFdTZdaZ5X+Qvgo3N/xP5ygqnsrnODll6W6yZwqShSap9FVZasRl3wAM6Df3Evn/wa
	SbkAecJ6IfIwndjX2nsKpv7S7OyXvlaj3l4uP1YwtwTio7XFw+PkzAw5tbxNNg0zBU1TZFgMG4Q
	psEdneybzxhFBxcndsYtZNULjH0vjCh8ngV8oomty3TFaistFsd3LGFaP9K5f9VG9GxVqzYzQFV
	k3/oOfmlNhO1jT3C4YoRrIrlWyAHTv2u6bFcplx0YtEcpzdi4MVn7a9PJ79MMckdZovO00a4AJd
	RBfu7rJUszjdae0e3rSudRMn5vchSVcL25QH2rET6TmLbaOV7u54wv+82JmWHk8eL41Of7+rbnr
	09YpnPVlFROFNtp11MMFPVqwr05Cn7JLNhLlq3QejlQKDhk0HHJ5JnQYJBCp+yMwPPZGxBaj1Ha
	r03ydU9gLvMwouRnIx8kthQVQfjxgxX/9C94F5YxQgUtqXsYlu/IawkVkD4IfTW3QvSgf2Duq+f
	mmWzViwbPHUlS9NKlqFubaHD7q8Jr68+j5Gg1W97W3MO1ncBTUKxrtD+gv/EGOm/WM/JQ6BUi4g
	61Q45lbpKLpyGMioI6lHYQebg2ZHbWoWSLTROzy4j8kMCFRdTGJiP5mfJ2juGd/8XcLFWxpUeU8
	v1ySoCJ8=
X-Received: by 2002:a05:6a00:b8c:b0:8b5:f0e3:afa3 with SMTP id d2e1a72fcca58-8dcccbf0c7fmr10083563b3a.26.1796654153829;
        Mon, 07 Dec 2026 06:35:53 -0800 (PST)
Received: from moneychan ([182.234.157.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fef66sm6049242b3a.10.2026.12.07.06.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:35:53 -0800 (PST)
From: Hsinyi Chien <suzu1dev@gmail.com>
To: tiwai@suse.com,
	perex@perex.cz
Cc: linux-sound@vger.kernel.org,
	Hsinyi Chien <suzu1dev@gmail.com>
Subject: [PATCH v3 1/2] ALSA: hda/realtek: Honor no_shutup_pins in alc225_shutup()
Date: Mon,  7 Dec 2026 22:35:38 +0800
Message-ID: <20261207143539.19750-2-suzu1dev@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207143539.19750-1-suzu1dev@gmail.com>
References: <20261207143539.19750-1-suzu1dev@gmail.com>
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

Commit c0ca5eced222 ("ALSA: hda/realtek - Reduce click noise on Dell
Precision 5820 headphone") added spec->no_shutup_pins. It made
alc282_shutup(), alc283_shutup(), alc256_shutup() and
alc_default_shutup() skip the headphone pin control write when the
flag is set. alc225_shutup() already had its two headphone pin
control writes then, and they were left unguarded. On the codecs
that use alc225_shutup(), the flag only skips the later
alc_shutup_pins() call.

Skip the pin control writes in alc225_shutup() too when the flag is
set. The 3k pull-low toggle, the headphone amp mute and the EAPD
change stay as they are.

This changes runtime suspend and shutdown on every machine that
already sets no_shutup_pins and has a codec that uses
alc225_shutup(), for example through alc_fixup_thinkpad_acpi(). The
headphone pin control is no longer cleared there. Before that
commit, alc_fixup_no_shutup() replaced the whole shutup callback
with an empty one, so those machines did not clear it then either.
Only the ASUS GU605CX was tested, with the fixup from the next
patch.

This patch and its changelog were drafted with an LLM coding
assistant (Anthropic Claude).

Fixes: c0ca5eced222 ("ALSA: hda/realtek - Reduce click noise on Dell Precision 5820 headphone")
Signed-off-by: Hsinyi Chien <suzu1dev@gmail.com>
---
 sound/hda/codecs/realtek/alc269.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/sound/hda/codecs/realtek/alc269.c b/sound/hda/codecs/realtek/alc269.c
index 278b729b7..eb8209fb0 100644
--- a/sound/hda/codecs/realtek/alc269.c
+++ b/sound/hda/codecs/realtek/alc269.c
@@ -687,12 +687,14 @@ static void alc225_shutup(struct hda_codec *codec)
 
 		msleep(75);
 
-		if (hp1_pin_sense)
-			snd_hda_codec_write(codec, hp_pin, 0,
-				    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
-		if (hp2_pin_sense)
-			snd_hda_codec_write(codec, 0x16, 0,
-				    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
+		if (!spec->no_shutup_pins) {
+			if (hp1_pin_sense)
+				snd_hda_codec_write(codec, hp_pin, 0,
+					    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
+			if (hp2_pin_sense)
+				snd_hda_codec_write(codec, 0x16, 0,
+					    AC_VERB_SET_PIN_WIDGET_CONTROL, 0x0);
+		}
 
 		msleep(75);
 		alc_update_coef_idx(codec, 0x4a, 3 << 10, 0);
-- 
2.56.1

