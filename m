Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797100342;
	b=aoKbftoaCBYMUYVaemSr0/d8idOpPi1M0Y5GHWHadEKIO+ogf4vMOPNf2aOeoBMcZ2FO
	 OdTwi16sTE86vf1qX1/YLUoH8a76wxVb3LaWORizBb1WNks2doYYAVFe5HPHQX9a/wJVt
	 gyqPyBrljVHbrJm7cvxo/zU33fAa1v7DOWux5Wqdr1NBaTHOh954o6ibHjvlyRa6+GRSv
	 ztAJ1kV+orRJ7FJMSsYc6cPla+94hs2Ua9/Nzf080OubF6Cnr2M70XRpMi0aRsL2EB645
	 sUIYQzui0+jw+dWbUeJHZWZD+ae+nP9/q3SUCITunfbAu3LFk9w0Mwk8wWROcvy0A+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797100342;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sM+O2rl2ZQASiuBPnq5asD6GdpAKm0ntlY83R85NCCo=;
	b=CM9hhdHG1rhFrhNVgKLWK2Cbu08Cy4GjY/ZzlJgJGg7vZzespJibOxx6tmDvzKrkjyH1
	 iLCsJG0HEztEPRwXk4h+K/6KtAWrez+GHjL12jpLRiIT8fg8bVIfcoxG2YrBH9qs90sMX
	 0VTyI88ISqDKT3ORNkj8//fsR5v0/gZ3fqyFCj45F02ITDGZbsAFveR2RE30sdKKIyrsw
	 NB+npP5LVVHk/Xhn3O2orZVGabCiiOs2ILcAxsxGBZ/twPDuo9IqUF5jscjePttGgMit6
	 9QayQqd5hmOAIN2lwi0NObZIox+9wRJgnNBOmmDlw9TpqEFFq7Mbcl1njQ848VNv9bA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Iy0fq6E;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18E66606A31A
	for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 18:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18E66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Iy0fq6E
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9495d543b91so130365485a.0
        for <linux-sound@vger.kernel.org>; Sat, 12 Dec 2026 10:32:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797100341; x=1797705141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sM+O2rl2ZQASiuBPnq5asD6GdpAKm0ntlY83R85NCCo=;
        b=0Iy0fq6E34MZ3EW/vsXRSCAlSYtfbvneyuF1ZyH3bw4g8PvOkKa45sFgijpBO0w/JA
         ELHFr1sXOOB8Xch8FVXplFrgY0CrOCvSlcutMPCfuSIL5CjOE5NjC9cKTUKPYmw894yw
         CE5C5rxG7ESLyabza0PWjw9QhQCB+yTw4g2tMPm1Fq8S5FoLVb+IVU5mtt1AqECNd0X2
         1kQxJMDKssC0cCG2sxHDJIassH0NyD+NbBKRfvEyDztUXg5z3nH/2KT4fEWJWyUWwKX7
         fXsUlZsUoszYNrvbTXNVoYQkUuICPXLYCQ6XjuAM44GIBXDL7If36p+wuDqw0trsbQFN
         BZjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797100341; x=1797705141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sM+O2rl2ZQASiuBPnq5asD6GdpAKm0ntlY83R85NCCo=;
        b=pTEdM8f0jzq3GtZWfGew5FsvXXrqoZaMJaOAcBRxfMhcjlnn3aeJluqo4FG/b8l8jV
         L0gOaqNGnl5XVv/idoJ1cBTuG1gin/CcXZ0sCF3jZc8iGjJAR70L/Vh/hAK2O3WyS6Cq
         DoVCRjJD6fBYuiKA7YV5pQMAnUQhoLMA+gsMKx4iSbdB5H6j0syGLKR39+eBRRZ/tHQI
         GNEevLWeC/MV6nhUIfl7f3t9Dfbffyr5PHKlmubM1P2aoe9JoZV1h+FPwES/D+tUoIEn
         c4+DHZ8F22dH96mIHlOCLyLgfb7D1LjPJh2ODr9pMSKUHZdg11zxP0mP0hHs19aw0svt
         wYzQ==
X-Forwarded-Encrypted: i=1; AL+hErGQpgpDLOWNc8oijpFIWqtG3P6alZ5XFOuLpg+2ynjYNg4K1FQUOtwCmlv61+wuqdVYPhUXCpDgG+tM4g==@vger.kernel.org
X-Gm-Message-State: APuU4Z8RAOMdhTP4n8sLS34NBCVk/mLMA9iu15C1kIK2ywG7prIQMwxD
	9RCt6rB2+3CdIkgoKuEYoCj3HGicTWFFrVneZKcblFez8tIlZyWGCuIx7BdXAKJJAUo=
X-Gm-Gg: AZFdTZewO1heGIdqZFBes4afA98mROPFdlI6zpRcEaRqofg3i7Uzr9rN4NnJDEb850M
	NU+DDmLR93BPbL4m7guSTx7u4IFlbn+u5ZYwJxEKPk3O/Kcner60UBWkBmpEpRPMqC2QJ0JLotK
	/bJHVqmEr5mMEte3K0lScb77WHN5HcmiWJwaOfNJ8UsUwbev6kU3Stsz9KaAYQsDwTaU2MABSWh
	ww0CmLwzW7i8TjyfQIRwM1+9a4em7Oq/UNw6X3MRqEXYhh6E6qYp0q1icJOR5jfm9+26PwIEVJp
	eUEV/047pXu/8711Jnj7ED3M6nK1PKIXm0pO0FdDxJGgk4EDPtDJJBOkxhw7DNj8lwp3A5XMGeL
	jW/6kJN52p0aSEbuw43wTzBCDZDU1xMifwDaDfaJ0ELwGE0mRc3umRmUE+b9Vj080vSGWiv6dEM
	gLaexi4Gc1sRzrd+JYhyDdEkC2afX7K+oWZRgt6X3Asp26nAx3OEQdGksLLkXeao8B7EbyqE+Fk
	NGQn0bB4cJcv7VxloKm2afDBEUPc/N6/rQkry3FspSwhkZiF9xXm53+LvsblnLxgWOvbK//45C6
	GKZ9obN0LJC4/j3JqQO5aOxsfOmIA/jpJ/M8QTujxgv1ub4km9zQ+vDAeG/tFGgXdjRGUkD1YAp
	SNaxZZLjqxGyDEAt5Z1DI5HIyJwYpot/bxtBBPF3ROY24HHTOabAiHngnzfmY3+fXUZWUuKe/cw
	==
X-Received: by 2002:a05:620a:2808:b0:94a:ea8e:5379 with SMTP id af79cd13be357-94b0033242fmr313453085a.81.1797100341052;
        Sat, 12 Dec 2026 10:32:21 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4be2555sm528667685a.12.2026.12.12.10.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:32:20 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>
Subject: [PATCH] ALSA: hda/ca0132: Report the front headphone jack after a plug event
Date: Sat, 12 Dec 2026 14:32:10 -0400
Message-ID: <20261212183210.3119608-1-jdsangster24@gmail.com>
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

hp_callback() blocks the report of the jack that had the event until
ca0132_unsol_hp_delayed() has switched the output, 500 ms later.  The
callback is registered for both the rear and the front headphone jack,
but the delayed work only unblocks the rear one.  So the first plug
event of the front jack leaves its report blocked for good, and user
space never sees a front headphone being plugged or unplugged, although
the driver itself reads the jack and switches to it.

Unblock both jacks.  Cards without a front headphone jack have no NID
set for it, and snd_hda_jack_tbl_get() returns NULL then.

Seen on a Sound BlasterX AE-5 Plus (1102:0012, subsystem 1102:0191) on
kernel 7.0: the codec sends the unsolicited event for pin 0x10 and the
pin sense reads 0x80000000 with headphones in the front panel jack, but
the jack control of that pin stays off.

The code was written with the help of an AI coding assistant (Claude).

Fixes: 63177afc98a5 ("ALSA: hda/ca0132: Add pincfg for SBZ + R3Di, add fp hp auto-detect")
---
 sound/hda/codecs/ca0132.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index b7c97a0793bc..252e2c14dff4 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -4914,11 +4914,14 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
+	/* hp_callback() blocked the report of the jack that had the event */
 	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack) {
+	if (jack)
 		jack->block_report = 0;
-		snd_hda_jack_report_sync(spec->codec);
-	}
+	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
+	if (jack)
+		jack->block_report = 0;
+	snd_hda_jack_report_sync(spec->codec);
 }
 
 static void ca0132_set_dmic(struct hda_codec *codec, int enable);
-- 
2.56.1

