Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657157;
	b=BjHkTE5WI3+oX2hYrDmIgZ35SAIyibHDmU2WAmfbaZ+2CiKZeD4+a7cbkFky0RgC3SUd
	 YkAYvLt+4vdTYtKqQfIw0L5XmNe6A9bJDD6sdg5Lh6VIxvv/i/g6/xx/mqI0CkxZr07fd
	 K8sUElJSdaDwF3JjrViuVq4QOLjljzlhuigd1Enq+dmveE5ctjDG4LdoBsqUxlwg21bza
	 dBllsCNZIsx1TiPZJBnhjPrZpoE+lEg3wn3JLFtoXly+9LMCl0mf9UtgJ8s+IyhWBYDuk
	 1TQtN/YT6AzhjaJZQ5sV357MAZ+jZIbTfVdu5/uBQcp+Kh80ecKBT5WGBuQM3zoZxBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657157;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=L6lBQJ26pJRa3mJ9JzEw+aTosQ3ZntAFcrrCv39AIb0=;
	b=oG5vY8U8DAwL2j/sUiXeaLw3dxh8obgnWmMITGEeuMXQ0htfkcrEIXX6QyL4ugXRIh81
	 vxnyKWJg+1213PapyyX4zgT9GRlFvxmT+b6cVoizCSAauI65Dm7Yv+xst9CCPRj43m5vM
	 Smus4DtcbW2enVE7klkwIyZsokXTfPkA2gT06oU9baCNiP3aHc6eH1a7fKiWyzFCnlbsm
	 MXi121wot4NphTJOnl6gWPg+LxE3LduDZ1Dkbw6ucnfG5+b2j8bo0VawWlRPj6mo5cZlK
	 KRHpgahj7cSfijzcVjnUDZsUfu+0zH2kCEUycEbnme7DsHnHLuQk0I3Fqq+oaZHUDPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=to7h1XWS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CNcFg0jo;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=to7h1XWS;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CNcFg0jo;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9942B606A69F
	for <linux-sound@vger.kernel.org>; Mon,  7 Dec 2026 15:25:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9942B606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=to7h1XWS;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CNcFg0jo;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=to7h1XWS;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=CNcFg0jo
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 4B3781FE91;
	Mon,  7 Dec 2026 15:25:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L6lBQJ26pJRa3mJ9JzEw+aTosQ3ZntAFcrrCv39AIb0=;
	b=to7h1XWSi2Kw20H+fpzzcq2UV9Eu3eP7nGGtJ36rTZrF+qcEX0DdDG3nJf+SZ0/SXmyV0T
	hh/L2a43/U+X/D1BneJM4A4xmclz2TFtgVvDBblH01SbPmRaZKrziDX1Nxl06/tFZHhpBv
	aJFftcB5BklS/ygNYfivZkHdCJCavuE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L6lBQJ26pJRa3mJ9JzEw+aTosQ3ZntAFcrrCv39AIb0=;
	b=CNcFg0joRj2/U/3szs8z7Lz9TEotRhGRmHmITTfIh9qR0k6l8wQ8OKVKNjyb11hDhoIuIT
	2AkUwsAaHIRd9NBA==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796657150; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L6lBQJ26pJRa3mJ9JzEw+aTosQ3ZntAFcrrCv39AIb0=;
	b=to7h1XWSi2Kw20H+fpzzcq2UV9Eu3eP7nGGtJ36rTZrF+qcEX0DdDG3nJf+SZ0/SXmyV0T
	hh/L2a43/U+X/D1BneJM4A4xmclz2TFtgVvDBblH01SbPmRaZKrziDX1Nxl06/tFZHhpBv
	aJFftcB5BklS/ygNYfivZkHdCJCavuE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796657150;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=L6lBQJ26pJRa3mJ9JzEw+aTosQ3ZntAFcrrCv39AIb0=;
	b=CNcFg0joRj2/U/3szs8z7Lz9TEotRhGRmHmITTfIh9qR0k6l8wQ8OKVKNjyb11hDhoIuIT
	2AkUwsAaHIRd9NBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C1AF7137EB;
	Mon,  7 Dec 2026 15:25:49 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id oaXCNvvPFmstJAAAD6G6ig:T13
	(envelope-from <tiwai@suse.de>); Mon, 07 Dec 2026 15:25:49 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v3 12/12] ALSA: pcm: oss: Fix locking in snd_pcm_oss_sync() around writing out
Date: Mon,  7 Dec 2026 16:25:40 +0100
Message-ID: <20261207152546.2367344-13-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207152546.2367344-1-tiwai@suse.de>
References: <20261207152546.2367344-1-tiwai@suse.de>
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
 sound/core/oss/pcm_oss.c | 28 +++++++++++++++++-----------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 44aab7387c7e..a22a7eb58dbd 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1703,7 +1703,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 	struct snd_pcm_runtime *runtime;
 	snd_pcm_format_t format;
 	unsigned long width;
-	size_t size;
+	size_t size = 0;
 
 	substream = pcm_oss_file->streams[SNDRV_PCM_STREAM_PLAYBACK];
 	if (substream != NULL) {
@@ -1711,10 +1711,13 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		atomic_inc(&runtime->oss.rw_ref);
 		mutex_lock(&runtime->oss.params_lock);
 		if (atomic_read(&substream->mmap_count))
-			goto unlock;
+			goto unlock_params;
 		err = snd_pcm_oss_make_ready_locked(substream);
 		if (err < 0)
-			goto unlock;
+			goto unlock_params;
+		err = snd_pcm_buffer_access_get(runtime);
+		if (err < 0)
+			goto unlock_params;
 		format = snd_pcm_oss_format_from(runtime->oss.format);
 		width = snd_pcm_format_physical_width(format);
 		if (runtime->oss.buffer_used > 0) {
@@ -1745,17 +1748,17 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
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
 				snd_pcm_lib_write(substream, NULL, size);
 			else if (runtime->access == SNDRV_PCM_ACCESS_RW_NONINTERLEAVED)
 				snd_pcm_lib_writev(substream, NULL, size);
 		}
-unlock:
-		mutex_unlock(&runtime->oss.params_lock);
-		if (err < 0)
-			goto error;
+
 		/*
 		 * finish sync: drain the buffer
 		 */
@@ -1763,12 +1766,15 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		substream->f_flags &= ~O_NONBLOCK;
 		err = snd_pcm_kernel_ioctl(substream, SNDRV_PCM_IOCTL_DRAIN, NULL);
 		substream->f_flags = saved_f_flags;
-		if (err < 0)
-			goto error;
 		mutex_lock(&runtime->oss.params_lock);
+		if (err < 0)
+			goto unlock;
 		runtime->oss.prepare = 1;
+
+unlock:
+		snd_pcm_buffer_access_put(runtime);
+unlock_params:
 		mutex_unlock(&runtime->oss.params_lock);
-error:
 		atomic_dec(&runtime->oss.rw_ref);
 		if (err < 0)
 			return err;
-- 
2.53.0

