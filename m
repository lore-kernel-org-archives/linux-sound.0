Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739725;
	b=guP+fTtAuiK+fX0q+1HeVr3TzTdXhlhLEG9dcTUPpbrqYItHmnT2+ATdWKQrAZk2Twqo
	 sq4v1xEvJlPymgSxOBCpnUDL/K/rC8rzTuskXAMtPjtKraOEOgzSCEgyg1kY1vjapB9jV
	 YeiMn6G/vZ9JSae2f2ejwpp9mPZeFHMXTt0GqN4wbhpmVtEZhbGFsktW7kdZCvab1sMyZ
	 5L/CM3LmivFP4joNFY/6HbMOGMkkl6z2JsvgLuIVZKNl12Dd1GuwTYb1cWwzXPBxJymQT
	 m/ms81FWqVSqqX4JugVm2JxtEjrSUN5vMt6Zf3Qu5EU437uWNlyu/HlvrOWpBBIHYJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739725;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=P64l4kadhfyhPZHEDUqyEy+eaGsR5PHGN+TWa8qfyzw=;
	b=g7Rm4OSFaaBVpLIKS0a+RG1h+hSsRnAoFPzH7oOztjA48xSyFo2IsdzctVpdqmxT0iRO
	 fFjnQujQ1DU3qso/zjxFFo6ni0mYFnFhcSN8FlLMh9h4IdRXlDAT2JCKMKrtAmH9cRJQ1
	 spg65+JLM8WwUaPWwuxpbreAG2MPzR0TMRFNTSBoQ58q6MtBBEp+iQ9s2tcpOWoYzlqvP
	 evuOlhK3yJkK1SkvL7WtDTinI+VRw/ALQqBC/48/GpiuRs6TbjpT3nw1v2sn6E7FcVTiu
	 7p8uG1dItn3ufynhe9ALDRrbGMJJconfNs+O/5V3QZhwdpFQ16iddMV+gUGvT3OREcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b2WNOzGr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fZKFaWNr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b2WNOzGr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fZKFaWNr;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D35BB606A33A
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 14:22:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D35BB606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b2WNOzGr;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fZKFaWNr;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=b2WNOzGr;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=fZKFaWNr
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 1016B21DFC;
	Tue,  8 Dec 2026 14:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P64l4kadhfyhPZHEDUqyEy+eaGsR5PHGN+TWa8qfyzw=;
	b=b2WNOzGrR5N14CDmbn7FZvZKijNlEVN/pgIcqIstMex4emw8Gmkb+TRubeN6l8DMRzrAh0
	9jP1pWOj/cDHp5q5DQsgL/50YS6KhoECJ3kVhRAzoHwOnuT6o+UZ/HaQq40crRrt0ASdBr
	4/fiyc6H6CwFcBX7Bzyglqsd4vvpBMU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P64l4kadhfyhPZHEDUqyEy+eaGsR5PHGN+TWa8qfyzw=;
	b=fZKFaWNrFqEgQD9dAkqip1QAd4RVhwsncTxmszIp2iIv58M/ceP6IA0zbcquGTk+N25k+E
	oXX2vaKe18GzTfCQ==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=b2WNOzGr;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=fZKFaWNr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796739721; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P64l4kadhfyhPZHEDUqyEy+eaGsR5PHGN+TWa8qfyzw=;
	b=b2WNOzGrR5N14CDmbn7FZvZKijNlEVN/pgIcqIstMex4emw8Gmkb+TRubeN6l8DMRzrAh0
	9jP1pWOj/cDHp5q5DQsgL/50YS6KhoECJ3kVhRAzoHwOnuT6o+UZ/HaQq40crRrt0ASdBr
	4/fiyc6H6CwFcBX7Bzyglqsd4vvpBMU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796739721;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=P64l4kadhfyhPZHEDUqyEy+eaGsR5PHGN+TWa8qfyzw=;
	b=fZKFaWNrFqEgQD9dAkqip1QAd4RVhwsncTxmszIp2iIv58M/ceP6IA0zbcquGTk+N25k+E
	oXX2vaKe18GzTfCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D0FB613A1D;
	Tue,  8 Dec 2026 14:22:00 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id x1cSFIgSGGsHHQAAD6G6ig:T7
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 14:22:00 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 06/11] ALSA: pcm: oss: Set DSP_CAP_MMAP only when mmap-capable
Date: Tue,  8 Dec 2026 15:21:47 +0100
Message-ID: <20261208142155.2730929-7-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 1016B21DFC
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
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	FROM_EQ_ENVFROM(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Spam-Score: -12.01

PCM OSS layer sets DSP_CAP_MMAP bit unconditionally for now, but this
should have been advertised only when the mmap is supported by the
hardware driver.  Clear the flag if runtime->info doesn't tell the
capabilities.

Also, add the sanity check of SNDRV_PCM_INFO_MMAP, too.  It's not
always guaranteed that SNDRV_PMC_INFO_MMAP is set together with
SNDRV_PCM_INFO_MMAP_VALID.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 74b33e16eb0a..dd1442c66417 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2043,6 +2043,12 @@ static int snd_pcm_oss_get_caps1(struct snd_pcm_substream *substream, int res)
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
 
@@ -2948,7 +2954,8 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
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
2.53.0

