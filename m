Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980942;
	b=cFM61nP+6QxOtRhST45tFJkTWxgqBI0Q9WLlGz70nOdkfr2rrutUQxor6CZySS5W0h/8
	 lqmYvLdIu7OZcFod+SZ+2PqP4DhLfhbtKZQ3hcFsCcnzgZcZ6cH1vfjmQf1krKFkSjwl9
	 08i20RkvX5jxMCntn/iyOBRPYCEpSXVx6O+CskeORT5xnKaLkbN7jDm6UgYpjb0hpzTEz
	 4xhVp8zHLVcxpeGSsDylKX/MRZA0PYxbJ4tQ1/TdpEWpYKjXgrPIzpxlfgbAMq+dzj9MI
	 EbsJ5PZhuWvRKeY+sFJNwhpLICBPHTh7rpzX7VRGy5g8l/Ii+Oe4ws8PaDflfR2dDkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980942;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Spam-Flag:
	 X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=arHrFA50rmEaTJ3BakhjqdKNbgBqNq5tgYdfLmAr38s=;
	b=ULFzyCEC4eZBwFB7/kh/Y9RHpI24MSWrAbosw0fzaxDgqr9XT0qInu0ejxUPCtyVmUUq
	 UadY6ZxtxOP5mvuCHwm5VTJJo65kIok5XJ1Ysb4cm1DoNYQ+SFw/74P+VVppyUVjK5tMl
	 29NZUFGFI7wk7euX8c+xZxd656iYc29Ls+rL8QPl/TIwAadgp/v9ku40sjHgMSzJJb8N2
	 +eCbjWI+dLwJddqNI3Z7Jph2bnSjssJXg0kFY8xzoYWTzw8nRgWdgodXtYgFOHjLa7DAJ
	 5KnJMlm8U+ZVMZvNyNKlWri+t8ufytgvetwMX91whoEA7ezYYaK/8s4OqdZeJ9oLTwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="RM/dprHs";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lrxxTXAg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=s3esfvI3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XMeP7oUX;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517DF606A31D
	for <linux-sound@vger.kernel.org>; Fri, 11 Dec 2026 09:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 517DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=RM/dprHs;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=lrxxTXAg;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=s3esfvI3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=XMeP7oUX
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 5A0681FB0D;
	Fri, 11 Dec 2026 09:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796980940; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=arHrFA50rmEaTJ3BakhjqdKNbgBqNq5tgYdfLmAr38s=;
	b=RM/dprHsgWmjdFKmOi0tRlS3Prl6nhYXAKpA8pCRLqxAIHlQZ5NObs+GVwRzQ1upcuZNPa
	+XXe+GphbXO7W0U0I/ZwuF3UB/ZSnu+H870r24n1gjYt3s88LcRTyB2qJ7AU5uY0bt5JUp
	aGM6AqVrMrBiCys5XNLyJiQHLTnsGSs=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796980940;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=arHrFA50rmEaTJ3BakhjqdKNbgBqNq5tgYdfLmAr38s=;
	b=lrxxTXAggU54/7q7KLkQc7pZHIER4a6O0lyI/D8NdHQCkc8o0P+ascsUjmFWdulU6xFYx9
	juvnnyPsiB8JX5Aw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796980939; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=arHrFA50rmEaTJ3BakhjqdKNbgBqNq5tgYdfLmAr38s=;
	b=s3esfvI358czidpu8NcqqsbhM2EbGst8Em+IEiCTEE4N7QouLLJxyZHVWDrpLXGSIq36ot
	Bhab4x7quVspObpLr7lEJJ8ZpEq7E2h5WWPf6iWc4fgTpBvFJD2TnuWZRb7EeObl0QJIi9
	snox78pZmkDFqemYXcgzgZJBPmnNGqc=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796980939;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=arHrFA50rmEaTJ3BakhjqdKNbgBqNq5tgYdfLmAr38s=;
	b=XMeP7oUXhhRfIH/9pnC9qXD+/DFqsV4HLO5WEMNW84AgqFnzjLLndKTR0sZVTThdnrwQup
	GMWemHg6JOVbWwDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2099313533;
	Fri, 11 Dec 2026 09:22:19 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id aJLlOcrAG2uCNwAAD6G6ig
	(envelope-from <tiwai@suse.de>); Fri, 11 Dec 2026 09:22:19 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH] ALSA: pcm: oss: Fix inconsistent runtime->oss.period_ptr
Date: Fri, 11 Dec 2026 10:22:15 +0100
Message-ID: <20261211092217.1380463-1-tiwai@suse.de>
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
X-Spam-Flag: NO
X-Spam-Score: -11.80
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
X-Spam-Level: 

Although we cover races among several cases, snd_pcm_oss_set_trigger()
and snd_pcm_oss_post() can be still issued during the temporary unlock
of params_lock during read/write, and this can reset oss.period_ptr and
oss.buffer_used unexpectedly.  For covering this race, increment
oss.reset_count appropriately at the places where oss.prepare is
changed, so that the callers (snd_pcm_oss_read2() and *_write2()) can
check any inconsistency beforehand.

Fixes: 2b094fbc9db6 ("ALSA: pcm: oss: Temporarily unlock during readv/writev calls")
Fixes: 88d55962c727 ("ALSA: pcm: oss: Don't process after reset")
Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-257460@kernel.org
Closes: https://lore.kernel.org/sashiko-outbox-257629@kernel.org
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 906a59b55088..e6329d02b995 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1146,6 +1146,7 @@ static int snd_pcm_oss_prepare(struct snd_pcm_substream *substream)
 	runtime->oss.prev_hw_ptr_period = 0;
 	runtime->oss.period_ptr = 0;
 	runtime->oss.buffer_used = 0;
+	runtime->oss.reset_count++;
 
 	return 0;
 }
@@ -2114,6 +2115,7 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			runtime->start_threshold = runtime->boundary;
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
+			runtime->oss.reset_count++;
 		}
 
 		err = snd_pcm_kernel_ioctl(psubstream, cmd, NULL);
@@ -2138,6 +2140,7 @@ static int snd_pcm_oss_set_trigger(struct snd_pcm_oss_file *pcm_oss_file, int tr
 			runtime->start_threshold = runtime->boundary;
 			cmd = SNDRV_PCM_IOCTL_DROP;
 			runtime->oss.prepare = 1;
+			runtime->oss.reset_count++;
 		}
 
 		err = snd_pcm_kernel_ioctl(csubstream, cmd, NULL);

base-commit: ad0d75422cd55b023025d1ab30000c152a1848ea
-- 
2.53.1

