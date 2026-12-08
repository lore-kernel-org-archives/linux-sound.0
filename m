Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739723;
	b=vg4x5RkzJ9aF40iNt2P2q1bo32jwdGUwFrfgrsT1eifYdnhFjJGXvNlTRpJpoCwSXHVH
	 ggdos0N81J3b8LVy18nENrVhiW+AVnOoJrCwdvYtmvMIFAOmzqVplUCszJrdZVJgeoCHh
	 AF2mxH8hmYN9vU3x9V9Rwt4KV5TKo/kK8Eo+pwHh+NV1OSlzJX3egYNMKXwec0kxDau/G
	 b9EZMv4wqkZVZOqbu83y94EXva8OSSSR4FPv+BPqXHS+tCPBAHS2FKu7ytrdFBYkgJYA9
	 D9D5CJMB8jzdIZC5tJNjbButQmX8p6f/g4NYfXXogWLvMLqjyN0OdfG6SozFN/XZc7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739723;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=aS2HVl+T2ttHHIq/soXNr/v611pKuc5i8HnNOL4I39c=;
	b=iD3jKxyTtbBM7JQ0FdxJl7wOZB/6Zjmdif2TDTp12Oi1orHDDCc0ZoVMV77J1XAN/cAx
	 p9SF9lUEJ9QpGThn2AUDx1h3pf1cAhMAvESA4xPGSDWPoCdf4sTBs025jrmUFucIXqUlZ
	 1+JO/5bUiBhI4U6BqMW7ytx3JnvC6h8Z5InSg1Z50FEee0DMGc66L+1a3+WvemQmy1C5b
	 jc30E/SDMGci8xNMfWfpCelHNM6wfb5ps4Lk/+MbcGsduypoA1EXtFsc3W/PkboMdSTCF
	 HxZNSVGdSAcRamYJvcLHc8d/fklq8jt6c6nHAJugNO5NZ929DZjpIfziFT4W1ZHV3wg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IAl+IqOg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kiDHIQBm;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IAl+IqOg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kiDHIQBm;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD82C606A334
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD82C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IAl+IqOg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kiDHIQBm;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=IAl+IqOg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kiDHIQBm
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 446E220055;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aS2HVl+T2ttHHIq/soXNr/v611pKuc5i8HnNOL4I39c=;
	b=IAl+IqOgZTNEaGkJAe32eNaUKMtLLd3d1c/fEQrjrdSzX9yxXpTZJOdeCpd/TGoi2A4Cgs
	pkj3N2R99WAPHt1WtQXn2uyFaONZWf+ozjG+Wzq36gYhCUrH6NrSBRiGlgMWF+X+1B1yxZ
	rQYfBCFxlRGI85EULJM6k8tM8X038yM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aS2HVl+T2ttHHIq/soXNr/v611pKuc5i8HnNOL4I39c=;
	b=kiDHIQBmuXqnJZl79zZNegaMXIPhclz3gSJEbvxyIQq+CCSO+VEKwl8EjJmlYa0SPBnmY/
	aP78DTr6Bnnx1KAQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aS2HVl+T2ttHHIq/soXNr/v611pKuc5i8HnNOL4I39c=;
	b=IAl+IqOgZTNEaGkJAe32eNaUKMtLLd3d1c/fEQrjrdSzX9yxXpTZJOdeCpd/TGoi2A4Cgs
	pkj3N2R99WAPHt1WtQXn2uyFaONZWf+ozjG+Wzq36gYhCUrH6NrSBRiGlgMWF+X+1B1yxZ
	rQYfBCFxlRGI85EULJM6k8tM8X038yM=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aS2HVl+T2ttHHIq/soXNr/v611pKuc5i8HnNOL4I39c=;
	b=kiDHIQBmuXqnJZl79zZNegaMXIPhclz3gSJEbvxyIQq+CCSO+VEKwl8EjJmlYa0SPBnmY/
	aP78DTr6Bnnx1KAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1A3F3136A9;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T11
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:01 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 10/11] ALSA: pcm: oss: Temporarily unlock during readv/writev calls
Date: Tue,  8 Dec 2026 15:21:51 +0100
Message-ID: <20261208142155.2730929-11-tiwai@suse.de>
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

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
index 09a697291431..22d292f2c474 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1277,6 +1277,7 @@ snd_pcm_sframes_t snd_pcm_oss_read3(struct snd_pcm_substream *substream, char *p
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1293,7 +1294,9 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 			if (ret < 0)
 				break;
 		}
+		mutex_unlock(&runtime->oss.params_lock);
 		ret = snd_pcm_kernel_writev(substream, bufs, frames);
+		mutex_lock(&runtime->oss.params_lock);
 		if (ret != -EPIPE && ret != -ESTRPIPE)
 			break;
 
@@ -1307,6 +1310,7 @@ snd_pcm_sframes_t snd_pcm_oss_writev3(struct snd_pcm_substream *substream, void
 	
 snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void **bufs, snd_pcm_uframes_t frames)
 {
+	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_state_t state;
 	int ret;
 	while (1) {
@@ -1327,7 +1331,9 @@ snd_pcm_sframes_t snd_pcm_oss_readv3(struct snd_pcm_substream *substream, void *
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

