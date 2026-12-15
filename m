Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355400;
	b=3CRKL5q1ie/q2OjeH48GfbC2UrnTbb0W78icovV8ZevN7FYsE1gkruXTiODCKPlRiHvw
	 12Vhs+mpdBTwBzAsLKTeBlFYfZCI8598njuY5bY4xgvxBVy6oREBQCIfYUFTmjP8GAjQf
	 RPg7fc+3uLIj/vJP4NV0AjsJ1IaxdU94K3QRsZw0bY2DR1Wv0uNQG7DZvAMW0OJ3wADiK
	 uz7ad69xiTPI/8Fybc6eEl/uDHo2hM2ibD4XVSn3yyxOIagSgMHy7Nd+IN0VXsqoYLJZk
	 CInZw7Gkks+gslklpoUQ9p0KNeR1JH95ij100F6zoBs8o3mdh/s6bsuI2foLxh74lUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lq3oj/XMpL8QeBPmzrgtZWsvWw3fJ+nNN2LsxY87sqM=;
	b=cOU7K58yZw9Wup3w3AvS0RBqmFbzj9HFqiByFpNBUy220WKVCh6wrSeQR7XqT40q7JPa
	 ujS/P+QYPJZl+wHe5EnORQ1dhQBUOgfc8tBHQ6TROvpJJBrG+3wTn+170SVzd0LLniGjD
	 mZp7iIIAlOMgUee2Aq1cOIkcXZWMXjYGMEge4LDRq2fG7M83tLMxoxebhMj9Nw3uY74dN
	 SSzeuWUwPbQrRYqoKhHGrT4EJxBesDlSOLbF6OLeZWJDh1tlx32MhsN5pACuyuOKktPY4
	 NrHgyuKWrcsc97MJrGw9V3npEySRedZ9l4dyS1pkZN6ZmKKqTFBTbQnrmn5BNkI6BZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGwajX4X;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE3FE606A31D
	for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 17:23:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE3FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kGwajX4X
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-945e6d9ceeaso100907485a.0
        for <linux-sound@vger.kernel.org>; Tue, 15 Dec 2026 09:23:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355399; x=1797960199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lq3oj/XMpL8QeBPmzrgtZWsvWw3fJ+nNN2LsxY87sqM=;
        b=kGwajX4X9sQWxhb9GdQDTc2YvlDReHuvh0KKjA99AV1AvgthvhCP3W3qR1sg4OH45y
         NY27jg/qFoPbeGr2sfQ9u3rtykJaqrWI9Qymq/XmPdXopyNwr9+2/mVORaV+3IvWR4VW
         lgmUhWv6hY0wBWz27LfY082idyU0BPILu3L56Em0DjzOgz4bqkdfTIoahaqSQ/wxTSRt
         rcxM7GYYWW0ccIes+m+9Vx/HvfAHDHrZQD0z9/0ljCQZteegpzTEvMZNmuQxwilS5xCx
         dVjXLXFAr0Rub3lnRkGWEUG0SBXkVPCOjDc/2saG76o6K3/wIUQcpPBakx/AXFi4IiWI
         T0fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355399; x=1797960199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lq3oj/XMpL8QeBPmzrgtZWsvWw3fJ+nNN2LsxY87sqM=;
        b=o1SDFp4tXV/UwbNegQQPJangSzmMIGBctNDIXVlVzRlTFq/2CAUrbK3R18jPzfdb/l
         qtOg5Ip+NnzskfnpgsYeqkXz+coDTpKTEfRHhNRF+myFZf1xcg8Pa4+5TGl/b3RYW73H
         Mu5s9cZ5XY1LHCk2aP/42vLms+oOi+o7Ykix+o7NWa/29yJgc6rxUMtsf1Pjtj4cle+x
         8E8kMeXQCZTKcdJn1R+296KkASKG1T94qgVJIw4yM5iwuL4f4LXtb5xKxwtDsK6a3I8g
         HcPp6SmsTRKiINMY9uNekqpQWDQkN0nFiFhbqkldqLRITgtTrIk+5C/dHjLWrL0Xczcm
         yFoA==
X-Forwarded-Encrypted: i=1; AL+hErFPQH+VCM+TQNfWsGzxUWkFQtXd/kFwroImsOYe/UjdLKLezCWltVn5IPAAXCY/Fb7WM74a1uvm3IEV/w==@vger.kernel.org
X-Gm-Message-State: AB4q+uFEZsOXAgKBI9Dg6hZn/I+56ItPJcKGp+XO2D4AUz10yw6aoYK9
	WpIqKAWVoNstmCW2C57AOgWfN0Fm4z4DCzNjRrSg5da8fM2wdIv6knCsVp1xo0QFkqw=
X-Gm-Gg: AZFdTZdNiMmUU6eh26+WYI05eoMmy5VSNM25Je4f+0eeKcb0hSLU25Tt5PCoFm7di/D
	LXNViM1+qBLGLjCQ9G5p5XXWYRxY8FYMagtLpfAN9rQcMNAhQnTJ3JYauGbuTGqavOiqbYUxxcO
	cRtFa3tMVH0RvCHZmoCge/7rOSXeMeMbdyeFsprjRI+Fx2iX0EGaUIJLwBSGI6oodfTiWyir5ep
	OcUrE4JtyN3v3Rqz2uQhiNHKRTsLJ6NhSXvoQ6ZHAP7wlbWn/M8qWN0QNAzEgD7WAVg/SLW6YtP
	4i5U9H33B40K17hOPGxUZohK4Yy0exF/6ogYfKLi/KttTKAcUm0klWjZrVOgZ6m1SWv8UE5SAef
	tUYrsaS76YXpBb33TO0drUtSUBWUuN3TZb73fjiR60KF/REpBuIGLabRoF7DJJoDCrRd/1VxJ94
	CMz6fS8zX38+S9aod0JzuiLjnpoFR0XzcFfkJqGNPwLc7+UzKCNpjaHt718qqhzxvRbrovhEHB4
	xhoNfE1moSFSGglO86E4iWWUYqL7mHdqN1LmrREhEGqaZo75oFWCWx/ihHah2aJ98BD4rGDiK+R
	g60NASByV8IeWNYHlCrgotX/1d3to9D55eyLbcEB0Jvm6dzM19/88s/xjunsC3ZFI7pAKnsDsuR
	A0cExvn4CJiKC95QXViRPhASNn+j32DV0VoQkipjoCergROQ0jkU=
X-Received: by 2002:a05:620a:a71b:b0:94c:9a22:7339 with SMTP id af79cd13be357-94caec21581mr452056585a.82.1797355398868;
        Tue, 15 Dec 2026 09:23:18 -0800 (PST)
Received: from localhost (drmons0552w-134-41-85-211.dhcp-dynamic.fibreop.ns.bellaliant.net. [134.41.85.211])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2f22707sm161920685a.30.2026.12.15.09.23.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:23:18 -0800 (PST)
From: J Sangster <jdsangster24@gmail.com>
To: Takashi Iwai <tiwai@suse.com>
Cc: Jaroslav Kysela <perex@perex.cz>,
	Connor McAdams <conmanx360@gmail.com>,
	linux-sound@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	J Sangster <jdsangster24@gmail.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH] ALSA: hda/ca0132: Don't unblock a jack report for a newer plug event
Date: Tue, 15 Dec 2026 13:23:08 -0400
Message-ID: <20261215172308.3319961-1-jdsangster24@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <87zeu63g4o.wl-tiwai@suse.de>
References: <87zeu63g4o.wl-tiwai@suse.de>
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

hp_callback() runs from the unsol work, blocks the report of the jack
that had the event and queues unsol_hp_work for 500 ms later.
ca0132_unsol_hp_delayed() then selects the output and unblocks both
headphone jacks.  The two are separate work items that can run at the
same time, and nothing orders them.

If a plug event on either headphone jack comes in while the delayed
work is still selecting the output, hp_callback() sets block_report
and queues the work again, and the running work then clears
block_report right away.  The new jack state reaches user space about
500 ms early, before the output for it has been selected.

Make the two sides agree under a spinlock: hp_callback() sets
block_report and queues the work under it, and the delayed work only
clears block_report if the work hasn't been queued again.  The queued
run then selects the output and unblocks the reports.

The rear jack alone has had this race since commit 15c2b3cc09a3
("ALSA: hda/ca0132 - Fix possible workqueue stall") stopped
hp_callback() from waiting for a running work.  Now that the commit
in the Fixes tag unblocks both jacks there, a front event can also be
cut short by a rear one and vice versa.

Found by the Sashiko AI review, not seen on a real machine.

Fixes: e346c6ba7017 ("ALSA: hda/ca0132: Report the front headphone jack after a plug event")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://lore.kernel.org/all/sashiko-outbox-268451@kernel.org/
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: J Sangster <jdsangster24@gmail.com>
---
Two things this doesn't cover, both older than this change:
snd_hda_jack_unsol_event() marks the jack dirty before it calls
hp_callback(), so a report_sync() of the delayed work that runs exactly
in between can still report the new state early (a window of a few
microseconds in the core). And ca0132_codec_suspend() cancels a queued
run without clearing block_report, so the jack stays quiet until the
next plug event; I can send a separate patch for that.

 sound/hda/codecs/ca0132.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)

diff --git a/sound/hda/codecs/ca0132.c b/sound/hda/codecs/ca0132.c
index 252e2c14dff4..25be0e1c36ec 100644
--- a/sound/hda/codecs/ca0132.c
+++ b/sound/hda/codecs/ca0132.c
@@ -1141,6 +1141,8 @@ struct ca0132_spec {
 
 	struct hda_codec *codec;
 	struct delayed_work unsol_hp_work;
+	/* hp_callback() vs ca0132_unsol_hp_delayed() on block_report */
+	spinlock_t unsol_hp_lock;
 
 #ifdef ENABLE_TUNING_CONTROLS
 	long cur_ctl_vals[TUNING_CTLS_COUNT];
@@ -4914,13 +4916,22 @@ static void ca0132_unsol_hp_delayed(struct work_struct *work)
 	else
 		ca0132_select_out(spec->codec);
 
-	/* hp_callback() blocked the report of the jack that had the event */
-	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
-	if (jack)
-		jack->block_report = 0;
-	jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_front_hp);
-	if (jack)
-		jack->block_report = 0;
+	/*
+	 * hp_callback() blocked the report of the jack that had the event.
+	 * If a newer event queued this work again meanwhile, keep the reports
+	 * blocked: the next run selects the output for it and unblocks them.
+	 */
+	spin_lock(&spec->unsol_hp_lock);
+	if (!delayed_work_pending(&spec->unsol_hp_work)) {
+		jack = snd_hda_jack_tbl_get(spec->codec, spec->unsol_tag_hp);
+		if (jack)
+			jack->block_report = 0;
+		jack = snd_hda_jack_tbl_get(spec->codec,
+					    spec->unsol_tag_front_hp);
+		if (jack)
+			jack->block_report = 0;
+	}
+	spin_unlock(&spec->unsol_hp_lock);
 	snd_hda_jack_report_sync(spec->codec);
 }
 
@@ -9133,10 +9144,12 @@ static void hp_callback(struct hda_codec *codec, struct hda_jack_callback *cb)
 	/* Delay enabling the HP amp, to let the mic-detection
 	 * state machine run.
 	 */
+	spin_lock(&spec->unsol_hp_lock);
 	tbl = snd_hda_jack_tbl_get(codec, cb->nid);
 	if (tbl)
 		tbl->block_report = 1;
 	schedule_delayed_work(&spec->unsol_hp_work, msecs_to_jiffies(500));
+	spin_unlock(&spec->unsol_hp_lock);
 }
 
 static void amic_callback(struct hda_codec *codec, struct hda_jack_callback *cb)
@@ -10582,6 +10595,7 @@ static int ca0132_codec_probe(struct hda_codec *codec,
 	spec->base_exit_verbs = ca0132_base_exit_verbs;
 
 	INIT_DELAYED_WORK(&spec->unsol_hp_work, ca0132_unsol_hp_delayed);
+	spin_lock_init(&spec->unsol_hp_lock);
 
 	ca0132_init_chip(codec);
 
-- 
2.56.1

