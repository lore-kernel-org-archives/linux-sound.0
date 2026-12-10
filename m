Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921544;
	b=vblLg5wDb987lSxlUG6uQDTN+Umd1OoCdwSi5Smamp34CwR8aOEuPRwj84V8cxaf+8Ho
	 oJFVqpWEKoWFjv8tZx6lC3nwwUgCXhWZPzUbXmIFpL9j/F9ioBSbPdO3zDILOZZV+OPnU
	 LqlS0vMhekqB8XStuDMeiblC+bUkSWchXyZhQy5K3t8bGGUTmjOGcHT0WAOuK1FR5uV+/
	 QfhX2t9vVQLnd/A2SXIpgp7xYf9nfocWQsorG2ZD47djN8s4Yxcs3xWImSSuJj0PJ2Vki
	 ANBoLevZHdWKkrnzd4oZmdeOo1FxLhicK6rwtS3qVPuTTMJxIqybVca9y1mZEGEygeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921544;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=56QN6D4JmLMig0TzwuAXg7wGkyccTEoEdZKVvxQyUH8=;
	b=HmQD1LiOpLBzkW7CwZ7nrgdGegY34aFLjlExQcFXwgIoW7EH9axBUBi56s/esehEY8WD
	 0Y9X9m/8uPvmivrE/ypVbjMdOYldhdbXYhwKYICbTEJm1qfF3+Q81L7843RUGEsqmy6PX
	 VJWwmEG77Di/wJiGehM6oFZ51QKS7OPPfuDfl3FpJtjlN8BVd7xpGp/PptfldK9tqu1Gd
	 xPMnxIDEJzttwgzXJXStAbcBz+1LhZm9KwaOhQJVPr5jC6WzjLVwbPmZ4Gj+fYAOdzot6
	 qQnIMgKXrJB7caJLkYXnrJN/9TL0+v027KSqwoyc8HDaG+7sVBqJQTFuOAYDqn4asmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ua27dkFz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jqZdFE4m;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ua27dkFz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jqZdFE4m;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 385FC606A31A
	for <linux-sound@vger.kernel.org>; Thu, 10 Dec 2026 16:52:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 385FC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ua27dkFz;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jqZdFE4m;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ua27dkFz;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jqZdFE4m
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 274BE1FE4F;
	Thu, 10 Dec 2026 16:52:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796921542; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=56QN6D4JmLMig0TzwuAXg7wGkyccTEoEdZKVvxQyUH8=;
	b=ua27dkFzoh4n5iiZRNik6jAzMvQU362AY+9yrDZ2eQB0Dn4U0jcJytLBdLlt+xbpuC0ZnX
	X8ZzyqV5mlntdenYMhAoduMtmw3MQCFTHoHgTBaj9Y70rjpbism1S763oanOj0ay/UEx/u
	EexdXyyNOIeLb47/vlZ8DOW4DTAO2eY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796921542;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=56QN6D4JmLMig0TzwuAXg7wGkyccTEoEdZKVvxQyUH8=;
	b=jqZdFE4m+ZSmRqkWSyfzpRfj5Pa5jvqUy6pAd7FEiSg5NSFEihtXR20cc/o/ufo5kIRAyy
	1gOcc0UXncJVlpBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ua27dkFz;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=jqZdFE4m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796921542; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=56QN6D4JmLMig0TzwuAXg7wGkyccTEoEdZKVvxQyUH8=;
	b=ua27dkFzoh4n5iiZRNik6jAzMvQU362AY+9yrDZ2eQB0Dn4U0jcJytLBdLlt+xbpuC0ZnX
	X8ZzyqV5mlntdenYMhAoduMtmw3MQCFTHoHgTBaj9Y70rjpbism1S763oanOj0ay/UEx/u
	EexdXyyNOIeLb47/vlZ8DOW4DTAO2eY=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796921542;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=56QN6D4JmLMig0TzwuAXg7wGkyccTEoEdZKVvxQyUH8=;
	b=jqZdFE4m+ZSmRqkWSyfzpRfj5Pa5jvqUy6pAd7FEiSg5NSFEihtXR20cc/o/ufo5kIRAyy
	1gOcc0UXncJVlpBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E15AC13527;
	Thu, 10 Dec 2026 16:52:21 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Gji6LcXYGmuXAgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Thu, 10 Dec 2026 16:52:21 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: core: seq: Fix race at SNDRV_SEQ_IOCTL_SET_QUEUE_TIMER ioctl
Date: Thu, 10 Dec 2026 17:52:13 +0100
Message-ID: <20261210165215.1285217-1-tiwai@suse.de>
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
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 274BE1FE4F
X-Spam-Flag: NO

snd_seq_ioctl_set_queue_timer() for SET_QUEUE_TIMER ioctl closes and
reopens the timer for the given queue by calling
snd_seq_queue_timer_open() and *_close() with its queue ID.
Meanwhile, when this queue is deleted and another queue is created
concurrently, the new queue object may take the very same queue ID
with the currently running queue for SET_QUEUE_TIMER ioctl.  Since
those are different queue objects, the protection via q->timer_mutex
doesn't cover with each other, hence they can collide and may
eventually lead to an unexpected closing of a new queue's timer, which
could result in a UAF.

Instead of re-taking the queue from the queue ID, just pass the
current queue object to snd_seq_queue_timer_open() and *_close(): this
works around the race above.

Reported-by: Minseo Kim (neck392) working with TrendAI Zero Day Initiative
Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/seq/seq_clientmgr.c | 4 ++--
 sound/core/seq/seq_queue.c     | 8 ++------
 sound/core/seq/seq_queue.h     | 4 ++--
 3 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/sound/core/seq/seq_clientmgr.c b/sound/core/seq/seq_clientmgr.c
index 0711a9e23b5f..38b823338cc5 100644
--- a/sound/core/seq/seq_clientmgr.c
+++ b/sound/core/seq/seq_clientmgr.c
@@ -1779,13 +1779,13 @@ static int snd_seq_ioctl_set_queue_timer(struct snd_seq_client *client,
 			return -ENXIO;
 		guard(mutex)(&q->timer_mutex);
 		tmr = q->timer;
-		snd_seq_queue_timer_close(timer->queue);
+		snd_seq_queue_timer_close(q);
 		tmr->type = timer->type;
 		if (tmr->type == SNDRV_SEQ_TIMER_ALSA) {
 			tmr->alsa_id = timer->u.alsa.id;
 			tmr->preferred_resolution = timer->u.alsa.resolution;
 		}
-		result = snd_seq_queue_timer_open(timer->queue);
+		result = snd_seq_queue_timer_open(q);
 	} else {
 		return -EPERM;
 	}	
diff --git a/sound/core/seq/seq_queue.c b/sound/core/seq/seq_queue.c
index 2c420d249c96..0083ea46558c 100644
--- a/sound/core/seq/seq_queue.c
+++ b/sound/core/seq/seq_queue.c
@@ -402,12 +402,10 @@ int snd_seq_queue_set_owner(int queueid, int client, int locked)
  * q->use mutex should be down before calling this function to avoid
  * confliction with snd_seq_queue_use()
  */
-int snd_seq_queue_timer_open(int queueid)
+int snd_seq_queue_timer_open(struct snd_seq_queue *queue)
 {
 	int result = 0;
 	struct snd_seq_timer *tmr;
-	struct snd_seq_queue *queue __free(snd_seq_queue) =
-		queueptr(queueid);
 
 	if (queue == NULL)
 		return -EINVAL;
@@ -423,11 +421,9 @@ int snd_seq_queue_timer_open(int queueid)
 /* close timer -
  * q->use mutex should be down before calling this function
  */
-int snd_seq_queue_timer_close(int queueid)
+int snd_seq_queue_timer_close(struct snd_seq_queue *queue)
 {
 	int result = 0;
-	struct snd_seq_queue *queue __free(snd_seq_queue) =
-		queueptr(queueid);
 
 	if (queue == NULL)
 		return -EINVAL;
diff --git a/sound/core/seq/seq_queue.h b/sound/core/seq/seq_queue.h
index afcd3c5484a6..97ca660532be 100644
--- a/sound/core/seq/seq_queue.h
+++ b/sound/core/seq/seq_queue.h
@@ -85,8 +85,8 @@ void snd_seq_check_queue(struct snd_seq_queue *q, int atomic, int hop);
 int snd_seq_queue_check_access(int queueid, int client);
 int snd_seq_queue_timer_set_tempo(int queueid, int client, struct snd_seq_queue_tempo *info);
 int snd_seq_queue_set_owner(int queueid, int client, int locked);
-int snd_seq_queue_timer_open(int queueid);
-int snd_seq_queue_timer_close(int queueid);
+int snd_seq_queue_timer_open(struct snd_seq_queue *queue);
+int snd_seq_queue_timer_close(struct snd_seq_queue *queue);
 int snd_seq_queue_use(int queueid, int client, int use);
 int snd_seq_queue_is_used(int queueid, int client);
 
-- 
2.53.1

