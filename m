Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=4xOy7C1ZkuMN3MjNtL+Nw5weQndXb6NgIDfv3S3Oey/Dk8pVEM9KaTnNW2ldehumcPcq
	 hog/0rwWunvFGARBnZbCHKDUu/MvWBZpUWQytxLiyqL0pGUNuYzfpu9GSBtCcDs20g3WH
	 +ma5XrWOhc8MX49ktEy4OEdlZAracF7KVlghMyZzCMrwDXgGB8+ZumehPA2CQl44k0e2E
	 Y7/edGq0JA5SPBmE/mcbYjaRtyWqjnUUR5JnLQFwqQUzwOULC75mr+k3ixPEmv+/DCCoP
	 wktK5mXr6+GCiC9SURoX/yMBU6bYOMqCVP71VKduoj66Z2jAFo/1uec30y5nMvgtjMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=Or32Cw8PWbX8hVkUj/PyyFQvj4uOTC5nrywCjOhzZt8=;
	b=lAGEQvmS6AiVWZ93SkoOK6nGR9MtPifwdyUqilSQc760v6YltY9J5hLXmeZhfjy3k8x5
	 XXpPM6NxNaMg63WCr4+nv9yztRTGQZ5hLMMQvL/B4RZhlZPotTK1+oJLWZQTAvDN4lFdS
	 j7uVYOR/jj4edpc9L1UsOcQUpuijTkNO2V/SMCvydR0D/VjQLIltG47wG/6Ynaj9CaiV5
	 PZsVETA3Lhbuk1X+imOrFFd0UWs2vcvgjHfPmIUawvTX9bmMxbKJLVF3vlZchYAPCh23/
	 zwNNs6/Up2dgGaynIzeoL19nT/z4ICb53hLTxWlpk9wGGOMVzz8/x7M6WhWg8IrKQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MH+4qvgD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNrXE2fC;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MH+4qvgD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNrXE2fC;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97C32606A330
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97C32606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MH+4qvgD;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNrXE2fC;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=MH+4qvgD;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=UNrXE2fC
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id D4C7821DD6;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Or32Cw8PWbX8hVkUj/PyyFQvj4uOTC5nrywCjOhzZt8=;
	b=MH+4qvgDV/4dNzujqG/XJ6QuPHT0RJ0va9nUECnDh6Z8ZAf+ogC62lpVara1ZVptNI3uRa
	ov8GuNkITvLa+zpg72DmM4svOp4fE6QKwjaT7o3W+zgdVTridevgYFFzBm05SHifayh3gZ
	A8CajK5f/0BhFCod7irzkXsLb1/Hr3Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Or32Cw8PWbX8hVkUj/PyyFQvj4uOTC5nrywCjOhzZt8=;
	b=UNrXE2fCUg6fkCs/TCIZThy7UE/NUhNfzPnFCSgrJY1EhwLpwqms8UIBlWgidZwnwESOga
	rgs+jHsjo21b3iDA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739720; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Or32Cw8PWbX8hVkUj/PyyFQvj4uOTC5nrywCjOhzZt8=;
	b=MH+4qvgDV/4dNzujqG/XJ6QuPHT0RJ0va9nUECnDh6Z8ZAf+ogC62lpVara1ZVptNI3uRa
	ov8GuNkITvLa+zpg72DmM4svOp4fE6QKwjaT7o3W+zgdVTridevgYFFzBm05SHifayh3gZ
	A8CajK5f/0BhFCod7irzkXsLb1/Hr3Y=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739720;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Or32Cw8PWbX8hVkUj/PyyFQvj4uOTC5nrywCjOhzZt8=;
	b=UNrXE2fCUg6fkCs/TCIZThy7UE/NUhNfzPnFCSgrJY1EhwLpwqms8UIBlWgidZwnwESOga
	rgs+jHsjo21b3iDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id A2BB1139DE;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 03/11] ALSA: pcm: oss: Prevent mmap while reading/writing
Date: Tue,  8 Dec 2026 15:21:44 +0100
Message-ID: <20261208142155.2730929-4-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208142155.2730929-1-tiwai@suse.de>
References: <20261208142155.2730929-1-tiwai@suse.de>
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
	NEURAL_HAM_SHORT(-0.20)[-0.999];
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
index a68bd53f872c..bee5bc03349a 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2949,12 +2949,17 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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
@@ -2993,6 +2998,7 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 
  unlock:
 	mutex_unlock(&runtime->oss.params_lock);
+	mutex_unlock(&runtime->oss.buffer_lock);
 	return err;
 }
 
-- 
2.53.0

