Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=GxFFQqSIaTF38Shcm/trMsKE3wCsrXjVPHMcJEbaAUfhc5Qij4aIuGFdcp6OXaBCtWBi
	 ob7AnvnTNLpuUo75zC+T7SEjadVEjYKmtDykqSM0nG0NcsnQzRonVPYr7QHR4j2db1MyT
	 ZmIHmxDPaFt6Yyo8Bl19Ga0BfCeFQCVb9HNbOjHglRpfr1rICeH3eRjAEaeZFupBKd92b
	 oteMiUCZw/hp74fnJVehrggKD40jfUnZxY4ydufqRpLs1Jpz0eEA/7tjhiS+OxUZQoOGO
	 Sv+xcW65Nlw2aSHTH/ssT8JqK9jWjbZikqKvyTfQQKZTI/Tovpx+2/zx35neiIyC3Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=JXf4ePvIGxyzVs3Rlce63TBwfxxo8VK3PR0Gxp0pqDM=;
	b=AXX7/quvO748DMrQAzXabheEMb63FpGBuUcoAwbco7+suicCCH/+7ZA8aiMl6TrAXTT5
	 a4uU86BivNspSBO/mgrYti4fQi672v8owm9HXWUZrwXllWXxY7Nl2QjvCmZ3YUFC2DAy/
	 Cj1t+ToKM72WA930GSXu8fD8fwQxrZUn5fHhk+OyAWcPirCQDx24mjo1xV48VTD/MwoHj
	 0Pbfq8hpqdyZ/XN8eEPI2I1dRykDzUL4yyr8/tDigBQCnTyy+lYjh/o0FzmKMCG6TQrm1
	 /rH2q9LVjLwhDLisUVq4Ynd/cNNpbk6Y7mb2bIdTKrf/y5VWqpoCNY6ap1M049TgjYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kmJI5RGR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="T/N0/bn9";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kmJI5RGR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="T/N0/bn9";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A02B606A335
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A02B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kmJI5RGR;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T/N0/bn9;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=kmJI5RGR;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=T/N0/bn9
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 280161FC30;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JXf4ePvIGxyzVs3Rlce63TBwfxxo8VK3PR0Gxp0pqDM=;
	b=kmJI5RGRU6Hek/uVhdXj16zAmRqSB7MzLMp/iOiLf1L/n7tlQu1Nd0IFMpEvTLik9qs5wR
	JE0ufzhZ7ej7EiaIsWtkhWfibO9E+qXb8RtD6WZx1JZz7Gc0MsMKNS5n+smpTUuG+QdbLe
	MBpTUsptp/d9isoCK1pbgmaHN+1LO6U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JXf4ePvIGxyzVs3Rlce63TBwfxxo8VK3PR0Gxp0pqDM=;
	b=T/N0/bn9OcXinMFwEWAQGSEXNG2z+ueqHIIo2X4iczFJ9XJUSUL3Yqo//OhKMjgnH1tctr
	pr1x8I5q273lLzBg==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=kmJI5RGR;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="T/N0/bn9"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JXf4ePvIGxyzVs3Rlce63TBwfxxo8VK3PR0Gxp0pqDM=;
	b=kmJI5RGRU6Hek/uVhdXj16zAmRqSB7MzLMp/iOiLf1L/n7tlQu1Nd0IFMpEvTLik9qs5wR
	JE0ufzhZ7ej7EiaIsWtkhWfibO9E+qXb8RtD6WZx1JZz7Gc0MsMKNS5n+smpTUuG+QdbLe
	MBpTUsptp/d9isoCK1pbgmaHN+1LO6U=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=JXf4ePvIGxyzVs3Rlce63TBwfxxo8VK3PR0Gxp0pqDM=;
	b=T/N0/bn9OcXinMFwEWAQGSEXNG2z+ueqHIIo2X4iczFJ9XJUSUL3Yqo//OhKMjgnH1tctr
	pr1x8I5q273lLzBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 92D8A139DE;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T5
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 04/12] ALSA: pcm: oss: Don't process after reset
Date: Tue,  8 Dec 2026 20:36:13 +0100
Message-ID: <20261208193623.58899-5-tiwai@suse.de>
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
	FROM_EQ_ENVFROM(0.00)[];
	ARC_NA(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCVD_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 280161FC30

snd_pcm_oss_reset() can be issued in the middle of read or write, and
it can reset the buffer offset.  Meanwhile, a blocked read/write can
return after that, and it still tries to proceed without knowing the
reset offset, which can result in a bogus buffer position.

Add sanity checks at the end of snd_pcm_oss_write2() and *_read2(),
so that it can see whether the stream has been reset or synced.

A new reset_count field is introduced to struct snd_pcm_oss_runtime.
This value is incremented at each reset and sync call, so that the
read and write functions can check whether a reset happened during the
sleep.

Fixes: 146f66975baf ("ALSA: pcm: oss: Unlock mutex temporarily for sleeping at read/write")
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 include/sound/pcm_oss.h  |  1 +
 sound/core/oss/pcm_oss.c | 13 +++++++++++++
 2 files changed, 14 insertions(+)

diff --git a/include/sound/pcm_oss.h b/include/sound/pcm_oss.h
index 6d6e12d45469..97dea4539b33 100644
--- a/include/sound/pcm_oss.h
+++ b/include/sound/pcm_oss.h
@@ -48,6 +48,7 @@ struct snd_pcm_oss_runtime {
 	struct snd_pcm_plugin *plugin_last;
 #endif
 	unsigned int prev_hw_ptr_period;
+	int reset_count;
 };
 
 struct snd_pcm_oss_file {
diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index bb31b0c41b64..96b01d15ab61 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -1367,6 +1367,7 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_substream *substream, const cha
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_sframes_t frames, frames1;
+	int old_reset = runtime->oss.reset_count;
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 	if (runtime->oss.plugin_first) {
 		struct snd_pcm_plugin_channel *channels;
@@ -1393,6 +1394,10 @@ static ssize_t snd_pcm_oss_write2(struct snd_pcm_substream *substream, const cha
 			return frames1;
 		bytes = frames_to_bytes(runtime, frames1);
 	}
+
+	if (runtime->oss.params || runtime->oss.prepare ||
+	    old_reset != runtime->oss.reset_count)
+		return 0; /* it's been reset */
 	return bytes;
 }
 
@@ -1475,6 +1480,7 @@ static ssize_t snd_pcm_oss_read2(struct snd_pcm_substream *substream, char *buf,
 {
 	struct snd_pcm_runtime *runtime = substream->runtime;
 	snd_pcm_sframes_t frames, frames1;
+	int old_reset = runtime->oss.reset_count;
 #ifdef CONFIG_SND_PCM_OSS_PLUGINS
 	char __user *final_dst = (char __force __user *)buf;
 	if (runtime->oss.plugin_first) {
@@ -1501,6 +1507,10 @@ static ssize_t snd_pcm_oss_read2(struct snd_pcm_substream *substream, char *buf,
 			return frames1;
 		bytes = frames_to_bytes(runtime, frames1);
 	}
+
+	if (runtime->oss.params || runtime->oss.prepare ||
+	    old_reset != runtime->oss.reset_count)
+		return 0; /* it's been reset */
 	return bytes;
 }
 
@@ -1581,6 +1591,7 @@ static int snd_pcm_oss_reset(struct snd_pcm_oss_file *pcm_oss_file)
 		runtime->oss.buffer_used = 0;
 		runtime->oss.prev_hw_ptr_period = 0;
 		runtime->oss.period_ptr = 0;
+		runtime->oss.reset_count++;
 		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
@@ -1725,6 +1736,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 			return err;
 		mutex_lock(&runtime->oss.params_lock);
 		runtime->oss.prepare = 1;
+		runtime->oss.reset_count++;
 		mutex_unlock(&runtime->oss.params_lock);
 	}
 
@@ -1740,6 +1752,7 @@ static int snd_pcm_oss_sync(struct snd_pcm_oss_file *pcm_oss_file)
 		mutex_lock(&runtime->oss.params_lock);
 		runtime->oss.buffer_used = 0;
 		runtime->oss.prepare = 1;
+		runtime->oss.reset_count++;
 		mutex_unlock(&runtime->oss.params_lock);
 	}
 	return 0;
-- 
2.53.1

