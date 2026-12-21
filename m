Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797815898;
	b=RlQBxTaE3zL7xPMqPQiZ11tnu9CiKUq6AwehxeiKdtM6i+QVkvnExoIa1HSo/d+ADX+7
	 d7OjjTOQBxX8BmsVh4/N47Y5Cv8x6MQ6x5f1fHLZdB0CT7NkMWrF82KXg7apgsGcq1hsP
	 mdN8tqaaoGeT5cQ4/SUEkNPNNydG0nWl2+r7sxA1WJ1bHVXEx+LvgdP73UTihQ80P6buG
	 HiRKYUQFdUzorqD3lfkCbnBjgo9R4EeovxpLS0KZEegD9KQF2hH4RZ/spny0Ts6RdaSHZ
	 j1jNultmWZqercaZ372+TkUxlL4K0TgCfeAohrHFGpI0cvhg4fF1CfDqjYAf7bvl7rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797815898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6ZtyMX/jla+a9ge98zXfjjTxHFUSOZOwtiBb2XO80mA=;
	b=5uDf31/CBAuN8waTMkD9OCwrFW7TWIXh6iItrS8q5chhjbWkjVDR8bneqZCUI2gE2rzz
	 6JODupE5rgUzf7BdPGYMFy7fnQ3rCRBcpLvmApr0NefkFcxesk88ITXZ6pmgazsSFkdSd
	 O0gqvcjjkkeLITZGCE4L/s31yND5vxm/XEnzAqHp7q98fkMit/9Pbd9LivftmklemA1vP
	 3k06ht9w8ahI6uCJflREGn64oxU9q6o0vXcSLs8oWsQp3EcMKAcvez4J9Us03HGEufAqf
	 YY7PNBFwT4tnBqUaGYPPPMXBVAXYP/u5zx3H5uOmjktTQAx68HW10wgeFNnbPOoBSdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUbUHzyj;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 367F4606A31A
	for <linux-sound@vger.kernel.org>; Mon, 21 Dec 2026 01:18:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 367F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pUbUHzyj
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-952e66f8555so109637485a.1
        for <linux-sound@vger.kernel.org>; Sun, 20 Dec 2026 17:18:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797815897; x=1798420697; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ZtyMX/jla+a9ge98zXfjjTxHFUSOZOwtiBb2XO80mA=;
        b=pUbUHzyjtXOv6ASTPRc19SEujXhvfgE1ehQCnia5RxSf+Q9ILRopjNga8Onitm+fp7
         XpPegO/7khNL7+b5Sy4t5crEjWFKeIbzWG6B5LxEqTQLAJgrljkS92nhkU4HE3wnpA5w
         ZnON5+badcAhIHVMqeGqIyAHdsT+80skUglGNw6Uu7Te1QlFdruvdRwqOFEAa58yfw6B
         g8WpmC7j5nOB1/CljYSoAZHZsz96Vs8OlMnTj7Dt6Uty/NIX8apCpK88hCuf0hsWzYQK
         +b7DcND3dsR+1RrpIyOy0wY+VOmeUYAqYDjxZ5fKXw21oe88rXIyMc6EYoKATMelC6TE
         0PpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797815897; x=1798420697;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ZtyMX/jla+a9ge98zXfjjTxHFUSOZOwtiBb2XO80mA=;
        b=G4Vu6uOz8OPTEztHO/4uFWF4ganbGATqLrMVav/b0WTdSrAaiapA0bOcAO4rbE3IEj
         ZMCirSTaKSzsX5TE3JaH7J3BBPtdOQMJfaxif07nIf9YtbgfNeTc1tmdlz8EoDVcbO90
         2mtuTVYDCnu6UImYg8LD3x0K1tGeojKFAj7Aj+M6tiNHpqXWOjgDh+E9KSrCfjy/2SyA
         pXm72gwF0MTeU47nDPm+PX3kLYKxq0hiVB1AX96qZEscThhxOj02ZBjsAToWru4UJZXy
         kgIi27wrWJIZP4hGv5bZw9ZG6nQjsAD0ZmgTHfvEKO81D4xq1jhDapvGtBn50ernnPIs
         LAqQ==
X-Gm-Message-State: AB4q+uEgh9U7sXovu1phcBXMxjkmqjnmi/rEqb1jIOAK+NEYVNx5jPUl
	suwdYGR4xmC2jUKPg29nA887dzdIa2GgTTydSe9uevIx6WbLSVrIvD8e
X-Gm-Gg: AZFdTZe0p9dwFE8TZqze18yKs19sWKW/yd8GkG9u5xUesgz9zkXbx/+fbhxStLQOw7A
	DoU5Yqg4PR9FyT0YAAnP4GC0b3gmCynuoCVXjHTfzGLboabAfi6QIX5l18FCXVClhaJCWg/FZRW
	uikMYcPkm1YlJAQP/AgHsY/g5Me+d/gVpfn6vRIhBBtaTT4qg1ryzHxOx1NXbFCE42GLzPW9rLt
	lbRAGoLBREGBOajb3MB20aOHVafLVZ+T78UDszxAhyv+J19vPkh1ZFjeh6Uz8BG82zkqM9MVj5j
	W+iSpNXbWudy14jimkYg0s5QNRPVSGO51Xa2n2OM00zxuPQ/+KWVsIpl3artsl2Fw44F5gAiuaF
	y3XwHlgltpUb5A6gcIlFJWN/+T1A8iXzmeKv7/SRfe/0f7roLAg9s9bZ0msIu5X+uKUe4Ba5K+S
	dGk9DltGC/xh2p7iFnJlh4KfLHWouNIKCCmCDXMsEzCD9Ni5bS/EyFtGrvlSb7fesvXit0153ia
	fevbyxa7Xm5cqNG5STx0BqCuDWssBfeB1tc1Z14MtYIAwX9/9RB36gnw/51dUMrWrLQb8MMq6xB
	ge9B6SoH8Mu7FcwW+AwMyr07pZ1FcU136JS1Zotdwqc7ZT1Pr6EXxWdrPGdSo/+6I+feELNaR/Y
	lcyQoYjquvLx3R+Eq8+kqtqfWTwdDZw==
X-Received: by 2002:a05:620a:29d2:b0:953:bac:6471 with SMTP id af79cd13be357-9530bac691emr568635885a.27.1797815897086;
        Sun, 20 Dec 2026 17:18:17 -0800 (PST)
Received: from LAPTOP-DPAKMOI4.it.purdue.edu (pal-210-106-74.itap.purdue.edu. [128.210.106.74])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951e03c0ac9sm438860285a.43.2026.12.20.17.18.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 17:18:16 -0800 (PST)
From: Yifei Gao <gyf161023@gmail.com>
To: Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>
Cc: linux-sound@vger.kernel.org,
	Yifei Gao <gyf161023@gmail.com>
Subject: [PATCH] ALSA: pcxhr: Don't lose the resync request from the hard IRQ
Date: Mon, 21 Dec 2026 01:17:52 +0000
Message-ID: <20261221011756.18685-1-gyf161023@gmail.com>
X-Mailer: git-send-email 2.43.0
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

On an async DSP notification, pcxhr_interrupt() sets dsp_time_last to
PCXHR_DSP_TIME_INVALID so that the next timer interrupt resyncs all
streams. pcxhr_threaded_irq() reads dsp_time_last and later stores the
new DSP time unconditionally. mgr->lock is a mutex and the IRQ is not
IRQF_ONESHOT, so the hard handler can set the marker in between and
the store overwrites it. The streams are then not resynchronized.

Snapshot dsp_time_last once and store the new time with cmpxchg(), so
a concurrent invalidation is kept for the next timer interrupt.

Found by static analysis.

Fixes: 9bef72bdb26e ("ALSA: pcxhr: Use nonatomic PCM ops")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yifei Gao <gyf161023@gmail.com>
---
Compile-tested only.

 sound/pci/pcxhr/pcxhr_core.c | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/sound/pci/pcxhr/pcxhr_core.c b/sound/pci/pcxhr/pcxhr_core.c
index f855d3bfa..df059cb34 100644
--- a/sound/pci/pcxhr/pcxhr_core.c
+++ b/sound/pci/pcxhr/pcxhr_core.c
@@ -1244,7 +1244,7 @@ irqreturn_t pcxhr_interrupt(int irq, void *dev_id)
 			 * some kind of xrun error will probably occurred
 			 */
 			/* better resynchronize all streams next interrupt : */
-			mgr->dsp_time_last = PCXHR_DSP_TIME_INVALID;
+			WRITE_ONCE(mgr->dsp_time_last, PCXHR_DSP_TIME_INVALID);
 		}
 		mgr->src_it_dsp = reg;
 		wake_thread = true;
@@ -1268,15 +1268,16 @@ irqreturn_t pcxhr_threaded_irq(int irq, void *dev_id)
 		/* is a 24 bit counter */
 		int dsp_time_new =
 			PCXHR_INPL(mgr, PCXHR_PLX_MBOX4) & PCXHR_DSP_TIME_MASK;
-		int dsp_time_diff = dsp_time_new - mgr->dsp_time_last;
+		int dsp_time_last = READ_ONCE(mgr->dsp_time_last);
+		int dsp_time_diff = dsp_time_new - dsp_time_last;
 
 		if ((dsp_time_diff < 0) &&
-		    (mgr->dsp_time_last != PCXHR_DSP_TIME_INVALID)) {
+		    (dsp_time_last != PCXHR_DSP_TIME_INVALID)) {
 			/* handle dsp counter wraparound without resync */
 			int tmp_diff = dsp_time_diff + PCXHR_DSP_TIME_MASK + 1;
 			dev_dbg(&mgr->pci->dev,
 				"WARNING DSP timestamp old(%d) new(%d)",
-				    mgr->dsp_time_last, dsp_time_new);
+				    dsp_time_last, dsp_time_new);
 			if (tmp_diff > 0 && tmp_diff <= (2*mgr->granularity)) {
 				dev_dbg(&mgr->pci->dev,
 					"-> timestamp wraparound OK: "
@@ -1296,14 +1297,19 @@ irqreturn_t pcxhr_threaded_irq(int irq, void *dev_id)
 		else if (dsp_time_diff >= (2*mgr->granularity))
 			dev_dbg(&mgr->pci->dev,
 				"ERROR DSP TIME TOO BIG old(%d) add(%d)\n",
-				    mgr->dsp_time_last,
-				    dsp_time_new - mgr->dsp_time_last);
+				    dsp_time_last,
+				    dsp_time_new - dsp_time_last);
 		else if (dsp_time_diff % mgr->granularity)
 			dev_dbg(&mgr->pci->dev,
 				"ERROR DSP TIME increased by %d\n",
 				    dsp_time_diff);
 #endif
-		mgr->dsp_time_last = dsp_time_new;
+		/*
+		 * The hard IRQ handler may have invalidated dsp_time_last
+		 * (async notification) while we were running; don't
+		 * overwrite that resync request.
+		 */
+		cmpxchg(&mgr->dsp_time_last, dsp_time_last, dsp_time_new);
 
 		for (i = 0; i < mgr->num_cards; i++) {
 			chip = mgr->chip[i];
-- 
2.34.1

