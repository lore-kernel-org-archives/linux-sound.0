Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226881;
	b=Gs5rJp739fdBnyv2v+aL7FzX1P1pATz4K7jCfHKaJa08OuhVidp44oLiCfnCct6Nzwph
	 mrB21l4CfLex/MTThkFaoq9/Oc8h4F3CG/pf7gNqf1vxZT2fE/rTJZrXEajFHuNkgTB1l
	 zvibFQZdz0ievAOdV4Q/TWZnd/D05YvicOPuaH6amQZJidPybV7YeDqDj9JqjnvaQLjd9
	 3wqh3Yw5IqIDWfDr6KhH3uFEBP/mRtYJ7BR6bLeUBggLOSYPjbVc7DRg3Ww0HKmzFItDi
	 /Edgt6Hy/UPN6PnC7rIWG08x5ig7ptWFqiUiJFY24HFxwbxJ0/o9zgDmy7YBL4cZVIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226881;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Spam-Score:X-Spam-Level:
	 X-Spam-Flag;
	bh=aq0awBujvKES4HBfzTlgHWuZPPOMJQPO3banxZ6uIfY=;
	b=BpESwvHEB6dJjeKuQovFTy0KC+OFmpK7kwCcqCExZNGqVyZecT4jVIidDBqxPex45EJX
	 RRYGfeF4Q94etb5jvmgo85di/cLAmge516cNk8SeKoyeu2PzRidNQyOooA0SBcERJQm+5
	 XFjVQ0tE+LzMPlXsomU9bw9qnX1J4LzNEa3DPnTDSGcGi+3EYOWdVBuG5ED8Cpl45o1e6
	 TcYqIBPQyRx+vn/EFTj9XCJMFbrlOtEYV8k6aLgmUF4sebDpsxt+rSqD+DIYnka/nxcx2
	 B8dSa2FlWTGXahrQwliFpHEeoOoHbQlxt1K0ByU2Nc5Ke7KRPiojChnZjsFkDUARMFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iXm8+5xd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="uYH3/aY8";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=usMUIU0L;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KLF2H5M4;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E52606A32A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 15:54:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E52606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=iXm8+5xd;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=uYH3/aY8;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=usMUIU0L;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=KLF2H5M4
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id DCC0F1FDCB;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226879; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aq0awBujvKES4HBfzTlgHWuZPPOMJQPO3banxZ6uIfY=;
	b=iXm8+5xdx4sLkVCuSvlF/lKQwuMmx8UCyHTnf3iOmiW5fd27BihNYMxcMJbtLZR4zBTQ79
	99xW3YxXQpkTS7cfnu8NnCjnWi5757/JWAyEdA04Fx8+Qu2adnqinVHFNeHwwGWQB4y8+v
	R6GcgEMTg0IaXpVQU4GyFdUAvxC/dz0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226879;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aq0awBujvKES4HBfzTlgHWuZPPOMJQPO3banxZ6uIfY=;
	b=uYH3/aY8IaYWQlKL9o2ev3XRTcrhwE69KLGOG0b9+QYHCGT7OJSHPcIKU6xBRW9xiB5lKV
	xfGT7/9+BpByM5Ag==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796226878; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aq0awBujvKES4HBfzTlgHWuZPPOMJQPO3banxZ6uIfY=;
	b=usMUIU0Lsv563N/XjI67wNd6DGXrej6hCcr4WFeYsUPDAsHrP6N0YBDzdKu61h13CTKlnM
	2Mngh5buCCYWD2weCqwlxcK+vi5wyQDbz22dsMCcKKxxHHiLzgy1ymw8VLZL3/EeWVW/IA
	MWdZmiKMm7pOYg98gKxuee+uRpnRvVQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796226878;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aq0awBujvKES4HBfzTlgHWuZPPOMJQPO3banxZ6uIfY=;
	b=KLF2H5M4VZlrIs/pz52WWzOYeXOROsnrdNP4Rqe42H3491G5OGuvv9yDq1UgP62YWtldYj
	dL5ZhQpC9gMQr8Ag==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 76AC31378A;
	Wed,  2 Dec 2026 15:54:38 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id LYgoMT0/EGvqOwAAD6G6ig:T4
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 15:54:38 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Cc: Ahmed Abdelmoemen <ahmedabdelmoumen05@gmail.com>
Subject: [PATCH 3/4] ALSA: pcm: Prohibit buffer (re-)allocation/free during mmap
Date: Wed,  2 Dec 2026 16:54:28 +0100
Message-ID: <20261202155431.720872-4-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202155431.720872-1-tiwai@suse.de>
References: <20261202155431.720872-1-tiwai@suse.de>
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
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,imap1.dmz-prg2.suse.org:helo];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FROM_HAS_DN(0.00)[];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	FREEMAIL_CC(0.00)[gmail.com];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCPT_COUNT_TWO(0.00)[2];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	TO_DN_SOME(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -11.80
X-Spam-Level: 
X-Spam-Flag: NO

It's not right to (re-)allocate or free the PCM buffer while it's
still being mapped.  Add sanity checks in snd_pcm_lib_malloc_pages()
and *_free_pages() helpers for more safety.

Link: https://lore.kernel.org/20261202140117.1164633-1-ahmedabdelmoumen05@gmail.com
Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_memory.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/sound/core/pcm_memory.c b/sound/core/pcm_memory.c
index cfe9f10e7359..7aaa45f3bac1 100644
--- a/sound/core/pcm_memory.c
+++ b/sound/core/pcm_memory.c
@@ -431,6 +431,9 @@ int snd_pcm_lib_malloc_pages(struct snd_pcm_substream *substream, size_t size)
 	runtime = substream->runtime;
 	card = substream->pcm->card;
 
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
+
 	if (runtime->dma_buffer_p) {
 		/* perphaps, we might free the large DMA memory region
 		   to save some space here, but the actual solution
@@ -488,6 +491,8 @@ int snd_pcm_lib_free_pages(struct snd_pcm_substream *substream)
 	runtime = substream->runtime;
 	if (runtime->dma_area == NULL)
 		return 0;
+	if (atomic_read(&substream->mmap_count))
+		return -EBADFD;
 	if (runtime->dma_buffer_p != &substream->dma_buffer) {
 		struct snd_card *card = substream->pcm->card;
 
-- 
2.53.0

