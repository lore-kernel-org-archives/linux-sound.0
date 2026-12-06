Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796578459;
	b=cgIhdsND2HjYjyvcYqAYtxPBd2wfTVqMgVpFb2XfwpNmk8X5JlX2uBTtEzWDilAuH8et
	 vWXANzGfBk1bltvGyyUIYjon0ptBIexWKg2DySwRFXXfsK0ZCWgTuzO2hTHGA+sVr9FpZ
	 1JXRJ3Oh3FAzw6qGBZR9+7FRYiJYOsyHRkU0Rgrc1xSC9VcXWuFdSLXuWHU2lPCmweOAI
	 FdqLESxHLCTIvh6jAH7RqY6Pb5NA+c2LTVk1cgLbs/jCJXritLlkYKqoTah1kTwI5Tg7i
	 CLrkN+PKyU6JM5FAIE73a4xd3+KSuFb4esdrI+3Pb4rO9e/eJatp7vxmmxK2Yr+0F1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578459;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Level:X-Spamd-Result:
	 X-Spam-Score;
	bh=vCbK6rbVCTCmwwAoH1HL7lIwV18rt9oV1lv1OnlaFQI=;
	b=aWNIO5w0Ofvad1/IR4Ku0d3r4++VELCRwl0/naN2toa8+FRgNW0PAVThSCkt2uOfVM2L
	 J42/b3CCoBv67LyOSHrVt/hjRvQc7skS/dgxaw6GqOWEtAeXWPwDfW2KiECFM4gR0HrUv
	 nJ/hXMncHYGx7i9d5XCY3pQOw988QcwMosZ3bshzOc44BPbiKgYUNFRS7XPPlJNsaL6yv
	 SLJk06bb63r820YdBCvF3PSKM4sWGkb6yoCfbFo2PWqwLYz8f8vcbYdU4rtFuo8LrS5DF
	 Fn+WjzQkVr3DrM3lR9EELQojc6FRewEln3NNOQAaaNBCrrBwA5Hnhm0S/+t1zEmQopA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qaItcFMx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B3LJIkJK;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qaItcFMx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B3LJIkJK;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEC5606A330
	for <linux-sound@vger.kernel.org>; Sun,  6 Dec 2026 17:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BEC5606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qaItcFMx;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B3LJIkJK;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qaItcFMx;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=B3LJIkJK
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 09E8B20C5E;
	Sun,  6 Dec 2026 17:34:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578457; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vCbK6rbVCTCmwwAoH1HL7lIwV18rt9oV1lv1OnlaFQI=;
	b=qaItcFMx+N0iyRfpx/xdRicntWWFb+r5M25JR9II2d5cJu9YPD58bM2da1PFgpqJLnaqCF
	OFpeknfgj1ZXXg/d0+LsmkkoR6FXgSr3CwDtmJNeRbOKCikJmgaspJT0wZFACRW0g8kpSW
	DcbMdf21MTBarNoi1a46/BHgdg+Qyrk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578457;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vCbK6rbVCTCmwwAoH1HL7lIwV18rt9oV1lv1OnlaFQI=;
	b=B3LJIkJKvu6ASwV1vt5WBQauEDyCd7JbvPcWE5Nz3EMo8PvjICpfXEVzLvt0es9cKo5AzK
	5US0e4C4RSPCFBDw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796578457; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vCbK6rbVCTCmwwAoH1HL7lIwV18rt9oV1lv1OnlaFQI=;
	b=qaItcFMx+N0iyRfpx/xdRicntWWFb+r5M25JR9II2d5cJu9YPD58bM2da1PFgpqJLnaqCF
	OFpeknfgj1ZXXg/d0+LsmkkoR6FXgSr3CwDtmJNeRbOKCikJmgaspJT0wZFACRW0g8kpSW
	DcbMdf21MTBarNoi1a46/BHgdg+Qyrk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796578457;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=vCbK6rbVCTCmwwAoH1HL7lIwV18rt9oV1lv1OnlaFQI=;
	b=B3LJIkJKvu6ASwV1vt5WBQauEDyCd7JbvPcWE5Nz3EMo8PvjICpfXEVzLvt0es9cKo5AzK
	5US0e4C4RSPCFBDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C48EB136E6;
	Sun,  6 Dec 2026 17:34:16 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id VyAjNJecFWtFeQAAD6G6ig:T7
	(envelope-from <tiwai@suse.de>); Sun, 06 Dec 2026 17:34:16 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v2 6/7] ALSA: pcm: oss: Temporarily unlock during readv/writev calls
Date: Sun,  6 Dec 2026 18:34:08 +0100
Message-ID: <20261206173412.2111488-7-tiwai@suse.de>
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
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_DN_NONE(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo]
X-Spam-Score: -11.80

snd_pcm_oss_readv3() and *_writev3() invoke snd_pcm_kernel_readv() and
*_writev() functions, respectively, but they don't do unlock
oss.params_lock unlike snd_pcm_oss_read3() and *_write3().  This might
lead to potential deadlocks.

Do unlock temporarily around the calls of snd_pcm_kernel_readv() and
*_writev().

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index bc801993eb82..2b660afe8d16 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1276,6 +1276,7 @@ snd_pcm_sframes_t snd_pcm_oss_read3(struct snd_pcm_substream *substream, char *p
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1292,7 +1293,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_writev(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 
@@ -1306,6 +1309,7 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 	
 snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1326,7 +1330,9 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void *
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_readv(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 	}
-- 
2.53.0

