Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758593;
	b=0KC2NnBQCjeLONfyXP1EggpWB0ARstmEywwNIyAUDTuN96fPkJ8z5yJQ/ay1AUTV3sQ5
	 MKBOtEUSB8BaG+kWHYT1XpEnVqsyUNWoZlOaUN1k5YRovZyI2JuJCyGYXTGCZj7h7IGBm
	 QkYuVdt5JmYE7/kJVT3RwF+O1b/mRR+XIrVEfurXRYrIAEIAD4156pEuZdRioYFZqsGWi
	 c+njxq3iAi3N24p6bACj33u5u0LPeMvPmC2URDxxNmDmlp+kCuyKRvp3yiCoqTl1DhvZC
	 1RX+7e2QJabg2+O/UsMEsxxl9VTfnmn46v+mFiyY0m1z9RhaHiK+2BBIc/wRMkDfXuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758593;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=U/5dFb9wytH3eaPFrrP8Z1ue3xEPPxmA5Q2K2Xvch1o=;
	b=LXoa+3nu4jOyX7RfMTUCqjRL6B4y+AZXGqXJuykOzCFiYJj1YVb5wbiIYrsxYn2hMsL3
	 CBeD+sejsJoaXLvN3w797thUC8Z30IC6okUtyA/Dm6QyFWC9jsU7OaRGAeBWLKvcuBFzw
	 oIPe+TPQiehbVtB5hP3eku6MCTz52GYrpclc3CAiHDwtH5LBs1DbOyK7Kdx3HpREuhRHG
	 7hleilioqP4U6SAUCSL0cUH2oIr9BZS3F1MYYHI8iUFaSDr/wXj7VuwNBPvbBzJRcU74t
	 tslApFsPlxBel5LSzWRGAC2oxvzPDQG182bQoUUqMUmRKwWaGVAQ/k0D2nllxCxvp8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cZqZtLeU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GuX5hRjF;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cZqZtLeU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GuX5hRjF;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C3B606A33A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0C3B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cZqZtLeU;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GuX5hRjF;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=cZqZtLeU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=GuX5hRjF
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 0E802337A2;
	Tue,  8 Dec 2026 19:36:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U/5dFb9wytH3eaPFrrP8Z1ue3xEPPxmA5Q2K2Xvch1o=;
	b=cZqZtLeUKE2tMxcwKx9Jqo7KZ0BN1Z4o2x/eyZPM8WoDp+Rw5YVN71NTvJQBICFJxbfrC1
	XUbvhVW5dWQgy3uRv5hkQWh2OkaBcp2rAQxqC6qRv3fn0LjbjUqq1m3qM4G7+rlpjZLh3Y
	x6n05dieh5v7ByN/ipnyzCgUWBNS/Mw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U/5dFb9wytH3eaPFrrP8Z1ue3xEPPxmA5Q2K2Xvch1o=;
	b=GuX5hRjFCk+6qsmqYOVbHWGZ/w9RyKyJm8+dSIsmRSdDI0+s2bLDUZguXNsbKCFlnugpyH
	u5K9wVOo3kDsyyCA==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758587; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U/5dFb9wytH3eaPFrrP8Z1ue3xEPPxmA5Q2K2Xvch1o=;
	b=cZqZtLeUKE2tMxcwKx9Jqo7KZ0BN1Z4o2x/eyZPM8WoDp+Rw5YVN71NTvJQBICFJxbfrC1
	XUbvhVW5dWQgy3uRv5hkQWh2OkaBcp2rAQxqC6qRv3fn0LjbjUqq1m3qM4G7+rlpjZLh3Y
	x6n05dieh5v7ByN/ipnyzCgUWBNS/Mw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758587;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=U/5dFb9wytH3eaPFrrP8Z1ue3xEPPxmA5Q2K2Xvch1o=;
	b=GuX5hRjFCk+6qsmqYOVbHWGZ/w9RyKyJm8+dSIsmRSdDI0+s2bLDUZguXNsbKCFlnugpyH
	u5K9wVOo3kDsyyCA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id AB343136A9;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T13
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:26 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 12/12] ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
Date: Tue,  8 Dec 2026 20:36:21 +0100
Message-ID: <20261208193623.58899-13-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

snd_pcm_oss_sync() performs snd_pcm_lib_write() and
snd_pcm_lib_writev() for writing out the pending data, and this could
lead to a potential deadlock like other writers.

Protect the buffer access while the whole sync operation for playback,
and unlock before the snd_pcm_lib_write*() calls properly.

Move those writes to outside the locking, too.

Reported-by: sashiko-bot@kernel.org
Link: https://lore.kernel.org/sashiko-outbox-252459@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 31 ++++++++++++++++++-------------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 9814a5bc45ab..5d48310c74aa 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1645,7 +1645,8 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	struct snd_pcm_runtime *runtime;
 	snd_pcm_format_t format;
 	unsigned long width;
-	size_t size;
+	int result = 0;
+	size_t size = 0;
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
@@ -1654,7 +1655,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 			return -ERESTARTSYS;
 		mutex_lock(&runtime->oss.params_lock);
 		if (atomic_read(&substream->mmap_count))
-			goto unlock;
+			goto drain;
 		err = snd_pcm_oss_make_ready_locked(substream);
 		if (err < 0)
 			goto unlock;
@@ -1688,34 +1689,37 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		 * Fill the remain portion of ALSA period with zeros.
 		 */
 		size = runtime->control->appl_ptr % runtime->period_size;
-		if (size > 0) {
+		if (size > 0)
 			size = runtime->period_size - size;
+		mutex_unlock(&runtime->oss.params_lock);
+
+		if (size > 0) {
 			if (runtime->access == SNDRV_PCM_ACCESS_RW_INTERLEAVED)
 				snd_pcm_lib_get_and_xfer(substream, NULL, true, size, false);
 			else if (runtime->access == SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
 				snd_pcm_lib_get_and_xfer(substream, NULL, false, size, false);
 		}
-unlock:
-		mutex_unlock(&runtime->oss.params_lock);
-		if (err < 0)
-			goto error;
+
 		/*
 		 * finish sync: drain the buffer
 		 */
+		mutex_lock(&runtime->oss.params_lock);
+drain:
 		saved_f_flags = substream->f_flags;
 		substream->f_flags &= ~O_NONBLOCK;
+		mutex_unlock(&runtime->oss.params_lock);
 		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
+		mutex_lock(&runtime->oss.params_lock);
 		substream->f_flags = saved_f_flags;
 		if (err < 0)
-			goto error;
-		mutex_lock(&runtime->oss.params_lock);
+			goto unlock;
 		runtime->oss.prepare = 1;
 		runtime->oss.reset_count++;
+
+unlock:
 		mutex_unlock(&runtime->oss.params_lock);
-error:
 		mutex_unlock(&runtime->oss.buffer_lock);
-		if (err < 0)
-			return err;
+		result = err;
 	}
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_CAPTURE];
@@ -1732,7 +1736,8 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		runtime->oss.prepare = 1;
 		runtime->oss.reset_count++;
 	}
-	return 0;
+
+	return result;
 }
 
 static int snd_pcm_oss_set_rate(struct snd_pcm_oss_file *pcm_oss_file, int rate)
-- 
2.53.1

