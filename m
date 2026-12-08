Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758589;
	b=uD8Q4PNUixGz2VTlshGYKQFGAZxE6745uQSLQQAuZZ7NJwjsXpKGfefppFsMVV8Y3SER
	 ZKaX7ILMdX3fh1Nt4xN1dt2c76I8ZxetDQ9crajHNfN+p/B1BhbDTPCMTK0+39x72w2gd
	 kSzU729zAOOI5PG8yloQVlTyySSK0jA5d1GDAYfXsGhzlOXaaCTijVCZvuLkl8lNUXnS9
	 azMkDP8pyAYNLNL9shdmKnhVmuRE3DyW3RnrqeLw9FT8X5UhL3XJMuMnA9KSqc/iRCGMT
	 Z2bVLaoRYTX33I8ywWU6tpBXtEMi6qKfAYKNz80MquVK6ZLvlbqflUM1fC2njeUW1AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758589;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=4DA/fthpyD4heKZhvvgIjz32hM3J9XKc1YLcYe4+tIc=;
	b=g0CDM6K3Il/EXtJzV4ZtPVED1wnhuKgOan2oEzgcdOUAhx7Wt2kXCCBw2rKUWq62OBM8
	 opm8d9qFG0KuaFkhAwpMhoAFomi1nUT17JPcLC+tIjsSqs+ggVafp6+4v00Xp3xjeCDih
	 i3VC4AbyFpuBb1E+Ka1J2zC+Hh95+oeR4toWsNufUVBArsC1H6YEZNXNf+5IQgBJHyP/o
	 LZ0foCRTpb/nTGZ2eSNopLulUltFIuGq15VaLkxOidgAWfmrhb4576ACU4GAJFV6b4giO
	 XfEg5xPKe6vCgkGWy4O/sr9YIF8TI8irxtNGACwDJwLX+4u6QqVjhziMfEvwJklRNnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMWGUDTg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t4wWLmJv;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMWGUDTg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t4wWLmJv;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C82C606A680
	for <linux-sound@vger.kernel.org>; Tue,  8 Dec 2026 19:36:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C82C606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMWGUDTg;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t4wWLmJv;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=FMWGUDTg;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=t4wWLmJv
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C285C33795;
	Tue,  8 Dec 2026 19:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4DA/fthpyD4heKZhvvgIjz32hM3J9XKc1YLcYe4+tIc=;
	b=FMWGUDTgMtqvvdUES8F6a9D1fB1WeStvptJK2WXtvdYL/8KsuvuSA6kZpXD5WNKXI35VLo
	nvv+ChR2gE6V12Y0E6wvOvDXWIpR4YXj7DVBGRVbDznktAjsXOs66/nauS7mdIqtjrZHH1
	j0jiYTRre9fX/tNVp7RX2FKbN90ypeo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4DA/fthpyD4heKZhvvgIjz32hM3J9XKc1YLcYe4+tIc=;
	b=t4wWLmJvk4ZuMuhxb8tgYW5+UNqaTAXJiBqQl6fOoGR8YkKRef7tw9nJM+iZd5k/VOcVLa
	2vGXIRaU4/7eE9Dg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=FMWGUDTg;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=t4wWLmJv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796758586; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4DA/fthpyD4heKZhvvgIjz32hM3J9XKc1YLcYe4+tIc=;
	b=FMWGUDTgMtqvvdUES8F6a9D1fB1WeStvptJK2WXtvdYL/8KsuvuSA6kZpXD5WNKXI35VLo
	nvv+ChR2gE6V12Y0E6wvOvDXWIpR4YXj7DVBGRVbDznktAjsXOs66/nauS7mdIqtjrZHH1
	j0jiYTRre9fX/tNVp7RX2FKbN90ypeo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796758586;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4DA/fthpyD4heKZhvvgIjz32hM3J9XKc1YLcYe4+tIc=;
	b=t4wWLmJvk4ZuMuhxb8tgYW5+UNqaTAXJiBqQl6fOoGR8YkKRef7tw9nJM+iZd5k/VOcVLa
	2vGXIRaU4/7eE9Dg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id BA6C3139E2;
	Tue,  8 Dec 2026 19:36:25 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id o38MNThcGGsSYgAAD6G6ig:T6
	(envelope-from <tiwai@suse.de>); Tue, 08 Dec 2026 19:36:25 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH v5 05/12] ALSA: pcm: oss: Rearrange sanity checks and VM_READ setup
Date: Tue,  8 Dec 2026 20:36:14 +0100
Message-ID: <20261208193623.58899-6-tiwai@suse.de>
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
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C285C33795

For a small code refactoring for optimizations, move a sanity check of
vm_pgoff to the earlier stage of snd_pcm_oss_mmap() so that it can be
done quickly before the locking.

Also, move VM_READ flag just before snd_pcm_mmap_data() call, as this
workaround is needed only at that point.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/oss/pcm_oss.c | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/sound/core/oss/pcm_oss.c b/sound/core/oss/pcm_oss.c
index 96b01d15ab61..15abbe4caa0f 100644
--- a/sound/core/oss/pcm_oss.c
+++ b/sound/core/oss/pcm_oss.c
@@ -2922,6 +2922,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 #ifdef OSS_DEBUG
 	pr_debug("pcm_oss: mmap begin\n");
 #endif
+	if (area->vm_pgoff != 0)
+		return -EINVAL;
+
 	pcm_oss_file = file->private_data;
 	switch ((area->vm_flags & (VM_READ | VM_WRITE))) {
 	case VM_READ | VM_WRITE:
@@ -2938,9 +2941,6 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	default:
 		return -EINVAL;
 	}
-	/* set VM_READ access as well to fix memset() routines that do
-	   reads before writes (to improve performance) */
-	vm_flags_set(area, VM_READ);
 	if (substream == NULL)
 		return -ENXIO;
 	runtime = substream->runtime;
@@ -2980,10 +2980,9 @@ static int snd_pcm_oss_mmap(struct file *file, struct vm_area_struct *area)
 	}
 #endif
 
-	if (area->vm_pgoff != 0) {
-		err = -EINVAL;
-		goto unlock;
-	}
+	/* set VM_READ access as well to fix memset() routines that do
+	   reads before writes (to improve performance) */
+	vm_flags_set(area, VM_READ);
 
 	err = snd_pcm_mmap_data(substream, file, area);
 	if (err < 0)
-- 
2.53.1

