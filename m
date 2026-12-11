Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996275;
	b=yYmRYjwYiEYP4vEyj/yZG9/hUzm6Ufa3gvjC4aQNjB+LGPkKAstGIBJuQgOxa5NbsBLY
	 QdUfQjKoYFTwGb4xaAhB9ozNegm3a36gjmSVmplHViZcjjvI2roV5qSZs8dWtEuwbJiaP
	 lyMdEvAVxWUdTS4S1s1ZsqS/Jpu08acZdTua5uaocZ68nD0CvZKTE415GIjOUPhrqOsjv
	 D5mWHh9mSMjzi6or53pY+OpHKdUyFF+WNzYTf3pY6qTRXhzD4q+10zBoXjuJ18E+V6Ia9
	 RYLIQvgSSdpaUiHRTCt3nS7VaVWpQm2d3sKwtDK63AivYQ33rAsvhFJXJHOkxoBLoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996275;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=4HVf041cB6njevbxwdmawQrC7CgF+eNBjrlkSYVA0nw=;
	b=XIJWhK8iLoXlRJtVmGp35n2lUtKfcZkWex7M36rjInFS2HGd3kHFHX4SCBNFyZrM7TcY
	 T8RrCVKJAkgGMQwtc/hAEJOopemGxzqU7xeH9MVgbAZ4Bmkd220pQgqb3aIkFcI4qYyQ6
	 p2NORIJzfDPj/YLPSoU7TuSV9aDPMPdmxuMx52JwdTdnuqiS2gSNKby5T72z9D/wrJtHa
	 FsQHBRipS6Vwuow4HzoH193HnxTh/9lk1DDr2FE/YOUVc8YcPPa9UUYEj2ZYisDAV0So/
	 94SU+tZDFDGMDQ+qNN+U+fRJ6lP9oGf4Uv890XOPNodv0U/8+6ucWlf8UWLlQrmLlWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bllxX69t;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LTjF0LN9;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hjPrZjqi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mAbETrTp;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1880C606A334
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 13:37:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1880C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=bllxX69t;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=LTjF0LN9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=hjPrZjqi;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=mAbETrTp
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id E63CD21E1E;
	Fri, 11 Dec 2026 13:37:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796996273; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4HVf041cB6njevbxwdmawQrC7CgF+eNBjrlkSYVA0nw=;
	b=bllxX69tF/WBeHQRzDD9saAFxZOxqU/mxIlquA4BaHXsbwkx7FfLCuP7Sb1uitXavRXHKu
	3mxfSDM1fMYOTobY04sc5ab+GmoAY0HQ4R4AQsoRaLfdYzVbhlwoNVLLjOSpL385qHqXHW
	AQnMPDxOhg8Gsjw6jDMb1X0fPbSD5lU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796996273;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4HVf041cB6njevbxwdmawQrC7CgF+eNBjrlkSYVA0nw=;
	b=LTjF0LN9f6HZOPu9v8p0/FFRy4IVq922W6zIZhcJNvEX4pWBdkLF4wRGiMw59LPaALg3tx
	Ue5smyklaFi/zxAQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=hjPrZjqi;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=mAbETrTp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796996271; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4HVf041cB6njevbxwdmawQrC7CgF+eNBjrlkSYVA0nw=;
	b=hjPrZjqikvY49yIBvkkwoRNa15Vt76oQEnGlw3W/bGI+fEvr82t4L8Zx96KYPLBslCqgmj
	30badCwG1ucEJC7+r7YPaZlL2+RXiIDw5/wTpHWuuMgQcsZL7ruPd6YpDvDYUOFg2PAOn0
	gor6WSj38ZXrhypnDPhiGURhaRSQIvg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796996271;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=4HVf041cB6njevbxwdmawQrC7CgF+eNBjrlkSYVA0nw=;
	b=mAbETrTpoB9xEtFxOURC2je17Bw6FX1Rkrr1qNmoejm4teRp79WEtIjREQN4MB1ZmuBciC
	KHNOYo0ryB65GyCw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A9A791344D;
	Fri, 11 Dec 2026 13:37:51 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id zYIWH6/8G2vHTwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 13:37:51 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2] ALSA: seq: Don't assign to the queue during deletion
Date: Fri, 11 Dec 2026 14:37:49 +0100
Message-ID: <20261211133750.34229-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: E63CD21E1E
X-Spam-Flag: NO

When a sequencer queue is deleted, it unregisters from the queue list
at first, then processes the rest.  Meanwhile, another thread can
create a new queue and gets the freshly freed queue slot with the same
queue id.  This may confuse the system as the old resources with the
very same queue id are still being handled.

This patch changes the behavior slightly: now, the queue list entry
that is being deleted is marked as "deleted", and it won't be
reassigned until the former entry gets fully released.  When another
queue is opened concurrently, assure to assign another ID.

Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
v1->v2: check the deleted pointer in queue_list_remove(), too

 sound/core/seq/seq_queue.c | 31 ++++++++++++++++++++++++++-----
 1 file changed, 26 insertions(+), 5 deletions(-)

diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 8f52bbe21ddb..5c3d6ce60693 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -46,6 +46,13 @@ int snd_seq_queue_get_cur_queues(void)
 
 /*----------------------------------------------------------------*/
 
+#define QPTR_DELETING	((void *)-1)
+
+static inline bool is_valid_queue(const struct snd_seq_queue *q)
+{
+	return q && q != QPTR_DELETING;
+}
+
 /* assign queue id and insert to list */
 static int queue_list_add(struct snd_seq_queue *q)
 {
@@ -69,12 +76,12 @@ static struct snd_seq_queue *queue_list_remove(int id, int client)
 
 	guard(spinlock_irqsave)(&queue_list_lock);
 	q = queue_list[id];
-	if (q) {
+	if (is_valid_queue(q)) {
 		guard(spinlock)(&q->owner_lock);
 		if (q->owner == client) {
 			/* found */
 			q->klocked = 1;
-			queue_list[id] = NULL;
+			queue_list[id] = QPTR_DELETING;
 			num_queues--;
 			return q;
 		}
@@ -82,6 +89,18 @@ static struct snd_seq_queue *queue_list_remove(int id, int client)
 	return NULL;
 }
 
+static void queue_list_clear(struct snd_seq_queue *q)
+{
+	int idx;
+
+	guard(spinlock_irqsave)(&queue_list_lock);
+	idx = q->queue;
+	if (idx >= 0 && queue_list[idx] == QPTR_DELETING) {
+		queue_list[idx] = NULL;
+		q->queue = -1;
+	}
+}
+
 /*----------------------------------------------------------------*/
 
 /* create new queue (constructor) */
@@ -131,6 +150,7 @@ static void queue_delete(struct snd_seq_queue *q)
 	snd_seq_prioq_delete(&q->tickq);
 	snd_seq_prioq_delete(&q->timeq);
 	snd_seq_timer_delete(&q->timer);
+	queue_list_clear(q);
 
 	kfree(q);
 }
@@ -145,7 +165,7 @@ void snd_seq_queues_delete(void)
 
 	/* clear list */
 	for (i = 0; i < SNDRV_SEQ_MAX_QUEUES; i++) {
-		if (queue_list[i])
+		if (is_valid_queue(queue_list[i]))
 			queue_delete(queue_list[i]);
 	}
 }
@@ -200,8 +220,9 @@ struct snd_seq_queue *queueptr(int queueid)
 		return NULL;
 	guard(spinlock_irqsave)(&queue_list_lock);
 	q = queue_list[queueid];
-	if (q)
-		snd_use_lock_use(&q->use_lock);
+	if (!is_valid_queue(q))
+		return NULL;
+	snd_use_lock_use(&q->use_lock);
 	return q;
 }
 

base-commit: 44a441dbb431a9a15f5ed4e6ed6f6269d66b59b4
prerequisite-patch-id: 1b3fbfd15c862ebdeeadf076682bfa0abb83c466
-- 
2.53.1

