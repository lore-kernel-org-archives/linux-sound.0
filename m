Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758588;
	b=HmYt2opex2aVBbXMJw4A1q8egGY7YxG9C7KxgMl3I9CsZ8uHPgh5mArTtD7eEwD0a/gn
	 CRJmYZ6mhCmGnnVHL5pFLHiLbdwiWQa+N8sm2xgs96CddrpsHJZLDrCSEsyNITYC4yI9t
	 OdTC7EvlzJx6PDwa/69ez/EHfauBD21cbVI2H4wdqR+S98FQFNPzUKgR4S81WbRwfpRSI
	 qADntSyPmDz3gWjyGVbDBMBvFm1qcNKIPmIOJzLWwUQqikzHmNiNVxqxcss0MV+pMpqH7
	 D4n7lj1WjLD4KNj86nP5xg/3bPogbaQvVzuPPXPZhGa+9C+RUDgI9u0fJ7H76LRd38g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758588;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=2wzKF6cPbfMn4td3qhus6KCB6HZpRlU3d0fIDRQfhgs=;
	b=WD/YxvI2ZCIzFviM4X9Yj6a53vL5m/Jr1KW18GoeZNGAV5JC6twQOBFua6p9H7qD7+we
	 p6JjPma1o6f7PGi1f9SCRUjbdlcxiPJamskLX7syHZdswj5rx+ZDGxuprLdOMQ7g7coBz
	 L2Dz4kfMnoJd54LQRd2aKqH3VFDDL/Rz3ksR8fSTmeo+kxEaDw1Jmoxf3CuPA/vJPhVs/
	 eUwtcUnogX+Lty6YsgLpeeuIFFN4yY17lCQ/whxvbRSLxYenra4Az3H0WS2O8ytw/jD/I
	 8Jpzj7SKtLij/QQwdB6ZuS/J/UptREQCYoFhUrCYjvyzRre0aqpCIhaYUAyhKElyxKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="fEu/66YV";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6cjuXnoa;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZHrOOMru;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MhtKCnfN;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F77606A31D
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F77606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=fEu/66YV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6cjuXnoa;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=ZHrOOMru;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MhtKCnfN
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id F30551FB82;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2wzKF6cPbfMn4td3qhus6KCB6HZpRlU3d0fIDRQfhgs=;
	b=fEu/66YVd1Mocl/0PmTGscShqtqphAH7GIhRquWfUqXWdsIa8iYUvGNJZFs2Qp6B/k+wOF
	JhXFco11ha56wm8UjWt9a3FzocTh2K0GmX1kha3rqzhybT86faRWLOp+evHJ7oBsN61sNq
	SyWyyWvsa5XLgsTb5r+XV6zfk4r+HIU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2wzKF6cPbfMn4td3qhus6KCB6HZpRlU3d0fIDRQfhgs=;
	b=6cjuXnoaJAF113iDMK+qgK4Uz8pl3Vg/NDfh00YAkxzhzim9Msr8x0HX4+wshGEGbyIvC1
	ONozBxjRQ1rWeVBQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=ZHrOOMru;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=MhtKCnfN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758585; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2wzKF6cPbfMn4td3qhus6KCB6HZpRlU3d0fIDRQfhgs=;
	b=ZHrOOMruK3XrVxiSZAVxHAdK4oYx2PeWm7vO28aQJqTN3KGd0vseT+dGYPeUHRMjMzcQZY
	QXbbH+b0OSv0jtOX3ZsT+LlLUftwhDgiYxhfCWVlA7DN9CMXf8/b8jO7+ux6gi6Uun0iel
	mxM3wIcsNvbsxZAWMqG4Xrf8txr+zm4=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758585;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=2wzKF6cPbfMn4td3qhus6KCB6HZpRlU3d0fIDRQfhgs=;
	b=MhtKCnfNU0v0ylgOIswDIRz8I+7O/PSkVjFuWVHxRgy6Q04aRff5EmAWRRLrb9KHYuxuNG
	fAbod2Ps8eTBeNDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 70627139A9;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 03/12] ALSA: pcm: oss: Prevent mmap while reading/writing
Date: Tue,  8 Dec 2026 20:36:12 +0100
Message-ID: <20261208193623.58899-4-tiwai@suse.de>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208193623.58899-1-tiwai@suse.de>
References: <20261208193623.58899-1-tiwai@suse.de>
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: F30551FB82

A concurrent call of snd_pcm_oss_mmap() during reading/writing may
lead to a free of the currently-used OSS buffers.

For preventing it, take runtime->oss.buffer_lock in snd_pcm_oss_mmap()
with trylock, too, and return -EAGAIN when it's called during a
concurrent read/write.

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index ded3c10da7f7..bb31b0c41b64 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2938,12 +2938,17 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	else
 		return -EIO;
 
+	if (!mutex_trylock(&runtime->oss.buffer_lock))
+		return -EAGAIN;
+
 	/* use mutex_trylock() for params_lock for avoiding a deadlock
 	 * between mmap_lock and params_lock taken by
 	 * copy_from/to_user() in snd_pcm_oss_write/read()
 	 */
-	if (!mutex_trylock(&runtime->oss.params_lock))
+	if (!mutex_trylock(&runtime->oss.params_lock)) {
+		mutex_unlock(&runtime->oss.buffer_lock);
 		return -EAGAIN;
+	}
 
 	if (atomic_read(&substream->mmap_count)) {
 		err = -EBUSY;
@@ -2982,6 +2987,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 
  unlock:
 	mutex_unlock(&runtime->oss.params_lock);
+	mutex_unlock(&runtime->oss.buffer_lock);
 	return err;
 }
 
-- 
2.53.1

