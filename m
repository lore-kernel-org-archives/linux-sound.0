Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=Z6RxUGLh+VHgaGnkgygw5q6sjqTT+5RyCoJj5cL5prmVWKltYOESh5+3cTvrx41X9AFi
	 yHUiapQs7d+UOKN2rL9wXXMFxrIgqypEdbMh6+QzX9IQ8KSRggRVHkW+p1RNQeJoN2GdI
	 F0m4CNr1RslX1GYe03lDfpDkwat4Lb6/FbOnuNQx7iy1cIUzmRO19UcMIghrPi34E/mOr
	 3FMMac457MbmsIQcb3VVhRiw+3soYf1fx3bLju1JcI1jc3Yp3fBFgJmqwPRFT/3GB2rex
	 nCQ+4IJrLWmPQAUVXaSI2BY99zyxD4rJjlcY/JKYED6T9pNoLnyn/D65Ledx1olqjHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=mvbMxlPkFiek6ByW8/p6jfp9Rm9LFEqoeKWEdeGOGQo=;
	b=ji9tNP1Bdp4kFAuIX6wXRlXHtPxfF1hJYZpzuYE4+afTvdTEc2MrDCHmjMPf9K6UVPwr
	 XGBIB4m/ZGmBgcoYfri8JC6MU9seUl387YJ13jaXWNtPO+BYmus2mUnE+65uzTwt39cNB
	 Z4DgnLl48sZ7nm6lR82M4Ne5rISEdRwygxxF8f0e9AvOEgKQIFbG86rn051+NMAOKu56Z
	 gpV66wkFB2dVHbQ3q21wS3d6U2Lx2G/4Gibco6VRu+kE5GQPKX9pQNQdUC8Dsr4lDXZL3
	 nEhSoT5D751ZegeuSMXxwRHtREHMlOBXVYM4/w8q5M40UH8bNUmBSFfRI+yloE41iTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VrYPbDYB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3hrlOkjj;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VrYPbDYB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3hrlOkjj;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51520606A31F
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51520606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VrYPbDYB;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3hrlOkjj;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=VrYPbDYB;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=3hrlOkjj
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 73CDE20C0D;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mvbMxlPkFiek6ByW8/p6jfp9Rm9LFEqoeKWEdeGOGQo=;
	b=VrYPbDYBXG8W6yKXfWsh8ql/M5V7bcLx23dqcN3g21dCn7pUTClQbCPo0zFJmeunXQlJ8V
	QEN4ZLZ0FWizhYajiS5WudpJ6mswb/dWFGohRKNrbzerKn0jLOE/SgCLqH+15q0X/XMOjN
	GKb3GenUoW6/AqUvXV1Lc+iz/QfIX1I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mvbMxlPkFiek6ByW8/p6jfp9Rm9LFEqoeKWEdeGOGQo=;
	b=3hrlOkjj1/jAdhq2bcBEWGAqfaSN9zcmlOhQLMSbYFksFAmM9+6ZuHh5eLhnbV+PrOVRBF
	MeewtLpe2f4Ui6Ag==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578456; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mvbMxlPkFiek6ByW8/p6jfp9Rm9LFEqoeKWEdeGOGQo=;
	b=VrYPbDYBXG8W6yKXfWsh8ql/M5V7bcLx23dqcN3g21dCn7pUTClQbCPo0zFJmeunXQlJ8V
	QEN4ZLZ0FWizhYajiS5WudpJ6mswb/dWFGohRKNrbzerKn0jLOE/SgCLqH+15q0X/XMOjN
	GKb3GenUoW6/AqUvXV1Lc+iz/QfIX1I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578456;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=mvbMxlPkFiek6ByW8/p6jfp9Rm9LFEqoeKWEdeGOGQo=;
	b=3hrlOkjj1/jAdhq2bcBEWGAqfaSN9zcmlOhQLMSbYFksFAmM9+6ZuHh5eLhnbV+PrOVRBF
	MeewtLpe2f4Ui6Ag==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2949813532;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T2
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 1/7] ALSA: pcm: oss: Disallow multiple mmaps
Date: Sun,  6 Dec 2026 18:34:03 +0100
Message-ID: <20261206173412.2111488-2-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173412.2111488-1-tiwai@suse.de>
References: <20261206173412.2111488-1-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.de:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80

Currently PCM OSS emulation allows to mmap the same stream multiple
times, but this can lead to inconsistency as the mmapped size is kept
in runtime->oss.mmap_bytes.

Prohibit multiple mmaps for the same direction to avoid the potential
problem.  The mmap for different directions (i.e. once for each
playback and capture) is still permitted.

snd_pcm_oss_mmap() was the only user of snd_pcm_oss_change_params()
with the argument trylock=true, and we moved the mutex lock into
snd_pcm_oss_mmap(), the argument trylock became superfluous.  So the
argument was dropped and mutex_lock_interruptible() is used always in
snd_pcm_oss_change_params(), instead.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 54 ++++++++++++++++++++++++----------------
 1 file changed, 32 insertions(+), 22 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 35a5fa67d6f9..b8b44faeeeb6 100644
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
@@ -1171,7 +1167,7 @@ static int snd_pcm_oss_make_ready(struct snd_pcm_substream *substream)
 
 	runtime = substream->runtime;
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2286,7 +2282,7 @@ static int snd_pcm_oss_get_space(struct snd_pcm_oss_file *pcm_oss_file, int stre
 	runtime = substream->runtime;
 
 	if (runtime->oss.params) {
-		err = snd_pcm_oss_change_params(substream, false);
+		err = snd_pcm_oss_change_params(substream);
 		if (err < 0)
 			return err;
 	}
@@ -2936,27 +2932,39 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
 	else
 		return -EIO;
-	
+
+	/* use mutex_trylock() for params_lock for avoiding a deadlock
+	 * between mmap_lock and params_lock taken by
+	 * copy_from/to_user() in snd_pcm_oss_write/read()
+	 */
+	if (!(mutex_trylock(&runtime->oss.params_lock)))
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
@@ -2967,7 +2975,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	/* In mmap mode we never stop */
 	runtime->stop_threshold = runtime->boundary;
 
-	return 0;
+ unlock:
+	mutex_unlock(&runtime->oss.params_lock);
+	return err;
 }
 
 #ifdef CONFIG_SND_VERBOSE_PROCFS
-- 
2.53.0

