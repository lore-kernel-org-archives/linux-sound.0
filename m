Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228430;
	b=R7Rvu/YhE+7ADjA6o4O+XOi2+1oUslWIh7BTRw6ZUqtUY1PXfw7P+25V4yPvYkAZ59Ua
	 59URwocyxWdQslJLc+HrAg1Y3fnPKpgvp4Ra3In0QlGS6Lmm15ijDc/JxWWFa6jPqfUml
	 /ZBEGmbscXLZFBjd4Y9a+1k9XY2mv1xgNxpfSKOhme7y4VpgnhTghfvWylRsyimZZs5hB
	 c3l/EdUeKcnHYhMVj94fRu+kg3StEkb21XXhucEdrY9ePiBmk1zlTZxkroq6pEuW/0Hfz
	 IhsgtdpIv/BTyQZvIAw2rM5jeIYBJPu3Jnw4s8RH4YSXIOK99Tl13q0UfQmpnsQ+oLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228430;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=twCCuwYFno5TH/U11fPNKsvRgw7TSWPLDIHJl9coo8w=;
	b=1AphzKSNiT01u8ZdLsD7RQcK/LO4MS8UBEyUaYHEW4VJ1HhP6jFjcxoMndDBANcANqBl
	 qBc7VC/EfPnFQgzweZHpTV4NP60IU5hFyc9QjIgkaU29NVUaOyx3fGsL60cSTTEah+MGd
	 0IYXJockFatyYZi/hFQdoFBhhbK89kzJYXL2NjzPpqI9k4dGSOTwt6WV4WIMxNp7heqNt
	 IZZiJ5xUd1F1ACQ7ueO6FwHFYpv4YNqPPDKrAK6j1/QXoS11ed2GriTai/G9TP0iho66Q
	 bPRGXRiet56iAwfNS3/8j7kuIlJ5/BwAmQ0ABVAdHRmp+krJQ2COB2tqpbQPWU15J6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vi317xOV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=70i7VcWP;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vi317xOV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=70i7VcWP;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CB96606A32A
	for <linux-sound@vger.kernel.org>; Wed,  2 Dec 2026 16:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CB96606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vi317xOV;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=70i7VcWP;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vi317xOV;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=70i7VcWP
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 6873620375;
	Wed,  2 Dec 2026 16:20:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796228427; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=twCCuwYFno5TH/U11fPNKsvRgw7TSWPLDIHJl9coo8w=;
	b=vi317xOV4Lh86y3pRlCrpuHIV4kbFu6m5hvh6e3oYG8OPRqmgBN2hIkDrvux6E6bvBMGJ0
	mZZARslW2JYZaF8bC1au24P0KrzvJR3sqZXUEbqasVOn3m4nkPhs/QmnERryS5vhqVQXSE
	023CTGtaKN/VwsH5LNfFbrY1EBmsA/I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796228427;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=twCCuwYFno5TH/U11fPNKsvRgw7TSWPLDIHJl9coo8w=;
	b=70i7VcWP6iau8v/FtQSpAANb6UnonUKN8lib9M7CPdMs7Hjk5/FJSUvdLYd6wW4MG79+DS
	Rxpz5GDj6TtEWdAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vi317xOV;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=70i7VcWP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796228427; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=twCCuwYFno5TH/U11fPNKsvRgw7TSWPLDIHJl9coo8w=;
	b=vi317xOV4Lh86y3pRlCrpuHIV4kbFu6m5hvh6e3oYG8OPRqmgBN2hIkDrvux6E6bvBMGJ0
	mZZARslW2JYZaF8bC1au24P0KrzvJR3sqZXUEbqasVOn3m4nkPhs/QmnERryS5vhqVQXSE
	023CTGtaKN/VwsH5LNfFbrY1EBmsA/I=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796228427;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=twCCuwYFno5TH/U11fPNKsvRgw7TSWPLDIHJl9coo8w=;
	b=70i7VcWP6iau8v/FtQSpAANb6UnonUKN8lib9M7CPdMs7Hjk5/FJSUvdLYd6wW4MG79+DS
	Rxpz5GDj6TtEWdAw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 2F9131348F;
	Wed,  2 Dec 2026 16:20:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id p+UZAktFEGuDVgAAD6G6ig
	(envelope-from <tiwai@suse.de>); Wed, 02 Dec 2026 16:20:27 +0000
From: Takashi Iwai <tiwai@suse.de>
To: linux-sound@vger.kernel.org
Subject: [PATCH] Revert "ALSA: pcm: Prevent PCM hw_params & co during mmap on OSS, too"
Date: Wed,  2 Dec 2026 17:20:25 +0100
Message-ID: <20261202162026.733947-1-tiwai@suse.de>
X-Mailer: git-send-email 2.53.0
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
X-Rspamd-Queue-Id: 6873620375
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
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_ONE(0.00)[1];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	DKIM_TRACE(0.00)[suse.de:+];
	MIME_TRACE(0.00)[0:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	TO_DN_NONE(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo,suse.de:dkim,suse.de:email]
X-Spam-Score: -12.01

This reverts commit de57f471f664495ebf1f12a47f6c712410fbe702.

It turned out that OSS layer does need to change the hw_params even
after the buffer is mmapped.  As we're going to address the OSS-mmap
problem in another patch series, revert this workaround for now.

Signed-off-by: Takashi Iwai <tiwai@suse.de>
---
 sound/core/pcm_native.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/core/pcm_native.c b/sound/core/pcm_native.c
index c7768793422a..011a30a3cec6 100644
--- a/sound/core/pcm_native.c
+++ b/sound/core/pcm_native.c
@@ -784,7 +784,7 @@ static int hw_params_state_check(struct snd_pcm_substream *substream,
 	case SNDRV_PCM_STATE_OPEN:
 	case SNDRV_PCM_STATE_SETUP:
 	case SNDRV_PCM_STATE_PREPARED:
-		if (check_mmap &&
+		if (check_mmap && !is_oss_stream(substream) &&
 		    atomic_read(&substream->mmap_count))
 			return -EBADFD;
 		return 0;
-- 
2.53.0

