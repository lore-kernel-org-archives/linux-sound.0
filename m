Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297672;
	b=j7TK3VvUA0VC8mAdRFzpuPcuB5IlwtDeraySPFlE4jn3m2Rlq8F4POUGlzP8Q995Y4Vc
	 yckculj4+XOVI2joR1m9w6HuJBX5DgY9LHK+95/zATTlV9AhWwPb59EbFte8yA7RrJcUS
	 c4vMkVC/o9TFhUXBs1ofBk2N1GFHgLjFklUEva9b9OaFtH96cHSDRkam0+eXZFCeLhRyU
	 9xi0ZyKpD4waC7dKbHNxRqFthInzEMRiiYpJfnpxyNhOS1iQ0mgwiuc4hLlQYozwzd/dh
	 MJfNTsDjcqu952ENJMZuIhwPZfr4FHUqcwy7TAMIENQqMfPxshZFoiqbJztlofCV8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297672;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Server:
	 X-Rspamd-Action:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id;
	bh=ALZQRGhjtwRJ3wJ1Zd1s29yTXFOrM2QUkCKlXrKeGPc=;
	b=z3nj2L1bwP9M2Ysy1tpndD+/E5jcJRbAD8WiEOrv27Eu/dTCd62S261x6SRCT1+LAKpy
	 JHUWffZVj/wI16PypNRSeYvZcp2j5AwPc1/aWfb0NlhbtsDZCJrDSxadPhZKUnski/q2m
	 GrXpChZ+WWNHNZbaZNIzBcdew02DgKoFvIqh09D+oXpgIWPWTXFdnfCvWzh79L7ob2bA4
	 KR5hoBG2RScYL1BOUJMrmgTii+Z0uznAq+D8XgdQ4BDOQLnwVVMgXS9fQfR/feqjURQxd
	 oCQuARl+aJ7c8nwe/+Z747KXDOe0fcM4kr2X5txU28bv2kB9xqjSreoZdD+YexBDlYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2F7sKCa4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9TxMMM+e;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NE4wsjaQ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ht06l6AY;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C9E1606A322
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 11:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C9E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=2F7sKCa4;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=9TxMMM+e;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NE4wsjaQ;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Ht06l6AY
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 398751FF8C;
	Thu,  3 Dec 2026 11:34:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297669; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ALZQRGhjtwRJ3wJ1Zd1s29yTXFOrM2QUkCKlXrKeGPc=;
	b=2F7sKCa41hKqpqcwSsVTXKaQzDg70TrIRSyK+1ODgikNuazMEKa2ZXq2GOnBLyWTon1ml4
	dVnAYi7H4nrv+R8WETXJaJF8ftGTZV8wwaFM3B0LcTXlEKRA931HZRTThkuijfL2Jl4iRe
	HOaw82Fo9pUzUDUeklrYQMGFHWvJ0Os=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297669;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ALZQRGhjtwRJ3wJ1Zd1s29yTXFOrM2QUkCKlXrKeGPc=;
	b=9TxMMM+e6ILZkmmNA8KvNEbCL2dKEmAwd0li92suKEu5y1aVyE1JpxpL0cuWMr/7AmfS6f
	Tp6Rsze8uaaYm8CQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=NE4wsjaQ;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=Ht06l6AY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796297668; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ALZQRGhjtwRJ3wJ1Zd1s29yTXFOrM2QUkCKlXrKeGPc=;
	b=NE4wsjaQAey4AQP2WfiuoYM+gFdH6R71n7sdL7+KF6xIn518r6tSSLLotdFd+v5K2goU3/
	QCNxaz41yYGBOF70OEYKvFNyyTLV8B9pi3/DBuGaoiFJxAo6eG4jFqYLTi10MG13YeECaX
	l9RV9rGkghwjC1/6hkH9a2vgJ0vBTSw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796297668;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ALZQRGhjtwRJ3wJ1Zd1s29yTXFOrM2QUkCKlXrKeGPc=;
	b=Ht06l6AYdhfP79/YeybAeK7QFbJkTClil6wnT33seKov3yl6gglHKsaglfEQgLXiNYRnwB
	hqIQ6tb0OCdMScBA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F05F21362A;
	Thu,  3 Dec 2026 11:34:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id OdDaHcNTEWvfZAAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 11:34:27 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH v3 2/3] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Thu,  3 Dec 2026 12:34:21 +0100
Message-ID: <20261203113424.1222171-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203113424.1222171-1-tiwai@suse.de>
References: <20261203113424.1222171-1-tiwai@suse.de>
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
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_TLS_ALL(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:email,suse.de:dkim];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DWL_DNSWL_BLOCKED(0.00)[suse.de:dkim];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 398751FF8C

Due to its design, OSS emulation allow switching the access type, etc,
during the buffer is mmapped, but the actual buffer shouldn't change;
when its is changed and the buffer is re-allocated, the mapped memory
may point to a bogus page.  Even a period size or number of periods
shouldn't be changed, either, as this can influence on the buffer
allocation in the driver side, too (e.g. cs46xx driver).

Add a sanity check to restrict the buffer changes with the mmap, and
avoid the buffer reallocation when mmapped.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_native.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 6d17be7f9beb..4b410061883a 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -826,7 +826,19 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	if (err < 0)
 		goto _error;
 
-	if (substream->managed_buffer_alloc) {
+	/* OSS still allows hw_params change during mmap -- except for the case
+	 * where the buffer needs reallocation (that can go wrong with mmap)
+	 */
+	if (atomic_read(&substream->mmap_count)) {
+		if (params_format(params) != runtime->format ||
+		    params_channels(params) != runtime->channels ||
+		    params_period_size(params) != runtime->period_size ||
+		    params_buffer_size(params) != runtime->buffer_size) {
+			err = -EBADFD;
+			goto _error;
+		}
+		runtime->buffer_changed = 0;
+	} else if (substream->managed_buffer_alloc) {
 		err = snd_pcm_lib_malloc_pages(substream,
 					       params_buffer_bytes(params));
 		if (err < 0)
-- 
2.53.0

