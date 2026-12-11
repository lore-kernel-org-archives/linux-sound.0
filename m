Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981036;
	b=kDhOkm5XQb/93k4fsH9QdhsdKlhQT8gsCRfhXb5giBuc+2qxLP+RjOMbDjtiEasQPXmL
	 fBfQP0YC3StTfWEzfI1xcqOGk6LMC9gPF5nIm/xtTi4EXPUuRBglOWxortJvcGq7Y3WEV
	 Lg/SFwY/28XVTVO3HKxPcLqLBPrxb8x5nb9+6jfw11GoJqLtwLr7yk8OkHNtuVezG8m4N
	 eeOF1Fs0T2grLX52p+2yyVBxcgOBRygV67Wg77O4Y/YmvnwPrV0gBG5dWlmG84oFqr9lw
	 UDlMbT0X+5IMd80Svj8NuyCq5kFKp6muo2AQXu/OClvc592JLJ1j4BPpcB8Ot7bGBfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981036;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=pAvF1dztzOtiSLLFZNtSLv2TM+WF9AVyuwR1B45Pg0c=;
	b=Kj5xsQi5LxfzJaeErG9gR5/Mi7hygrw3QBwkPZnyHZ8HINVzVwSF1XIrJ8HpZpeF1YBM
	 mJaxxJpTNIUggaAoubBZzUOsCPD4xVLjXlQPpJIw44Q1Mlj0ockamz1wJDtzsZlsRQeVE
	 +g/s8LHbz/JcoiHrZJYGZMetwzWxIgYHWTJ/1afeMR+pzSYNVKwBHY7AXC1fPwhMwvPoO
	 JK4xvVxC4i7ijQvYNvLW0K1Bmg4w70VNDeMJ5bGdwJECHdcUr2nNu2CYpt+qIXmwDrhQY
	 Vpwq3X2+t0uc5AWCAkWNjbT7FZrU2TCWtClB5cSo+QW2YgwOK1Owy0R3xFn/YuvHsyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tQkapyJP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xFFK4JC5;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tQkapyJP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xFFK4JC5;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40E78606A31A
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40E78606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tQkapyJP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xFFK4JC5;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=tQkapyJP;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=xFFK4JC5
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6E2C734126;
	Fri, 11 Dec 2026 09:23:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796981034; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=pAvF1dztzOtiSLLFZNtSLv2TM+WF9AVyuwR1B45Pg0c=;
	b=tQkapyJPwIEmyVhHfZ0vMXbT0tCHa4nc6MfP773azglheiBtPQ7rZI4hA6n/Z9gAwIosOX
	CT+8hN/D+cABQP3vulgpr+tuWzrP3LlNYgHQ7GwTXql9cmnKKkJbiXwKsESnuDvBp8ft0N
	RBAN3Wp+c1fMapcjS5kHfgvyTKK7TxM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796981034;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=pAvF1dztzOtiSLLFZNtSLv2TM+WF9AVyuwR1B45Pg0c=;
	b=xFFK4JC5l007uoBxYH1zxmg+Vcu77JtwO44PoAxvJ1eq7oUKXlwkiGtyKaHtOfXkX4Lig5
	zWB/ns5C+GbItjCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796981034; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=pAvF1dztzOtiSLLFZNtSLv2TM+WF9AVyuwR1B45Pg0c=;
	b=tQkapyJPwIEmyVhHfZ0vMXbT0tCHa4nc6MfP773azglheiBtPQ7rZI4hA6n/Z9gAwIosOX
	CT+8hN/D+cABQP3vulgpr+tuWzrP3LlNYgHQ7GwTXql9cmnKKkJbiXwKsESnuDvBp8ft0N
	RBAN3Wp+c1fMapcjS5kHfgvyTKK7TxM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796981034;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=pAvF1dztzOtiSLLFZNtSLv2TM+WF9AVyuwR1B45Pg0c=;
	b=xFFK4JC5l007uoBxYH1zxmg+Vcu77JtwO44PoAxvJ1eq7oUKXlwkiGtyKaHtOfXkX4Lig5
	zWB/ns5C+GbItjCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0A48F13533;
	Fri, 11 Dec 2026 09:23:54 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id TcazMynBG2tfOQAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 09:23:54 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH 1/2] ALSA: seq: Don't assign to the queue during deletion
Date: Fri, 11 Dec 2026 10:23:48 +0100
Message-ID: <20261211092352.1381196-1-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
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
 sound/core/seq/seq_queue.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 0083ea46558c..6d2761a67989 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -46,6 +46,8 @@ int snd_seq_queue_get_cur_queues(void)
 
 /*----------------------------------------------------------------*/
 
+#define QPTR_DELETING	((void *)-1)
+
 /* assign queue id and insert to list */
 static int queue_list_add(struct snd_seq_queue *q)
 {
@@ -74,7 +76,7 @@ static struct snd_seq_queue *queue_list_remove(int id, int client)
 		if (q->owner == client) {
 			/* found */
 			q->klocked = 1;
-			queue_list[id] = NULL;
+			queue_list[id] = QPTR_DELETING;
 			num_queues--;
 			return q;
 		}
@@ -82,6 +84,18 @@ static struct snd_seq_queue *queue_list_remove(int id, int client)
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
@@ -131,6 +145,7 @@ static void queue_delete(struct snd_seq_queue *q)
 	snd_seq_prioq_delete(&q->tickq);
 	snd_seq_prioq_delete(&q->timeq);
 	snd_seq_timer_delete(&q->timer);
+	queue_list_clear(q);
 
 	kfree(q);
 }
@@ -200,8 +215,9 @@ struct snd_seq_queue *queueptr(int queueid)
 		return NULL;
 	guard(spinlock_irqsave)(&queue_list_lock);
 	q = queue_list[queueid];
-	if (q)
-		snd_use_lock_use(&q->use_lock);
+	if (!q || q == QPTR_DELETING)
+		return NULL;
+	snd_use_lock_use(&q->use_lock);
 	return q;
 }
 

base-commit: 44a441dbb431a9a15f5ed4e6ed6f6269d66b59b4
-- 
2.53.1

