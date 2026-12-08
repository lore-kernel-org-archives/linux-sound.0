Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=ayvPucTAOmtoi2ZfTo0KHj9u7Lran1PL+2pwJz3/NsXPa42tpBtr/nJMSk3nn5A9wb6i
	 qhus4Ff4TZ/zxW0nyZM3i95I9UZfB/9pyExK02xH8emoxzQMyFldcLcqNPTBuPkV9emuZ
	 tHZJg5GVzbdrvtsj7uWCgoKPfcNGny1ECSdU6JLxjfKonU+9tE7evPzZv1UpPC29CO4fB
	 1vR2c2AS7LK9iW2j32nT3PpIkrrNzWQ8hp90Tp8kpyskg91Bbz1xP9oBf4vYNHu8Uc4td
	 oK5mDrM/Z37a8kLgMXqC6hpHEbgsrXCFUAYwFHzzdOQUWGS6x9bpbCx79RtmuIRVH0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=cp2nWponOh5gELCUBkrxxYuDqINYV63WX/29F2+5/fs=;
	b=UQ1ff7bzayWMPQcXO8MS2VL7fTkihWelugHQCdoDee+CatY9otZ08aiVyxG+7pLjuqjy
	 7cdg4EKiultJGQ8xStFJlBZAeC7vIakcfENigChxQSMB3idMyDr5LS84QNT55rqaKJUbl
	 FNBpfu9GrcskRCoxBrI0FR1lJEDpiVPvdqSJ9G5p7Vj7B+sMQwJljgrwWiYGWkkv8NJl9
	 2x4Vh+QA1bi83ZrXcOrsnOocxYuCpx9DMvnPY9x9Od5cz70xgwDCD28SiXYaH/46D6El1
	 cUpe0mot4FfsDMgrx4vH3kcdUz75bCbGQeamvwF7xGIAoVKnh1cTTLlsA8YNdgor2cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TKmGnZaQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=28xrkTQP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=02Jp2UJZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jgCLIG3j;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C87F606A681
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C87F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=TKmGnZaQ;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=28xrkTQP;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=02Jp2UJZ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=jgCLIG3j
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C498533794;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp2nWponOh5gELCUBkrxxYuDqINYV63WX/29F2+5/fs=;
	b=TKmGnZaQ07C91dQLmchZxksz/K4qgD2iVLKydBaDQCQZ05eTehCe+t+8wJe32ABkMCcpnt
	oxSMjAWRHGGtZSi6wdWHBeRphhwb+NCYbX/DUZ3DhxAur9SeZb6bkw33UgJDWUtrbQVCWM
	G6VGLFn+6ZpLAe2hIf5oubk8tODwrUA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp2nWponOh5gELCUBkrxxYuDqINYV63WX/29F2+5/fs=;
	b=28xrkTQP9QK2ZuhKAcCrPp4+HvRlRyLMjAR7qiTGOq5iShp8EYddyMnFZJ1VmuYdBDCkKj
	DmV0jEgngCFJpOCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=02Jp2UJZ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=jgCLIG3j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758585; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp2nWponOh5gELCUBkrxxYuDqINYV63WX/29F2+5/fs=;
	b=02Jp2UJZLFAZl2+1v8/HkUG7RupI9A7gu5yJtEvk1E/jRNMwBkxFtVOHJAfR8W8/Qhaf/3
	45jihGT9R/WAuupunsO/kdey80p57OTWlJL05oRbbMj+6hJd2AaRSG8fKM9ayr72rS/gKH
	zvICDTt3g5j6OLUsJRjN0sbueGJ8/9I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758585;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cp2nWponOh5gELCUBkrxxYuDqINYV63WX/29F2+5/fs=;
	b=jgCLIG3jMMacstuaoGAPk00GCgdgTPq5lA3CupHa/nrI3ccNSx576XqjmJ9F7f1xrtV7qR
	msrj74lJpA8IIKDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 4FC9D136E7;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 02/12] ALSA: pcm: oss: Disallow multiple mmaps
Date: Tue,  8 Dec 2026 20:36:11 +0100
Message-ID: <20261208193623.58899-3-tiwai@suse.de>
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
X-Rspamd-Queue-Id: C498533794
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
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
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
X-Spam-Score: -12.01

Currently PCM OSS emulation allows to mmap the same stream multiple
times, but this can lead to inconsistency as the mmapped size is kept
in runtime->oss.mmap_bytes.

Prohibit multiple mmaps for the same direction to avoid the potential
problem.  The mmap for different directions (i.e. once for each
playback and capture) is still permitted.

Since snd_pcm_oss_mmap() was the only user of
snd_pcm_oss_change_params() with the argument trylock=true, and we
moved the mutex lock into snd_pcm_oss_mmap(), the argument trylock
became superfluous.  So the argument was dropped and
mutex_lock_interruptible() is used always in
snd_pcm_oss_change_params(), instead.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 54 ++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 22 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index f69cdf0bc5df..ded3c10da7f7 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1096,16 +1096,12 @@ static int snd_pcm_oss_change_params_locked(struct snd_pcm_substream *substream)
 }
 
 /* this one takes the lock by itself */
-static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream,
-				     bool trylock)
+static int snd_pcm_oss_change_params(struct snd_pcm_substream *substream)
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	int err;
 
-	if (trylock) {
-		if (!(mutex_trylock(&runtime->oss.params_lock)))
-			return -EAGAIN;
-	} else if (mutex_lock_interruptible(&runtime->oss.params_lock))
+	if (mutex_lock_interruptible(&runtime->oss.params_lock))
 		return -ERESTARTSYS;
 
 	err = snd_pcm_oss_change_params_locked(substream);
@@ -1125,7 +1121,7 @@ static int snd_pcm_oss_get_active_substream(struct snd_pcm_oss_file *pcm_oss_fil
 		if (asubstream == NULL)
 			asubstream = substream;
 		if (substream->runtime->oss.params) {
-			err = snd_pcm_oss_change_params(substream, false);
+			err = snd_pcm_oss_change_params(substream);
 			if (err < 0)
 				return err;
 		}
@@ -1167,7 +1163,7 @@ static int snd_pcm_oss_make_ready(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2277,7 +2273,7 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 	runtime = substream->runtime;
 
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2941,27 +2937,39 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
 	else
 		return -EIO;
-	
+
+	/* use mutex_trylock() for params_lock for avoiding a deadlock
+	 * between mmap_lock and params_lock taken by
+	 * copy_from/to_user() in snd_pcm_oss_write/read()
+	 */
+	if (!mutex_trylock(&runtime->oss.params_lock))
+		return -EAGAIN;
+
+	if (atomic_read(&substream->mmap_count)) {
+		err = -EBUSY;
+		goto unlock;
+	}
+
 	if (runtime->oss.params) {
-		/* use mutex_trylock() for params_lock for avoiding a deadlock
-		 * between mmap_lock and params_lock taken by
-		 * copy_from/to_user() in snd_pcm_oss_write/read()
-		 */
-		err = snd_pcm_oss_change_params(substream, true);
+		err = snd_pcm_oss_change_params_locked(substream);
 		if (err < 0)
-			return err;
+			goto unlock;
 	}
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
-	if (runtime->oss.plugin_first != NULL)
-		return -EIO;
+	if (runtime->oss.plugin_first != NULL) {
+		err = -EIO;
+		goto unlock;
+	}
 #endif
 
-	if (area->vm_pgoff != 0)
-		return -EINVAL;
+	if (area->vm_pgoff != 0) {
+		err = -EINVAL;
+		goto unlock;
+	}
 
 	err = snd_pcm_mmap_data(substream, file, area);
 	if (err < 0)
-		return err;
+		goto unlock;
 	runtime->oss.mmap_bytes = area->vm_end - area->vm_start;
 	runtime->silence_threshold = 0;
 	runtime->silence_size = 0;
@@ -2972,7 +2980,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	/* In mmap mode we never stop */
 	runtime->stop_threshold = runtime->boundary;
 
-	return 0;
+ unlock:
+	mutex_unlock(&runtime->oss.params_lock);
+	return err;
 }
 
 #ifdef CONFIG_SND_VERBOSE_PROCFS
-- 
2.53.1

