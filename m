Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796661342;
	b=iJjQuaTZVgq7lFlS2dVfdYTBmypAQr9A24b/BAKbmskV57QN8eLVgT/r5reW1PObDlkc
	 zg/A/1tnlvlCvkZHnHmPvYQNkCYrvXe4qwG4KXPprfS2njX/xvVZXa9X10PLNRdtYUZeP
	 Wfj6yQ3rOVsRek4JSnEDNz/WqweWMMXt0OQty7GsAxmEy/HMMvt5ug5CmA3YPxHGDxJNM
	 0Q2yxhkdIrzUGG0tzQZ8lZMjYkCnvffvtz4TQgSDByRHzdOGGVsVyaZXprcSKJetYhcQU
	 Dpxil5HFDzamexHl4pFqV9Z/ltDDj5QCSyMA2QEGxdoTsmxeRav1+Nf2mCktowNaDYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796661342;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=m98C4eTXX6gtbfQRmrooUYpNJz9HciApeRyfrsW+lsQ=;
	b=3HotD5vGzVVcvNlyuRRoy4omIWejH+vwndbIwCQ4Zp6MJpa9ACCLhq74cKZROHpleu9J
	 JhCFYhssQrnDkWQjENOwvbtjHr+hzjr0/H9/t3DJYbFfaolVNqqVmmC8hb2Mc4/qxxtVX
	 mlKHOsLQvGKeErXyb3I4n4bDjkqM7aHDJsm51A6xYImgJWvJddXEkOLywC+HLGxBTm65k
	 c/AJAOyOlEKXMhbMTcVSKP3eLJgck1LcQQgPmH3waUPeiFQ3LupBBinPH8aUEoKF28OtX
	 969ETSPBc5Ug7AoaCk3vdctPpR1dtHvGooLGIyP7l4+4FakUEnIL5ie8H2KA4+BpQvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZHmrobe+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8NesjeQr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZHmrobe+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8NesjeQr;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE774606A31F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 16:35:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE774606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZHmrobe+;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8NesjeQr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZHmrobe+;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=8NesjeQr
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1878E3845C;
	Mon,  7 Dec 2026 16:35:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661338; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m98C4eTXX6gtbfQRmrooUYpNJz9HciApeRyfrsW+lsQ=;
	b=ZHmrobe+1zJVCH+wCmO46N9mW8i3hJYKwkr1mqJfKfc627mDnhMlSQ5URq7Cnby1ZtL9N+
	QTv2o2nmt/HN0l1/uR5l5ISyN/MzFCIqAsPjgYWZ68GZa0SFrueQi/BimH9nsiqExvL7hl
	BWCTxswbJRv4wDtBpX/wa0LAsTt/JSM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661338;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m98C4eTXX6gtbfQRmrooUYpNJz9HciApeRyfrsW+lsQ=;
	b=8NesjeQrSPQ0otlr2mKyWMHxxNTaeEq00AGF3zjWtaogV7bsHdVMUYqSnr4VT+4vSTZRZO
	1NVjGCJGPhR4HYAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796661338; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m98C4eTXX6gtbfQRmrooUYpNJz9HciApeRyfrsW+lsQ=;
	b=ZHmrobe+1zJVCH+wCmO46N9mW8i3hJYKwkr1mqJfKfc627mDnhMlSQ5URq7Cnby1ZtL9N+
	QTv2o2nmt/HN0l1/uR5l5ISyN/MzFCIqAsPjgYWZ68GZa0SFrueQi/BimH9nsiqExvL7hl
	BWCTxswbJRv4wDtBpX/wa0LAsTt/JSM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796661338;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m98C4eTXX6gtbfQRmrooUYpNJz9HciApeRyfrsW+lsQ=;
	b=8NesjeQrSPQ0otlr2mKyWMHxxNTaeEq00AGF3zjWtaogV7bsHdVMUYqSnr4VT+4vSTZRZO
	1NVjGCJGPhR4HYAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 95F22137EB;
	Mon,  7 Dec 2026 16:35:37 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id fpzqMFjgFmtNawAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 16:35:37 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 5/5] ALSA: gus: Use snd_device_free_sync()
Date: Mon,  7 Dec 2026 17:35:32 +0100
Message-ID: <20261207163534.2395807-6-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207163534.2395807-1-tiwai@suse.de>
References: <20261207163534.2395807-1-tiwai@suse.de>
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
X-Spam-Flag: NO
X-Spam-Level: 
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-0.995];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Assure the all pending usages are gone before freeing the GUS timer
instances.  Just an attempt to give a bit more harderning.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/isa/gus/gus_timer.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/sound/isa/gus/gus_timer.c b/sound/isa/gus/gus_timer.c
index 14dcde138bc7..7b3225967131 100644
--- a/sound/isa/gus/gus_timer.c
+++ b/sound/isa/gus/gus_timer.c
@@ -170,11 +170,11 @@ void snd_gf1_timers_done(struct snd_gus_card * gus)
 {
 	snd_gf1_set_default_handlers(gus, SNDRV_GF1_HANDLER_TIMER1 | SNDRV_GF1_HANDLER_TIMER2);
 	if (gus->gf1.timer1) {
-		snd_device_free(gus->card, gus->gf1.timer1);
+		snd_device_free_sync(gus->card, gus->gf1.timer1);
 		gus->gf1.timer1 = NULL;
 	}
 	if (gus->gf1.timer2) {
-		snd_device_free(gus->card, gus->gf1.timer2);
+		snd_device_free_sync(gus->card, gus->gf1.timer2);
 		gus->gf1.timer2 = NULL;
 	}
 }
-- 
2.53.0

