Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796287247;
	b=Hzmxc6Cu9zpHPD81jahhB17AfQy1UP7LwiWeWjA0GnYTeHazAMgexGi8MEwKA0fuz/Gi
	 4YeniqhN4rWn+S+mP8bsjzNppqNvod08vaFkBoBBD3sTJVWrc+MLDOG/WHMkb54LLJ6Ii
	 tQY7GvLAXA9ijsMHZltUpjaVE5R7iHO1IJHa/mt6OZI3zf/62tTAWHRPw7P9vG/SJ7GpU
	 eYqQg3cuGPSjLKeJLzDGZrIGdKKPyALWLqb8wHoYwkZlho73qHI0ji5qcz5W0/RMHrFJk
	 7jZ4fcvsex3MDAAcSo2edK9PLqefXGFJDqIBpL1d36eRaUiAyJbUZSg4RM/+dySMsSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796287247;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=KjF9p2mmDVkOsiLTZCxaSgVt9IHXJFGqgngXVN+xIbo=;
	b=JG44dYC04k1wL3ReCWKDd7/IKzLybYcmldHgXqNzRFA7Q/Wd0vMl3VxBtPr7NEPml+Ad
	 OAsTJ6oUMnaQMijhGEjLjJEgM4luAhVfQu+JunRNrpcy3XM1VnlnF7qvI3yk0Vgxx+vYz
	 XJNeEkJDn876Hy+AVCXRNxUA/ebWr/Z93JRQ3+iUM25qbdUvFvBa04FSSAXRDR7UnDapG
	 zfYdIiN0QrodnOIkMkF5xDWJhcOQjhL7jTZOK1TBWLQ3FJ9O/KKGvMJTRNWpO9sLyV8Se
	 SV/bJEBcgsIjfGodYUaY2AnJ0coeg7slxEgfeFc+frS9bkNPSaDF4VIB0t+zFc+so3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="E3K/PP+N";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NhBLkoJo;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="E3K/PP+N";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NhBLkoJo;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 867EB606A32D
	for <linux-sound@vger.kernel.org>; Thu,  3 Dec 2026 08:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 867EB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=E3K/PP+N;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NhBLkoJo;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=E3K/PP+N;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=NhBLkoJo
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 83F1C34DE7;
	Thu,  3 Dec 2026 08:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KjF9p2mmDVkOsiLTZCxaSgVt9IHXJFGqgngXVN+xIbo=;
	b=E3K/PP+N+F1YCAh1cPa1oc6fCdgdfm4+SMDliqcookql+OmPbS2rH/OVpB1s4iNFnEZiHm
	ZL57TqgcnqPPQtb7ECWYplh2CN34znn/R5Ml5N4ljwpvrsrgrpsb55S+oZV/HWzA/XyfsP
	+WjoE+agoSuMJ7ILMnIau2H7gXvMRuE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KjF9p2mmDVkOsiLTZCxaSgVt9IHXJFGqgngXVN+xIbo=;
	b=NhBLkoJoC1LiPVXEMju5n+/8hYcTR8rJiHYzx1noLC6mlL8OM5/3JTqYHQ/wbFlMLL7X7r
	7J8DfH/tihduvSDw==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="E3K/PP+N";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=NhBLkoJo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796287244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KjF9p2mmDVkOsiLTZCxaSgVt9IHXJFGqgngXVN+xIbo=;
	b=E3K/PP+N+F1YCAh1cPa1oc6fCdgdfm4+SMDliqcookql+OmPbS2rH/OVpB1s4iNFnEZiHm
	ZL57TqgcnqPPQtb7ECWYplh2CN34znn/R5Ml5N4ljwpvrsrgrpsb55S+oZV/HWzA/XyfsP
	+WjoE+agoSuMJ7ILMnIau2H7gXvMRuE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796287244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KjF9p2mmDVkOsiLTZCxaSgVt9IHXJFGqgngXVN+xIbo=;
	b=NhBLkoJoC1LiPVXEMju5n+/8hYcTR8rJiHYzx1noLC6mlL8OM5/3JTqYHQ/wbFlMLL7X7r
	7J8DfH/tihduvSDw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id C11181362A;
	Thu,  3 Dec 2026 08:40:43 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id 2Q7qCwsrEWv0LgAAD6G6ig:T3
	(envelope-from <tiwai@suse.de>); Thu, 03 Dec 2026 08:40:43 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH v2 2/4] ALSA: pcm: Reject hw_params with buffer size changes while mmapped
Date: Thu,  3 Dec 2026 09:40:37 +0100
Message-ID: <20261203084041.914026-3-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261203084041.914026-1-tiwai@suse.de>
References: <20261203084041.914026-1-tiwai@suse.de>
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
X-Rspamd-Queue-Id: 83F1C34DE7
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
	URIBL_BLOCKED(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	MIME_TRACE(0.00)[0:+];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[gmail.com];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -12.01

Due to its design, OSS emulation allow switching the access type, etc,
during the buffer is mmapped, but the actual buffer size shouldn't
change; when it's changed and the buffer is re-allocated, the mapped
memory may point to a bogus page.

Add a sanity check to restrict the buffer size change with the mmap,
and avoid the buffer reallocation when mmapped.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Reported-by: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Cc: <stable@vger.kernel.org>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_native.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index 6d17be7f9beb..7f0c47379c96 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -800,6 +800,7 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	int err;
 	unsigned int bits;
 	snd_pcm_uframes_t frames;
+	size_t buffer_bytes;
 
 	if (PCM_RUNTIME_CHECK(substream))
 		return -ENXIO;
@@ -826,9 +827,18 @@ static int snd_pcm_hw_params(struct snd_pcm_substream *substream,
 	if (err < 0)
 		goto _error;
 
-	if (substream->managed_buffer_alloc) {
-		err = snd_pcm_lib_malloc_pages(substream,
-					       params_buffer_bytes(params));
+	/* OSS still allows hw_params change during mmap -- except for the case
+	 * where the buffer size actually changes (that can go wrong with mmap).
+	 */
+	buffer_bytes = params_buffer_bytes(params);
+	if (atomic_read(&substream->mmap_count)) {
+		if (buffer_bytes != frames_to_bytes(runtime, runtime->buffer_size)) {
+			err = -EBADFD;
+			goto _error;
+		}
+		runtime->buffer_changed = 0;
+	} else if (substream->managed_buffer_alloc) {
+		err = snd_pcm_lib_malloc_pages(substream, buffer_bytes);
 		if (err < 0)
 			goto _error;
 		runtime->buffer_changed = err > 0;
-- 
2.53.0

