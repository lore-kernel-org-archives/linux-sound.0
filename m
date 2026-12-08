Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=1ojv2DUawWxzDRUfZYUXPJDMbCGJdaM93M/eVkfU/ulb/8xKmxn8wlm4ulfzX0LIMdjy
	 SG6Z6vezPeDQVArz5O8fPR8ifNzeKeE9hjqGBF0ppT0uKoBlXiW+vTwG/VV/BExG8j575
	 TyYIP2xlFBExC8VEQxqctkt4ThMd3z8okyzPHLn/5/8HXzTNkDvBmQOYz3jkupqp+qcTH
	 LpRjKwViBEE7BsWDBpjlaLGoYSLCs419EfkhGDs1hVvR2D6iM7YDvNybExSIPhc5GF4yk
	 MeQMY/KwmIc0XhH/1cEDz7IjU+r1GcFIgk/Y+UJL7Qc7lW9udnoUKKfvEEHXTawj5UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=9vi6TQ49dSgd5LVfHXK2R0mOq64UBSyzXJfHrEjuE2c=;
	b=E3WvgkG+Dp0ZS9B3+i4NF94Guq0A5ggW4RoKqIb8eSpnvRRld3LcChv+jit36KPlCUnZ
	 CvZ6v8u3U1BITsDkylhq7bcYzFLuHmO7WBVBwsWwDQip6SXocHNFUo09ke2oS5T7VQJhr
	 VcErgRoVq/c/FPgor8D5nXpXjVPCVxhX9jsj7NMJml9dzGGp5EzBuWNCnkBtzPqzpNKMW
	 na9QOgp0/xQ0zNt9EI7WsvaT+izz+nscpwklCmXWDDddketbTIuNAgUT7IFXvqSlWdEui
	 hncclCRJzhaqkCI4rBDKbxZPAcHYNw40zjQm+EaG+CI3Vd6LFUeiY+ObogkOvzVpCNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FqupSKyc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="W/hUtJS1";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FqupSKyc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="W/hUtJS1";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53A7C606A33A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53A7C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FqupSKyc;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W/hUtJS1;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FqupSKyc;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W/hUtJS1
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id D42B31FD9F;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9vi6TQ49dSgd5LVfHXK2R0mOq64UBSyzXJfHrEjuE2c=;
	b=FqupSKycFISHLS4eR8SRqToD3Q1lOAlRusmGPwVblNvQ4EFJ87UiAJxo8+7yV+vkkgP4SG
	iP9CF+SalYXpmWoYVmbP5d86QdAqJZdQKT4yLhXBVpANT2AnAWtOfjUPvNi5clI5oYRGA5
	OnbDuM4/kVkOO8f/YkEnWgORK1tD/W8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9vi6TQ49dSgd5LVfHXK2R0mOq64UBSyzXJfHrEjuE2c=;
	b=W/hUtJS1T1NBiR0YRtJaicJmH13kRNqQdAGBAlW9GzCe+0XUBA6ZRQQ/ECZXm1qjamt9SI
	8q6/bDO0XXVlHxBQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9vi6TQ49dSgd5LVfHXK2R0mOq64UBSyzXJfHrEjuE2c=;
	b=FqupSKycFISHLS4eR8SRqToD3Q1lOAlRusmGPwVblNvQ4EFJ87UiAJxo8+7yV+vkkgP4SG
	iP9CF+SalYXpmWoYVmbP5d86QdAqJZdQKT4yLhXBVpANT2AnAWtOfjUPvNi5clI5oYRGA5
	OnbDuM4/kVkOO8f/YkEnWgORK1tD/W8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9vi6TQ49dSgd5LVfHXK2R0mOq64UBSyzXJfHrEjuE2c=;
	b=W/hUtJS1T1NBiR0YRtJaicJmH13kRNqQdAGBAlW9GzCe+0XUBA6ZRQQ/ECZXm1qjamt9SI
	8q6/bDO0XXVlHxBQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id DB7A813A01;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T7
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 06/12] ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
Date: Tue,  8 Dec 2026 20:36:15 +0100
Message-ID: <20261208193623.58899-7-tiwai@suse.de>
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
X-Spam-Level: 
X-Spam-Flag: NO

PCM OSS layer sets DSP_CAP_MMAP bit unconditionally for now, but this
should have been advertised only when the mmap is supported by the
hardware driver.  Clear the flag if runtime->info doesn't tell the
capabilities.

Also, add the sanity check of SNDRV_PCM_INFO_MMAP, too.  It's not
always guaranteed that SNDRV_PMC_INFO_MMAP is set together with
SNDRV_PCM_INFO_MMAP_VALID.

This can't be a perfect check (and it's almost impossible to get the
perfect mmap capability check at the early open phase due to the
design of hw_params), so it's seen as a best effort to improve the
current situation.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 15abbe4caa0f..a04425f0e0d9 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2046,6 +2046,12 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_substream *substream, int res)
 			res &= ~DSP_CAP_REALTIME;
 	}
 #endif
+
+	if (!(substream->runtime->hw.info & SNDRV_PCM_INFO_MMAP) ||
+	    !(substream->runtime->hw.info & SNDRV_PCM_INFO_MMAP_VALID) ||
+	    !(substream->runtime->hw.info & SNDRV_PCM_INFO_INTERLEAVED))
+		res &= ~DSP_CAP_MMAP;
+
 	return res;
 }
 
@@ -2944,7 +2950,8 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	if (substream == NULL)
 		return -ENXIO;
 	runtime = substream->runtime;
-	if (!(runtime->info & SNDRV_PCM_INFO_MMAP_VALID))
+	if (!(runtime->info & SNDRV_PCM_INFO_MMAP) ||
+	    !(runtime->info & SNDRV_PCM_INFO_MMAP_VALID))
 		return -EIO;
 	if (runtime->info & SNDRV_PCM_INFO_INTERLEAVED)
 		runtime->access = SNDRV_PCM_ACCESS_MMAP_INTERLEAVED;
-- 
2.53.1

