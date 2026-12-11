Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981045;
	b=K8l9BpguaEHHGhyYRJbGYdmYk6g3ijvmivEXNGpxkTBbOGBkuL4u4KugC34ZSNwDGcEO
	 lTO3KSKWXi45I+sS7nsDkCr87GqSJhc7CwCRKk0yT0lT+CNBMDR2ycP0kM0RCVuf2hbtb
	 sHn1zT1B6MpZ2o4xbnkRhG4vKQ32v5FG/0st4a0iW2cr+JgMq03D+FhTLCXWbxGEI6nj/
	 okzkzlDaC4i5xIMISP6uok/oZoz+3MlakFqeLmWMcNlTUdGx8tvguUF9pdiyLPxPTIqCt
	 Txv6ACLVz5/hTQSZUq02VFr5VziP23oMFHl7GVkIuP44nHZfeM2nxlLWeYubjd/SCJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981045;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Flag:
	 X-Spam-Level;
	bh=2ih+/bXF2fH1fE2DQckzu0qQj4P+ke5R2QbDTRtFOhs=;
	b=Or7YSL+2+Q8I8d/QZvWjiLvkeIZmvkgcS2Fb97wyplUiSCXyVeLgULOvmQhOkMd3eIRa
	 tAvgJc1bK1u6xrNukwU/ng/yfWxv2sVVUlohEK+6k55ZATvvqMTZ9bgikkfU7QqLI7Yp5
	 Oa1eOfZ5LFg/u2TCSmk9vDwmmfEE8Np9V69LfpOcXU7MASDKQ1jZfcawRJv/UgUNFlBDX
	 07CoObpzpGHZpCjghrzUs8ZFvVuu3mTI0m4YA3Znv1JYlw4k/ooqiwkIZA3/JCN70NyA+
	 921/Cmi7smw/KtgZGnyHnfjIxXjpCTsfwwO3PVpHruaS1qGVHvf6hYTTfA6Z4UX7N7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Qy/+zG08";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="C//kodJ3";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Qy/+zG08";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="C//kodJ3";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20AFC606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:24:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20AFC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qy/+zG08;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C//kodJ3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Qy/+zG08;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=C//kodJ3
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 7F9BD1F841;
	Fri, 11 Dec 2026 09:24:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796981043; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2ih+/bXF2fH1fE2DQckzu0qQj4P+ke5R2QbDTRtFOhs=;
	b=Qy/+zG08nFJ9Wo8Ijn9EftIb2+Sv8LcI0qt+7p4eF2Vx3Cq4PRRi09PbvvQ/e4FJHO4Yg2
	0nXlLlxdx2Tf05tLe2StWGGYYoXX3Mcos/O1+faqgzKdPuj9r3e2yD8LA+PGC1Vv3dEDMr
	ECoNsE92+IZUB1Z5P5VeH1k6FfKlyCs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796981043;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2ih+/bXF2fH1fE2DQckzu0qQj4P+ke5R2QbDTRtFOhs=;
	b=C//kodJ3tDzudzjTFePeHI0X8LjvnTx3FwJ0OJYl+anGnNGcz5mDNCjW1QYEvHNG3IVgNo
	i/rzrcCEEkADFdBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796981043; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2ih+/bXF2fH1fE2DQckzu0qQj4P+ke5R2QbDTRtFOhs=;
	b=Qy/+zG08nFJ9Wo8Ijn9EftIb2+Sv8LcI0qt+7p4eF2Vx3Cq4PRRi09PbvvQ/e4FJHO4Yg2
	0nXlLlxdx2Tf05tLe2StWGGYYoXX3Mcos/O1+faqgzKdPuj9r3e2yD8LA+PGC1Vv3dEDMr
	ECoNsE92+IZUB1Z5P5VeH1k6FfKlyCs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796981043;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2ih+/bXF2fH1fE2DQckzu0qQj4P+ke5R2QbDTRtFOhs=;
	b=C//kodJ3tDzudzjTFePeHI0X8LjvnTx3FwJ0OJYl+anGnNGcz5mDNCjW1QYEvHNG3IVgNo
	i/rzrcCEEkADFdBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 47D0413533;
	Fri, 11 Dec 2026 09:24:03 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TcazMynBG2tfOQAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 09:24:03 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 2/2] ALSA: seq: Call snd_seq_timer_open() and close() directly
Date: Fri, 11 Dec 2026 10:23:49 +0100
Message-ID: <20261211092352.1381196-2-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261211092352.1381196-1-tiwai@suse.de>
References: <20261211092352.1381196-1-tiwai@suse.de>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

snd_seq_queue_timer_open() and *_close() are very thin wrapper for
snd_seq_timer_open() and *_close(), hence it's even better
understandable to call the latter functions directly.

Just a code refactoring, and no functional changes.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/seq/seq_clientmgr.c |  8 ++++++--
 sound/core/seq/seq_queue.c     | 33 ---------------------------------
 sound/core/seq/seq_queue.h     |  2 --
 3 files changed, 6 insertions(+), 37 deletions(-)

diff --git a/sound/core/seq/seq_clientmgr.c b/sound/core/seq/seq_clientmgr.c
index 38b823338cc5..0d9f6355b423 100644
--- a/sound/core/seq/seq_clientmgr.c
+++ b/sound/core/seq/seq_clientmgr.c
@@ -1779,13 +1779,17 @@ static int snd_seq_ioctl_set_queue_timer(struct snd_seq_client *client,
 			return -ENXIO;
 		guard(mutex)(&q->timer_mutex);
 		tmr = q->timer;
-		snd_seq_queue_timer_close(q);
+		snd_seq_timer_close(q);
 		tmr->type = timer->type;
 		if (tmr->type == SNDRV_SEQ_TIMER_ALSA) {
 			tmr->alsa_id = timer->u.alsa.id;
 			tmr->preferred_resolution = timer->u.alsa.resolution;
 		}
-		result = snd_seq_queue_timer_open(q);
+		result = snd_seq_timer_open(q);
+		if (result < 0) {
+			snd_seq_timer_defaults(tmr);
+			result = snd_seq_timer_open(q);
+		}
 	} else {
 		return -EPERM;
 	}	
diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 6d2761a67989..5c8242a9e8fc 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -414,39 +414,6 @@ int snd_seq_queue_set_owner(int queueid, int client, int locked)
 
 /*----------------------------------------------------------------*/
 
-/* open timer -
- * q->use mutex should be down before calling this function to avoid
- * confliction with snd_seq_queue_use()
- */
-int snd_seq_queue_timer_open(struct snd_seq_queue *queue)
-{
-	int result = 0;
-	struct snd_seq_timer *tmr;
-
-	if (queue == NULL)
-		return -EINVAL;
-	tmr = queue->timer;
-	result = snd_seq_timer_open(queue);
-	if (result < 0) {
-		snd_seq_timer_defaults(tmr);
-		result = snd_seq_timer_open(queue);
-	}
-	return result;
-}
-
-/* close timer -
- * q->use mutex should be down before calling this function
- */
-int snd_seq_queue_timer_close(struct snd_seq_queue *queue)
-{
-	int result = 0;
-
-	if (queue == NULL)
-		return -EINVAL;
-	snd_seq_timer_close(queue);
-	return result;
-}
-
 /* change queue tempo and ppq */
 int snd_seq_queue_timer_set_tempo(int queueid, int client,
 				  struct snd_seq_queue_tempo *info)
diff --git a/sound/core/seq/seq_queue.h b/sound/core/seq/seq_queue.h
index 97ca660532be..d9c97b2a5838 100644
--- a/sound/core/seq/seq_queue.h
+++ b/sound/core/seq/seq_queue.h
@@ -85,8 +85,6 @@ void snd_seq_check_queue(struct snd_seq_queue *q, int atomic, int hop);
 int snd_seq_queue_check_access(int queueid, int client);
 int snd_seq_queue_timer_set_tempo(int queueid, int client, struct snd_seq_queue_tempo *info);
 int snd_seq_queue_set_owner(int queueid, int client, int locked);
-int snd_seq_queue_timer_open(struct snd_seq_queue *queue);
-int snd_seq_queue_timer_close(struct snd_seq_queue *queue);
 int snd_seq_queue_use(int queueid, int client, int use);
 int snd_seq_queue_is_used(int queueid, int client);
 
-- 
2.53.1

